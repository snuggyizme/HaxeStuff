import h2d.col.Point;

class Ball extends h2d.Graphics {
	public function new(parent: h2d.Object) : Void {
		super(parent);

		beginFill(0xFFFFFF);
		drawCircle(0, 0, 25);
		endFill();
	}

	var position(get, set): Point;

	function get_position() : Point {
		return new Point(x, y);
	}
	function set_position(value: Point) : Point {
		x = value.x; y = value.y;
		return value;
	}

	var velocity: Point = new Point(200, 0);
	var accel: Point = new Point(0, 500);

	public function update(delta: Float) : Void {
		velocity += accel * delta;
		position += velocity * delta;
	}
}