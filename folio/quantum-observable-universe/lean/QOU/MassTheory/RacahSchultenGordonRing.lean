/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.RacahSchultenGordonBoundary
import QOU.MassTheory.RacahSchultenGordonHalf

/-!
# The q-Schulten–Gordon recursion over every commutative ring

The recursion `QSchultenGordon q` holds for every unit `q` of every commutative ring, with no
hypothesis on `q`.  It is the recursion in Racah data, `qSchultenGordon_AB`, at integer spins:

* for `j ≥ 1` the coefficients are the same quantum integers, and the plain Racah sums at `j ± 1`
  agree with the `Δ = 0` convention (`RacahSchultenGordonBoundary`);
* for `j = 0` admissibility forces `j₂ = j₃` and `j₅ = j₆`, so every coefficient has a factor
  `[0] = 0`.

The Leonard-column theorem follows without a hypothesis on the recursion.

Cited result: arxiv-math-0305113v3#proposition:4.1.1
-/

set_option autoImplicit false

namespace QOU.MassTheory.RacahSchultenGordon

open Finset QOU.MassEndomorphism

/-- **The q-Schulten–Gordon recursion over every commutative ring.** For every unit `q` of
every commutative ring `R`, the balanced Racah column satisfies the Taylor–Woodward recursion
in the `Δ = 0` convention. No hypothesis on `q`.

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_ring {R : Type*} [CommRing R] (q : Rˣ) : QSchultenGordon q := by
  intro j j₂ j₃ j₄ j₅ j₆ h246 h345 h23 h56
  have hcol : racahCol q j₂ j₃ j₄ j₅ j₆ j = racahSumB q j j₂ j₃ j₄ j₅ j₆ := by
    unfold racahCol; rw [if_pos ⟨h23, h56⟩]
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · unfold Tri at h23 h56
    obtain rfl : j₂ = j₃ := by omega
    obtain rfl : j₅ = j₆ := by omega
    simp [coefUp, midP, qintB]
  rw [if_neg (by omega), hcol, ← racahSumB_succ_eq_col q j j₂ j₃ j₄ j₅ j₆ h23 h56,
    ← racahSumB_pred_eq_col q j j₂ j₃ j₄ j₅ j₆ hj h23 h56]
  unfold Tri at h246 h345 h23 h56
  have r := qSchultenGordon_AB q (j + j₂ + j₃) (j + j₅ + j₆) (j₂ + j₄ + j₆) (j₃ + j₄ + j₅)
    (j + j₂ + j₄ + j₅) (j + j₃ + j₄ + j₆) (j₂ + j₃ + j₅ + j₆) (by omega) (by omega) (by omega)
    (by omega) (by omega)
  have e : ∀ {n : ℕ} {m : ℤ}, m = n → qZ q m = qintB q n := by
    rintro n m rfl; exact qZ_natCast q n
  have s₁ : racahSumB q (j + 1) j₂ j₃ j₄ j₅ j₆ = racahSumAB q (j + j₂ + j₃ + 1) (j + j₅ + j₆ + 1)
      (j₂ + j₄ + j₆) (j₃ + j₄ + j₅) (j + j₂ + j₄ + j₅ + 1) (j + j₃ + j₄ + j₆ + 1)
      (j₂ + j₃ + j₅ + j₆) := by
    rw [racahSumB_eq_AB]; congr 1 <;> omega
  have s₂ : racahSumB q (j - 1) j₂ j₃ j₄ j₅ j₆ = racahSumAB q (j + j₂ + j₃ - 1) (j + j₅ + j₆ - 1)
      (j₂ + j₄ + j₆) (j₃ + j₄ + j₅) (j + j₂ + j₄ + j₅ - 1) (j + j₃ + j₄ + j₆ - 1)
      (j₂ + j₃ + j₅ + j₆) := by
    rw [racahSumB_eq_AB]; congr 1 <;> omega
  rw [s₁, s₂, racahSumB_eq_AB]
  have c₁ : coefUp q j j₂ j₃ j₅ j₆ = cupAB q ↑(j + j₂ + j₃) ↑(j + j₅ + j₆) ↑(j₂ + j₄ + j₆)
      ↑(j₃ + j₄ + j₅) ↑(j + j₂ + j₄ + j₅) ↑(j + j₃ + j₄ + j₆) ↑(j₂ + j₃ + j₅ + j₆) := by
    unfold coefUp upF cupAB
    rw [e (n := 2 * j) (by omega), e (n := j + 1 + j₂ - j₃) (by omega),
      e (n := j + 1 + j₃ - j₂) (by omega), e (n := j + 1 + j₅ - j₆) (by omega),
      e (n := j + 1 + j₆ - j₅) (by omega)]
    ring
  have c₂ : coefDn q j j₂ j₃ j₅ j₆ = cdnAB q ↑(j + j₂ + j₃) ↑(j + j₅ + j₆) ↑(j₂ + j₄ + j₆)
      ↑(j₃ + j₄ + j₅) ↑(j + j₂ + j₄ + j₅) ↑(j + j₃ + j₄ + j₆) ↑(j₂ + j₃ + j₅ + j₆) := by
    unfold coefDn dnF cdnAB
    rw [e (n := 2 * j + 2) (by omega), e (n := j₂ + j₃ + 1 - j) (by omega),
      e (n := j₂ + j₃ + 1 + j) (by omega), e (n := j₅ + j₆ + 1 - j) (by omega),
      e (n := j₅ + j₆ + 1 + j) (by omega)]
    ring
  have c₃ : midP q j j₂ j₃ j₄ j₅ j₆ = pAB q ↑(j + j₂ + j₃) ↑(j + j₅ + j₆) ↑(j₂ + j₄ + j₆)
      ↑(j₃ + j₄ + j₅) ↑(j + j₂ + j₄ + j₅) ↑(j + j₃ + j₄ + j₆) ↑(j₂ + j₃ + j₅ + j₆) := by
    unfold midP pAB
    rw [e (n := 2 * j) (by omega), e (n := 2 * j + 1) (by omega), e (n := 2 * j + 2) (by omega),
      e (n := j₄ + j₃ + j₅ + 1) (by omega), e (n := j₃ + j₅ - j₄) (by omega),
      e (n := j₂ + j₃ - j) (by omega), e (n := j₂ + j - j₃ + 1) (by omega),
      e (n := j₆ + j₅ - j) (by omega), e (n := j₆ + j - j₅ + 1) (by omega),
      e (n := j₂ + j + j₃ + 1) (by omega), e (n := j₃ + j - j₂) (by omega),
      e (n := j₆ + j₅ + j + 1) (by omega), e (n := j₅ + j - j₆) (by omega)]
  rw [c₁, c₂, c₃]
  exact r

