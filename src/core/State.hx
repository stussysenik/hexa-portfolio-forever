package core;

enum UIMode {
    Basic;
    Persona;
}

typedef FeedItem = {
    var title: String;
    var date: String;
    var excerpt: String;
}

typedef AppData = {
    var mode: UIMode;
    var paletteOpen: Bool;
    var user: {
        var name: String;
        var role: String;
    };
    var feed: Array<FeedItem>;
}

class State {
    public static var current(default, null): AppData;
    private static var listeners: Array<AppData->Void> = new Array<AppData->Void>();

    public static function init(initial: AppData) {
        var savedMode = js.Browser.window.localStorage.getItem("portfolio_mode");
        if (savedMode != null) {
            initial.mode = savedMode == "Persona" ? Persona : Basic;
        }
        current = initial;
    }

    public static function update(modifier: AppData->Void) {
        modifier(current);
        js.Browser.window.localStorage.setItem("portfolio_mode", current.mode == Persona ? "Persona" : "Basic");
        notify();
    }

    public static function subscribe(listener: AppData->Void) {
        listeners.push(listener);
    }

    private static function notify() {
        for (l in listeners) {
            l(current);
        }
    }
}
