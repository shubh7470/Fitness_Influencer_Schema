# Fitness Influencer Coaching Platform

This repository contains the database schema design for a Fitness Influencer Coaching Platform. The schema models the core flows of the application, including client registration, trainer registration, fitness plans, subscriptions, progress tracking, consultation scheduling, and payments.

## Project Overview

The platform is designed to connect fitness clients with trainers or influencers who can offer personalized coaching, structured fitness plans, consultations, and paid subscriptions.

## Database Tables

### `user_Registration`
Stores client/user account details.

Key fields:
- `id`
- `trainer_ID`
- `firstName`, `lastName`
- `Mobile`, `Email`, `password`
- `dob`, `age`, `gender`
- `height`, `weight`
- `fitness_goal`
- `createdAt`, `updatedAt`

### `trainer_Registration`
Stores trainer account details.

Key fields:
- `id`
- `firstName`, `lastName`
- `Mobile`, `Email`, `password`
- `specialization`
- `experience`
- `bio`
- `createdAt`, `updatedAt`

### `Subscription`
Stores subscription records for clients.

Key fields:
- `id`
- `client_ID`
- `plan_id`
- `price`
- `startedAt`, `endedAt`
- `status`
- `createdAt`, `updatedAt`

### `fitnessPlans`
Stores training or coaching plans created by trainers.

Key fields:
- `id`
- `trainer_ID`
- `title`
- `description`
- `goal`
- `duration`
- `createdAt`, `updatedAt`

### `Progress_tracking`
Stores client progress information.

Key fields:
- `id`
- `client_ID`
- `startedAt`
- `current_date`
- `weight`
- `body_fat`
- `workout_complete`
- `createdAt`, `updatedAt`

### `Schedule_consultation`
Stores consultation appointments between clients and trainers.

Key fields:
- `id`
- `client_ID`
- `trainer_ID`
- `date`, `time`
- `mode`
- `status`
- `createdAt`, `updatedAt`

### `payment`
Stores payment details related to subscriptions.

Key fields:
- `id`
- `client_ID`
- `Subscription`
- `price`
- `methods`
- `status`
- `transactionID`
- `createdAt`, `updatedAt`

## Relationships

- Each client in `user_Registration` can be linked to a trainer through `trainer_ID`.
- Each trainer in `trainer_Registration` can create multiple entries in `fitnessPlans`.
- A client can have multiple `Subscription` records.
- A client can have multiple `Progress_tracking` entries.
- A client can book multiple `Schedule_consultation` records with a trainer.
- A client can make multiple `payment` records.

## Notes

- This schema appears to be a draft or conceptual model for the platform.
- Some table names and column names contain typos such as `serail` instead of `serial` in a few places.
- If you want, this schema can be cleaned up and converted into valid SQL or a proper DB diagram format.

## Use Case Summary

This schema supports:
- Client onboarding and profile management
- Trainer onboarding and profile management
- Fitness plan creation and assignment
- Subscription-based access
- Progress monitoring
- Consultation scheduling
- Payment tracking

## Next Improvements

- Normalize table names and constraints
- Add proper primary and foreign key definitions
- Define enum values clearly
- Convert the draft into executable SQL if needed
