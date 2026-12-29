import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.AvoidsLaplaceBorel

/-!
# The first transform and the expansion of the sum: `integrable_exp_pow`

A step of `Expansion`.

Archimedean step: T2 integrable_exp_pow
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem integrable_exp_pow {w : ℂ} (hw : w ∈ L.D) (n : ℕ) :
    Integrable (fun s => L.K (L.ω s - w) * Complex.exp (L.ω s) ^ n) μ := by
  have h := integrable_exp_pow_mul hw (Bdd.const (L := L) 1) n
  simpa only [mul_one] using h

end MathlibExt.TwoLevel.LaplaceKernel
