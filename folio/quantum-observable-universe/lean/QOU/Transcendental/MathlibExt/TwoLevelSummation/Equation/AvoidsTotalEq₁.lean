import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.LaplaceExp

/-!
# The two transforms and their difference equations: `Avoids.total_eq₁`

A step of `Equation`.

Archimedean step: T2 Avoids.total_eq₁
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- `(x² σ² - 1) F = - L G`, with `σ` the shift by `ℓ`. -/
theorem Avoids.total_eq₁ (H : L.Avoids) {w : ℂ} (hw : w ∈ L.D) :
    Complex.exp w ^ 2 * L.total (w + 2 * L.ℓ) - L.total w = -L.laplace L.G w := by
  have hp := Complex.exp_ne_zero L.ℓ
  have h1 := laplace_exp_pow_mul (L := L) L.mid w 2
  have i1 := integrable_exp_pow_mul hw H.bdd_mid 2
  have i2 := integrable_K_mul hw H.bdd_G
  have h2 : L.laplace L.mid w = L.laplace (fun u => (Complex.exp L.ℓ)⁻¹ *
      (Complex.exp u ^ 2 * L.mid u) +
      L.G u) w := by
    refine laplace_congr (fun s => ?_) w
    have := H.ne₂ s
    rw [mid]; linear_combination L.G (L.ω s) * inv_mul_cancel₀ this
  rw [total, h2, laplace_add_fun (fun u => (Complex.exp L.ℓ)⁻¹ * (Complex.exp u ^ 2 * L.mid u)) L.G
      ((i1.const_mul (Complex.exp L.ℓ)⁻¹).congr (.of_forall fun s => by
    simp only; ring)) i2, laplace_const_mul, h1]
  simp only [Nat.reduceSub, Nat.reduceMul, Nat.reduceDiv, pow_one, Nat.cast_ofNat]
  field_simp
  ring

end MathlibExt.TwoLevel.LaplaceKernel
