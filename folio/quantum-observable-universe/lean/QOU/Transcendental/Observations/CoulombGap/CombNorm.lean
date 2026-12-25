import QOU.Transcendental.Observations.CoulombGap.CombDefect

/-!
# CoulombGap: `comb_norm`

One archimedean statement of `QOU.Transcendental.Observations.CoulombGap`.

Archimedean step: T3 comb_norm
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombGap

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The energy norm without the `1/r` term is diagonal at scale `q`. -/
theorem comb_norm {q : ℝ} (hq : 0 < q) (F : Finset ℕ) (a : ℕ → ℂ) :
    ‖comb ℓ 0 q hq F a‖ ^ 2 = ∑ n ∈ F, ‖a n‖ ^ 2 * (defect ℓ 0 q n * radWt ℓ hq n) := by
  have h := comb_defect (ℓ := ℓ) (β := 0) hq.ne' hq F a a
  rw [show (0 : ℝ) ^ 2 + q ^ 2 - q ^ 2 = 0 by ring, zero_smul, sub_zero,
    inner_self_eq_norm_sq_to_K] at h
  have h2 : ∀ n, (starRingEnd ℂ) (a n) * a n = ((‖a n‖ ^ 2 : ℝ) : ℂ) := fun n => by
    rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  simp only [h2] at h
  refine Complex.ofReal_injective ?_
  rw [Complex.ofReal_pow, Complex.ofReal_sum]
  refine Eq.trans h (Finset.sum_congr rfl fun n _ => ?_)
  rw [← Complex.ofReal_mul]

end QOU.Transcendental.Observations.CoulombGap
