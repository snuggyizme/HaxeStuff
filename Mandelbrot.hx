@:forward(re, im)
abstract Complex({re: Float, im: Float}) {
	public inline function new(re: Float, im: Float) : Void {
		this = {re: re, im: im};
	}

	@:op(A + B)
	public inline function add(other: Complex) : Complex {
		return new Complex(this.re + other.re, this.im + other.im);
	}

	@:op(A * B)
	public inline function mult(other: Complex) : Complex {
		return new Complex(
			this.re * other.re - this.im * other.im,
			this.re * other.im + this.im * other.re,
		);
	}
}

class Mandelbrot {
	static inline var CHARS: String = ".:+=&@#";

	public static function main() : Void {
		var args: Array<String> = Sys.args();

		var width: Int = ( args.length > 0 && Std.parseInt(args[0]) != null ) ? Std.parseInt(args[0]) : 80;
		var height: Int = ( args.length > 1 && Std.parseInt(args[1]) != null ) ? Std.parseInt(args[1]) : 40;
		var maxIterations: Int = ( args.length > 2 && Std.parseInt(args[2]) != null ) ? Std.parseInt(args[2]) : 10;

		var charCount: Int = CHARS.length;

		var spanX: Float = 3.5;
		var spanY: Float = 2.0;

		for (py in 0...height) {
			var line: String = "";

			var y: Float = (py / height - 0.5) * spanY;

			for (px in 0...width) {
				var x = (px / width - 0.5) * spanX;

				var c = new Complex(x, y);
				var iterations: Int = iterate(c, maxIterations);
				var fraction: Float = iterations / maxIterations;

				var char: String = CHARS.charAt(Std.int(fraction * (charCount - 1)));
				line += char;
			}

			Sys.println(line);
		}
	}

	public static function iterate(c: Complex, maxIterations: Int) : Int {
		var z = new Complex(0, 0);
		for (i in 0...maxIterations) {
			z = z * z + c;

			if ((z.re * z.re + z.im * z.im) > 4) {
				return i;
			}
		}
		return maxIterations;
	}

}