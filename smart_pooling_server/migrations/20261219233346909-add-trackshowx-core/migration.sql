BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "backup_match" (
    "id" bigserial PRIMARY KEY,
    "originalRideId" bigint NOT NULL,
    "passengerAuthUserId" uuid NOT NULL,
    "candidateRideId" bigint,
    "candidateDriverAuthUserId" uuid,
    "candidateDriverName" text NOT NULL,
    "candidateDriverPhone" text,
    "candidateReliabilityScore" bigint NOT NULL,
    "pickupLocation" text NOT NULL,
    "destination" text NOT NULL,
    "scheduledAt" timestamp without time zone NOT NULL,
    "vehicleType" text NOT NULL,
    "vehicleDetails" text,
    "availableSeats" bigint NOT NULL,
    "matchScore" bigint NOT NULL,
    "routeMatchScore" bigint NOT NULL,
    "timingMatchScore" bigint NOT NULL,
    "reliabilityWeightScore" bigint NOT NULL,
    "timeDifferenceMinutes" bigint NOT NULL,
    "matchReason" text NOT NULL,
    "status" text NOT NULL DEFAULT 'suggested'::text,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "backup_match_passenger_idx" ON "backup_match" USING btree ("passengerAuthUserId", "originalRideId");
CREATE INDEX "backup_match_status_idx" ON "backup_match" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "group_fallback_ride" (
    "id" bigserial PRIMARY KEY,
    "originalRideId" bigint NOT NULL,
    "ownerAuthUserId" uuid NOT NULL,
    "pickupCorridor" text NOT NULL,
    "destinationCorridor" text NOT NULL,
    "scheduledAt" timestamp without time zone NOT NULL,
    "suggestedDriverName" text NOT NULL,
    "suggestedDriverPhone" text,
    "suggestedDriverReliabilityScore" bigint NOT NULL,
    "vehicleType" text NOT NULL,
    "vehicleDetails" text,
    "vehicleCapacity" bigint NOT NULL,
    "memberCount" bigint NOT NULL,
    "memberNamesCsv" text NOT NULL,
    "status" text NOT NULL DEFAULT 'groupFallback'::text,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "group_fallback_owner_idx" ON "group_fallback_ride" USING btree ("ownerAuthUserId", "originalRideId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "reliability_score_log" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "rideId" bigint,
    "eventType" text NOT NULL,
    "scoreDelta" bigint NOT NULL,
    "previousScore" bigint NOT NULL,
    "newScore" bigint NOT NULL,
    "reason" text NOT NULL,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "reliability_log_user_created_idx" ON "reliability_score_log" USING btree ("authUserId", "createdAt");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "ride" ADD COLUMN "totalSeats" bigint NOT NULL DEFAULT 1;
ALTER TABLE "ride" ADD COLUMN "vehicleDetails" text;
ALTER TABLE "ride" ADD COLUMN "driverReliabilityScore" bigint NOT NULL DEFAULT 100;
ALTER TABLE "ride" ADD COLUMN "sourceRideId" bigint;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_booking" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "passengerAuthUserId" uuid NOT NULL,
    "driverAuthUserId" uuid NOT NULL,
    "passengerName" text NOT NULL,
    "driverName" text NOT NULL,
    "driverPhone" text,
    "pickupLocation" text NOT NULL,
    "destination" text NOT NULL,
    "scheduledAt" timestamp without time zone NOT NULL,
    "vehicleType" text NOT NULL,
    "vehicleDetails" text,
    "seatsBooked" bigint NOT NULL DEFAULT 1,
    "status" text NOT NULL DEFAULT 'confirmed'::text,
    "driverReliabilityScore" bigint NOT NULL DEFAULT 100,
    "passengerReliabilityScore" bigint NOT NULL DEFAULT 100,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_booking_unique_idx" ON "ride_booking" USING btree ("rideId", "passengerAuthUserId");
CREATE INDEX "ride_booking_passenger_status_idx" ON "ride_booking" USING btree ("passengerAuthUserId", "status");
CREATE INDEX "ride_booking_driver_status_idx" ON "ride_booking" USING btree ("driverAuthUserId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_cancellation" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "bookingId" bigint,
    "cancelledByAuthUserId" uuid NOT NULL,
    "cancelledByRole" text NOT NULL,
    "cancellationType" text NOT NULL,
    "pickupLocation" text NOT NULL,
    "destination" text NOT NULL,
    "reason" text NOT NULL,
    "hoursBeforeRide" double precision NOT NULL,
    "scoreDelta" bigint NOT NULL,
    "backupTriggered" boolean NOT NULL DEFAULT false,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_cancellation_user_created_idx" ON "ride_cancellation" USING btree ("cancelledByAuthUserId", "createdAt");
CREATE INDEX "ride_cancellation_ride_idx" ON "ride_cancellation" USING btree ("rideId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_join_request" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "passengerAuthUserId" uuid NOT NULL,
    "driverAuthUserId" uuid NOT NULL,
    "passengerName" text NOT NULL,
    "passengerPhone" text,
    "passengerReliabilityScore" bigint NOT NULL DEFAULT 100,
    "seatsRequested" bigint NOT NULL DEFAULT 1,
    "message" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ride_join_req_unique_idx" ON "ride_join_request" USING btree ("rideId", "passengerAuthUserId");
CREATE INDEX "ride_join_req_driver_status_idx" ON "ride_join_request" USING btree ("driverAuthUserId", "status");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "user_account_profile" ADD COLUMN "role" text NOT NULL DEFAULT 'passenger'::text;
ALTER TABLE "user_account_profile" ADD COLUMN "photoUrl" text;
ALTER TABLE "user_account_profile" ADD COLUMN "reliabilityScore" bigint NOT NULL DEFAULT 100;
ALTER TABLE "user_account_profile" ADD COLUMN "completedRidesCount" bigint NOT NULL DEFAULT 0;
ALTER TABLE "user_account_profile" ADD COLUMN "cancelledRidesCount" bigint NOT NULL DEFAULT 0;
ALTER TABLE "user_account_profile" ADD COLUMN "noShowCount" bigint NOT NULL DEFAULT 0;
ALTER TABLE "user_account_profile" ADD COLUMN "rewardPoints" bigint NOT NULL DEFAULT 0;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_reward" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "badgeKey" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "points" bigint NOT NULL,
    "category" text NOT NULL,
    "isDemoData" boolean NOT NULL DEFAULT false,
    "earnedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_reward_unique_badge_idx" ON "user_reward" USING btree ("authUserId", "badgeKey");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "backup_match"
    ADD CONSTRAINT "backup_match_fk_0"
    FOREIGN KEY("passengerAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "group_fallback_ride"
    ADD CONSTRAINT "group_fallback_ride_fk_0"
    FOREIGN KEY("ownerAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "reliability_score_log"
    ADD CONSTRAINT "reliability_score_log_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_booking"
    ADD CONSTRAINT "ride_booking_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_booking"
    ADD CONSTRAINT "ride_booking_fk_1"
    FOREIGN KEY("passengerAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_booking"
    ADD CONSTRAINT "ride_booking_fk_2"
    FOREIGN KEY("driverAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_cancellation"
    ADD CONSTRAINT "ride_cancellation_fk_0"
    FOREIGN KEY("cancelledByAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_join_request"
    ADD CONSTRAINT "ride_join_request_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_join_request"
    ADD CONSTRAINT "ride_join_request_fk_1"
    FOREIGN KEY("passengerAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_join_request"
    ADD CONSTRAINT "ride_join_request_fk_2"
    FOREIGN KEY("driverAuthUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_reward"
    ADD CONSTRAINT "user_reward_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR smart_pooling
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('smart_pooling', '20261219233346909-add-trackshowx-core', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219233346909-add-trackshowx-core', "timestamp" = now();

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
