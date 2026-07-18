# Proposal 001: Haxe Portfolio Rewrite

## Goal
Rebuild the `stussysenik/sveltekit-portfolio-forever` in Haxe. The final output must match the original in terms of design aesthetics, micro-interactions, performance, and structure, but benefit from Haxe's robust static typing and compiler optimizations.

## Technology Stack
- **Language:** Pure Haxe (compiling to modern Vanilla JavaScript)
- **UI Framework:** None (Vanilla DOM manipulation via `js.Browser.document`)
- **Styling:** UnoCSS (via Vite plugin) + Vanilla CSS Custom Properties (Design Tokens)
- **State Management:** XState (using Haxe externs) or Tink_State (Haxe-native reactivity)
- **Animation:** GSAP (using Haxe externs)
- **Build Tool:** Vite + `vite-plugin-haxe`

## Design Philosophy
- **Aesthetic Excellence:** Strict adherence to the original SvelteKit `app.css` design tokens (spacing, fluid typography, OKLCh colors, breakpoints).
- **Strict Typing:** Every component, state machine, and data source must be strongly typed in Haxe.
- **Micro-animations:** Elements must feel tactile. Rely on GSAP externs to handle cubic-bezier curves identical to the original SvelteKit project.

## Core Features to Implement
1. **Design System & Tokens:** 
   - Migrate the core CSS variables and UnoCSS presets.
2. **App Shell & Layout:**
   - `<ShellHeader>` with scroll-aware edge fades.
   - `<ShellFooter>` with command palette trigger and active status ping.
   - `<CommandPalette>` with fuzzy search, bound to Haxe state.
3. **Data-Driven Routing:**
   - Centralized Haxe classes/structs for `Works`, `Content`, `CV`, `Notes`.
   - Client-side routing to handle the Home feed, `/works`, `/cv`, `/likes`, `/blog`.
4. **Interactive Components:**
   - Works highlight chips and CoverGrid for books/films.

## AI Implementation Instructions (for Gemini 3.1 Pro)
1. **Understand First:** Review the specifications in `design.md` and the checklist in `tasks.md`.
2. **Haxe Externs:** You will need to write or generate Haxe externs for GSAP, XState, and UnoCSS integration where necessary.
3. **Component Architecture:** Build a lightweight, custom DOM rendering class in Pure Haxe (e.g. creating HTMLElements, setting attributes, and mounting them) instead of relying on third-party frameworks.
4. **Data Porting:** Translate the TypeScript data files (`src/lib/data/*.ts`) into Haxe classes with strict `typedef` structures.
5. **Atomic Execution:** Implement and compile one task at a time. Validate the JS output before moving to the next.
