import QOU.Transcendental.Zeta.HasseConvergence.DeltaDef

/-!
# `HasseConvergence`, step 2 of 4: `mellin_kernel`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseConvergence.lean`.

Archimedean step: T3 mellin_kernel
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

export QOU.Core.NewtonDifferencePower (delta_zero delta_succ_sub_one)

/-- The Newton kernel `e^{−t}(1 − e^{−t})^n`. -/
noncomputable def kernel (n : ℕ) (t : ℝ) : ℝ := Real.exp (-t) * (1 - Real.exp (-t)) ^ n

/-- **Mellin transform of the Newton kernel**: `∫₀^∞ t^{s−1} e^{−t}(1−e^{−t})^n dt = Γ(s) Δ_n(s)`
for `Re s > 0`. -/
theorem mellin_kernel (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    mellin (fun t => (kernel n t : ℂ)) s = Complex.Gamma s * delta n s := by
  have hp : ∀ k : ℕ, ((-1 : ℂ) ^ k * (n.choose k : ℂ)) = 0 ∨ 0 < ((k : ℝ) + 1) :=
    fun k => Or.inr (by positivity)
  have hz : ∀ k ∉ range (n + 1), ((-1 : ℂ) ^ k * (n.choose k : ℂ)) = 0 := fun k hk => by
    rw [Finset.mem_range, not_lt] at hk
    rw [Nat.choose_eq_zero_of_lt (by omega)]; simp
  have hF : ∀ t ∈ Ioi (0 : ℝ), HasSum (fun k : ℕ => ((-1 : ℂ) ^ k * (n.choose k : ℂ)) *
      (Real.exp (-((k : ℝ) + 1) * t) : ℂ)) (kernel n t : ℂ) := by
    intro t _
    have := hasSum_sum_of_ne_finset_zero (s := range (n + 1))
      (f := fun k : ℕ => ((-1 : ℂ) ^ k * (n.choose k : ℂ)) *
        (Real.exp (-((k : ℝ) + 1) * t) : ℂ)) (fun k hk => by simp only [hz k hk, zero_mul])
      (L := SummationFilter.unconditional ℕ)
    convert this using 1
    have hx : ∀ k : ℕ, Real.exp (-((k : ℝ) + 1) * t) = Real.exp (-t) ^ (k + 1) := fun k => by
      rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
    have := QOU.Core.NewtonDifference.newtonKernel_expand n (Real.exp (-t))
    simp only [← hx] at this
    rw [show kernel n t = QOU.Core.NewtonDifference.newtonKernel n (Real.exp (-t)) from rfl,
      ← this]; push_cast; rfl
  have hsum : Summable fun k : ℕ => ‖(-1 : ℂ) ^ k * (n.choose k : ℂ)‖ / ((k : ℝ) + 1) ^ s.re :=
    summable_of_ne_finset_zero (s := range (n + 1)) fun k hk => by simp [hz k hk]
  have H := hasSum_mellin hp hs hF hsum
  rw [← H.tsum_eq, tsum_eq_sum (s := range (n + 1)), delta_def,
    QOU.Core.NewtonDifference.fwdDiff, Finset.mul_sum]
  · refine Finset.sum_congr rfl fun k _ => ?_
    push_cast
    rw [Complex.cpow_neg, div_eq_mul_inv]; ring
  · intro k hk; simp [hz k hk]

end QOU.Transcendental.Zeta.HasseConvergence
