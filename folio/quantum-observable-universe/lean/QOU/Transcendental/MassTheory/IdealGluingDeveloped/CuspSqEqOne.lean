import QOU.Transcendental.MassTheory.IdealGluingDeveloped.CuspNormOne
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.CuspNotContracting

/-!
# Bijective developing maps have parabolic cusps: `sq_eq_one_of_bijective`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `sq_eq_one_of_bijective`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.Core.PlacedTetSides QOU.Core.CuspScaling QOU.Core.CuspWalk QOU.Core.EdgeCycleDevelop

/-- **If the developing map is a bijection, a closed walk round a cusp fixes the vertex vector up to a
sign.** -/
theorem sq_eq_one_of_bijective {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    (hb : Function.Bijective (dev D)) {c₀ : Fin n × Fin 4} {t : SL2C}
    (ht : CuspReach D.toGluing D.pair c₀ c₀ t) {κ : ℂ} (hκ : linSL t (D.vtx c₀) = κ • D.vtx c₀) :
    κ ^ 2 = 1 := by
  have hκ0 : κ ≠ 0 := by
    rintro rfl
    exact linSL_ne_zero t (vtx_ne_zero D hC c₀) (by rw [hκ, zero_smul])
  rcases lt_trichotomy ‖κ‖ 1 with h | h | h
  · exact absurd h (not_norm_lt_one hC hb ht hκ)
  · exact sq_eq_one_of_norm_eq_one hC hb ht hκ h
  · refine absurd ?_ (not_norm_lt_one hC hb (ht.symm hC.wellFormed hC.pair_partner) (κ := κ⁻¹) ?_)
    · rw [norm_inv]
      exact inv_lt_one_of_one_lt₀ h
    · have : D.vtx c₀ = κ⁻¹ • linSL t (D.vtx c₀) := by
        rw [hκ, smul_smul, inv_mul_cancel₀ hκ0, one_smul]
      conv_lhs => rw [this]
      rw [linSL_smul, linSL_inv_linSL]

end QOU.Archimedean.IdealPoincareGlobalStep
