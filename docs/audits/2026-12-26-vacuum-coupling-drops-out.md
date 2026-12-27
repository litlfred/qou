# Can topology or the equation for A fix the gravitational coupling? (2026-12-26)

Follows `prop:gravitational-coupling-scale`, which leaves κ/c open: the action is κ⁻¹∫R_θ + ∫(1 + c|f|)f², with c > 0, and in
contact dimension 3 its trace equation is R_θ = κc|f|³, which is R_θ = κ|f|³ for the paper's c = 1. Measured G is not used.

## Answer

**No.** `prop:gravity-trace-equation-dim3` varies the contact form θ and holds the connection A fixed. If A is varied too, and there is no matter:

- **contact dimension 3:** the equation of A forces f = 0, so the trace equation becomes R_θ = 0 and κ drops out;
- **contact dimension 5:** the equation of A forces the weight q(p) to be 1, so c drops out. κ stays, and it is again a scale.

Lean for the algebra: `QOU/Gravity/VacuumCouplingDropsOut.lean`. What is argued by hand is listed at the end.

**Scope.** Only contact dimensions 3 and 5 are treated. A is varied freely. `def:q-yang-mills-levi` calls A an instanton connection. The results also hold if that means
that the anti-self-dual part of F_A|_H vanishes, because the only variations needed are δA = hθ, with δF_A|_H = h dθ self-dual. If F_A is also required to vanish on the
Reeb field, this argument does not give them.

## Contact dimension 3

Write F_A = f dθ on the contact planes H. The density (1 + c|f|) f² has derivative g = f (2 + 3c|f|). The variation δA = hθ gives δf = h, so g = 0 at every
point, and since c > 0 this means f = 0 (`curvature_eq_zero_iff`). The same holds when f takes values in su(2). The trace equation then reads R_θ = 0 for every κ (`coupling_drops_out`).

**Where this has no solution.** R_θ = 0 cannot hold in a conformal class that contains a contact form θ₀ with R of one strict sign: for θ = u²θ₀ the Jerison–Lee law would
give 4Δ_b u + R_{θ₀}u = 0, and integrating over the compact manifold, ∫ R_{θ₀}u = 0 with u > 0. This excludes the standard structure on the Hopf bundle S³ → S² (R > 0) and, on the
unit tangent bundle of Bring's surface, the Boothby–Wang form with the CR structure lifted from the surface (R < 0).

**Where it has one.** The same unit tangent bundle carries the Liouville form of `bring-cone-link-unit-tangent-bundle`. With the CR structure in which the fibre rotation and the
horizontal field orthogonal to the geodesic field are orthonormal, its Webster curvature is 0 (hyperbolic metric of curvature −1). With a flat A this solves both equations for every κ.

## Contact dimension 5

The variations δA = hθ give ⟨G, L_θ⟩ = 0, where G is the derivative of (1 + w)|F⁺|² in F⁺ and w = |⟨L_θ, F⁺⟩|. Where w > 0 this pairing is non-zero with the sign of
⟨L_θ, F⁺⟩, so w = 0 everywhere (`levi_overlap_eq_zero`). At w = 0 the functional has a corner, and "critical" is read as: zero lies between the one-sided derivatives.
The condition then contains no c: any other variation can be corrected by some hθ so that it leaves
the overlap unchanged to first order. **So on solutions without matter the weight q(p) = 1 + |⟨L_θ, F⁺⟩| of `def:q-yang-mills-levi` equals 1.**

F⁺ itself need not vanish. Under θ ↦ uθ the CR Yamabe term becomes ∫ (3|d_b u|² + R_θ u²), the term ∫|F⁺|² becomes ∫ u|F⁺|², and the weighted term does not change. So the trace equation is

    R_θ = −(κ/2) |F⁺|².

The source is the unweighted term here, and the weight in dimension 3. The equation is kept by θ ↦ μθ with κ ↦ μκ (`trace_dim5_rescale_iff`), so κ sets the unit of
θ and has no value by itself. There are solutions with F⁺ ≠ 0: take the circle bundle with dθ = ω₁ + ω₂ over Σ₁ × E, with E = ℂ/ℤ[i] and Σ₁ a surface of genus at least 2 that is a
branched cover of ℂ/ℤ[i], and F the real part of the product of the two pulled-back forms dz, scaled to integral periods. F is self-dual and orthogonal to dθ, and the trace equation is a Poisson equation on Σ₁, solvable when κ > 0 matches the flux and the size.

## If A is restricted, contact dimension 3

On a circle bundle over a surface with Euler characteristic χ, Euler number of size e, Reeb circle of length ℓ and uniform fields, R_θ = 2πχ/(ℓe). This uses the normalisation in
which S³ with ℓ = 2π has R = 2, which matches the CR Yamabe constant 4π of the three-sphere (Jerison–Lee). With c = 1:

| Restriction on A | f | κ |
|---|---|---|
| pulled back from the surface, flux n ≠ 0 | 2πn/(ℓe) | χ e² (ℓ/2π)² / \|n\|³ |
| phase 2πt ≠ 0 held fixed on every Reeb circle, no further flux from the surface | 2πt/ℓ | (χ/e) (ℓ/2π)² / \|t\|³ |

The first row is `bundle_coupling_iff`. With both a phase and a flux m from the surface, t is replaced by t + m/e. In every case ℓ is free, so κ is still a scale.

**With ℓ = 2π**, as for a Reeb field that generates a circle action, the rows give numbers, but different ones. On S³: 2/|n|³, or, with the phase 2π/[2]_q
that `def:reeb-bundle` gives to its connection, 2 [2]_q³. Both lie in ℚ(q). Neither is a derivation. The second needs at least five choices that no definition on main makes: that this
connection is the A of the action, that t is 1/[2]_q and not 1/[2]_q plus a whole number, that A varies only with its phase held fixed, that
the solution, not only the variation, has ℓ = 2π, and that the gravity term is the total Webster curvature.

If instead ℓ = 2π on every fibre is imposed on the variation, the equation holds only up to a function λ on the surface, R_θ = κc|f|³ + λ, and uniform fields solve it for every κ.

## What would change this

A matter current with charge along the Reeb field. In dimension 3, f (2 + 3c|f|) = ρ with ρ the charge density, so f is non-zero exactly where the charge is, and κ
enters the trace equation. The matter term may also bring its own source. `def:q-yang-mills-levi` has no matter term, so the next question is which charged matter term the paper's own action supplies.

## Not in Lean

The equations of A in both dimensions, the scope paragraph, the su(2) case, the corner, the no-solution argument, the Liouville and Σ₁ × E examples, the trace equation of dimension 5 and the scaling weights in it, the values of R_θ and f on
circle bundles, that the restricted connections are critical, the second row of the table, the numbers on S³, and the remark on imposing ℓ = 2π. Two independent reviews checked the note; both led to corrections, which are included.

## Literature

- D. Jerison and J. M. Lee, *The Yamabe problem on CR manifolds*, J. Differential Geom. 25 (1987): the transformation law and the constant for the sphere.
