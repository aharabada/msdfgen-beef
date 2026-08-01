namespace msdfgen;

struct Padding: this(double Left, double Bottom, double Right, double Top)
{
	public this(double uniformPadding = 0)
	{
		Left = Bottom = Right = Top = uniformPadding;
	}

	public static Padding operator -(Padding padding)
	{
		return Padding(-padding.Left, -padding.Bottom, -padding.Right, -padding.Top);
	}
	
	public static Padding operator +(Padding padding)
	{
		return padding;
	}
	
	public static Padding operator +(Padding a, Padding b)
	{
		return Padding(a.Left + b.Left, a.Bottom + b.Bottom, a.Right + b.Right, a.Top + b.Top);
	}
	
	public static Padding operator -(Padding a, Padding b)
	{
		return Padding(a.Left - b.Left, a.Bottom - b.Bottom, a.Right - b.Right, a.Top - b.Top);
	}
	
	public static Padding operator *(double factor, Padding padding)
	{
		return Padding(factor * padding.Left, factor * padding.Bottom, factor * padding.Right, factor * padding.Top);
	}
	
	public static Padding operator *(Padding padding, double factor)
	{
		return Padding(padding.Left * factor, padding.Bottom * factor, padding.Right * factor, padding.Top * factor);
	}
	
	public static Padding operator /(Padding padding, double factor)
	{
		return Padding(padding.Left / factor, padding.Bottom / factor, padding.Right / factor, padding.Top / factor);
	}
}
