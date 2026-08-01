using System;

namespace msdfgen
{
	/// Linear transformation of signed distance values.
	[CRepr]
	public struct DistanceMapping
	{
		private double mScale;
		private double mTranslate;

		/// Identity mapping.
		public this()
		{
			mScale = 1;
			mTranslate = 0;
		}

		/// Maps the given range to [0, 1].
		public this(msdfgen.Range range)
		{
			mScale = 1.0 / (range.Upper - range.Lower);
			mTranslate = -range.Lower;
		}

		public double Map(double d)
		{
			return mScale * (d + mTranslate);
		}
	}
}
