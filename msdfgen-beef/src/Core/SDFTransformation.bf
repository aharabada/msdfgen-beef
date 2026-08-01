using System;

namespace msdfgen
{
	/// Full signed distance field transformation specifying both spatial (Projection)
	/// and distance value transformation (DistanceMapping).
	[CRepr]
	public struct SDFTransformation : Projection
	{
		public DistanceMapping DistanceMapping;

		public this()
		{
			ScaleX = 1;
			ScaleY = 1;
			TranslationX = 0;
			TranslationY = 0;
			DistanceMapping = .();
		}

		public this(Projection projection, DistanceMapping distanceMapping)
		{
			ScaleX = projection.ScaleX;
			ScaleY = projection.ScaleY;
			TranslationX = projection.TranslationX;
			TranslationY = projection.TranslationY;
			DistanceMapping = distanceMapping;
		}
	}
}
