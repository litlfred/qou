import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# Reflection of the Jacobi theta series: `θ(t⁻¹; q) = −t θ(t; q)`

Termwise this is `jacobiThetaTermField_negSubOne`, so it holds for every `q`; the triple product is
not needed.

-- Ref: [garoufalidis-wheeler-modular] §2.1, eqs. (46)–(47).

Archimedean step: T2 jacobiTheta_inv
-/

set_option autoImplicit false

namespace MathlibExt.QPochhammerTheta

open QOU.Core.QPochhammerThetaTerm

/-- **Reflection**: `θ(t⁻¹; q) = −t θ(t; q)`, from `k ↦ −k − 1`. -/
theorem jacobiTheta_inv {t : ℂ} (ht : t ≠ 0) (q : ℂ) :
    jacobiTheta t⁻¹ q = -t * jacobiTheta t q := by
  rw [jacobiTheta, jacobiTheta, ← negSubOne.tsum_eq, ← tsum_mul_left]
  exact tsum_congr fun k => jacobiThetaTermField_negSubOne ht.isUnit q k

end MathlibExt.QPochhammerTheta
