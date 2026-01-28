# Touchdown: UI Design Specification & Prompt for Stitch

## Core Concept
**Touchdown** is a gamified financial mastery app for students studying abroad. The UI uses a "Journey" metaphor, evolving visually as the user progresses from pre-departure to on-the-ground mastery. The aesthetic is "Duolingo-cartoonish" but "Apple-sleek," combining playful illustrations with high-end, modern UI components.

---

## 1. Global Design System (The "Visual Language")
*   **Color Palette:**
    *   **Primary:** Aviation Blue (`#1D2B44`) - Deep, trustworthy, aeronautical vibe.
    *   **Action/Success:** Neon Mint (`#2AF598`) - Represents money and "Go" energy.
    *   **XP/Achievement:** Trophy Gold (`#FFD700`) - Used for progression and rewards.
    *   **Accent:** Electric Pink (`#FF007F`) - Used for the "Neon Night" phase and highlights.
*   **Shape Language:**
    *   Everything is a **Squircle** (high-radius rounded squares, 24dp+).
    *   Cards should have a "Soft Depth" effect (subtle drop shadows and 1pt inner borders).
*   **Typography:** Bold, rounded sans-serif headers (e.g., Gotham Rounded or Varela Round style) with clean, legible body text.

---

## 2. Navigation Structure (The "Command Center")
*   **Bottom Navigation Bar:** A floating or translucent blur bar with 5 items.
    *   **Home (Map):** The main journey path.
    *   **Wallet:** Budget overview and conversion tools.
    *   **Quick-Add (+):** A central, prominent Neon Mint button that "pops" above the bar.
    *   **Scan:** Camera icon for AI-driven receipt scanning.
    *   **Profile:** XP levels, badges, and user stats.

---

## 3. The Journey Map (Home Screen)
The home screen is a **Vertical Illustrative Path** (Duolingo style) that winds through three distinct visual environments.

### Phase 1: Pre-Departure (The Terminal)
*   **Vibe:** "Blueprint/Planning" style.
*   **Background:** Sky blue and white gradients, technical drawing accents, light clouds.
*   **Nodes:**
    *   **Node 1: The Briefcase** – Icon of a suitcase being packed.
    *   **Node 2: The Currency Gym** – Icon of a barbell made of coins.
*   **Mascot:** **Kai the Red Panda** wearing a pilot’s headset and goggles.

### Phase 2: Arrival (The Tarmac)
*   **Vibe:** "Golden Hour" excitement.
*   **Background:** Warm oranges, soft purples, sunset silhouettes of airport towers.
*   **Nodes:**
    *   **Node 3: The ATM Boss** – A stylized ATM machine with a "boss fight" health bar.
    *   **Node 4: Touchdown** – An airport gate with a "Welcome" banner.
*   **Mascot:** Kai holding a tourist map and a vintage camera.

### Phase 3: Mastery (Neon City)
*   **Vibe:** "Midnight High-Contrast" (Hong Kong/Cyberpunk vibes).
*   **Background:** Deep Navy with Neon Pink and Mint light trails, stylized skyscrapers.
*   **Mascot:** Kai wearing a sleek hoodie and holding a glowing "Octopus Card."

---

## 4. Key UI Components
*   **The Mascot Widget:** A recurring "Kai" component that slides in from the edge of the screen to deliver "Fact Bank" tips (e.g., "Skip the tourist line! Buy an Octopus Card at the airport.").
*   **The Conversion Form:** A sleek, glass-morphic card where users enter HKD (Hong Kong Dollars) and see a live-updating conversion to USD (7.8 rate) in a satisfying "Slot Machine" animation.
*   **XP Progress Bar:** A prominent gold bar at the top of every screen that pulses and glows when points are added.
*   **The "Mission Control" Wallet:** A dashboard with "Squircle" widgets showing remaining budget, top spending categories, and a "Savings Streak" counter.

---

## 5. Animation & Interaction Goals
*   **Tactile Feedback:** Buttons should have a "bounce" or "squish" effect when pressed.
*   **Node Unlocking:** When a node is completed, it should "bloom" into color while the path to the next node draws itself in a dashed animation.
*   **Kai’s Celebrations:** When an expense is logged, Kai should pop up and throw confetti or do a "thumbs up" animation.
