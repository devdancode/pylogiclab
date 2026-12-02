CREATE TABLE `participant_editions` (
  `user_id` text NOT NULL,
  `edition` text NOT NULL,
  `joined_at` text NOT NULL,
  `last_seen` text NOT NULL,
  PRIMARY KEY(`user_id`, `edition`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `participant_editions_edition_joined_idx` ON `participant_editions` (`edition`,`joined_at`);
--> statement-breakpoint
CREATE TABLE `edition_progress` (
  `user_id` text NOT NULL,
  `edition` text NOT NULL,
  `lesson_id` text NOT NULL,
  `accessed` text NOT NULL,
  `completed` text,
  `seconds` integer DEFAULT 0 NOT NULL,
  PRIMARY KEY(`user_id`, `edition`, `lesson_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE cascade,
  FOREIGN KEY (`lesson_id`) REFERENCES `lessons`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE TABLE `edition_exercise_progress` (
  `user_id` text NOT NULL,
  `edition` text NOT NULL,
  `exercise_id` text NOT NULL,
  `accessed` text NOT NULL,
  `completed` text,
  PRIMARY KEY(`user_id`, `edition`, `exercise_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE cascade,
  FOREIGN KEY (`exercise_id`) REFERENCES `exercises`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE TABLE `edition_quiz_attempts` (
  `id` text PRIMARY KEY NOT NULL,
  `user_id` text NOT NULL,
  `edition` text NOT NULL,
  `lesson_id` text NOT NULL,
  `number` integer NOT NULL,
  `snapshot` text NOT NULL,
  `answers` text DEFAULT '[]' NOT NULL,
  `score` integer DEFAULT 0 NOT NULL,
  `started` text NOT NULL,
  `finished` text,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE cascade,
  FOREIGN KEY (`lesson_id`) REFERENCES `lessons`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE UNIQUE INDEX `edition_attempt_number` ON `edition_quiz_attempts` (`user_id`,`edition`,`lesson_id`,`number`);
--> statement-breakpoint
CREATE TABLE `edition_feedback` (
  `id` text PRIMARY KEY NOT NULL,
  `user_id` text NOT NULL,
  `edition` text NOT NULL,
  `scope` text NOT NULL,
  `lesson_id` text,
  `ratings` text NOT NULL,
  `improve` text NOT NULL,
  `difficulty` text NOT NULL,
  `created` text NOT NULL,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE cascade,
  FOREIGN KEY (`lesson_id`) REFERENCES `lessons`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE UNIQUE INDEX `edition_feedback_scope` ON `edition_feedback` (`user_id`,`edition`,`scope`);
--> statement-breakpoint
CREATE TABLE `access_events` (
  `id` text PRIMARY KEY NOT NULL,
  `user_id` text NOT NULL,
  `edition` text NOT NULL,
  `event_type` text NOT NULL,
  `resource_type` text NOT NULL DEFAULT '',
  `resource_id` text NOT NULL DEFAULT '',
  `occurred_at` text NOT NULL,
  `details` text DEFAULT '{}' NOT NULL,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `access_events_user_edition_date` ON `access_events` (`user_id`,`edition`,`occurred_at`);
--> statement-breakpoint
CREATE INDEX `access_events_edition_type_date` ON `access_events` (`edition`,`event_type`,`occurred_at`);
