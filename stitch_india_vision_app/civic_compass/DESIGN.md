---
name: Civic Compass
colors:
  surface: '#f8f9fa'
  surface-dim: '#d9dadb'
  surface-bright: '#f8f9fa'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f3f4f5'
  surface-container: '#edeeef'
  surface-container-high: '#e7e8e9'
  surface-container-highest: '#e1e3e4'
  on-surface: '#191c1d'
  on-surface-variant: '#464653'
  inverse-surface: '#2e3132'
  inverse-on-surface: '#f0f1f2'
  outline: '#767684'
  outline-variant: '#c6c5d5'
  surface-tint: '#4b53bc'
  primary: '#00003c'
  on-primary: '#ffffff'
  primary-container: '#000080'
  on-primary-container: '#777eea'
  inverse-primary: '#bfc2ff'
  secondary: '#8f4e00'
  on-secondary: '#ffffff'
  secondary-container: '#fe9832'
  on-secondary-container: '#683700'
  tertiary: '#000e04'
  on-tertiary: '#ffffff'
  tertiary-container: '#002812'
  on-tertiary-container: '#009d59'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e0e0ff'
  primary-fixed-dim: '#bfc2ff'
  on-primary-fixed: '#00006e'
  on-primary-fixed-variant: '#3239a3'
  secondary-fixed: '#ffdcc2'
  secondary-fixed-dim: '#ffb77a'
  on-secondary-fixed: '#2e1500'
  on-secondary-fixed-variant: '#6d3a00'
  tertiary-fixed: '#70fda7'
  tertiary-fixed-dim: '#51df8e'
  on-tertiary-fixed: '#00210e'
  on-tertiary-fixed-variant: '#00522c'
  background: '#f8f9fa'
  on-background: '#191c1d'
  surface-variant: '#e1e3e4'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-md:
    fontFamily: Atkinson Hyperlegible Next
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Atkinson Hyperlegible Next
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 16px
  stack-gap: 12px
  section-gap: 24px
  grid-gutter: 16px
---

## Brand & Style

The visual identity of the design system is anchored in the concepts of **transparency, empowerment, and institutional reliability**. Designed for the India Vision Foundation, the aesthetic balances the gravity of social reform with the optimism of rehabilitation.

The style is **Corporate/Modern**, prioritizing clarity and high legibility above all else. It avoids excessive ornamentation in favor of a structured, grid-based layout that feels organized and trustworthy. By utilizing generous whitespace and a "Clean & Clear" philosophy, the UI ensures that users from diverse backgrounds—including those with varying levels of digital literacy—can navigate complex information with confidence.

## Colors

The palette is a modernized interpretation of traditional national tones, optimized for digital accessibility.

- **Primary (Navy Blue):** Used for headers, primary navigation, and core branding elements to instill a sense of authority and permanence.
- **Secondary (Deep Saffron):** Reserved for High-Emphasis Call-to-Actions (CTAs) and critical interactions, symbolizing progress and energy.
- **Tertiary (Success Green):** Utilized for positive status indicators and completion states in the application process.
- **Neutral (Off-White/Slate):** The background uses a soft off-white (`#F9FAFB`) to reduce eye strain, while text utilizes a high-contrast slate to ensure AA/AAA accessibility standards are met.

## Typography

Typography focuses on maximum legibility across mobile devices. **Inter** is used for structural elements and headlines due to its neutral, systematic nature. **Atkinson Hyperlegible Next** is employed for functional labels and micro-copy to ensure information is accessible to users with low vision.

- **Scale:** Maintain a minimum of 16px for body text on mobile to prevent automatic zooming on input fields and to ensure readability.
- **Hierarchy:** Use bold weights (600-700) for headlines to create a clear scan pattern for users looking for specific sections.
- **Contrast:** Text should never fall below a 4.5:1 ratio against its background.

## Layout & Spacing

The layout follows a **Fluid Grid** model designed specifically for mobile-first interactions. 

- **Grid System:** A 4-column grid for mobile with 16px side margins. 
- **Spacing Logic:** An 8px linear scale is used to define all margins and paddings. 
- **Touch Targets:** All interactive elements (buttons, links, chips) must maintain a minimum touch target area of 44x44px to accommodate users with varying motor skills.
- **Content Grouping:** Use 24px spacing to separate distinct content blocks and 12px for internal card elements to create clear visual relationships.

## Elevation & Depth

This design system uses **Tonal Layers** and **Low-Contrast Outlines** to define hierarchy, avoiding heavy shadows that can clutter a clean UI.

- **Level 0 (Background):** Surface color `#F9FAFB`.
- **Level 1 (Cards):** Pure white `#FFFFFF` with a 1px border in `#E5E7EB`.
- **Level 2 (Interactive/Floating):** A very soft, diffused ambient shadow (8px blur, 4% opacity) is applied only to primary action cards or floating navigation bars to indicate they sit above the main content.
- **Depth Cues:** Use subtle color shifts (e.g., a slightly darker gray) rather than shadows to indicate pressed states for buttons and list items.

## Shapes

The shape language is **Rounded**, striking a balance between the precision of an official institution and the warmth of a community-focused NGO.

- **Components:** Buttons and input fields use a `0.5rem` (8px) radius.
- **Cards:** Large containers use a `1rem` (16px) radius to feel approachable and modern.
- **Indicators:** Status chips and badges use a "Pill" shape (full rounding) to clearly distinguish them from interactive buttons.

## Components

### Buttons
- **Primary:** Navy background with white text. High-density padding (12px top/bottom).
- **Secondary/Action:** Saffron background with white text. Used for "Apply Now" or "Donate."
- **Ghost:** Navy outline with transparent background for secondary actions like "Cancel" or "Learn More."

### Cards
Cards are the primary vehicle for information. They must feature a white background, 16px internal padding, and a 1px light gray border. For directories, cards should include a distinct header area and a clear "View Details" text link with a chevron icon.

### Status Indicators
Use pill-shaped badges with background tints:
- **Pending:** Soft Amber background with Dark Amber text.
- **Approved:** Soft Green background with Dark Green text.
- **Review:** Soft Blue background with Navy text.

### Input Fields
Inputs must have persistent top-aligned labels (Label-MD). Use a 16px font size for the input text itself. Borders should thicken and change to Navy Blue when the field is focused.

### Navigation
A fixed bottom navigation bar with clear iconography and text labels. The active state is indicated by a Navy Blue icon and a small saffron dot underneath.