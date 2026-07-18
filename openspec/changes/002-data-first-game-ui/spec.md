# Spec: Data-First Game UI & Multimodal Themes

## Objective
The goal is to transition the Pure Haxe Vanilla UI into a scalable, parametric, data-first architecture. This allows interchangeable "ruler-like casino-machine" UI themes, focusing heavily on user interaction and experience feedback. The UI will toggle seamlessly between a standard professional UI (Basic) and a dynamic, high-contrast, heavily stylized game-like UI (Persona 5 mode). 

## Tech Stack
- **Language:** Pure Haxe (compiled to JavaScript via `-js` target)
- **Styling:** UnoCSS (Vite plugin, extracting utility classes from `.hx` files)
- **DOM Engine:** Custom typed hyperscript utility (`ui.DOM.hx`)
- **State Engine:** Centralized Haxe State singleton (`core.State.hx`)

## Commands
```bash
# Build the application
export PATH=$PWD/haxe-bin:$PATH && haxe build.hxml && bunx vite build

# Run development server (with UnoCSS hot-reloading if configured)
export PATH=$PWD/haxe-bin:$PATH && haxe build.hxml && bunx vite dev
```

## Project Structure
```
src/
├── core/
│   └── State.hx       # Centralized AppData singleton & pub/sub events
├── ui/
│   ├── DOM.hx         # Strongly typed createElement abstraction (h)
│   ├── ShellHeader.hx # Header component
│   ├── ShellFooter.hx # Footer component
│   └── Feed.hx        # Main content feed component
├── Main.hx            # Orchestrator and State subscriber
└── entry.js           # Vite entrypoint, importing compiled build/app.js
```

## Code Style
UI components must be **pure functions** of the data state. Avoid local DOM mutation.
```haxe
public static function render(data: AppData): Element {
    var isPersona = data.mode == Persona;
    var btnClass = isPersona ? "transform skew-x-[-10deg] bg-black text-white" : "bg-theme-bg text-theme-text";
    
    return h("button", { className: btnClass }, ["Click Me"]);
}
```

## Testing Strategy
- **Compiler Level:** Haxe's strict type system (`-dce full`) acts as the first line of defense against null pointers and missing fields.
- **Visual Validation:** Execute Vite build and ensure UI renders without console errors.
- **Performance:** Ensure final JS payload remains under 10kB gzipped.

## Boundaries
- **Always do:** Rely on `core.State.hx` for UI rendering logic. Pass `AppData` down directly to `render()` functions.
- **Ask first:** Before adding new JS libraries, heavy npm dependencies, or leaving the Pure Haxe architecture.
- **Never do:** Write raw JS inside `.hx` files via `untyped __js__` unless strictly interfacing with a complex browser API. Never manually mutate DOM properties after initial render without going through `State.update()`.

## Success Criteria
- [x] Application state is decoupled from the UI (Data-First).
- [x] Changing `State.current.mode` dynamically re-renders the UI instantly.
- [x] A Persona 5 theme exists, leveraging dynamic Tailwind/UnoCSS transforms (`skew`, `rotate`, high contrast colors).
- [x] JS bundle size remains micro-optimized (< 5kB gzipped).
- [x] UI looks professional in Basic mode, and wildly dynamic in Persona mode.

## Open Questions
1. Should we add a `CommandPalette` component that triggers mode switches via keyboard shortcuts (e.g., `Cmd+K`)?
2. Should we support localized caching (localStorage) to persist the user's selected UI theme?
3. How far should the "casino-machine" animations go? Do we want WebGL integrations down the line, or pure CSS transitions?
