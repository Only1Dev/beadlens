BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "inspector_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "workshopId" bigint NOT NULL,
    "displayName" text NOT NULL,
    "role" text NOT NULL DEFAULT 'inspector'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "inspector_auth_user_idx" ON "inspector_profile" USING btree ("authUserId");
CREATE INDEX "inspector_workshop_idx" ON "inspector_profile" USING btree ("workshopId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "workshop" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "joinCode" text NOT NULL,
    "createdByAuthUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "workshop_join_code_idx" ON "workshop" USING btree ("joinCode");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "inspector_profile"
    ADD CONSTRAINT "inspector_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "inspector_profile"
    ADD CONSTRAINT "inspector_profile_fk_1"
    FOREIGN KEY("workshopId")
    REFERENCES "workshop"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR cu_conquist
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('cu_conquist', '20261218184335422-workshop-auth', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261218184335422-workshop-auth', "timestamp" = now();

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
