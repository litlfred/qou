import QOU.Transcendental.HyperbolicVolume.Angled.LogShape
import QOU.Transcendental.HyperbolicVolume.Angled.ProductEquations.ExpLogShape

/-!
# The exponential of the holonomy is the product along the curve

Archimedean step: T3 exp_holonomy_log
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {z : Fin n × Fin 3 → ℂ}

/-- The product of the shape parameters along a curve: `z` at a corner on the left, `z⁻¹` at a corner on the right. -/
noncomputable def curveProd (z : Fin n × Fin 3 → ℂ) (s : ℕ → Seg n) (N : ℕ) : ℂ :=
  ∏ j ∈ Finset.range N, z (s j).corner ^ (s j).turn

/-- `exp` turns the holonomy of the logarithms into the product along the curve. -/
theorem exp_holonomy_log (hz : IsShape z) (s : ℕ → Seg n) (N : ℕ) :
    Complex.exp (holonomy (fun x => Complex.log (z x)) s N) = curveProd z s N := by
  rw [holonomy, Complex.exp_sum]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [zsmul_eq_mul, Complex.exp_int_mul, (exp_log_shape hz _).1]

end QOU.HyperbolicVolume.Angled
