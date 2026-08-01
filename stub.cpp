#include "stub.h"

void msdfgen_generateSDF(const BitmapRef<float, 1> *output, const Shape *shape, const SDFTransformation *transformation, const GeneratorConfig *config)
{
    generateSDF(*output, *shape, *transformation, *config);
}

void msdfgen_generateMSDF(const BitmapRef<float, 3> *output, const Shape *shape, const SDFTransformation *transformation, const MSDFGeneratorConfig *config)
{
    generateMSDF(*output, *shape, *transformation, *config);
}

bool msdfgen_loadGlyph(Shape **output, FontHandle *font, GlyphIndex glyphIndex, FontCoordinateScaling coordinateScaling, double *advance)
{
    *output = new Shape();
    *advance = 0.0;
	
    return loadGlyph(**output, font, glyphIndex, coordinateScaling, advance);
}

void msdfgen_destroyShape(Shape *shape)
{
    delete shape;
}

void msdfgen_shape_normalize(Shape *shape)
{
    shape->normalize();
}

void msdfgen_edgeColoringSimple(Shape *shape, double angleThreshold, unsigned long long seed)
{
    edgeColoringSimple(*shape, angleThreshold, seed);
}

Shape::Bounds msdfgen_shape_getBounds(Shape *shape)
{
    return shape->getBounds();
}

bool msdfgen_shape_validate(Shape* shape)
{
    return shape->validate();
}

bool msdfgen_shape_reverseIfNeeded(Shape* shape, Shape::Bounds* bounds)
{
    // Determine if shape is winded incorrectly and reverse it in that case
    msdfgen::Point2 outerPoint(bounds->l - (bounds->r - bounds->l) - 1, bounds->b - (bounds->t - bounds->b) - 1);
    if (msdfgen::SimpleTrueShapeDistanceFinder::oneShotDistance(*shape, outerPoint) > 0)
    {
        for (msdfgen::Contour& contour : shape->contours)
            contour.reverse();

        return true;
    }

    return false;
}

void msdfgen_shape_orientContours(Shape* shape)
{
    shape->orientContours();
}

void msdfgen_shape_boundMiters(Shape* shape, double& xMin, double& xMax, double& yMin, double& yMax, double border, double miterLimit, int polarity)
{
	shape->boundMiters(xMin, xMax, yMin, yMax, border, miterLimit, polarity);
}

bool msdfgen_resolveShapeGeometry(Shape* shape)
{
#ifdef MSDFGEN_USE_SKIA
    return msdfgen::resolveShapeGeometry(*shape);
#else
    (void)shape;
    return true;
#endif
}
