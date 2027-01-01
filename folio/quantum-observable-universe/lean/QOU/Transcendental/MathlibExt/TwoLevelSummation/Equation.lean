import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.LaplaceAff

/-!
# The two transforms and their difference equations

`G` is the transform of `(1 + ξ)/(1 - ξ)`, `mid` the first sum and `total` the second. `Avoids` says that the path
stays away from the poles.

Archimedean step: T2 Avoids.total_eq₂
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- `(x σ² - 1) L G = - (1 + x)`. -/
theorem Avoids.total_eq₂ (H : L.Avoids) {w : ℂ} (hw : w ∈ L.D) :
    Complex.exp w * L.laplace L.G (w + 2 * L.ℓ) - L.laplace L.G w = -(1 + Complex.exp w) := by
  have h1 : Complex.exp w * L.laplace L.G (w + 2 * L.ℓ) =
      L.laplace (fun u => L.G u + (-1 + (-1) * Complex.exp u)) w := by
    rw [show w + 2 * L.ℓ = (w + L.ℓ) + L.ℓ by ring, ← laplace_add, ← laplace_exp_mul]
    refine laplace_congr (fun s => ?_) w
    have e : ∀ s, Complex.exp (L.ω s) * cay (L.ω s) = cay (L.ω s) +
        (-1 + (-1) * Complex.exp (L.ω s)) :=
      fun s => by
        have := H.ne₁ s
        rw [cay]; field_simp; ring
    rw [G, ← laplace_exp_mul, laplace_congr (k := fun u => cay u + (-1 + (-1) * Complex.exp u)) e,
      laplace_aff (L.ω_mem s) H.bdd_cay]
  rw [h1, laplace_aff hw H.bdd_G]
  ring

end MathlibExt.TwoLevel.LaplaceKernel
