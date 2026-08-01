using System;
using FreeType;
using System.Diagnostics;

namespace msdfgen
{
	[CRepr]
	enum FontCoordinateScaling
	{
	    /// The coordinates are kept as the integer values native to the font file
	    FONT_SCALING_NONE,
	    /// The coordinates will be normalized to the em size, i.e. 1 = 1 em
	    FONT_SCALING_EM_NORMALIZED,
	    /// The incorrect legacy version that was in effect before version 1.12, coordinate values are divided by 64 - DO NOT USE - for backwards compatibility only
	    FONT_SCALING_LEGACY
	}

	class msdfgen
	{
		[CLink]
		private static extern bool msdfgen_loadGlyph(Shape **output, FT_Face *font, uint32 glyphIndex, FontCoordinateScaling fontCoordinateScaling, double *advance);

		[CLink]
		private static extern void msdfgen_destroyShape(Shape *shape);

		[CLink]
		private static extern void msdfgen_generateMSDF([MangleConst] Bitmap<float, const 3> *output, [MangleConst] Shape *shape, [MangleConst] SDFTransformation *transformation, [MangleConst] MSDFGeneratorConfig *config);

		[CLink]
		private static extern void msdfgen_generateSDF([MangleConst] Bitmap<float, const 1> *output, [MangleConst] Shape *shape, [MangleConst] SDFTransformation *transformation, [MangleConst] GeneratorConfig *config);

		[CLink]
		private static extern uint msdfgen_SizeOfShape;
		
		[CLink]
		private static extern void msdfgen_edgeColoringSimple(Shape* shape, double angleThreshold, uint64 seed);
		
		[CLink]
		private static extern bool msdfgen_resolveShapeGeometry(Shape* shape);

		public static bool LoadGlyph(out Shape* shape, ref FT_Face font, uint32 glyphIndex, FontCoordinateScaling fontCoordinateScaling, out double advance)
		{
			shape = null;
			advance = ?;

#unwarn
			return msdfgen_loadGlyph(&shape, &font, glyphIndex, fontCoordinateScaling, &advance);
		}

		public static void DestroyShape(Shape* shape)
		{
			msdfgen_destroyShape(shape);
		}

		public static void GenerateMSDF(in Bitmap<float, const 3> output, Shape* shape, in SDFTransformation transformation, in MSDFGeneratorConfig config)
		{
#unwarn
			msdfgen_generateMSDF(&output, shape, &transformation, &config);
		}

		public static void GenerateSDF(in Bitmap<float, const 1> output, Shape* shape, in SDFTransformation transformation, in GeneratorConfig config)
		{
#unwarn
			msdfgen_generateSDF(&output, shape, &transformation, &config);
		}

		public static void EdgeColoringSimple(Shape* shape, double angleThreshold, uint64 seed = 0)
		{
#unwarn
			msdfgen_edgeColoringSimple(shape, angleThreshold, seed);
		}

		public static bool ResolveShapeGeometry(Shape* shape)
		{
#unwarn
			return msdfgen_resolveShapeGeometry(shape);
		}
	}
}