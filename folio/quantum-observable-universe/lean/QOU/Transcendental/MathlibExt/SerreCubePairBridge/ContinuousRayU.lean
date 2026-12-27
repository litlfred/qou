import QOU.Transcendental.MathlibExt.SerreCubePairBridge.ContinuousRayStart
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 5 of 9: `continuous_rayU`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_rayU
-/

set_option autoImplicit false


namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor
section RadialCubeRetraction
variable {N : Type*}
variable [Fintype N] [Nonempty N]

theorem continuous_rayU : Continuous (rayU (N := N)) := by
  unfold rayU
  have hs : Continuous (fun sz : I × (N → I) => (sz.1 : ℝ)) := continuous_subtype_val.comp continuous_fst
  exact (continuous_const.sub hs).mul (continuous_rayStart.comp continuous_snd) |>.add hs

/-- Time component `t'(s, z) = min(1, 2 * u(s, z)) ∈ I`. -/
noncomputable def psiTime (sz : I × (N → I)) : I :=
  ⟨min 1 (2 * rayU sz),
    le_min zero_le_one (by linarith [rayU_nonneg sz]),
    min_le_left 1 _⟩

/-- Spatial component `y'(s, z)_i = (((2 - u(s, z)) / 2) * w_i(z) + 1) / 2 ∈ I`. -/
noncomputable def psiSpace (sz : I × (N → I)) (i : N) : I :=
  ⟨(((2 - rayU sz) / 2) * wCoord sz.2 i + 1) / 2,
    by linarith [(abs_le.mp (half_two_sub_rayU_abs_mul_le_one sz i)).1],
    by linarith [(abs_le.mp (half_two_sub_rayU_abs_mul_le_one sz i)).2]⟩

/-- Forward map `Ψ : C(I × (N → I), I × (N → I))`. -/
noncomputable def cubePsi : C(I × (N → I), I × (N → I)) where
  toFun sz := (psiTime sz, psiSpace sz)
  continuous_toFun := by
    refine Continuous.prodMk ?_ ?_
    · unfold psiTime
      exact Continuous.subtype_mk (continuous_const.min (continuous_const.mul continuous_rayU)) _
    · refine continuous_pi fun i => ?_
      unfold psiSpace
      have hw : Continuous (fun sz : I × (N → I) => wCoord sz.2 i) :=
        (continuous_wCoord i).comp continuous_snd
      exact Continuous.subtype_mk
        ((((continuous_const.sub continuous_rayU).div_const 2).mul hw |>.add continuous_const).div_const 2) _

end RadialCubeRetraction

end HomotopyLifting
