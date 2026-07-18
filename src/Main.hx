import js.Browser;
import ui.DOM.h;
import ui.ShellHeader;
import ui.ShellFooter;
import ui.Feed;
import ui.CommandPalette;
import core.State;

class Main {
    static function main() {
        var app = Browser.document.getElementById("app");
        if (app != null) {
            // Initialize App Data
            State.init({
                mode: Basic,
                paletteOpen: false,
                user: {
                    name: "Stussy Senik",
                    role: "Staff Engineer UI Standard"
                },
                feed: [
                    { title: "Building a Staff UI standard", date: "Jul 2026", excerpt: "Moving away from heavy UI frameworks. The journey to shipping simpler code." },
                    { title: "Why Pure Haxe makes sense for the DOM", date: "Jun 2026", excerpt: "Strong types, null safety, zero dependencies, and compiling directly to vanilla JS." }
                ]
            });

            // Re-render function
            function render() {
                // Clear existing
                app.innerHTML = "";
                
                var isPersona = State.current.mode == Persona;
                var bgClass = isPersona ? "bg-[#e60012] text-white" : "bg-theme-bg text-theme-text";
                var selectionClass = isPersona ? "selection:bg-black selection:text-white" : "selection:bg-theme-accent selection:text-white";
                
                app.className = "min-h-screen font-sans flex flex-col transition-colors duration-500 " + bgClass + " " + selectionClass;
                
                var shellClasses = isPersona ? 
                    "flex flex-col min-h-screen w-full max-w-[1200px] mx-auto overflow-hidden relative" : 
                    "flex flex-col min-h-screen w-full max-w-[1200px] mx-auto";

                var shell = h("div", { className: shellClasses }, [
                    ShellHeader.render(State.current),
                    h("main", { className: "flex-1 flex flex-col w-full relative z-10" }, [
                        Feed.render(State.current)
                    ]),
                    ShellFooter.render(State.current),
                    CommandPalette.render(State.current)
                ]);
                
                app.appendChild(shell);
            }

            // Keyboard listeners for Cmd+K and Escape
            js.Browser.window.addEventListener("keydown", function(e:js.html.KeyboardEvent) {
                if ((e.metaKey || e.ctrlKey) && e.key == "k") {
                    e.preventDefault();
                    State.update(function(s) { s.paletteOpen = !s.paletteOpen; });
                } else if (e.key == "Escape" && State.current.paletteOpen) {
                    State.update(function(s) { s.paletteOpen = false; });
                }
            });

            // Subscribe to state changes and perform initial render
            State.subscribe(function(data) {
                render();
            });
            
            render();
        }
    }
}
