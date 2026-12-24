import QOU.Transcendental.HyperbolicVolume.Shape.ExpDivExp

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `arg_real_mul_exp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `arg_real_mul_exp`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem arg_real_mul_exp {r θ : ℝ} (hr : 0 < r) (h1 : -π < θ) (h2 : θ ≤ π) :
    arg ((r : ℂ) * exp ((θ : ℂ) * I)) = θ := by
  rw [arg_real_mul _ hr, Complex.exp_mul_I]
  exact arg_cos_add_sin_mul_I ⟨h1, h2⟩

end QOU.HyperbolicVolume