/-- **Leonard column over a commutative ring, unconditional in the recursion.** -/
theorem racahCol_eq_overlap_ring {K : Type*} [CommRing K] (q : Kˣ)
    (hq : ∀ n, 0 < n → IsUnit (qintB q n))
    (j₀ j₂ j₃ j₄ j₅ j₆ : ℕ) (h246 : Tri j₂ j₄ j₆) (h345 : Tri j₃ j₄ j₅)
    (hj₀ : 1 ≤ j₀) (hbot : Tri j₀ j₂ j₃ ∧ Tri j₀ j₅ j₆)
    (hbelow : ¬ (Tri (j₀ - 1) j₂ j₃ ∧ Tri (j₀ - 1) j₅ j₆)) :
    ∀ n, (Tri (j₀ + n) j₂ j₃ ∧ Tri (j₀ + n) j₅ j₆) →
      racahCol q j₂ j₃ j₄ j₅ j₆ (j₀ + n) = racahCol q j₂ j₃ j₄ j₅ j₆ j₀ *
        overlapColumn
          (colA q hq j₀ j₂ j₃ j₅ j₆ hj₀ ⟨hbot.1.2.2.trans (by omega), hbot.1.2.1⟩
            ⟨hbot.2.2.2.trans (by omega), hbot.2.2.1⟩)
          (fun n => midP q (j₀ + n) j₂ j₃ j₄ j₅ j₆)
          (fun n => coefDn q (j₀ + n) j₂ j₃ j₅ j₆) 0 n :=
  racahCol_eq_overlap q (qSchultenGordon_ring q) hq j₀ j₂ j₃ j₄ j₅ j₆ h246 h345 hj₀ hbot hbelow

end QOU.MassTheory.RacahSchultenGordon
