package ui;

import js.html.Element;
import ui.DOM.h;
import core.State;

class Feed {
    public static function render(data: AppData): Element {
        var isPersona = data.mode == Persona;

        var postElements = new Array<Dynamic>();
        for (post in data.feed) {
            
            var articleClass = isPersona ?
                "pv4 border-b-4 border-black hover:bg-black group transition-all px4 -mx4 transform skew-x-[-2deg] cursor-pointer" :
                "pv4 border-b border-theme-border-subtle hover:bg-theme-bg-alt transition-colors px4 -mx4 rounded-lg cursor-pointer group";
                
            var titleClass = isPersona ?
                "f3 font-display font-900 text-white group-hover:text-[#e60012] transition-colors m0 italic uppercase tracking-wider transform skew-x-[-5deg]" :
                "f4 font-sans font-500 text-theme-text group-hover:text-theme-accent transition-colors m0";
                
            var dateClass = isPersona ?
                "f5 text-black font-900 bg-white px-2 py-1 transform rotate-2 inline-block shadow-[2px_2px_0px_#000]" :
                "f6 text-theme-text-muted font-mono";
                
            var excerptClass = isPersona ?
                "f4 text-white font-700 measure leading-tight m0 mt3 p-3 bg-black/50 border-l-4 border-[#e60012]" :
                "f5 text-theme-text-secondary measure leading-relaxed m0 mt2";

            postElements.push(
                h("article", { className: articleClass }, [
                    h("div", { className: "flex flex-col sm:flex-row sm:justify-between sm:items-baseline mb2 gap-2" }, [
                        h("h3", { className: titleClass }, [post.title]),
                        h("time", { className: dateClass }, [post.date])
                    ]),
                    h("p", { className: excerptClass }, [post.excerpt])
                ])
            );
        }

        var sectionClass = isPersona ?
            "ph4 pv5 max-w-3xl mx-auto flex-1 w-full bg-cover relative z-0" :
            "ph4 pv5 max-w-3xl mx-auto flex-1 w-full";
            
        var headingClass = isPersona ?
            "f2 tracking-widest uppercase text-white font-900 mb4 inline-block transform skew-x-[-10deg] border-b-4 border-white pb-2" :
            "f6 tracking-widest uppercase text-theme-text-muted mb4";

        return h("section", { className: sectionClass }, [
            h("h2", { className: headingClass }, ["Recent Writing"]),
            h("div", { className: "flex flex-col gap-4 mt-8" }, postElements)
        ]);
    }
}
