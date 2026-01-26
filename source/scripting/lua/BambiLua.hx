package scripting.lua;

import llua.Lua;
import llua.LuaL;
import llua.State;

class BambiLua
{
    var lua:State = null;

    public function new()
    {
        lua = LuaL.newstate();
        LuaL.openlibs(lua);
        trace("Lua version: " + Lua.version());
        trace("LuaJIT version: " + Lua.versionJIT());
    }

    inline public function execute(script:String, ?library:String)
    {
        try
        {
            LuaL.dofile(lua, Paths.luaScript(script, library));
        }
        catch(e:Dynamic)
        {
            trace("Lua error in " + script + ": " + e);
        }
    }

    inline public function close()
        if (lua != null)
        {
            LuaL.close(lua);
            lua = null;
        }
}