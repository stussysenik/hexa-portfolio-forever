package ui;

import js.html.Element;
import ui.DOM.h;
import core.State;

class ShellHeader {
    public static function render(data: AppData): Element {
        var isPersona = data.mode == Persona;
        
        var headerClass = isPersona ? 
            "pv3 ph4 flex justify-between items-center sticky top-0 bg-black z-10 shadow-2xl border-b-4 border-white transform -skew-y-1 mt-2" : 
            "pv3 ph4 flex justify-between items-center border-b border-theme-border sticky top-0 bg-theme-bg/80 backdrop-blur-md z-10 transition-colors duration-500";
            
        var titleClass = isPersona ? 
            "f2 font-display font-900 text-white tracking-widest uppercase no-underline italic transform skew-x-[-10deg]" : 
            "f3 font-sans font-600 text-theme-text tracking-tight no-underline";
            
        var roleClass = isPersona ? 
            "text-[#e60012] bg-white px-2 py-1 font-900 f7 tracking-widest uppercase transform rotate-[-2deg] inline-block ml-2" : 
            "text-theme-text-muted f6 tracking-wide uppercase";
            
        var navLinkClass = isPersona ? 
            "f5 text-white hover:text-black hover:bg-white px-3 py-1 font-900 uppercase tracking-widest transition-all no-underline border-2 border-transparent hover:border-white transform skew-x-[-15deg]" : 
            "f6 text-theme-text-secondary hover:text-theme-text transition-colors no-underline";

        // Mode Switcher function
        var toggleMode = function(e:js.html.Event) {
            e.preventDefault();
            State.update(function(s) {
                s.mode = s.mode == Basic ? Persona : Basic;
            });
        };

        return h("header", { className: headerClass }, [
            h("div", { className: "flex items-center gap-4" }, [
                h("a", { href: "/", className: titleClass }, [data.user.name]),
                h("span", { className: roleClass }, [data.user.role])
            ]),
            h("nav", { className: "flex gap-4 items-center" }, [
                h("a", { href: "#", className: navLinkClass, onclick: toggleMode }, [isPersona ? "HACK" : "Mode"]),
                h("a", { href: "/works", className: navLinkClass }, ["Works"]),
                h("a", { href: "/writing", className: navLinkClass }, ["Writing"])
            ])
        ]);
    }
}
