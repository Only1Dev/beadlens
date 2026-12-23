import 'dart:async';
import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:cu_conquist_client/cu_conquist_client.dart';
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../core/app_theme.dart';
import '../../providers/inspection_provider.dart';
import '../../widgets/beadlens_logo.dart';
import '../../widgets/status_badges.dart';

/// Guided camera capture with live tilt/steadiness HUD and glare pre-check.
class GuidedCaptureScreen extends ConsumerStatefulWidget {
  const GuidedCaptureScreen({super.key, this.onInspectionCreated});

  final void Function(InspectionDetail detail)? onInspectionCreated;

  @override
  ConsumerState<GuidedCaptureScreen> createState() =>
      _GuidedCaptureScreenState();
}

class _GuidedCaptureScreenState extends ConsumerState<GuidedCaptureScreen> {
  bool _permissionConfirmed = false;
  bool _initializing = false;
  String? _cameraError;

  CameraController? _controller;
  bool _torchOn = false;

  // Sensor telemetry (accelerometer-based tilt & stability).
  StreamSubscription<AccelerometerEvent>? _accelSub;
  double _tiltDegrees = 0;
  double _tiltNormX = 0;
  double _tiltNormY = 0;
  double _stabilityScore = 100;
  double _prevMag = 9.81;
  bool _hasSensorReading = false;

  // Captured photo + pre-check state.
  Uint8List? _capturedJpeg;
  int _capturedWidth = 0;
  int _capturedHeight = 0;
  double? _capturedTilt;
  double? _capturedStability;
  double? _lightingScore;
  String? _lightingWarning;
  bool _processingShot = false;
  bool _submitting = false;

