# Design System Rules: Haxe Portfolio

This document outlines the strict design rules the Gemini agent must follow when building the Haxe Portfolio.

## 1. Token Architecture (Strict CSS Variables)
- **Do not hardcode colors in Haxe view logic.** All colors MUST reference the semantic variables defined in `app.css` (e.g., `var(--color-text)`, `var(--color-bg)`).
- **Fluid Typography:** Font sizes must use the clamp-based scale (`--font-size-2xs` to `--font-size-hero`).

## 2. UnoCSS Integration
- The project uses UnoCSS. Since Haxe compiles to JS, the UnoCSS extractor must be configured to scan `.hx` files for classes.
- Use UnoCSS classes mapped to the CSS variables where applicable.

## 3. Theming & Accessibility
- **Three core themes:** `minimal` (default light), `terminal` (true black, blue-based luxury dark mode), and `accessible` (high contrast WCAG AAA).
- **Theme implementation:** The theme is set as a `data-theme` attribute on the `<html>` element.

## 4. Animation Guidelines
- **Durations:** Use `var(--duration-fast)` (120ms), `var(--duration-normal)` (220ms), etc.
- **Easings:** Always use custom cubic-bezier curves defined in the CSS.
- Respect `prefers-reduced-motion` in all CSS and GSAP animations.
