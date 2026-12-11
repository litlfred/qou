# Preregistration: the q-spiral rule for the facet split (beans qou-bgho, qou-fvb0, qou-l7dt)

Written 2026-12-04 ~00:50Z, before any probe for this thread was run.

## Setting
Facet triangle a,b,c of the chiral q-tetrahedron, side conductances c(ab)=1, c(bc)=q, c(ca)=q⁻¹, read as κ·cot of the
opposite angle (cot C ∝ 1, cot A ∝ q, cot B ∝ q⁻¹; normalised x=cot A, y=cot B, z=cot C with xy+yz+zx=1, s = q+1+q⁻¹).
"q-spiral rule": from each corner draw an equiangular (logarithmic) spiral that leaves the corner along the next side
(a→b, b→c, c→a), all three with the SAME pitch angle ω (angle between the tangent and the radius to the centre) and the
same centre.

## Predictions (derived by hand before computing)
S1. Three such spirals share a centre iff the cevians from each corner make the same angle ω with the next side
    (trig Ceva with equal offsets). The equal-offset Ceva cubic factors as (w − (x+y+z))(w² + 1) in w = cot ω, so the
    real solution is unique: cot ω = cot A + cot B + cot C (the classical Brocard angle), centre = a Brocard point.
S2. For the chiral facet, cot ω = √(q + 1 + q⁻¹) exactly; ω = 30° at q = 1. The per-turn contraction of the spiral is
    exp(2π cot ω), fixed by q; it is NOT a free ratio and is not q.
S3. The Brocard point is not the orthocentre (the ruled q-barycentre) for q ≠ 1; at q = 1 all centres coincide.
S4. Using the Brocard centre in the cotangent split: Kron reduction still exact, area split still exact; each old side
    gets child conductance −(parent conductance of a cyclically adjacent side), so all three old sides are negative
    (no change to the sign problem).
S5. Bar involution q ↦ q⁻¹ maps the facet to its mirror image and swaps the two Brocard points; ω is bar-invariant.
S6 (alternative C, exploratory). The flipped √3 mesh at the q-barycentre has a positivity threshold q* in (1.1, 2);
    I predict q* is a root of a polynomial in q with small integer coefficients (no closed form predicted).

Fail criteria: any of S1–S5 with nonzero residual at 60 digits at q ∈ {1, 11/10, 2, 3}.
