/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.RacahSchultenGordonProof

/-!
# The q-Schulten–Gordon recursion in the `Δ = 0` convention

`RacahSchultenGordonProof.lean` proves the recursion for plain Racah sums at `j ± 1` when
`j ≥ 1`. This file removes the remaining conditions of the named hypothesis
`QSchultenGordon`:

* **Above the top.** If `j` is admissible but `j + 1` is not, then `j + 1 > j₂ + j₃` or
  `j + 1 > j₅ + j₆`. Then the face sum `j+1+j₅+j₆` (or `j+1+j₂+j₃`) exceeds the pair sum
  `j₂+j₃+j₅+j₆`, so the Racah window is empty and the plain sum is `0`, which is the `Δ = 0`
  value.
* **Below the bottom.** The same argument (`racahSumB_below`).
* **`j = 0`.** Admissibility forces `j₂ = j₃` and `j₅ = j₆`, so every coefficient has a
  factor `[0] = 0`.

Hence `QSchultenGordon q` holds over every field where `q - q⁻¹ ≠ 0` and no `[n]`, `n ≥ 1`,
vanishes.

Cited result: arxiv-math-0305113v3#proposition:4.1.1
-/

namespace QOU.MassTheory.RacahSchultenGordon

open Finset

/-- Above the top of the admissible range the Racah window is empty. -/
theorem racahSumB_above {R : Type*} [CommRing R] (q : Rˣ) (j j₂ j₃ j₄ j₅ j₆ : ℕ)
    (h23 : Tri j j₂ j₃) (h56 : Tri j j₅ j₆)
    (habove : ¬ (Tri (j + 1) j₂ j₃ ∧ Tri (j + 1) j₅ j₆)) :
    racahSumB q (j + 1) j₂ j₃ j₄ j₅ j₆ = 0 := by
  unfold racahSumB
  rw [Finset.Icc_eq_empty, sum_empty]
  unfold Tri at h23 h56 habove
  simp only [lo, hi, max_le_iff, le_min_iff]
  omega

/-- The plain sum equals the `Δ = 0` column wherever the neighbour `j - 1` sits at or
below an admissible `j`. -/
theorem racahSumB_pred_eq_col {R : Type*} [CommRing R] (q : Rˣ) (j j₂ j₃ j₄ j₅ j₆ : ℕ)
    (hj : 1 ≤ j) (h23 : Tri j j₂ j₃) (h56 : Tri j j₅ j₆) :
    racahSumB q (j - 1) j₂ j₃ j₄ j₅ j₆ = racahCol q j₂ j₃ j₄ j₅ j₆ (j - 1) := by
  unfold racahCol
  split_ifs with h
  · rfl
  · unfold racahSumB
    rw [Finset.Icc_eq_empty, sum_empty]
    unfold Tri at h23 h56 h
    simp only [lo, hi, max_le_iff, le_min_iff]
    omega

/-- The plain sum at `j + 1` equals the `Δ = 0` column whenever `j` is admissible. -/
theorem racahSumB_succ_eq_col {R : Type*} [CommRing R] (q : Rˣ) (j j₂ j₃ j₄ j₅ j₆ : ℕ)
    (h23 : Tri j j₂ j₃) (h56 : Tri j j₅ j₆) :
    racahSumB q (j + 1) j₂ j₃ j₄ j₅ j₆ = racahCol q j₂ j₃ j₄ j₅ j₆ (j + 1) := by
  unfold racahCol
  split_ifs with h
  · rfl
  · exact racahSumB_above q j j₂ j₃ j₄ j₅ j₆ h23 h56 h

/-- **The q-Schulten–Gordon recursion in the `Δ = 0` convention, proved.** Over a field
where `q - q⁻¹ ≠ 0` and every `[n]`, `n ≥ 1`, is non-zero, the named hypothesis
`QSchultenGordon` holds: all rows, including `j = 0` and the top and bottom of the
admissible range.

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_holds {K : Type*} [Field K] (q : Kˣ)
    (hd : (q : K) - (q : K)⁻¹ ≠ 0) (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0) :
    QSchultenGordon q := by
  intro j j₂ j₃ j₄ j₅ j₆ h246 h345 h23 h56
  have hcol : racahCol q j₂ j₃ j₄ j₅ j₆ j = racahSumB q j j₂ j₃ j₄ j₅ j₆ := by
    unfold racahCol; rw [if_pos ⟨h23, h56⟩]
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · -- `j = 0`: admissibility forces `j₂ = j₃`, `j₅ = j₆`, and `[0] = 0` kills every row term.
    unfold Tri at h23 h56
    have e3 : j₃ - j₂ = 0 := by omega
    have hU : coefUp q 0 j₂ j₃ j₅ j₆ = 0 := by
      simp [coefUp, qintB]
    have hP : midP q 0 j₂ j₃ j₄ j₅ j₆ = 0 := by
      simp [midP, qintB, e3]
    rw [hU, hP, if_pos rfl]
    ring
  · rw [if_neg (by omega), ← racahSumB_succ_eq_col q j j₂ j₃ j₄ j₅ j₆ h23 h56, hcol,
      ← racahSumB_pred_eq_col q j j₂ j₃ j₄ j₅ j₆ hj h23 h56]
    exact qSchultenGordon_proved q hd hq j j₂ j₃ j₄ j₅ j₆ hj h246 h345 h23 h56

/-- The Leonard column via the named-hypothesis route, now unconditional. -/
example {K : Type*} [Field K] (q : Kˣ) (hd : (q : K) - (q : K)⁻¹ ≠ 0)
    (hq : ∀ n : ℕ, 0 < n → qintB q n ≠ 0) : QSchultenGordon q :=
  qSchultenGordon_holds q hd hq

end QOU.MassTheory.RacahSchultenGordon
