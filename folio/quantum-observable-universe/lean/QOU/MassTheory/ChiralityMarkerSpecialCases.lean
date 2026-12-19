import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Basic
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

variable {K : Type*} [Field K]

/-- For `q` not a root of unity, `q^c = q^{−c}` only when `c = 0`. -/
theorem zpow_sub_zpow_neg_eq_zero_iff (q : K) (hq0 : q ≠ 0)
    (hroot : ∀ n : ℤ, q ^ n = 1 → n = 0) (c : ℤ) :
    q ^ c - q ^ (-c) = 0 ↔ c = 0 := by
  constructor
  · intro h
    have h1 : q ^ c = q ^ (-c) := sub_eq_zero.mp h
    have h2 : q ^ (c + c) = 1 := by
      rw [zpow_add₀ hq0]
      nth_rewrite 2 [h1]
      rw [← zpow_add₀ hq0, add_neg_cancel, zpow_zero]
    have := hroot _ h2
    omega
  · rintro rfl
    simp

/-- **The kernel of the Dirac marker.** For `q` not a root of unity, the eigenvalue
`(q^c − q^{−c})² / (q − q⁻¹)²` vanishes exactly when `c = 0`. -/
theorem dirac_eigenvalue_eq_zero_iff (q : K) (hq0 : q ≠ 0)
    (hroot : ∀ n : ℤ, q ^ n = 1 → n = 0) (c : ℤ) :
    (q ^ c - q ^ (-c)) ^ 2 / (q - q⁻¹) ^ 2 = 0 ↔ c = 0 := by
  have hden : q - q⁻¹ ≠ 0 := by
    have := (zpow_sub_zpow_neg_eq_zero_iff q hq0 hroot 1).not.mpr one_ne_zero
    simpa using this
  rw [div_eq_zero_iff, or_iff_left (pow_ne_zero 2 hden), pow_eq_zero_iff two_ne_zero]
  exact zpow_sub_zpow_neg_eq_zero_iff q hq0 hroot c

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
