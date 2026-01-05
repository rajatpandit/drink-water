# Specification: Build MVP for Water Tracker App

## 1. Overview

This track focuses on developing the Minimum Viable Product (MVP) for the Water Tracker app. The MVP will include the core functionality for tracking daily water intake, visualizing progress, setting personal goals, basic reminder management, and local data persistence. It will target both Android and Web platforms.

## 2. Functional Requirements

### 2.1. Main Tracking Screen

-   **FR1.1: Current Intake Visualization:** The main screen SHALL display a circular progress indicator that visually represents the user's current water intake relative to their daily goal.
    -   **FR1.1.1: Interactive Logging:** Tapping the circular progress indicator SHALL increment the user's current water intake by one predefined unit (e.g., one glass).
    -   **FR1.1.2: Fluid Animation:** Each tap SHALL trigger a fluid or splashing animation within the circular progress indicator, visually showing the water level rising.
    -   **FR1.1.3: Intake Display:** A text display SHALL show the current water intake alongside the daily goal (e.g., "3 / 8 glasses").
    -   **FR1.1.4: Goal Completion Feedback:** Upon reaching or exceeding the daily water intake goal, a celebratory confetti splash SHALL be displayed on the screen.

-   **FR1.2: Streak Visualization:** The main screen SHALL display the user's current streak using a visual mandala design. This design SHALL grow or become more complex as the user's streak gets longer.

-   **FR1.3: Navigation to Settings:** A button or icon SHALL be present on the main screen to allow users to navigate to the Settings Page.

### 2.2. Settings Page

-   **FR2.1: Set Daily Goal:** The Settings Page SHALL provide an interface (e.g., a number input or stepper) for users to set their desired daily water intake goal (e.g., number of glasses).
-   **FR2.2: Manage Reminders:** The Settings Page SHALL include a toggle switch to enable or disable daily hydration reminders.
-   **FR2.3: Reset Data:** The Settings Page SHALL include a prominent button to reset all user-specific data, including water intake history, current streak, and daily goal settings. A confirmation prompt SHALL precede the data reset.

### 2.3. Data Persistence

-   **FR3.1: Local Storage:** The application SHALL persist user data (daily goals, current intake, streak count, water intake history) locally on the device. `shared_preferences` will be used for simple settings, and `sqflite` will be considered for more structured historical data if needed for streak tracking.

## 3. Non-Functional Requirements

-   **NFR3.1: Performance:** The application SHALL be performant and responsive on both Android and Web platforms. Animations SHALL be smooth.
-   **NFR3.2: User Experience:** The UI SHALL be clean, minimalist, energetic, and vibrant, adhering to Material 3 design principles.
-   **NFR3.3: Accessibility:** Basic accessibility considerations will be applied.

## 4. Out of Scope for MVP

-   Cloud synchronization of data.
-   Detailed historical charts or analytics beyond simple streak tracking.
-   User authentication/accounts.
-   Multiple unit types for water intake (e.g., ounces, milliliters – will default to "glasses" or a single configurable unit).
-   Advanced gamification features beyond the mandala streak visualization and confetti (e.g., the "streak shield" described in `product.md` will be deferred).
-   Localization (multi-language support).

## 5. Acceptance Criteria

-   User can launch the app on Android and Web.
-   User can see current water intake, goal, and streak visualization on the main screen.
-   User can tap the circular indicator to log water, see fluid animation, and confetti on goal completion.
-   User can navigate to the Settings Page.
-   User can set daily water intake goal on the Settings Page.
-   User can toggle reminders on/off on the Settings Page.
-   User can reset all data from the Settings Page.
-   App persists all user data locally across sessions.
