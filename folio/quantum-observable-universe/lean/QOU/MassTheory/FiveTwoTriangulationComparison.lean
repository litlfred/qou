import QOU.MassTheory.FiveTwoShapeBlochClass

/-!
# The two `5₂` triangulation classes agree up to `3`-torsion

`FiveTwoShapeBlochClass` gives two classes for `S³ ∖ 5₂` in the pre-Bloch group `P(F)`:
the three-tetrahedron class `3[y]` (`fiveTwoClass`) and the layered four-tetrahedron class
`2[θ] + 2[ε]` (`layeredClass`), with `ε³ + ε² = 1`, `y = ε³`, `θ = −(ε + ε²) = 1 − 1/y`.
Both lie in `B(F)`. This file compares them.

**Theorem** (`three_smul_fiveTwoClass_eq`). Over every nontrivial commutative ring,
`3·(3[y]) = 3·(2[θ] + 2[ε])` in `P(F)`.

The proof is seven of Suslin's five-term relations, at pairs of powers of `ε` (up to
sign), combined with integer coefficients into `6[y] = 6[θ]`
(`six_smul_cls_cube_eq_theta`). With `[y] = 2[ε]` this gives the theorem. Every argument
of every relation is `±εᵏ`, and each relation is checked by `rel_of` from the explicit
inverses, so no `Ring.inverse` is left in the statement.

## What is and is not claimed

`θ = 1 − 1/y`, and `[z] = [1 − 1/z]` is one of the symmetry relations that Suslin's
five-term relations imply only up to `6`-torsion over a general field (Dupont–Sah;
Neumann–Yang, Lemma 2.2). `FiveTwoTriangulationDifference` settles what is left: the difference of
the two classes is `2([y] + [1 − y])`; it vanishes when `x² − x + 1` has a root in `F`, as over
`ℂ`, and it has order exactly `3` over the trace field `ℚ(ε)`. Every
regulator into a torsion-free group takes the same value on both
(`FiveTwoShapeRegulator.Layered`).

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [dupont-sah1982] Dupont, Sah, Scissors congruences II, J. Pure Appl. Algebra 25 (1982) 159-195.
-- Ref: [neumann-yang1999] Neumann, Yang, Bloch invariants of hyperbolic 3-manifolds, Duke Math. J. 96 (1999) 29-59.
-/

namespace QOU.Archimedean.FiveTwoShapeBloch

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass

set_option linter.unusedSectionVars false

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- **One five-term relation, from explicit inverses.** If `x, 1 − x, y, 1 − y, x − y`
have inverses `xi, ci, yi, vi, di`, and `1 − yi` has inverse `wi`, then Suslin's relation at
`(x, y)` reads `[x] + [a₃] + [a₅] = [y] + [a₄]` with `a₃ = y·xi`, `a₄ = (1 − xi)·wi`,
`a₅ = (1 − x)·vi`. -/
theorem rel_of {x y xi yi ci vi wi di a3 a4 a5 : F} (hxi : x * xi = 1) (hci : (1 - x) * ci = 1)
    (hyi : y * yi = 1) (hvi : (1 - y) * vi = 1) (hdi : (x - y) * di = 1)
    (hwi : (1 - yi) * wi = 1) (h3 : y * xi = a3) (h4 : (1 - xi) * wi = a4)
    (h5 : (1 - x) * vi = a5) :
    cls x + cls a3 + cls a5 = cls y + cls a4 := by
  have hA : Admissible x y :=
    ⟨IsUnit.of_mul_eq_one (a := _) _ hxi, IsUnit.of_mul_eq_one (a := _) _ hci, IsUnit.of_mul_eq_one (a := _) _ hyi,
      IsUnit.of_mul_eq_one (a := _) _ hvi, IsUnit.of_mul_eq_one (a := _) _ hdi⟩
  have e := three_eq_two hA
  rw [QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hxi, QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hyi,
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hwi, QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hvi, h3, h4, h5] at e
  exact e

section Compare

variable {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0)
include h

