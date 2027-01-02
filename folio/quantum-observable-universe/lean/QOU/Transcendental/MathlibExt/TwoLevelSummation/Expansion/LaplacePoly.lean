import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.LaplaceExpPow

/-!
# The first transform and the expansion of the sum: `laplace_poly`

A step of `Expansion`.

Archimedean step: T2 laplace_poly
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- The transform of a polynomial. -/
theorem laplace_poly {w : ℂ} (hw : w ∈ L.D) (c : ℕ → ℂ) (M : ℕ) :
    Integrable (fun s => L.K (L.ω s - w) * ∑ m ∈ range M, c m * Complex.exp (L.ω s) ^ m) μ ∧
      L.laplace (fun v => ∑ m ∈ range M, c m * Complex.exp v ^ m) w =
      ∑ m ∈ range M, c m * Complex.exp L.ℓ ^ (m * (m - 1) / 2) * Complex.exp w ^ m := by
  induction M with
  | zero => simp [LaplaceKernel.laplace]
  | succ M ih =>
    have i1 : Integrable (fun s => L.K (L.ω s - w) * (c M * Complex.exp (L.ω s) ^ M)) μ := by
      simpa only [mul_left_comm] using (integrable_exp_pow hw M).const_mul (c M)
    simp only [sum_range_succ]
    refine ⟨by simpa only [mul_add, Pi.add_def] using ih.1.add i1, ?_⟩
    rw [laplace_add_fun (fun v => ∑ m ∈ range M, c m * Complex.exp v ^ m)
        (fun v => c M * Complex.exp v ^ M) ih.1 i1, ih.2, laplace_const_mul, laplace_exp_pow hw,
            mul_assoc]

end MathlibExt.TwoLevel.LaplaceKernel
