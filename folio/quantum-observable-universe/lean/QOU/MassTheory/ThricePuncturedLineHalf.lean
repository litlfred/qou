/-
Copyright (c) 2026 Frederick Leitner. Released under CC BY 4.0.

# N43's ½ and the thrice-punctured line `X = P¹∖{0,1,∞}` over `ℤ` and over a commutative ring

Owner, 2026-12-13: "etale monodromy Kim P1\{0,1,\infty}? work over Z, comm ring R. limit what is
possible". Preregistration `computations/probes/n43_thrice_punctured/PREREGISTRATION.md`; audit
`docs/audits/2026-12-13-n43-lorentz-channel.md`.

`X(R) = {u ∈ Rˣ : 1 − u ∈ Rˣ}` (the unit equation `u + v = 1`). Proved here, no measured value:
* `no_int_points` : `X(ℤ)` is empty;
* `inv_mem`, `one_sub_mem` : `X(R)` is stable under `u ↦ u⁻¹` and `u ↦ 1 − u`;
* `neg_one_mem_iff` : `−1 ∈ X(R)` iff `2` is a unit; `two_mem`, `half_mem` : then `2, ½ ∈ X(R)`;
* `neg_qsq_mem`, `framed_weight_eq` : with `q` and `[2] = q + q⁻¹` units, `−q² ∈ X(R)` and the corpus
  framed curl weight `q⁻²·z` (`z·[2] = q²`) equals `q·(1 − (−q²))⁻¹`; at `q = 1` this is the point `½`.

So the ½ of N43 exists exactly over rings where `X` has the point `−1` (or its q-deformation `−q²`).
This locates the ½; it does not derive it. Kim's non-abelian Chabauty (arXiv math/0409456) bounds
which points exist; it does not choose the weight a physical term carries.
-/
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace QOU.MassTheory.ThricePuncturedLineHalf

/-- `u` is an `R`-point of `P¹∖{0,1,∞}`: `u` and `1 − u` are both units. -/
def IsPoint {R : Type*} [CommRing R] (u : R) : Prop := IsUnit u ∧ IsUnit (1 - u)

/-- `X(ℤ)` is empty: the only units are `±1`, and `1 − 1 = 0`, `1 − (−1) = 2` are not units. -/
theorem no_int_points (u : ℤ) : ¬ IsPoint u := by
  rintro ⟨hu, hv⟩
  rcases Int.isUnit_iff.mp hu with rfl | rfl
  · simp at hv
  · rcases Int.isUnit_iff.mp hv with h | h <;> norm_num at h

variable {R : Type*} [CommRing R]

/-- The involution `u ↦ 1 − u`. -/
theorem one_sub_mem {u : R} (h : IsPoint u) : IsPoint (1 - u) := by
  refine ⟨h.2, ?_⟩
  simpa using h.1

/-- The involution `u ↦ u⁻¹` (written with a chosen inverse `ui`). -/
theorem inv_mem {u ui : R} (h : IsPoint u) (hui : u * ui = 1) : IsPoint ui := by
  refine ⟨IsUnit.of_mul_eq_one_right (b := ui) u hui, ?_⟩
  -- `1 − u⁻¹ = −u⁻¹·(1 − u)`
  have : 1 - ui = (-ui) * (1 - u) := by linear_combination -hui
  rw [this]
  exact (IsUnit.of_mul_eq_one_right (b := ui) u hui).neg.mul h.2

/-- `−1` is a point iff `2` is a unit. -/
theorem neg_one_mem_iff : IsPoint (-1 : R) ↔ IsUnit (2 : R) := by
  unfold IsPoint
  constructor
  · rintro ⟨-, h⟩; simpa [one_add_one_eq_two, sub_neg_eq_add] using h
  · intro h; exact ⟨isUnit_one.neg, by simpa [one_add_one_eq_two, sub_neg_eq_add] using h⟩

/-- With `2` a unit, `2` is a point (`1 − 2 = −1`). -/
theorem two_mem (h : IsUnit (2 : R)) : IsPoint (2 : R) :=
  ⟨h, by norm_num⟩

/-- With `2·t = 1`, the half `t` is a point (`1 − t = t`). -/
theorem half_mem {t : R} (ht : 2 * t = 1) : IsPoint t := by
  have hu : IsUnit t := IsUnit.of_mul_eq_one_right (b := t) 2 ht
  refine ⟨hu, ?_⟩
  have : 1 - t = t := by linear_combination -ht
  rw [this]; exact hu

/-- **q-point.** With `q·qi = 1` and `[2] = q + qi` a unit, `−q²` is a point: `1 + q² = q·[2]`. -/
theorem neg_qsq_mem {q qi : R} (hq : q * qi = 1) (h2 : IsUnit (q + qi)) : IsPoint (-(q ^ 2)) := by
  have hqu : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hq
  refine ⟨(hqu.pow 2).neg, ?_⟩
  have : 1 - -(q ^ 2) = q * (q + qi) := by linear_combination -hq
  rw [this]; exact hqu.mul h2

/-- **The corpus weight is a q-point.** With `z·[2] = q²` (the two-row fibre value) and `c` the inverse
of `1 − (−q²)`, the framed curl weight `qi²·z` equals `q·c`. -/
theorem framed_weight_eq {q qi z c : R} (hq : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (hc : (1 - -(q ^ 2)) * c = 1) : qi ^ 2 * z = q * c := by
  -- both sides times `q·[2] = 1 + q²` equal `q`
  have hL : (qi ^ 2 * z) * (1 - -(q ^ 2)) = q := by
    linear_combination (qi ^ 2 * q) * hz + (q * (q * qi + 1) - qi ^ 2 * z) * hq
  have hR : (q * c) * (1 - -(q ^ 2)) = q := by linear_combination q * hc
  have hu : IsUnit (1 - -(q ^ 2)) := IsUnit.of_mul_eq_one (a := _) c hc
  exact hu.mul_right_cancel (hL.trans hR.symm)

end QOU.MassTheory.ThricePuncturedLineHalf
