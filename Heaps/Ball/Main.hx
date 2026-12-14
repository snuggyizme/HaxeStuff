class Main extends hxd.App {
	static function main() : Void {
		new Main();
	}

	var ball: Ball;

	override function init() : Void {
		engine.backgroundColor = 0x444444;
		ball = new Ball(s2d);
	}

	override function update(delta: Float) : Void {
		ball.update(delta);
	}
}