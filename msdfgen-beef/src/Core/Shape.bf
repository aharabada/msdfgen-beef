using System;

namespace msdfgen
{
	[CRepr]
	public struct Shape;

	public extension Shape
	{
		[CRepr]
		public struct Bounds
		{
			public double Left;
			public double Bottom;
			public double Right;
			public double Top;
		}

		/*public void Normalize() mut
		{
			msdfgen_shape_normalize(&this);
		}

		public bool Validate() mut
		{
			return msdfgen_shape_validate(&this);
		}

		public bool ReverseIfNeeded(in Bounds bounds) mut
		{
#unwarn
			return msdfgen_shape_reverseIfNeeded(&this, &bounds);
		}

		public Bounds GetBounds() mut => msdfgen_shape_getBounds(&this);

		public void OrientContours() mut => msdfgen_shape_orientContours(&this);
		*/

		public static void Normalize(Shape* shape)
		{
			msdfgen_shape_normalize(shape);
		}

		public static bool Validate(Shape* shape)
		{
			return msdfgen_shape_validate(shape);
		}

		public static bool ReverseIfNeeded(Shape* shape, in Bounds bounds)
		{
#unwarn
			return msdfgen_shape_reverseIfNeeded(shape, &bounds);
		}

		public static Bounds GetBounds(Shape* shape) => msdfgen_shape_getBounds(shape);

		public static void OrientContours(Shape* shape) => msdfgen_shape_orientContours(shape);

		public static void BoundMiters(Shape* shape, ref double xMin, ref double xMax, ref double yMin, ref double yMax, double border, double miterLimit, int32 polarity)
		{
			msdfgen_shape_boundMiters(shape, ref xMin, ref xMax, ref yMin, ref yMax, border, miterLimit, polarity);
		}

		[CLink]
		private static extern void msdfgen_shape_normalize(Shape* shape);

		[CLink]
		private static extern Bounds msdfgen_shape_getBounds(Shape* shape);

		[CLink]
		private static extern bool msdfgen_shape_validate(Shape* shape);
		
		[CLink]
		private static extern bool msdfgen_shape_reverseIfNeeded(Shape* shape, Bounds* bounds);

		[CLink]
		private static extern void msdfgen_shape_orientContours(Shape* shape);

		[CLink]
		private static extern void msdfgen_shape_boundMiters(Shape* shape, ref double xMin, ref double xMax, ref double yMin, ref double yMax, double border, double miterLimit, int32 polarity);
	}
}