  late final TextEditingController _weldTagCtrl;
  final TextEditingController _materialCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final stamp =
        '${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}';
    _weldTagCtrl = TextEditingController(text: 'WELD-$stamp');
    _startSensors();
  }

  @override
  void dispose() {
    _accelSub?.cancel();
    _controller?.dispose();
    _weldTagCtrl.dispose();
    _materialCtrl.dispose();
    super.dispose();
  }

  void _startSensors() {
    try {
      _accelSub =
          accelerometerEventStream(
            samplingPeriod: SensorInterval.uiInterval,
          ).listen(
            (event) {
              if (!mounted) return;
              final horiz = math.sqrt(event.x * event.x + event.y * event.y);
              final rawTilt =
                  math.atan2(horiz, event.z.abs().clamp(0.001, 20.0)) *
                  180.0 /
                  math.pi;
              final mag = math.sqrt(
                event.x * event.x + event.y * event.y + event.z * event.z,
              );
              final delta = (mag - _prevMag).abs();
              _prevMag = mag;
              final rawStability = (100.0 - delta * 28.0).clamp(0.0, 100.0);

              setState(() {
                _hasSensorReading = true;
                _tiltDegrees = _tiltDegrees * 0.75 + rawTilt * 0.25;
                _tiltNormX =
                    _tiltNormX * 0.75 + (event.x / 6.0).clamp(-1.0, 1.0) * 0.25;
                _tiltNormY =
                    _tiltNormY * 0.75 + (event.y / 6.0).clamp(-1.0, 1.0) * 0.25;
                _stabilityScore = _stabilityScore * 0.7 + rawStability * 0.3;
              });
            },
            onError: (_) {},
          );
    } catch (_) {
      // Desktop / web environments without accelerometer gracefully stay silent.
    }
  }

  Future<void> _initCamera() async {
    setState(() {
      _permissionConfirmed = true;
      _initializing = true;
      _cameraError = null;
    });

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) {
          setState(() {
            _cameraError =
                'No camera detected on this device. Test on a real Android phone for live weld capture.';
            _initializing = false;
          });
        }
        return;
      }

      final back = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      final controller = CameraController(
        back,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _controller = controller;
        _initializing = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _cameraError = 'Camera initialization failed: $e';
          _initializing = false;
        });
      }
    }
  }

  Future<void> _toggleTorch() async {
    final ctrl = _controller;
    if (ctrl == null || kIsWeb) return;
    try {
      final next = !_torchOn;
      await ctrl.setFlashMode(next ? FlashMode.torch : FlashMode.off);
      if (mounted) setState(() => _torchOn = next);
    } catch (_) {}
  }

  Future<void> _capturePhoto() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized || _processingShot) return;

    setState(() => _processingShot = true);
    final snapTilt = _hasSensorReading ? _tiltDegrees : null;
    final snapStability = _hasSensorReading ? _stabilityScore : null;

    try {
      final file = await ctrl.takePicture();
      final rawBytes = await file.readAsBytes();
      final processed = await compute(_prepareAndScoreImage, rawBytes);

      if (!mounted) return;
      setState(() {
        _capturedJpeg = processed.jpegBytes;
        _capturedWidth = processed.width;
        _capturedHeight = processed.height;
        _capturedTilt = snapTilt;
        _capturedStability = snapStability;
        _lightingScore = processed.lightingScore;
        _lightingWarning = processed.warning;
        _processingShot = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _processingShot = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Capture failed: $e'),
          backgroundColor: BeadLensTheme.failRed,
        ),
      );
    }
  }

  Future<void> _pickFromGallery() async {
    if (_processingShot) return;
    setState(() => _processingShot = true);
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked == null) {
        if (mounted) setState(() => _processingShot = false);
        return;
      }
      final rawBytes = await picked.readAsBytes();
      final processed = await compute(_prepareAndScoreImage, rawBytes);
      if (!mounted) return;
      setState(() {
        _capturedJpeg = processed.jpegBytes;
        _capturedWidth = processed.width;
        _capturedHeight = processed.height;
        _capturedTilt = null;
        _capturedStability = null;
        _lightingScore = processed.lightingScore;
        _lightingWarning = processed.warning;
        _processingShot = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _processingShot = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not load image: $e'),
          backgroundColor: BeadLensTheme.failRed,
        ),
      );
    }
  }

  Future<void> _submitInspection() async {
    final bytes = _capturedJpeg;
    if (bytes == null || _submitting) return;
    final tag = _weldTagCtrl.text.trim();
    if (tag.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a Weld Tag before submitting.')),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      final detail = await ref
          .read(inspectionsProvider.notifier)
          .submitCapturedImage(
            jpegBytes: bytes,
            imageWidth: _capturedWidth,
            imageHeight: _capturedHeight,
            weldTag: tag,
            material: _materialCtrl.text,
            tiltDegrees: _capturedTilt,
            stabilityScore: _capturedStability,
            lightingScore: _lightingScore,
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      widget.onInspectionCreated?.call(detail);
    } on InspectionException catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message),
          backgroundColor: BeadLensTheme.failRed,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Upload failed: $e'),
          backgroundColor: BeadLensTheme.failRed,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_capturedJpeg != null) {
      return _ReviewCaptureView(
        jpegBytes: _capturedJpeg!,
        tiltDegrees: _capturedTilt,
        stabilityScore: _capturedStability,
        lightingScore: _lightingScore,
        lightingWarning: _lightingWarning,
        weldTagCtrl: _weldTagCtrl,
        materialCtrl: _materialCtrl,
        submitting: _submitting,
        onRetake: () => setState(() => _capturedJpeg = null),
        onSubmit: _submitInspection,
      );
    }

    if (!_permissionConfirmed) {
      return _PermissionExplainer(
        onContinue: _initCamera,
        onPickFile: _pickFromGallery,
        busy: _processingShot,
      );
    }

    final isLevel = !_hasSensorReading || _tiltDegrees <= 15.0;
    final isSteady = !_hasSensorReading || _stabilityScore >= 72.0;
    final ready = isLevel && isSteady;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('GUIDED WELD CAPTURE'),
        actions: [
          if (_controller != null && !kIsWeb)
            IconButton(
              tooltip: _torchOn ? 'Turn off torch' : 'Turn on torch',
              onPressed: _toggleTorch,
              icon: Icon(
                _torchOn ? Icons.flash_on_rounded : Icons.flash_off_rounded,
                color: _torchOn ? BeadLensTheme.arcAmber : Colors.white,
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: _initializing
            ? const Center(child: CircularProgressIndicator())
            : _cameraError != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.videocam_off_outlined,
                        size: 48,
                        color: BeadLensTheme.arcAmber,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _cameraError!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _processingShot ? null : _pickFromGallery,
                        icon: const Icon(Icons.photo_library_outlined),
                        label: const Text('Upload Weld Photo'),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: _initCamera,
                        child: const Text('Retry Camera'),
                      ),
                    ],
                  ),
                ),
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  if (_controller != null)
                    Center(child: CameraPreview(_controller!)),
                  // Weld-bead precision framing reticle.
                  IgnorePointer(
                    child: Center(
                      child: SizedBox(
                        width: (MediaQuery.of(context).size.width * 0.82).clamp(
                          220.0,
                          520.0,
                        ),
                        height: 185,
                        child: CustomPaint(
                          painter: _OpticalReticlePainter(
                            color: ready
                                ? BeadLensTheme.passGreen
                                : BeadLensTheme.arcAmber,
                          ),
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              margin: const EdgeInsets.only(top: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.65),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'ALIGN WELD BEAD INSIDE FRAME',
                                style: BeadLensTheme.mono(
                                  size: 10,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Top sensor telemetry HUD.
                  Positioned(
                    top: 12,
                    left: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: ready
                              ? BeadLensTheme.passGreen
                              : BeadLensTheme.arcAmber,
                        ),
                      ),
                      child: Row(
                        children: [
                          if (_hasSensorReading)
                            _SpiritLevelBubble(
                              normX: _tiltNormX,
                              normY: _tiltNormY,
                              isLevel: isLevel,
                            )
                          else
                            Icon(
                              ready
                                  ? Icons.check_circle_outline_rounded
                                  : Icons.screen_rotation_alt_rounded,
                              size: 18,
                              color: ready
                                  ? BeadLensTheme.passGreen
                                  : BeadLensTheme.arcAmber,
                            ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              !_hasSensorReading
                                  ? 'Hold 15–25 cm above weld bead'
                                  : ready
                                  ? 'LEVEL (${_tiltDegrees.toStringAsFixed(0)}°) · STEADY (${_stabilityScore.toStringAsFixed(0)}%)'
                                  : !isLevel
                                  ? 'TILT ${_tiltDegrees.toStringAsFixed(0)}° — HOLD PARALLEL TO WELD'
                                  : 'HOLD STEADY (${_stabilityScore.toStringAsFixed(0)}%)',
                              style: BeadLensTheme.mono(
                                size: 11,
                                weight: FontWeight.w700,
                                color: ready
                                    ? BeadLensTheme.passGreen
                                    : BeadLensTheme.arcAmber,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Bottom shutter bar.
                  Positioned(
                    bottom: 24,
                    left: 24,
                    right: 24,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton.filledTonal(
                              tooltip: 'Upload from gallery',
                              onPressed: _processingShot
                                  ? null
                                  : _pickFromGallery,
                              icon: const Icon(Icons.photo_library_outlined),
                            ),
                            const SizedBox(width: 24),
                            GestureDetector(
                              onTap: _processingShot ? null : _capturePhoto,
                              child: Container(
                                width: 74,
                                height: 74,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: ready
                                        ? BeadLensTheme.passGreen
                                        : BeadLensTheme.arcAmber,
                                    width: 4,
                                  ),
                                ),
                                child: Center(
                                  child: _processingShot
                                      ? const CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                      : Container(
                                          width: 56,
                                          height: 56,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 72),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'TAP TO CAPTURE · OR UPLOAD PHOTO',
                          style: BeadLensTheme.mono(
                            size: 11,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _PermissionExplainer extends StatelessWidget {
  const _PermissionExplainer({
    required this.onContinue,
    required this.onPickFile,
    required this.busy,
  });

  final VoidCallback onContinue;
  final VoidCallback onPickFile;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CAMERA & SENSOR ACCESS')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: BeadLensTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: BeadLensTheme.border),
                  boxShadow: BeadLensTheme.cardShadow,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: BeadLensLogo(size: 52)),
                    const SizedBox(height: 16),
                    Text(
                      'Why BeadLens Needs Camera Access',
                      textAlign: TextAlign.center,
                      style: BeadLensTheme.display(size: 24),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Camera captures close-up weld seams and checks surface glare.\n'
                      '• Motion sensors guide you to hold the phone level and steady.\n'
                      '• Photos are stored privately in your workshop on Serverpod Cloud.',
                      style: TextStyle(
                        color: BeadLensTheme.textMuted,
                        fontSize: 13.5,
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: 22),
                    ElevatedButton(
                      onPressed: busy ? null : onContinue,
                      child: const Text('Enable Camera & Start'),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: busy ? null : onPickFile,
                      icon: const Icon(Icons.photo_library_outlined, size: 18),
                      label: Text(
                        busy
                            ? 'Loading Image...'
                            : 'Upload Existing Weld Photo',
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Uploading a saved photo skips live tilt/steadiness guidance.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: BeadLensTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewCaptureView extends StatelessWidget {
  const _ReviewCaptureView({
    required this.jpegBytes,
    required this.tiltDegrees,
    required this.stabilityScore,
    required this.lightingScore,
    required this.lightingWarning,
    required this.weldTagCtrl,
    required this.materialCtrl,
    required this.submitting,
    required this.onRetake,
    required this.onSubmit,
  });

  final Uint8List jpegBytes;
  final double? tiltDegrees;
  final double? stabilityScore;
  final double? lightingScore;
  final String? lightingWarning;
  final TextEditingController weldTagCtrl;
  final TextEditingController materialCtrl;
  final bool submitting;
  final VoidCallback onRetake;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REVIEW CAPTURE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: BeadLensTheme.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: BeadLensTheme.border),
                    boxShadow: BeadLensTheme.cardShadow,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      color: BeadLensTheme.surfaceElevated,
                      child: AspectRatio(
                        aspectRatio: 4 / 3,
                        child: Image.memory(jpegBytes, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (tiltDegrees != null)
                      StatusPill(
                        label: 'TILT ${tiltDegrees!.toStringAsFixed(0)}°',
                        color: tiltDegrees! <= 15
                            ? BeadLensTheme.passGreen
                            : BeadLensTheme.arcAmber,
                      ),
                    if (stabilityScore != null)
                      StatusPill(
                        label: 'STEADY ${stabilityScore!.toStringAsFixed(0)}%',
                        color: stabilityScore! >= 72
                            ? BeadLensTheme.passGreen
                            : BeadLensTheme.arcAmber,
                      ),
                    if (lightingScore != null)
                      StatusPill(
                        label: 'LIGHT ${lightingScore!.toStringAsFixed(0)}%',
                        color: lightingWarning == null
                            ? BeadLensTheme.passGreen
                            : BeadLensTheme.arcAmber,
                      ),
                  ],
                ),
                if (lightingWarning != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: BeadLensTheme.arcAmber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: BeadLensTheme.arcAmber.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Text(
                      lightingWarning!,
                      style: const TextStyle(
                        color: BeadLensTheme.arcAmber,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                TextField(
                  controller: weldTagCtrl,
                  enabled: !submitting,
                  decoration: const InputDecoration(
                    labelText: 'Weld Tag / Joint ID',
                    hintText: 'e.g. JOINT-A12',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: materialCtrl,
                  enabled: !submitting,
                  decoration: const InputDecoration(
                    labelText: 'Material (optional)',
                    hintText: 'e.g. Mild Steel, SS304',
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final mat in const [
                      'Mild Steel',
                      'SS304',
                      'Aluminum',
                      'Cast Iron',
                    ])
                      ActionChip(
                        label: Text(mat, style: const TextStyle(fontSize: 12)),
                        backgroundColor: BeadLensTheme.surface,
                        side: const BorderSide(color: BeadLensTheme.border),
                        onPressed: submitting
                            ? null
                            : () => materialCtrl.text = mat,
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: submitting ? null : onRetake,
                        child: const Text('Retake'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: submitting ? null : onSubmit,
                        child: submitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Submit & Screen'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PreparedImage {
  _PreparedImage({
    required this.jpegBytes,
    required this.width,
    required this.height,
    required this.lightingScore,
    required this.warning,
  });

  final Uint8List jpegBytes;
  final int width;
  final int height;
  final double lightingScore;
  final String? warning;
}

_PreparedImage _prepareAndScoreImage(Uint8List rawBytes) {
  final decoded = img.decodeImage(rawBytes);
  if (decoded == null) {
    return _PreparedImage(
      jpegBytes: rawBytes,
      width: 1280,
      height: 960,
      lightingScore: 70,
      warning: null,
    );
  }

  final resized = (decoded.width > 1280 || decoded.height > 1280)
      ? img.copyResize(
          decoded,
          width: decoded.width >= decoded.height ? 1280 : null,
          height: decoded.height > decoded.width ? 1280 : null,
        )
      : decoded;

  // Sample luminance across a grid to detect under-exposure or heavy glare.
  var totalLuma = 0.0;
  var glarePixels = 0;
  var samples = 0;
  final stepX = math.max(1, resized.width ~/ 40);
  final stepY = math.max(1, resized.height ~/ 40);

  for (var y = 0; y < resized.height; y += stepY) {
    for (var x = 0; x < resized.width; x += stepX) {
      final pixel = resized.getPixel(x, y);
      final luma = 0.299 * pixel.r + 0.587 * pixel.g + 0.114 * pixel.b;
      totalLuma += luma;
      if (luma > 245) glarePixels++;
      samples++;
    }
  }

  final avgLuma = samples > 0 ? totalLuma / samples : 128.0;
  final glareRatio = samples > 0 ? glarePixels / samples : 0.0;

  String? warning;
  double score = 90;
  if (avgLuma < 45) {
    warning =
        'Image looks dark — try turning on the torch or moving closer to light.';
    score = 45;
  } else if (glareRatio > 0.18) {
    warning =
        'Strong metallic glare detected — angle the light slightly to avoid reflections.';
    score = 55;
  }

  final jpeg = Uint8List.fromList(img.encodeJpg(resized, quality: 82));
  return _PreparedImage(
    jpegBytes: jpeg,
    width: resized.width,
    height: resized.height,
    lightingScore: score,
    warning: warning,
  );
}

class _SpiritLevelBubble extends StatelessWidget {
  const _SpiritLevelBubble({
    required this.normX,
    required this.normY,
    required this.isLevel,
  });

  final double normX;
  final double normY;
  final bool isLevel;

  @override
  Widget build(BuildContext context) {
    final color = isLevel ? BeadLensTheme.passGreen : BeadLensTheme.arcAmber;
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 1.5),
        color: Colors.black54,
      ),
      child: Center(
        child: Transform.translate(
          offset: Offset(normX * 8, -normY * 8),
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

class _OpticalReticlePainter extends CustomPainter {
  const _OpticalReticlePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final cornerPaint = Paint()
      ..color = color
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.square
      ..style = PaintingStyle.stroke;

    const len = 24.0;
    canvas.drawPath(
      Path()
        ..moveTo(0, len)
        ..lineTo(0, 0)
        ..lineTo(len, 0)
        ..moveTo(w - len, 0)
        ..lineTo(w, 0)
        ..lineTo(w, len)
        ..moveTo(0, h - len)
        ..lineTo(0, h)
        ..lineTo(len, h)
        ..moveTo(w - len, h)
        ..lineTo(w, h)
        ..lineTo(w, h - len),
      cornerPaint,
    );

    // Subtle hairline centerline guide.
    final guidePaint = Paint()
      ..color = color.withValues(alpha: 0.45)
      ..strokeWidth = 1.0;
    canvas.drawLine(Offset(14, h / 2), Offset(w - 14, h / 2), guidePaint);
    canvas.drawLine(
      Offset(w / 2, h / 2 - 12),
      Offset(w / 2, h / 2 + 12),
      guidePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _OpticalReticlePainter oldDelegate) =>
      oldDelegate.color != color;
}
