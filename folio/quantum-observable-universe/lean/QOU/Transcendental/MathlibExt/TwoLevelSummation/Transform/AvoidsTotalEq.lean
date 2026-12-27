import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.AvoidsLaplacePhi

/-!
# The sum of the square, for a general kernel: `Avoids.total_eq`

A step of `Transform`.

Archimedean step: T2 Avoids.total_eq
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- **The difference equation** for the sum. -/
theorem Avoids.total_eq (H : L.Avoids) {w : ℂ} (hw : w ∈ L.D) :
    (Complex.exp L.ℓ ^ 2) ^ 2 * Complex.exp w ^ 3 * L.total (w + 4 * L.ℓ) -
      Complex.exp w * (1 + Complex.exp w) * L.total (w + 2 * L.ℓ) + L.total w = 1 +
          Complex.exp w := by
  have hw2 : w + 2 * L.ℓ ∈ L.D := by simpa using L.D_add w hw 2
  have h1 := H.total_eq₁ hw
  have h2 := H.total_eq₁ hw2
  have h3 := H.total_eq₂ hw
  rw [show w + 2 * L.ℓ + 2 * L.ℓ = w + 4 * L.ℓ by ring, Complex.exp_add,
    show Complex.exp (2 * L.ℓ) =
        Complex.exp L.ℓ ^ 2 by exact_mod_cast Complex.exp_nat_mul L.ℓ 2] at h2
  linear_combination Complex.exp w * h2 - h1 - h3

end LaplaceKernel

end MathlibExt.TwoLevel
