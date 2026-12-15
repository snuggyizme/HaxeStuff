import hxd.res.DefaultFont;

class Main extends hxd.App {
	static function main() : Void {
		new Main();
	}

	var count: Int = 4000;
	var balls: Array<Ball> = [];
	var label: h2d.Text;

	override function init() : Void {
		engine.backgroundColor = 0x000000;
		s2d.scaleMode = LetterBox(800, 600);
		// hxd.Window.getInstance().vsync = false;

		// Make all balls
		for (i in 0...count) {
			var ball = new Ball(s2d);
			ball.init();

			balls.push(ball);
		}

		// Fps counter
		var font: h2d.Font = DefaultFont.get().clone();
		font.resizeTo(32);
		label = new h2d.Text(font, s2d);
		label.textAlign = Center;
		label.setPosition(400, 30);
	}

	override function update(delta: Float) : Void {
		for (ball in balls) {
			ball.update(delta);
		}

		var fps: Float = Utils.snapped(hxd.Timer.fps(), 1);
		label.text = 'FPS: $fps';
	}
}