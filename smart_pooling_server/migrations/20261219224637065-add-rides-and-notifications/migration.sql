BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_notification" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "category" text NOT NULL,
    "isRead" boolean NOT NULL DEFAULT false,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "app_notification_auth_user_created_idx" ON "app_notification" USING btree ("authUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "vehicleType" text NOT NULL,
    "role" text NOT NULL,
    "status" text NOT NULL,
    "pickupLocation" text NOT NULL,
    "destination" text NOT NULL,
    "scheduledAt" timestamp without time zone NOT NULL,
    "partnerName" text NOT NULL,
    "partnerPhone" text,
    "seatsAvailable" bigint NOT NULL DEFAULT 1,
    "estimatedFare" double precision,
    "notes" text,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_auth_user_scheduled_idx" ON "ride" USING btree ("authUserId", "scheduledAt");
CREATE INDEX "ride_auth_user_status_idx" ON "ride" USING btree ("authUserId", "status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_notification"
    ADD CONSTRAINT "app_notification_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR smart_pooling
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('smart_pooling', '20261219224637065-add-rides-and-notifications', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219224637065-add-rides-and-notifications', "timestamp" = now();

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
