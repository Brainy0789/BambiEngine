using StringTools;

typedef Haxelib =
{
    var name:String;
    @:optional var vers:String;
}

typedef Gitlib =
{
    var name:String;
    var url:String;
    @:optional var ref:String;
}

class Main
{
    // ---------- helpers ----------

    static function hasFlag(args:Array<String>, flag:String):Bool
    {
        return args.indexOf(flag) != -1;
    }

    static function askYesNo(question:String, defaultYes:Bool = true):Bool
    {
        var suffix = defaultYes ? " [Y/n] " : " [y/N] ";
        Sys.print(question + suffix);

        var input = Sys.stdin().readLine().trim().toLowerCase();
        if (input == "") return defaultYes;
        return input == "y" || input == "yes";
    }

    // ---------- haxelib actions ----------

    public static function installLibrary(
        name:String,
        vers:String = null,
        skipDependencies:Bool = true
    )
    {
        var cmd = 'haxelib install $name';
        if (vers != null) cmd += ' $vers';
        if (skipDependencies) cmd += ' --skip-dependencies';
        cmd += ' --always';

        Sys.println(cmd);
        Sys.command(cmd);
    }

    inline public static function updateLibrary(name:String)
    {
        Sys.println('haxelib update $name');
        Sys.command('haxelib update $name');
    }

    public static function installFromGit(
        name:String,
        url:String,
        ref:String = null
    )
    {
        var cmd = 'haxelib git $name $url';
        if (ref != null) cmd += ' $ref';
        cmd += ' --always';

        Sys.println(cmd);
        Sys.command(cmd);
    }

    // ---------- deps ----------

    static var haxelibs:Array<Haxelib> = [
        { name: 'lime', vers: '8.2.2' },
        { name: 'flixel', vers: '6.1.0' },
        { name: 'flixel-addons', vers: '3.3.2' },
        { name: 'flixel-ui', vers: '2.6.4' },
        { name: 'openfl', vers: '9.4.1' },
        { name: 'hxvlc', vers: '2.2.2' },
        { name: 'hxdiscord_rpc', vers: '1.3.0' }
    ];

    static var gitlibs:Array<Gitlib> = [
        { name: 'hxcpp', url: 'https://github.com/FunkinCrew/hxcpp.git', ref: 'main' },
        { name: 'grig.audio', url: 'https://gitlab.com/haxe-grig/grig.audio.git', ref: 'main' },
        { name: 'funkin.vis', url: 'https://github.com/T5mpler/funkVis-dnb.git', ref: 'main' },
        { name: 'flxanimate', url: 'https://github.com/Dot-Stuff/flxanimate.git', ref: 'b8970d2e4d875c743abe28e356a15413b1774d94' },
        { name: 'hscript', url: 'https://github.com/T5mpler/hscript-dnb.git', ref: 'dfa1f291224942a585e412fd0a2d3b14e1370980' },
        { name: 'polymod', url: 'https://github.com/T5mpler/polymod-dnb.git', ref: 'experimental' },
        { name: 'json2object', url: 'https://github.com/FunkinCrew/json2object.git', ref: 'a8c26f18463c98da32f744c214fe02273e1823fa' },
        { name: 'thx.core', url: 'https://github.com/fponticelli/thx.core.git', ref: 'master' },
        { name: 'jsonpatch', url: 'https://github.com/EliteMasterEric/jsonpatch.git', ref: 'f9b83215acd586dc28754b4ae7f69d4c06c3b4d3' },
        { name: 'jsonpath', url: 'https://github.com/EliteMasterEric/jsonpath.git', ref: '7a24193717b36393458c15c0435bb7c4470ecdda' },
        { name: 'linc_luajit', url: 'https://github.com/superpowers04/linc_luajit', ref: '1906c4a96f6bb6df66562b3f24c62f4c5bba14a7'}
    ];

    // ---------- commands ----------

    static function runInstall(args:Array<String>)
    {
        var autoYes = hasFlag(args, "--yes");

        if (!hasFlag(args, "--no-setup"))
        {
            if (autoYes || askYesNo("Setup haxelib?"))
            {
                Sys.command("haxelib setup");
            }
        }

        Sys.println('Setting up repo...');
        Sys.command('haxelib newrepo');

        Sys.println("Installing haxelib dependencies...");
        for (lib in haxelibs)
            installLibrary(lib.name, lib.vers);

        Sys.println("Installing git dependencies...");
        for (lib in gitlibs)
            installFromGit(lib.name, lib.url, lib.ref);

        Sys.println("All dependencies installed.");
    }

    static function runUpdate()
    {
        Sys.println("Updating haxelib dependencies...");
        for (lib in haxelibs)
            updateLibrary(lib.name);

        Sys.println("All dependencies updated.");
    }

    static function runCompile(args:Array<String>)
    {
        var autoYes = hasFlag(args, "--yes");

        if (autoYes || askYesNo("Setup lime?"))
        {
            Sys.command("haxelib run lime setup --always");
        }

        Sys.command("haxelib run lime test cpp");
    }

    static function printHelp()
    {
        Sys.println("
Bambi Engine Setup Tool

Usage:
  install [--yes] [--no-setup]
  update
  compile [--yes]

Flags:
  --yes        Auto-confirm prompts
  --no-setup  Skip haxelib setup
");
    }

    // ---------- entry ----------

    static function main()
    {
        var args = Sys.args();

        if (args.length == 0)
        {
            printHelp();
            Sys.exit(1);
        }

        switch (args[0])
        {
            case "install":
                runInstall(args);

            case "update":
                runUpdate();

            case "compile":
                runCompile(args);

            case "help":
                printHelp();

            default:
                Sys.println('Unknown command: ${args[0]}');
                printHelp();
                Sys.exit(1);
        }
    }
}