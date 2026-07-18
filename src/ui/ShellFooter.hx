package ui;

import js.html.Element;
import ui.DOM.h;
import core.State;

class ShellFooter {
    public static function render(data: AppData): Element {
        var isPersona = data.mode == Persona;
        
        var footerClass = isPersona ?
            "pv5 ph4 border-t-8 border-black mt6 flex flex-col sm:flex-row justify-between items-center text-black f5 font-900 tracking-widest uppercase bg-white transform skew-y-2 mb-[-2rem] pb-12" :
            "pv5 ph4 border-t border-theme-border mt6 flex flex-col sm:flex-row justify-between items-center text-theme-text-muted f6 gap-4 transition-colors duration-500";
            
        var linkClass = isPersona ?
            "text-black hover:text-white hover:bg-black px-2 py-1 transition-all no-underline skew-x-[-10deg]" :
            "text-theme-text-secondary hover:text-theme-text no-underline";

        return h("footer", { className: footerClass }, [
            h("div", null, [
                h("span", null, ["© 2026 " + data.user.name + ". Built with Pure Haxe & Vanilla JS."])
            ]),
            h("div", { className: "flex gap-4" }, [
                h("a", { href: "https://github.com/stussysenik", className: linkClass }, ["GitHub"]),
                h("a", { href: "https://twitter.com/stussysenik", className: linkClass }, ["Twitter"])
            ])
        ]);
    }
}
