import QOU.Core.AngledGluingProduct
import QOU.Core.AngledGluingCount
import QOU.Transcendental.HyperbolicVolume.Angled.ProductEquations.ExpLogShape

/-!
# The exponential of the sum of logarithms around an edge is the product around it

Archimedean step: T3 exp_edgeSum_log
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {z : Fin n × Fin 3 → ℂ}

/-- `exp` turns the sum of the logarithms around an edge into the product of the shape parameters. -/
theorem exp_edgeSum_log (hz : IsShape z) (φ : Flag n) :
    Complex.exp (edgeSum G (fun x => Complex.log (z x)) φ) = edgeProd G z φ := by
  rw [edgeSum, cycleSum_eq_sum_range, Complex.exp_sum]
  exact Finset.prod_congr rfl fun j _ => (exp_log_shape hz _).1

end QOU.HyperbolicVolume.Angled
