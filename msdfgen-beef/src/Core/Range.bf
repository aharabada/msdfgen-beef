using System;

namespace msdfgen
{
	/// Represents the range between two real values.
	[CRepr]
	public struct Range : this(double Lower, double Upper)
	{
		/// Creates a symmetric range: [-symmetricalWidth/2, +symmetricalWidth/2]
		public this(double symmetricalWidth = 0.0)
		{
			Lower = -0.5 * symmetricalWidth;
			Upper = 0.5 * symmetricalWidth;
		}

		public static msdfgen.Range operator +(msdfgen.Range a, msdfgen.Range b)
		{
			return .(a.Lower + b.Lower, a.Upper + b.Upper);
		}

		public void operator *=(double factor) mut
		{
			Upper *= factor;
			Lower *= factor;
		}

		public void operator /=(double factor) mut
		{
			Upper /= factor;
			Lower /= factor;
		}

		public static msdfgen.Range operator *(double factor, msdfgen.Range range)
		{
			return .(factor * range.Lower, factor * range.Upper);
		}

		public static msdfgen.Range operator *(msdfgen.Range range, double factor)
		{
			return .(range.Lower * factor, range.Upper * factor);
		}

		public static msdfgen.Range operator /(msdfgen.Range range, double factor)
		{
			return .(range.Lower / factor, range.Upper / factor);
		}
	}
}
