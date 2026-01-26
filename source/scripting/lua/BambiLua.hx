package scripting.lua;

import llua.Lua;
import llua.LuaL;
import llua.State;
import llua.Convert;

import scripting.lua.LuaCallbacks;

using StringTools;

#if LUA_ALLOWED
class BambiLua
{
    var lua:State = null;

    public function new()
    {
        lua = LuaL.newstate();
        LuaL.openlibs(lua);
        trace("Lua version: " + Lua.version());
        trace("LuaJIT version: " + Lua.versionJIT());

        LuaCallbacks.addCallbacks(this);
    }

    inline public function execute(script:String, ?library:String):Dynamic
    {
        try
        {
            return LuaL.dofile(lua, Paths.lua(script, library));
        }
        catch(e:Dynamic)
        {
            trace("Lua error in " + script + ": " + e);
            return null;
        }
    }

    public function hasFunction(func:String):Bool
    {
        Lua.getGlobal(lua, func);
        var isFunc = Lua.isFunction(lua, -1);
        Lua.pop(lua, 1);
        return isFunc;
    }

    inline public function addCallback(callback:String, func:Dynamic)
    {
        Lua_helper.add_callback(lua, callback, func);
    }

    inline public function call(func:String, args:Array<Dynamic>)
    {
        return Convert.callLuaFunction(lua, func, args);
    }

    inline public function close()
        if (lua != null)
        {
            LuaL.close(lua);
            lua = null;
        }

    public static function getLuasFromPath(path:String, ?library:String):Array<String>
    {
        var out:Array<String> = [];

        path = Paths.getPath(path, library);

        if (!FileSystem.exists(path) || !FileSystem.isDirectory(path))
            return out;

        for (file in FileSystem.readDirectory(path))
        {
            if (FileSystem.isDirectory(path + "/" + file))
                continue;

            if (file.endsWith(".lua"))
                out.push(file.substr(0, file.length - 4));
        }

        return out;
    }
}
#end