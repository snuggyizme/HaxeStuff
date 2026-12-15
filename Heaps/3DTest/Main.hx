import format.map.Data.Mapping;

typedef Rgb = { r: Float, g: Float, b: Float }

class Main extends hxd.App {
	public static function main() {
		new Main();
	}

	var colour: Rgb = toRGB(0xFF0000);
	var cube: h3d.scene.Mesh;

	override function init() : Void {
		var primative = new h3d.prim.Cube(1, 1, 1);
		primative.unindex();
		primative.addNormals();
		primative.translate(-0.5, -0.5, -0.5);

		cube = new h3d.scene.Mesh(primative, s3d);
		cube.material.color.setColor(fromRGB(colour));
		cube.material.mainPass.enableLights = true;

		var light = new h3d.scene.fwd.DirLight(new h3d.Vector(-0.5, 0.5, -1.0), s3d);
		light.enableSpecular = true;

		s3d.camera.pos.set(3, 3, 2);
		s3d.camera.target.set(0, 0, 0);

		new h3d.scene.CameraController(s3d).loadFromCamera();
	}

	override function update(delta: Float) : Void {
		colour = rotateColour(colour, 1.0);
		cube.material.color.setColor(fromRGB(colour));
	}

	inline function getBits(n: Int, i: Int, c: Int) : Int {
		var mask: Int = ( c == 32 ) ? -1 : (1 << c) - 1;
		return (n >>> i) & mask;
	}

	inline function arrayMax(nums: Array<Float>) : Float {
		var max: Float = nums[0];

		for (n in nums) {
			max = Math.max(max, n);
		}

		return max;
	}

	inline function arrayMin(nums: Array<Float>) : Float {
		var min: Float = nums[0];

		for (n in nums) {
			min = Math.min(min, n);
		}

		return min;
	}

	inline function toRGB(x: Int) : Rgb {
		var rgb: Rgb = {
			r: getBits(x, 16, 8) / 255.0,
			g: getBits(x, 8, 8) / 255.0,
			b: getBits(x, 0, 8) / 255.0,
		};
		return rgb;
	}

	inline function fromRGB(x: Rgb) : Int {
		return (Std.int(x.r * 255.0) << 16) + (Std.int(x.g * 255.0) << 8) + Std.int(x.b * 255.0);
	}

	function rotateColour(rgb: Rgb, degrees: Float) : Rgb {
		// To HSV: Helpers
		var cMax: Float = arrayMax([rgb.r, rgb.g, rgb.b]);
		var cMin: Float = arrayMin([rgb.r, rgb.g, rgb.b]);
		var delta: Float = cMax - cMin;

		// To HSV: Saturation and Value
		var hsv = {
			h: 0.0,
			s: ( cMax == 0.0 ) ? 0.0 : delta / cMax,
			v: cMax,
		};

		// To HSV: Hue
		if ( delta == 0.0 ) { hsv.h = 0.0; } else
		if ( cMax == rgb.r ) { hsv.h = 60.0 * (((rgb.g - rgb.b) / delta) % 6); } else
		if ( cMax == rgb.g ) { hsv.h = 60.0 * (((rgb.b - rgb.r) / delta) + 2); } else
		if ( cMax == rgb.b ) { hsv.h = 60.0 * (((rgb.r - rgb.g) / delta) + 4); }

		// Rotate
		hsv.h += degrees;
		hsv.h = ((hsv.h % 360.0) + 360.0) % 360.0;

		// To RGB: Helpers
		var chroma: Float =	hsv.s * hsv.v;
		var x: Float = chroma * (1.0 - Math.abs(((hsv.h / 60.0) % 2) - 1));
		var m: Float = hsv.v - chroma;

		var a: Array<Float> = switch (Std.int(hsv.h / 60) % 6) {
			case 5: [chroma, 0.0, x];
			case 0: [chroma, x, 0.0];
			case 1: [x, chroma, 0.0];
			case 2: [0.0, chroma, x];
			case 3: [0.0, x, chroma];
			case 4: [x, 0.0, chroma];
			default: [];
		};

		var newRGB: Rgb = { r: a[0] + m, g: a[1] + m, b: a[2] + m };

		return newRGB;
	}
}