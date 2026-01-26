package scripting.lua;

import scripting.lua.BambiLua;

import flixel.FlxSprite;

#if LUA_ALLOWED

class LuaCallbacks
{
    public static var sprites:Map<String, FlxSprite> = new Map();

    public static function addCallbacks(lua:BambiLua)
    {
        lua.addCallback('makeLuaSprite', function(key:String, x:Int = 0, y:Int = 0)
        {
            if (sprites.exists(key))
            {
                trace('Lua sprite "$key" already exists!');
                return;
            }
            var spr = new FlxSprite(x, y);
            sprites.set(key, spr);
        });
        lua.addCallback('addLuaSprite', function(key:String)
        {
            if (sprites.exists(key))
                PlayState.instance.add(sprites.get(key));
            else
                trace('Tried to add a null sprite of key $key!!');
        });

        lua.addCallback('loadGraphic', function(key:String, image:String)
        {
            if (sprites.exists(key))
                sprites.get(key).loadGraphic(Paths.image(image));
        });

        lua.addCallback('screenCenter', function(key:String, centerMode:String = 'xy')
        {
            if (sprites.exists(key))
            {
                centerMode = centerMode.toLowerCase().trim();

                switch (centerMode)
                {
                    case 'x':
                        sprites.get(key).screenCenter(X);

                    case 'y':
                        sprites.get(key).screenCenter(Y);

                    default:
                        sprites.get(key).screenCenter();
                }
            }
        });
    }
}
#end