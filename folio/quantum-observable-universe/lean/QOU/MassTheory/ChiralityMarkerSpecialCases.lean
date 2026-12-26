import Mathlib.Tactic

/-!
# Two special cases behind the chirality remarks of the mass tower

The remarks after `prop:chirality-residue-mass-term` make two claims that the proof does
not use. This file settles a special case of each.

* **The Dirac marker.** If `D_q²` acts on the block `λ` by
  `(q^{c} − q^{−c})² / (q − q⁻¹)²`, with `c = c_λ` the signed content, then for `q` not a
  root of unity its kernel is exactly `c = 0` (`dirac_eigenvalue_eq_zero_iff`). The
  eigenvalue formula itself is still open; this is the step after it.
* **Content zero is not self-conjugacy.** The remark identifies the chirality locus
  `c_λ = 0` with the self-conjugate partitions. Self-conjugate partitions do have
  `c_λ = 0`, but the converse fails: `λ = (6,3,2,2,2) ⊢ 15` has `c_λ = 0` and conjugate
  `(5,5,2,1,1,1)` (`content_zero_not_selfConjugate`). An exhaustive search, recorded in
  `docs/audits/2026-12-19-conjecture-sketch-narrowing.md`, finds no counterexample with
  `n ≤ 14`, so `n = 15` is the first size where the two loci differ.

Bean `qou-skf0`.
-/

namespace QOU.MassTheory.ChiralityMarker

section Dirac

variable {R : Type*} [CommRing R]

/-- For a unit `q` that is not a root of unity, `q^c = q^{−c}` only when `c = 0`. Ring-first:
`q` is a unit of any commutative ring and the powers are taken in the unit group. -/
theorem zpow_sub_zpow_neg_eq_zero_iff (q : Rˣ)
    (hroot : ∀ n : ℤ, q ^ n = 1 → n = 0) (c : ℤ) :
    ((q ^ c : Rˣ) : R) - ((q ^ (-c) : Rˣ) : R) = 0 ↔ c = 0 := by
  constructor
  · intro h
    have h1 : q ^ c = q ^ (-c) := Units.ext (sub_eq_zero.mp h)
    have h2 : q ^ (c + c) = 1 := by
      rw [zpow_add]
      nth_rewrite 2 [h1]
      rw [← zpow_add, add_neg_cancel, zpow_zero]
    have := hroot _ h2
    omega
  · rintro rfl
    simp

/-- `q − q⁻¹ ≠ 0` for a unit `q` that is not a root of unity (the case `c = 1` above). -/
theorem sub_inv_ne_zero [Nontrivial R] (q : Rˣ) (hroot : ∀ n : ℤ, q ^ n = 1 → n = 0) :
    (q : R) - ((q⁻¹ : Rˣ) : R) ≠ 0 := by
  have := (zpow_sub_zpow_neg_eq_zero_iff q hroot 1).not.mpr one_ne_zero
  simpa using this

/-- **The kernel of the Dirac marker.** For a unit `q` that is not a root of unity, the
eigenvalue `(q^c − q^{−c})² / (q − q⁻¹)²`, written `(q^c − q^{−c})² · (q − q⁻¹)^{−2}` with the
denominator a unit, vanishes exactly when `c = 0`. Ring-first: any reduced commutative ring in
which `q − q⁻¹` is a unit. Over a field the unit hypothesis is `sub_inv_ne_zero`, the ring is
reduced, and `Ring.inverse` is `⁻¹`, so this contains the field statement. -/
theorem dirac_eigenvalue_eq_zero_iff [IsReduced R] (q : Rˣ)
    (hroot : ∀ n : ℤ, q ^ n = 1 → n = 0) (hden : IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R))) (c : ℤ) :
    (((q ^ c : Rˣ) : R) - ((q ^ (-c) : Rˣ) : R)) ^ 2 *
        Ring.inverse (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2) = 0 ↔ c = 0 := by
  rw [(hden.pow 2).ringInverse.mul_left_eq_zero, ← zpow_sub_zpow_neg_eq_zero_iff q hroot c]
  exact ⟨fun h => IsReduced.eq_zero _ ⟨2, h⟩, fun h => by rw [h, zero_pow two_ne_zero]⟩

end Dirac

section Content

/-- Signed content of a row of length `r` in row `i`: `Σ_{j < r} (j − i)`. -/
def rowContent (r i : ℕ) : ℤ := ((List.range r).map (fun j => (j : ℤ) - i)).sum

/-- Signed content `c_λ = Σ_{(i,j) ∈ λ} (j − i)` of the rows `l`, the first in row `i`. -/
def contentSum : List ℕ → ℕ → ℤ
  | [], _ => 0
  | r :: l, i => rowContent r i + contentSum l (i + 1)

/-- The conjugate partition: column lengths. -/
def conj (l : List ℕ) : List ℕ :=
  (List.range (l.headD 0)).map fun j => (l.filter fun x => decide (j < x)).length

/-- **Content zero does not imply self-conjugate.** `λ = (6,3,2,2,2) ⊢ 15` has signed
content `0` and is not self-conjugate. -/
theorem content_zero_not_selfConjugate :
    contentSum [6, 3, 2, 2, 2] 0 = 0 ∧ conj [6, 3, 2, 2, 2] = [5, 5, 2, 1, 1, 1] ∧
      conj [6, 3, 2, 2, 2] ≠ [6, 3, 2, 2, 2] := by
  refine ⟨by decide, by decide, by decide⟩

end Content

end QOU.MassTheory.ChiralityMarker
