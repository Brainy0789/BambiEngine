package scripting.lua;

import scripting.lua.BambiLua;

/**
 * Class to make managing multiple BambiLua instances easy.
 */
class LuaManager
{
    /**
     * a map containing all bambiLua instances
     */
    #if LUA
    public static var bambiLuas:Map<String, BambiLua> = new Map();
    #else
    public static var bambiLuas:Map<String, Dynamic> = new Map();
    #end

    /**
     * Easy way to add an instance of BambiLua to the bambiLua map
     * @param id - id of instance to add 
     */
    inline public static function addInstance(id:String):Void
    {
        #if LUA_ALLOWED
        bambiLuas.set(id, new BambiLua());
        #end
    }

    /**
     * Easy way to destroy an instance of BambiLua from the bambiLua map
     * @param id - id of instance to destroy 
     */
    inline public static function destroyInstance(id:String):Void
    {
        if (bambiLuas.exists(id))
        {
            bambiLuas.get(id).close();
            bambiLuas.remove(id);
        }
        else trace('bambiLua instance of key $id does not exist to be destroyed!');
    }

    /**
     * Simple function to reset the bambiLuas map
     */
    inline public static function flushInstances():Void
    {
        for (lua in bambiLuas)
            lua.close();
        bambiLuas = new Map();
    }

    public static function triggerAll(func:String, ?args:Array<Dynamic>):Void
    {
        #if LUA_ALLOWED
        for (id => lua in bambiLuas)
        {
            if (lua.hasFunction(func))
                returns.set(id, lua.call(func, args));
        }
        return returns;
        #end
    }

    /**
     * Simply get an instance of BambiLua for use
     * @param id - id of instance to get 
     * @return BambiLua
     */
    inline public static function getInstance(id:String)#if LUA_ALLOWED :BambiLua #else :Dynamic #end
    {
        if (bambiLuas.exists(id))
            return bambiLuas.get(id);
        else
            return null;
    }

    /**
     * Execute a script from an instance of BambiLua
     * @param id - ID to execute from
     * @param script - script name
     * @param parent - parent folder
     * @return Dynamic
     */
    inline public static function executeFromInstance(id:String, script:String, ?parent:String):Dynamic
    {
        #if LUA_ALLOWED
        if (bambiLuas.exists(id))
            return getInstance(id).execute(script, parent);
        #end
        return null;
    }

    public function createMap(path:String, ?parent:String)
    {
        #if LUA_ALLOWED
        for (lua in BambiLua.getLuasFromPath(path, parent))
        {
            addInstance(lua);
        }
        #end
    }
}
