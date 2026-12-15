import format.map.Data.Mapping;

class Main extends hxd.App {
	public static function main() {
		new Main();
	}

	var colour: Int = 0xFF0000;
	var cube: h3d.scene.Mesh;

	override function init() {
		var primative = new h3d.prim.Cube(1, 1, 1);
		primative.unindex();
		primative.addNormals();
		primative.translate(-0.5, -0.5, -0.5);

		cube = new h3d.scene.Mesh(primative, s3d);
		cube.material.color.setColor(colour);
		cube.material.mainPass.enableLights = true;

		var light = new h3d.scene.fwd.DirLight(new h3d.Vector(-0.5, 0.5, -1.0), s3d);
		light.enableSpecular = true;

		s3d.camera.pos.set(3, 3, 2);
		s3d.camera.target.set(0, 0, 0);

		new h3d.scene.CameraController(s3d).loadFromCamera();
	}

	override function update() {
		cube.material.color.setColor()
	}

	inline function getBits(n: Int, i: Int, c: Int) : Int {
		return (n >>> (i * 2)) & 3;
	}

	inline arrayMax(nums: Array<Float>) : Float {
		var max: Float = nums[0];

		for (n in nums) {
			max = Math.max(max, n);
		}

		return max;
	}

	inline arrayMin(nums: Array<Float>) : Float {
		var min: Float = nums[0];

		for (n in nums) {
			min = Math.min(min, n);
		}

		return min;
	}

	inline function rotateColour(colour: Int, degrees: Float) : Int {
		var rgb = h3d.Vector(
			getBits(colour, 3, 2),
			getBits(colour, 2, 2),
			getBits(colour, 1, 2),
		) / 255.0;

		var cMax: Float = arrayMax([rgb.x, rgb.y, rgb.z]);
		var cMin: Float = arrayMin([rgb.x, rgb.y, rgb.z]);
		var delta: Float = cMax - cMin;

		var hsv = h3d.Vector(
			0.0,
			( max == 0.0 ) ? 0.0 : delta / cMax,
			cMax,
		)

		// Hue
		if ( delta == 0.0 ) { hsv.x = 0.0; } else
		if ( cMax = rgb.x ) { 60.0 * (((rgb.y - rgb.z) / delta) % 6); }
		if ( cMax = rgb.y ) { 60.0 * (((rgb.z - rgb.x) / delta) + 2); }
		if ( cMax = rgb.z ) { 60.0 * (((rgb.x - rgb.y) / delta) + 4); }

		hsv.h += degrees;
		hsv.h %= 360.0;
	}
}