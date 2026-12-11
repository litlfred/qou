import QOU.Transcendental.QCalculus.RogersDilogInflection.RogersL2HalfEqZero

/-
# The trefoil's flat shape `z = 1/2` is an inflection point of the Rogers dilogarithm

**The `H(q₀)` coloring-map derivation, structural core.** The deuteron `σ₁³` closure is the trefoil
`T(2,3)` — a torus knot with a *flat* (degenerate, real) ideal-triangulation shape `z = 1/2`
(SnapPy; `deuteron_octahedral_gluing_probe.py`). The μ₀ −9% binding closure needs the **bar-even**
(order `h² = (q−q⁻¹)²`) coefficient `g₂ ≈ 1.0087`. This file records *why the single-tetrahedron
shape deformation cannot supply it*.

The single-tetrahedron binding amplitude is the **Rogers dilogarithm** `L(z) = Li₂(z) + ½·log z·
log(1−z)` (the real phase of the octahedral state integral; the imaginary/volume side vanishes on
the flat shape). Its second derivative has the elementary closed form

  `L''(z) = −½·( log z / (1−z)² − log(1−z) / z² )`

(using `Li₂'(z) = −log(1−z)/z`, a standard dilogarithm identity — `-- Ref:` below; the `Li₂` values
themselves never enter, only its elementary derivative). The bracket is **antisymmetric under the
Abel reflection `z ↦ 1−z`**, whose fixed point is `z = 1/2`; hence `L''(1/2) = 0`: the flat trefoil
shape is an **inflection point**. Consequently the leading (second-order) bar-even correction from
deforming the single shape modulus vanishes identically, and `g₂` must instead come from the
**pairwise `e₂` coupling** of the four octahedral tetrahedra (`FourDilogFirstOrder.e2`), not from the
single modulus. Scope-(a): this prunes the single-modulus route; it does not exclude the octahedral
`e₂` route.

§7c: archimedean (`Real.log`, ordering) ⇒ base ring is `ℝ`, placed after the substrate wall.

The earlier steps of this file are a chain of modules under `RogersDilogInflection/`, one
archimedean step each (issue #12834).

Archimedean step: T1 rogersL2Bracket_half_eq_zero
-/

namespace QOU.MassTheory

open Real

/-- **The inflection is forced by the reflection symmetry.** The bracket vanishes at the fixed point
`z = 1/2` of `z ↦ 1−z` because it is antisymmetric there (`B(1/2) = B(1 − 1/2) = −B(1/2)`). -/
theorem rogersL2Bracket_half_eq_zero : rogersL2Bracket (1 / 2) = 0 := by
  have h := rogersL2Bracket_reflect (1 / 2)
  norm_num at h
  linarith

end QOU.MassTheory
