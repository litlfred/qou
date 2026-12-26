import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.PoincareExt
import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion.HasFDerivAtInversion

/-!
# The reflection and the diagonal elements as linear maps
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Core.QuaternionPoincare (SL2C cqEmb real_pos_isUnit complex_eq_zero_or_isUnit)
open QOU.Core.UnitSphereInversion (inversion nsq nsq_pos_of_mem)

theorem reflXL_apply (p : Fin 3 → ℝ) : reflXL p = QOU.Core.QuaternionPoincare.reflX p := by
  ext i; fin_cases i <;> simp [reflXL, QOU.Core.QuaternionPoincare.reflX, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

theorem coe_diagLin (c : ℂ) : ⇑(diagLin c) = diagMap c := by
  funext p; rw [diagMap_apply]
  ext i; fin_cases i <;> (simp [diagLin, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; try ring)

end QOU.HyperbolicVolume.Neumann
