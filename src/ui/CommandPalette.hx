package ui;

import js.html.Element;
import ui.DOM.h;
import core.State;

class CommandPalette {
    public static function render(data: AppData): Element {
        if (!data.paletteOpen) {
            return h("div", { className: "hidden" });
        }

        var isPersona = data.mode == Persona;

        var overlayClass = isPersona ?
            "fixed inset-0 bg-red-900/40 backdrop-blur-sm z-50 flex justify-center items-start pt-[20vh] p-4 transition-all" :
            "fixed inset-0 bg-black/40 backdrop-blur-sm z-50 flex justify-center items-start pt-[20vh] p-4 transition-all";

        var modalClass = isPersona ?
            "bg-black w-full max-w-lg border-4 border-[#e60012] shadow-[8px_8px_0px_#e60012] transform skew-x-[-2deg] flex flex-col overflow-hidden" :
            "bg-theme-surface w-full max-w-lg rounded-xl shadow-2xl border border-theme-border flex flex-col overflow-hidden bg-theme-bg";

        var inputClass = isPersona ?
            "w-full bg-transparent text-white f3 font-900 italic tracking-widest uppercase p-4 outline-none placeholder-white/30 border-b-4 border-white" :
            "w-full bg-transparent text-theme-text f4 p-4 outline-none placeholder-theme-text-muted border-b border-theme-border-subtle";

        var itemContainerClass = isPersona ?
            "flex flex-col p-2 bg-white transform -mx-4 pb-8" :
            "flex flex-col p-2 bg-theme-bg";

        var itemClass = isPersona ?
            "px-6 py-4 f4 text-black font-900 uppercase tracking-widest hover:bg-[#e60012] hover:text-white cursor-pointer transition-all flex justify-between items-center" :
            "px-4 py-3 f5 text-theme-text-secondary hover:text-theme-text hover:bg-theme-bg-alt rounded cursor-pointer transition-colors flex items-center justify-between";

        var stopProp = function(e:js.html.Event) {
            e.stopPropagation();
        };

        var close = function(e:js.html.Event) {
            State.update(function(s) { s.paletteOpen = false; });
        };

        var toggleTheme = function(e:js.html.Event) {
            State.update(function(s) { 
                s.mode = s.mode == Basic ? Persona : Basic; 
                s.paletteOpen = false;
            });
        };

        return h("div", { className: overlayClass, onclick: close }, [
            h("div", { className: modalClass, onclick: stopProp }, [
                h("input", { 
                    className: inputClass,
                    placeholder: "Type a command or search..."
                }),
                h("div", { className: itemContainerClass }, [
                    h("div", { className: itemClass, onclick: toggleTheme }, [
                        h("span", null, ["Switch to " + (isPersona ? "Basic" : "Persona") + " Mode"]),
                        h("span", { className: isPersona ? "text-sm text-black/50" : "text-sm text-theme-text-subtle font-mono" }, ["↵"])
                    ]),
                    h("div", { className: itemClass, onclick: close }, [
                        h("span", null, ["Close"]),
                        h("span", { className: isPersona ? "text-sm text-black/50" : "text-sm text-theme-text-subtle font-mono" }, ["esc"])
                    ])
                ])
            ])
        ]);
    }
}
