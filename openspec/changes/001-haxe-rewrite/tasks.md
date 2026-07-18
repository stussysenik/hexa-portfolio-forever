# Tasks: Haxe Portfolio Rewrite

## Phase 1: Foundation & Tooling
- [ ] Initialize Haxe project (`haxelib create` or standard scaffolding).
- [ ] Install build dependencies: Vite, `vite-plugin-haxe`, UnoCSS.
- [ ] Configure `build.hxml` to target JavaScript (`-js dist/app.js`).
- [ ] Set up the root `index.html` and import the `app.css` with the complete OKLCh design token architecture.
- [ ] Build a lightweight Pure Haxe DOM abstraction for declarative component mounting.

## Phase 2: Data & Externs
- [ ] Write `typedef` and `extern` definitions for GSAP and XState.
- [ ] Port `works.ts`, `content.ts`, `cv.ts`, `likes.ts`, `notes.ts` to Haxe classes (`src/data/Works.hx`, etc.).
- [ ] Set up the state management logic (Theme switching, Font switching).

## Phase 3: Core Shell Components
- [ ] Build the root Application view.
- [ ] Build `ShellHeader.hx` with scroll-snap and dynamic dropdown logic.
- [ ] Build `ShellFooter.hx` with active status pings.
- [ ] Build `CommandPalette.hx` (Ctrl+K / Cmd+K) utilizing Haxe event listeners.

## Phase 4: Pages & Routing
- [ ] Implement a router (e.g., `tink_web` or a simple hash router).
- [ ] Build the Home page (`/`) feed structure.
- [ ] Build the `/works` master/detail index.
- [ ] Build the `/cv` page.
- [ ] Build the `/likes`, `/books`, `/movies` hubs.
- [ ] Set up markdown compilation (either pre-compiled to Haxe or fetched and parsed client-side) for the `/blog`.

## Phase 5: Polish & Deployment
- [ ] Integrate GSAP animations using the Haxe externs.
- [ ] Verify UnoCSS classes are correctly extracted from Haxe files (configure the UnoCSS extractor to parse `.hx` files).
- [ ] Build the final optimized JS bundle.
- [ ] Deploy to Vercel (using static output).
