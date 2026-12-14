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

class Mandlebrot {
    
}