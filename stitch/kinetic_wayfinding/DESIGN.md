# Design System Strategy: Institutional Cartography

## 1. Overview & Creative North Star
This design system is built upon the **Creative North Star: Institutional Cartography**. 

We are moving away from the "app-like" fluff of rounded bubbles and friendly gradients. Instead, we are channeling the authority of the New York City Subway wayfinding, the precision of airport terminal signage, and the utilitarian beauty of architectural blueprints. 

The goal is to provide a sense of "Absolute Wayfinding." The layout should feel like a physical object—a high-end, tactile map folded into a digital viewport. We break the template look by using **Rigid Functionalism**: intentional asymmetry in our layouts, exaggerated typographic scales, and a "No-Chrome" philosophy where the map and the data are the only heroes.

## 2. Colors & Tonal Architecture
The palette is muted, confident, and rooted in institutional stability. We use deep Slates and Navies to provide a "weighted" feel, contrasted against an Off-white base that mimics architectural paper.

### The Palette
- **Primary (Slate/Navy):** `primary (#1d2832)`, `primary_container (#333e48)`. Used for structural elements and authoritative navigation bars.
- **Surface (Off-white):** `surface (#f8f9fa)`, `surface_container (#edeeef)`.
- **Action (Safety Orange):** `tertiary_container (#741c00)` and `on_tertiary_container (#ff8460)`. This is our "High-Visibility" token. It is reserved exclusively for the active path and critical orientation points.

### The "No-Line" Rule
To achieve a premium, editorial feel, **1px solid borders are strictly prohibited for sectioning.** 
Boundaries must be defined through background color shifts. For example, a search component should not be a bordered box; it should be a `surface_container_low` shape sitting on a `surface` background. This creates a "molded" look rather than a "drawn" look.

### Signature Texture & Depth
While we avoid trendy clutter, we provide visual "soul" through high-contrast tonal transitions. Use `primary` as a solid block for headers to anchor the eye, and transition to `surface_container_lowest` for list content to create a sense of focused clarity.

## 3. Typography: The Signage Logic
We use **Inter** to mimic the legibility of Frutiger or Helvetica found in transit systems. Hierarchy is not just about size; it is about "Information Density."

- **Display & Headline:** Used for destination names and building titles. These should feel like signage—tight letter spacing (-2%) and heavy weights.
- **Labels (The Wayfinder):** `label-md` and `label-sm` are our most critical tokens. Use them for distances (e.g., "250 FT"), gate numbers, and floor levels. Often set in All-Caps to mimic institutional engraving.
- **Body:** `body-md` is for instructional text. It must remain airy to balance the density of the map pins and icons.

## 4. Elevation & Depth: Tonal Layering
In this design system, we do not use "drop shadows" to show importance. We use **Physicality**.

### The Layering Principle
Depth is achieved by stacking `surface-container` tiers. 
- **Base Layer:** Map interface.
- **Secondary Layer:** `surface_container_low` for non-interactive data panels.
- **Active Layer:** `surface_container_lowest` (pure white) for the primary bottom sheet or active card to create a natural, soft lift.

### Ambient Shadows
If a floating action button (FAB) or a high-priority map pin requires a shadow, it must be an **Ambient Shadow**:
- Blur: 24px - 40px.
- Opacity: 4% - 8%.
- Color: Derived from `primary` (Slate), never pure black. This mimics natural light falling on a physical map.

### The "Ghost Border" Fallback
If contrast is needed for accessibility (e.g., a button on a similar background), use a **Ghost Border**: `outline_variant` at 15% opacity. It should be felt, not seen.

## 5. Components

### High-Contrast Map Pins
Pins are not "teardrops." They are **Geospatial Markers**:
- A sharp, square-based geometry with a 2pt corner radius.
- Use `primary` for standard locations and `on_tertiary_container` (Safety Orange) for the destination.
- No shadows on pins; use high-contrast "On-Surface" text labels adjacent to the marker.

### Institutional Bottom Sheets
- **Radius:** Use `xl` (0.75rem) only on the top corners to imply a "drawer" pulled from the bottom of a terminal desk.
- **Content:** Use `title-lg` for the destination name and `label-md` for the "Walk Time."
- **Divider-less Lists:** Forbid divider lines. Separate "Next Turn" instructions using 16px of vertical white space and a `surface_container_high` background shift for the "Current Step."

### Structured List Items
- List items should feel like a flight departure board. 
- Use `title-md` for the primary text and `on_surface_variant` for the subtitle.
- Trailing elements (like distance) should be set in a high-contrast `label-md` within a small `secondary_container` chip.

### Buttons (The "Action" Primitives)
- **Primary:** `primary` background with `on_primary` text. Rectangular with `sm` (0.125rem) radius for a "heavy" industrial feel.
- **Directional Action:** Use `tertiary_container` with a bold arrow icon. This is the only place where the Safety Orange accent should dominate, signaling the "Start" of a journey.

## 6. Do’s and Don’ts

### Do:
- **Use "Data-Heavy" Layouts:** Embrace the complexity of a campus. Use tight grids and clear labels.
- **Respect the 8pt Grid:** Every margin, padding, and icon size must be a multiple of 8. This creates the "Institutional" rigor we desire.
- **Asymmetric Balance:** Place a large headline on the left and a small, high-density data label on the right to create professional tension.

### Don’t:
- **Don't use Rounded Pills:** Avoid `full` roundedness for buttons. It feels too "consumer-tech." Use `sm` or `md` for a more structural, architectural feel.
- **Don't use Icons-only:** Every icon should be accompanied by a label. This is a navigation system; clarity is more important than "minimalism."
- **Don't use Transitions for "Fluff":** Animations should be functional—sliding drawers and snapping pins. No "bouncy" or "elastic" easing. Use a clean, linear-out cubic-bezier.