package data.week;

typedef WeekData = {
    var weekName:String;
    var image:String;
    @:optional var banner:String;
    @:optional var render:String;
    @:optional var renderX:Int;
    @:optional var renderY:Int;
}

class Week
{
    public var name:String = 'Unknown Week';
    public var image:String = '';
    public var render:String;
    public var renderX:Int;
    public var renderY:Int;

    public static var weeks:Array<Week>;

    public static function pushWeek(file:String)
    {
        weeks.push(new Week(file));
    }

    public function new(file:String)
    {

    }
}