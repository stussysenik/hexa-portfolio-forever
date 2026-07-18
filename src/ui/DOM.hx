package ui;

import js.Browser;
import js.html.Element;

typedef DOMProps = {
    ?id: String,
    ?className: String,
    ?href: String,
    ?src: String,
    ?alt: String,
    ?placeholder: String,
    ?onclick: js.html.Event -> Void
}

class DOM {
    public static function h(tag: String, ?props: DOMProps, ?children: Array<Dynamic>): Element {
        var el = Browser.document.createElement(tag);
        
        if (props != null) {
            if (props.id != null) el.id = props.id;
            if (props.className != null) el.className = props.className;
            if (props.href != null) el.setAttribute("href", props.href);
            if (props.src != null) el.setAttribute("src", props.src);
            if (props.alt != null) el.setAttribute("alt", props.alt);
            if (props.placeholder != null) el.setAttribute("placeholder", props.placeholder);
            if (props.onclick != null) el.onclick = props.onclick;
        }
        
        if (children != null) {
            for (child in children) {
                if (child == null) continue;
                if (Std.isOfType(child, String)) {
                    el.appendChild(Browser.document.createTextNode(child));
                } else if (Std.isOfType(child, Element)) {
                    el.appendChild(cast child);
                } else if (Std.isOfType(child, Array)) {
                    var arr:Array<Dynamic> = cast child;
                    for (c in arr) {
                        if (c != null) {
                            if (Std.isOfType(c, String)) el.appendChild(Browser.document.createTextNode(c));
                            else el.appendChild(cast c);
                        }
                    }
                }
            }
        }
        
        return el;
    }
}
