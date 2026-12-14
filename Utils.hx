class Utils {
	public static function snappedf(n: Float, increment: Float) : Float {
		return Math.round(n / increment) * increment;
	}
	public static function snapped(n: Float, increment: Float) : Int {
		return Std.int(snappedf(n, increment));
	}
}