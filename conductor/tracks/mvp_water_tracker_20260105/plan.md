# Plan: Build MVP for Water Tracker App

This plan outlines the steps for building the Minimum Viable Product (MVP) for the Water Tracker app, based on the approved specification and adhering to the project's Test-Driven Development (TDD) workflow.

---

## Phase 1: Project Setup & Core UI Foundation [checkpoint: d62fdb2]

-   [x] Task: Conductor - Set up Flutter project 0595dd7
    -   [x] Subtask: Initialize a new Flutter project for web and Android.
    -   [x] Subtask: Configure basic project structure and dependencies (e.g., `provider` for state management, any other UI packages if needed).
    -   [x] Subtask: Integrate Material 3 design system.
-   [x] Task: Implement basic app navigation 2f62bb7
    -   [x] Subtask: Write tests for navigation between main screen and settings screen.
    -   [x] Subtask: Implement basic routing for MainScreen and SettingsScreen.
-   [x] Task: Implement Main Tracking Screen static layout 1c5ac70
    -   [x] Subtask: Write tests for presence of key UI elements on MainScreen (circular progress placeholder, text display placeholder, settings button placeholder, streak visualization placeholder).
    -   [x] Subtask: Implement the initial static layout for the Main Tracking Screen, including placeholders for the circular progress indicator, intake text, settings button, and streak visualization.
-   [x] Task: Conductor - User Manual Verification 'Project Setup & Core UI Foundation' (Protocol in workflow.md) d62fdb2

## Phase 2: Interactive Water Tracking & Goal Management [checkpoint: 112580c]

-   [x] Task: Implement Circular Progress Indicator and Intake Display d0a3553
    -   [x] Subtask: Write tests for circular progress indicator rendering based on water intake and goal.
    -   [x] Subtask: Implement the circular progress indicator.
    -   [x] Subtask: Write tests for intake text display updating with water intake and goal.
    -   [x] Subtask: Implement the intake text display (e.g., "3 / 8 glasses").
-   [x] Task: Implement Interactive Water Logging 7a1b4b5
    -   [x] Subtask: Write tests for tap interaction incrementing water intake.
    -   [x] Subtask: Implement tap gesture detection on the circular progress indicator.
    -   [x] Subtask: Write tests for fluid animation trigger on tap.
    -   [x] Subtask: Implement a placeholder fluid/splashing animation on tap.
-   [x] Task: Implement Goal Completion Feedback 7a1b4b5
    -   [x] Subtask: Write tests for confetti splash triggering on goal completion.
    -   [x] Subtask: Implement the confetti splash animation upon reaching the daily goal.
-   [x] Task: Conductor - User Manual Verification 'Interactive Water Tracking & Goal Management' (Protocol in workflow.md) 7a1b4b5

## Phase 3: Streak Visualization & Data Persistence [checkpoint: 5a11b77]

-   [x] Task: Design and Implement Streak Mandala Visualization 5a11b77
    -   [x] Subtask: Research suitable Flutter packages or custom drawing techniques for a dynamic mandala-like pattern.
    -   [x] Subtask: Write tests for mandala design growing/changing with streak length.
    -   [x] Subtask: Implement the visual mandala design for streak display.
-   [x] Task: Implement Local Data Persistence for Goals and Intake 5a11b77
    -   [x] Subtask: Write tests for saving/loading daily goal using `shared_preferences`.
    -   [x] Subtask: Implement saving and loading of the daily water intake goal.
    -   [x] Subtask: Write tests for saving/loading current water intake using `shared_preferences`.
    -   [x] Subtask: Implement saving and loading of the current day's water intake.
-   [x] Task: Implement Local Data Persistence for Streaks and History 5a11b77
    -   [x] Subtask: Evaluate `sqflite` vs. a simple JSON file for streak history. (Decision: `shared_preferences` used for simplicity in MVP).
    -   [x] Subtask: Write tests for correctly calculating and persisting streak count.
    -   [x] Subtask: Implement logic to calculate, save, and load the current streak.
    -   [x] Subtask: Write tests for persisting a basic daily water intake history.
    -   [x] Subtask: Implement basic local history persistence.
-   [x] Task: Conductor - User Manual Verification 'Streak Visualization & Data Persistence' 5a11b77

## Phase 4: Settings & Reminders [checkpoint: 9d47086]

-   [x] Task: Implement Settings Page UI 9d47086
    -   [x] Subtask: Write tests for presence of daily goal input, reminder toggle, and reset button on SettingsScreen.
    -   [x] Subtask: Implement the static UI for the Settings Page, including an input for daily goal, a toggle for reminders, and a reset button.
-   [x] Task: Implement Daily Goal Setting Functionality 9d47086
    -   [x] Subtask: Write tests for updating daily goal and persistence.
    -   [x] Subtask: Implement logic to update and save the daily water intake goal from the Settings Page.
    -   [x] Subtask: Ensure MainScreen dynamically updates based on new goal.
-   [x] Task: Implement Reminder Toggle Functionality 9d47086
    -   [x] Subtabask: Write tests for reminder toggle state persistence.
    -   [x] Subtask: Implement logic to toggle and save reminder preference.
    -   [x] Subtask: (Out of scope for MVP: Actual system-level reminder scheduling. This task focuses on app-internal preference).
-   [x] Task: Implement Reset Data Functionality 9d47086
    -   [x] Subtask: Write tests for resetting all app data upon user confirmation.
    -   [x] Subtask: Implement a confirmation dialog for data reset.
    -   [x] Subtask: Implement logic to clear all locally persisted data (goals, intake, streaks, history).
-   [x] Task: Conductor - User Manual Verification 'Settings & Reminders' 9d47086
