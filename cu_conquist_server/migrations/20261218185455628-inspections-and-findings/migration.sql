BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "defect_finding" (
    "id" bigserial PRIMARY KEY,
    "inspectionId" bigint NOT NULL,
    "category" text NOT NULL,
    "severity" text NOT NULL,
    "confidence" double precision,
    "boxX" double precision NOT NULL,
    "boxY" double precision NOT NULL,
    "boxWidth" double precision NOT NULL,
    "boxHeight" double precision NOT NULL,
    "source" text NOT NULL DEFAULT 'inspector'::text,
    "confirmed" boolean NOT NULL DEFAULT false,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "defect_finding_inspection_idx" ON "defect_finding" USING btree ("inspectionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "inspection" (
    "id" bigserial PRIMARY KEY,
    "workshopId" bigint NOT NULL,
    "inspectorId" bigint NOT NULL,
    "weldTag" text NOT NULL,
    "material" text,
    "modality" text NOT NULL DEFAULT 'visualRgb'::text,
    "imagePath" text NOT NULL,
    "imageWidth" bigint,
    "imageHeight" bigint,
    "tiltDegrees" double precision,
    "stabilityScore" double precision,
    "lightingScore" double precision,
    "overallSeverity" text NOT NULL DEFAULT 'none'::text,
    "status" text NOT NULL DEFAULT 'uploading'::text,
    "analysisSource" text NOT NULL DEFAULT 'manual_review_fallback'::text,
    "modelVersion" text,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reviewedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "inspection_workshop_created_idx" ON "inspection" USING btree ("workshopId", "createdAt");
CREATE INDEX "inspection_workshop_status_idx" ON "inspection" USING btree ("workshopId", "status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "defect_finding"
    ADD CONSTRAINT "defect_finding_fk_0"
    FOREIGN KEY("inspectionId")
    REFERENCES "inspection"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "inspection"
    ADD CONSTRAINT "inspection_fk_0"
    FOREIGN KEY("workshopId")
    REFERENCES "workshop"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "inspection"
    ADD CONSTRAINT "inspection_fk_1"
    FOREIGN KEY("inspectorId")
    REFERENCES "inspector_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR cu_conquist
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('cu_conquist', '20261218185455628-inspections-and-findings', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261218185455628-inspections-and-findings', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
