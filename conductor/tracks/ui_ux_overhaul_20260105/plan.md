# Plan: UI/UX Overhaul & "Aura" Mandala

This plan outlines the steps to redesign the app with a pastel aesthetic, Google Fonts, a manual theme toggle, and the "Aura" layout where the mandala radiates from behind the water tracker.

## Phase 1: Theming & Typography

-   [x] Task: Implement Pastel Theme & Typography
    -   [x] Subtask: Define pastel color palette (Light Green, Soft Yellow, Pale Purple) in `lib/theme/app_theme.dart`.
    -   [x] Subtask: Integrate `google_fonts` (e.g., Poppins/Nunito) into the text theme.
    -   [x] Subtask: Update `MainApp` to use the new `ThemeData`.
-   [x] Task: Implement Manual Theme Toggle
    -   [x] Subtask: Create `ThemeModel` provider to manage theme mode (System/Light/Dark) and persist it.
    -   [x] Subtask: Add toggle switch/selector to `SettingsScreen`.
    -   [x] Subtask: Ensure app rebuilds with selected theme.

## Phase 2: "Aura" Layout Implementation

-   [x] Task: Refactor MainScreen for "Aura" Layout
    -   [x] Subtask: Create a `ZStack` (Stack) layout where `StreakMandala` is the background layer and `LiquidCircularProgressIndicator` is the foreground layer.
    -   [x] Subtask: Ensure both widgets are centered and aligned.
    -   [x] Subtask: Adjust `StreakMandala` size logic to be slightly larger than the water circle to create the "halo" effect.
-   [x] Task: Update StreakMandala Painter
    -   [x] Subtask: Modify `MandalaPainter` to draw strokes that are visible *outside* the central water circle radius.
    -   [x] Subtask: (Optional) Add subtle rotation animation to the mandala for a "radiating" feel.

## Phase 3: Final Polish

-   [x] Task: Apply Card Styling
    -   [x] Subtask: Wrap secondary elements (text, other stats) in rounded cards with soft shadows (neumorphic-lite or soft material).
-   [x] Task: Verify Design against constraints
    -   [x] Subtask: Ensure "Front and Center" requirement is met.
    -   [x] Subtask: Verify dark/light mode switching looks good with pastel colors.
