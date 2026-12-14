class Utils {
	public static inline function randint(a: Int, b: Int, include: Bool = false) : Int {
		var min: Int = ( a < b ) ? a : b;
		var max: Int = ( a < b ) ? b : a;
		if ( include ) { max++; }

		return Std.random(max - min) + min;
	}
	public static inline function snappedf(value: Float, step: Float) : Float {
		if ( step == 0 ) { return value; }

		return Math.round(value / step) * step;
	}
	public static inline function snapped(value: Float, step: Int) : Int {
		return Std.int(snappedf(value, step));
	}
}