import QOU.Core.CuspScaling
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevActFree
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevDevAct
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.VtxNeZero

/-!
# A cusp does not turn: `eq_one_of_norm_eq_one`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `eq_one_of_norm_eq_one`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.Core.PlacedTetSides QOU.Core.CuspScaling QOU.Core.CuspWalk QOU.Core.EdgeCycleDevelop

/-- **If the developing map is a bijection, a closed walk round a cusp does not turn the cusp.** -/
theorem sq_eq_one_of_norm_eq_one {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    (hb : Function.Bijective (dev D)) {c₀ : Fin n × Fin 4} {t : SL2C}
    (ht : CuspReach D.toGluing D.pair c₀ c₀ t) {κ : ℂ} (hκ : linSL t (D.vtx c₀) = κ • D.vtx c₀)
    (h1 : ‖κ‖ = 1) : κ ^ 2 = 1 := by
  have hmul : ∀ (g h : SL2C) (y : ↥(upperHalf : Set (Fin 3 → ℝ))),
      slAct (g * h) y = slAct g (slAct h y) := fun g h y => Subtype.ext (poincareExt_mul_SL g h y.2)
  obtain ⟨h₀, hr₀⟩ := hC.connected c₀.1
  have hv : D.vtx c₀ ≠ 0 := vtx_ne_zero D hC c₀
  have hu : linSL h₀ (D.vtx c₀) ≠ 0 := linSL_ne_zero h₀ hv
  have hκ0 : κ ≠ 0 := by
    rintro rfl
    exact linSL_ne_zero t hv (by rw [hκ, zero_smul])
  have hγu : linSL (h₀ * t * h₀⁻¹) (linSL h₀ (D.vtx c₀)) = κ • linSL h₀ (D.vtx c₀) := by
    rw [linSL_mul, linSL_inv_linSL, linSL_mul, hκ, linSL_smul]
  obtain ⟨hγ, -⟩ := exists_holSMul_eq hC.wellFormed hC.pair_partner
    (⟨(c₀.1, h₀), hr₀⟩ : TetIdx D.toGluing D.pair 0) ⟨(c₀.1, h₀ * t), reach_of_cuspReach hr₀ ht⟩ rfl
  change Reach D.toGluing D.pair 0 0 (h₀ * t * h₀⁻¹) at hγ
  by_contra h2
  obtain ⟨P, μ, hμ, hP, hγP⟩ := exists_diag_conj hu hκ0 h2 hγu
  -- a point of the axis
  let o : ↥(upperHalf : Set (Fin 3 → ℝ)) := ⟨![0, 0, 1], show (0 : ℝ) < 1 from one_pos⟩
  have ho : slAct (diagSL hκ0) o = o := by
    refine Subtype.ext ?_
    have h3 := poincareExt_diagSL hκ0 0 1
    rw [Complex.normSq_eq_norm_sq, h1, mul_zero, one_pow, one_mul] at h3
    exact h3
  have hfix : slAct (h₀ * t * h₀⁻¹) (slAct P o) = slAct P o := by
    rw [← hmul, hγP, hmul, ho]
  obtain ⟨x, hx⟩ := hb.2 (slAct P o)
  have := eq_one_of_devAct_eq hC hγ (hb.1 ((dev_devAct hC hγ x).trans (by rw [hx, hfix])))
  rw [this, linSL_one] at hγu
  have : (κ - 1) • linSL h₀ (D.vtx c₀) = 0 := by rw [sub_smul, one_smul, ← hγu, sub_self]
  rcases eq_zero_or_eq_zero_of_smul_eq_zero this with h3 | h3
  · exact h2 (by rw [sub_eq_zero.1 h3, one_pow])
  · exact hu h3

end QOU.Archimedean.IdealPoincareGlobalStep
