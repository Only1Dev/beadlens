/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

enum DefectCategory implements _isc.SerializableModel {
  crack,
  surfacePorosity,
  undercut,
  spatter,
  slagInclusion,
  overlap,
  noVisibleDefect,
  unclassified;

  static DefectCategory fromJson(String name) {
    switch (name) {
      case 'crack':
        return DefectCategory.crack;
      case 'surfacePorosity':
        return DefectCategory.surfacePorosity;
      case 'undercut':
        return DefectCategory.undercut;
      case 'spatter':
        return DefectCategory.spatter;
      case 'slagInclusion':
        return DefectCategory.slagInclusion;
      case 'overlap':
        return DefectCategory.overlap;
      case 'noVisibleDefect':
        return DefectCategory.noVisibleDefect;
      case 'unclassified':
        return DefectCategory.unclassified;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "DefectCategory"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
