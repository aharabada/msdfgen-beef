using System;

namespace msdfgen
{
	/// A transformation from shape coordinates to pixel coordinates.
	[CRepr]
	public struct Projection
	{
		public double ScaleX, ScaleY;
		public double TranslationX, TranslationY;

		public this()
		{
			ScaleX = 1;
			ScaleY = 1;
			TranslationX = 0;
			TranslationY = 0;
		}

		public this(double scaleX, double scaleY, double translationX, double translationY)
		{
			ScaleX = scaleX;
			ScaleY = scaleY;
			TranslationX = translationX;
			TranslationY = translationY;
		}
	}
}
