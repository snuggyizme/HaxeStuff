import h2d.col.Point;

class Ball extends h2d.Graphics {
	final COLOURS: Array<Int> = [
		0xFF0000, 0xFFF000, 0x0000FF,
		0xFFA500, 0x008000, 0x800080,
	];

	public function new(parent: h2d.Object) : Void {
		super(parent);
	}

	var radius: Float = 5;
	var position: Point;
	var velocity: Point;
	var accel: Point = new Point(0, 140);

	public function init() : Void {
		beginFill(COLOURS[Std.random(COLOURS.length)]);
		drawCircle(0, 0, radius);
		endFill();

		position = new Point(400, 300);
		velocity = new Point(Utils.randint(-200, 200), Utils.randint(-50, 100));
	}

	public function update(delta: Float) : Void {
		velocity += accel * delta;
		position += velocity * delta;

		var dampen: Bool = false;

		if ( position.x <= (0 + radius) ) {
			position.x = 25;
			velocity.x = Math.abs(velocity.x);
			dampen = true;
		}
		if ( position.x >= (800 - radius) ) {
			position.x = 775;
			velocity.x = Math.abs(velocity.x) * -1.0;
			dampen = true;
		}
		if ( position.y <= (0 + radius) ) {
			position.y = 25;
			velocity.y = Math.abs(velocity.y);
			dampen = true;
		}
		if ( position.y >= (600 - radius) ) {
			position.y = 575;
			velocity.y = Math.abs(velocity.y) * -1.0;
			dampen = true;
		}

		if ( dampen ) {
			velocity *= 0.95;
		}

		// Set position ( keep last ! )
		x = position.x; y = position.y;
	}
}