# Comparing circle likeness

[Collection index](README.md) · [Study workflow](study-workflow.md)

**Status:** Three justified comparison criteria; the ranking depends on the criterion.

## Choosing what circle like means
### Understanding the question
Compare a regular Reuleaux nine-sided curve, a regular seventeen-sided polygon, and an ellipse whose full axes have lengths 3 and 4. The problem explicitly allows more than one answer because “circle-like” depends on a criterion. A good answer defines a scale-invariant measure, computes it consistently, and interprets the result.

Use the centre of symmetry or rotational symmetry as the natural centre. The ellipse has semiaxes a = 2 and b = 3/2. Using 4 and 3 as semiaxes changes its size, but not the dimensionless comparisons below.

### Knowledge and how to master it
Trigonometry in regular polygons: derive the apothem R cos(π/n) from a right triangle. Find a chord length 2R sin(θ/2) from its central angle θ.

Area and perimeter: separate a circular sector from its isosceles triangle. Practice deriving the area of a circular segment rather than memorising it.

Normalization: multiplying every length by λ multiplies perimeter by λ and area by λ². Check that every proposed comparison is unchanged by this scaling.

Mastery check: explain why raw perimeter or raw area alone cannot fairly rank three figures whose sizes have not been fixed.

### Three reasonable criteria
Radial ratio: the largest distance from the natural centre to the boundary divided by the smallest. A circle scores 1; smaller is better.

Width ratio: the largest width between parallel supporting lines divided by the smallest width. A circle scores 1; smaller is better. Constant width alone does not force a curve to be a circle.

Area-perimeter circularity: C = 4πA/P². A circle scores 1; in these examples, a larger score means closer to the circle's area-perimeter efficiency. Computing the values directly is enough for our comparison; no proof of the general isoperimetric inequality is needed here.

### The resulting comparison
| Figure | Radial ratio | Width ratio | Circularity |
| --- | --- | --- | --- |
| Reuleaux nine-sided curve | 1.031337 | 1 | 0.989721 |
| Regular seventeen-sided polygon | 1.017322 | 1.004284 | 0.988590 |
| Ellipse with axes 3 and 4 | 1.333333 | 1.333333 | 0.969659 |

The seventeen-sided polygon wins the radial comparison. The Reuleaux curve wins the width and area-perimeter comparisons. The ellipse ranks last under all three chosen measures, although it alone has a smooth boundary everywhere.

## Deriving the polygon and Reuleaux formulas
### Regular polygon
For a regular n-gon with circumradius R, the inradius is R cos(π/n), so the radial ratio is sec(π/n). Its area and perimeter are
$$
A=\frac n2R^2\sin\frac{2\pi}{n},\qquad P=2nR\sin\frac\pi n,\qquad C=\frac\pi{n\tan(\pi/n)}.
$$
For odd n, consider a support direction making angle α with a vertex radius, with 0 ≤ α ≤ π/n. The support point in the opposite direction is offset by π/n − α from its nearest vertex. Hence the width is
$$
w(\alpha)=R\left(\cos\alpha+\cos(\pi/n-\alpha)\right).
$$
Its maximum is 2R cos(π/(2n)), at α = π/(2n). Its minimum is R(1 + cos(π/n)), at an endpoint. Their ratio is sec(π/(2n)). Taking n = 17 gives the entries in the comparison table.

### Regular Reuleaux polygon
Let n be odd and let R be the circumradius of the underlying regular polygon. The radius of each boundary arc, also the constant width, is the longest vertex-to-vertex chord:
$$
w=2R\cos\frac{\pi}{2n}.
$$
For an edge joining two consecutive vertices, the arc centre is the opposite vertex. The arc lies outside that edge and inside the circle of radius R centred at the polygon centre. Its midpoint has radial distance w − R, while its endpoints have radial distance R. Rotational symmetry gives
$$
\frac{r_{\max}}{r_{\min}}=\frac R{w-R}=\frac1{2\cos(\pi/(2n))-1}.
$$
Each arc subtends angle π/n at its own centre. Adding n arc lengths gives P = πw. The enclosed area is the underlying polygon plus n circular segments:
$$
A=\frac n2R^2\sin\frac{2\pi}{n}+\frac n2w^2\left(\frac\pi n-\sin\frac\pi n\right).
$$
Substituting R = w/(2 cos(π/(2n))) and simplifying gives
$$
A=\frac{w^2}{2}\left(\pi-n\tan\frac{\pi}{2n}\right),\qquad C=2-\frac{2n}{\pi}\tan\frac{\pi}{2n}.
$$
For n = 9, these formulas give radial ratio 1.031337 and circularity 0.989721. Constant width gives width ratio exactly 1.

## The ellipse and the final argument
### Ellipse calculations
The radial extrema are its semiaxes, so the radial ratio is a/b = 4/3. Its support width in direction θ is
$$
w(\theta)=2\sqrt{a^2\cos^2\theta+b^2\sin^2\theta}.
$$
The largest width is 2a and the smallest is 2b, again giving 4/3. The area is A = πab = 3π.

A parametrisation is (a cos t, b sin t). The speed is the square root of a² sin²t + b² cos²t, so
$$
P=4\int_0^{\pi/2}\sqrt{4\sin^2t+\frac94\cos^2t}\,dt\approx11.05174608.
$$
Numerical quadrature then gives C ≈ 0.96965936. This decimal is a numerical evaluation of an exact integral, not an algebraic identity. The large gap from the other two circularity values makes the qualitative ranking robust.

### A model conclusion
“If circle-like means almost constant distance from the natural centre, I choose the regular seventeen-sided polygon: its radial ratio is about 1.0173, better than 1.0313 for the Reuleaux curve and 1.3333 for the ellipse. If instead I require almost constant supporting width, I choose the Reuleaux nine-sided curve, whose width is exactly constant. It also slightly wins the area-perimeter circularity comparison. Thus the choice depends on which geometric feature of a circle I want to preserve.”

This answers the question more precisely than saying that one figure “looks rounder.” It gives a reasonable interpretation and explains how changing that interpretation changes the answer.

### Checks and common mistakes
Do not assign the polygon width ratio sec(π/n) merely because that is its radial ratio. For an odd polygon, the opposite supporting vertices are offset; the width calculation is different.

Do not treat the Reuleaux curve as having constant curvature. Each arc has curvature 1/w, but the meeting points are corners. Constant width and smoothness are different features.

Do not rank by unnormalised area. The score C already removes the scale dependence.

### Mastery task
Derive the corresponding three quantities for a Reuleaux triangle and a regular hexagon. Identify exactly where the odd-polygon width derivation stops applying to the hexagon. Then explain why any ranking that privileges smoothness might prefer the ellipse despite the table above.