/-- **`6[ε³] = 6[θ]`**, `θ = −(ε + ε²)`, from seven five-term relations. -/
theorem six_smul_cls_cube_eq_theta :
    (6 : ℤ) • cls (ε ^ 3) = (6 : ℤ) • cls (-(ε + ε ^ 2)) := by
  rw [show ε ^ 3 = 1 - ε ^ 2 by linear_combination h,
    show -(ε + ε ^ 2) = -ε - ε ^ 2 by ring]
  have r1 := rel_of (x := (ε)) (y := (ε + ε ^ 2)) (xi := (ε + ε ^ 2)) (yi := (ε))
    (ci := (2 + 2 * ε + ε ^ 2)) (vi := ((-1 : F) + (-2) * ε - ε ^ 2)) (wi := (2 + 2 * ε + ε ^ 2)) (di := ((-1 : F) - ε))
    (a3 := (1 + ε)) (a4 := (-ε - ε ^ 2)) (a5 := (-ε))
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((2 : F) + (1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1 : F)) * h)
    (by linear_combination ((1 : F) + (1) * ε) * h)
    (by linear_combination ((-2 : F) + (-1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
  have r2 := rel_of (x := (ε)) (y := (ε ^ 2)) (xi := (ε + ε ^ 2)) (yi := (1 + ε))
    (ci := (2 + 2 * ε + ε ^ 2)) (vi := (1 + ε + ε ^ 2)) (wi := (-ε - ε ^ 2)) (di := (2 + 3 * ε + 2 * ε ^ 2))
    (a3 := (ε)) (a4 := (1 - ε ^ 2)) (a5 := (ε ^ 2))
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination ((1 : F) + (-2) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((1) * ε) * h)
    (by linear_combination ((1 : F) + (1) * ε) * h)
    (by linear_combination ((-1 : F)) * h)
  have r3 := rel_of (x := (-ε)) (y := (ε ^ 2)) (xi := (-ε - ε ^ 2)) (yi := (1 + ε))
    (ci := (ε ^ 2)) (vi := (1 + ε + ε ^ 2)) (wi := (-ε - ε ^ 2)) (di := (-ε))
    (a3 := (-ε)) (a4 := ((-1 : F) + (-2) * ε - ε ^ 2)) (a5 := (2 + 2 * ε + ε ^ 2))
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination ((-1 : F) + (-1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
  have r4 := rel_of (x := (-ε)) (y := ((-1 : F) + (-2) * ε - ε ^ 2)) (xi := (-ε - ε ^ 2)) (yi := (1 - ε - ε ^ 2))
    (ci := (ε ^ 2)) (vi := (1 - ε)) (wi := (ε)) (di := (1 - ε ^ 2))
    (a3 := (2 + 2 * ε + ε ^ 2)) (a4 := (1 + ε)) (a5 := (1 - ε ^ 2))
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((2 : F) + (1) * ε) * h)
    (by linear_combination ((-1 : F)) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((2 : F) + (1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination (0 : F) * h)
  have r5 := rel_of (x := (ε + ε ^ 2)) (y := (ε)) (xi := (ε)) (yi := (ε + ε ^ 2))
    (ci := ((-1 : F) + (-2) * ε - ε ^ 2)) (vi := (2 + 2 * ε + ε ^ 2)) (wi := ((-1 : F) + (-2) * ε - ε ^ 2)) (di := (1 + ε))
    (a3 := (ε ^ 2)) (a4 := (-ε)) (a5 := (-ε - ε ^ 2))
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((2 : F) + (1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((2 : F) + (1) * ε) * h)
    (by linear_combination (0 : F) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-2 : F) + (-1) * ε) * h)
  have r6 := rel_of (x := (ε + ε ^ 2)) (y := (1 + ε)) (xi := (ε)) (yi := (ε ^ 2))
    (ci := ((-1 : F) + (-2) * ε - ε ^ 2)) (vi := (-ε - ε ^ 2)) (wi := (1 + ε + ε ^ 2)) (di := ((-1 : F) - ε - ε ^ 2))
    (a3 := (ε + ε ^ 2)) (a4 := (ε ^ 2)) (a5 := (1 - ε ^ 2))
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((2 : F) + (1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination (0 : F) * h)
    (by linear_combination ((-1 : F)) * h)
    (by linear_combination ((1 : F) + (1) * ε) * h)
  have r7 := rel_of (x := (-ε - ε ^ 2)) (y := (1 + ε)) (xi := (-ε)) (yi := (ε ^ 2))
    (ci := (1 - ε ^ 2)) (vi := (-ε - ε ^ 2)) (wi := (1 + ε + ε ^ 2)) (di := (1 - ε - ε ^ 2))
    (a3 := (-ε - ε ^ 2)) (a4 := (2 + 2 * ε + ε ^ 2)) (a5 := ((-1 : F) + (-2) * ε - ε ^ 2))
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((2 : F) + (1) * ε) * h)
    (by linear_combination ((-1) * ε) * h)
    (by linear_combination (0 : F) * h)
    (by linear_combination ((1 : F)) * h)
    (by linear_combination ((-1 : F) + (-1) * ε) * h)

  linear_combination (norm := module) (3 : ℤ) • r1 + (-2 : ℤ) • r2 + (-3 : ℤ) • r3 + (2 : ℤ) • r4 + (-1 : ℤ) • r5 + (2 : ℤ) • r6 + (-1 : ℤ) • r7

/-- **The two triangulation classes agree up to `3`-torsion**: `3·(3[ε³]) = 3·(2[θ] + 2[ε])`. -/
theorem three_smul_shapeClass_eq_layered :
    (3 : ℤ) • shapeClass ![ε ^ 3, ε ^ 3, ε ^ 3] = (3 : ℤ) • layeredClass ε := by
  have h6 := six_smul_cls_cube_eq_theta h
  have h2 := cls_eps_cube_eq_two_smul h
  rw [h2] at h6
  rw [shapeClass_eps_cube_eq h, layeredClass_eq]
  simp only [smul_add, ← natCast_zsmul, smul_smul] at h6 ⊢
  linear_combination (norm := module) h6

end Compare

/-- **In the shape variable `y`**: `3·(3[y]) = 3·(2[θ] + 2[ε])`, `ε = y² − y + 1`. -/
theorem three_smul_fiveTwoClass_eq {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    (3 : ℤ) • fiveTwoClass y = (3 : ℤ) • layeredClass (y ^ 2 - y + 1) := by
  have := three_smul_shapeClass_eq_layered (eps_cubic hy)
  rwa [eps_cube hy] at this

end

end QOU.Archimedean.FiveTwoShapeBloch

#print axioms QOU.Archimedean.FiveTwoShapeBloch.three_smul_fiveTwoClass_eq
