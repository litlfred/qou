import QOU.Transcendental.MathlibExt.SerreCubePairBridge.ContinuousRayU
import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SerreCubePairBridge`, step 6 of 9: `cubePsi_apply`

Split from `QOU.Transcendental.MathlibExt.SerreCubePairBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cubePsi_apply
-/

set_option autoImplicit false


namespace HomotopyLifting

open unitInterval ContinuousMap Set FibrationExactness HomotopyGroupFunctor
section RadialCubeRetraction
variable {N : Type*}
variable [Fintype N] [Nonempty N]

@[simp] theorem cubePsi_apply (sz : I × (N → I)) :
    cubePsi sz = (psiTime sz, psiSpace sz) := rfl

/-- Inverse ray-coordinate `z(t, y)_i = ((4 / (4 - t)) * (2 y_i - 1) + 3/2) / 3 ∈ I`. -/
noncomputable def phiSpace (ty : I × (N → I)) (i : N) : I :=
  ⟨((4 / (4 - (ty.1 : ℝ))) * (2 * (ty.2 i : ℝ) - 1) + 3 / 2) / 3, by
    have ht0 : (0 : ℝ) ≤ (ty.1 : ℝ) := ty.1.2.1
    have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
    have hy0 : (0 : ℝ) ≤ (ty.2 i : ℝ) := (ty.2 i).2.1
    have hy1 : (ty.2 i : ℝ) ≤ 1 := (ty.2 i).2.2
    have hden : (3 : ℝ) ≤ 4 - (ty.1 : ℝ) := by linarith
    have hfac_pos : 0 < 4 / (4 - (ty.1 : ℝ)) := by positivity
    have hfac_le : 4 / (4 - (ty.1 : ℝ)) ≤ 4 / 3 := by
      rw [div_le_div_iff₀ (by linarith) (by norm_num)]
      linarith
    have habs_x : |2 * (ty.2 i : ℝ) - 1| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
    have hprod : |(4 / (4 - (ty.1 : ℝ))) * (2 * (ty.2 i : ℝ) - 1)| ≤ 4 / 3 := by
      rw [abs_mul, abs_of_pos hfac_pos]
      calc (4 / (4 - (ty.1 : ℝ))) * |2 * (ty.2 i : ℝ) - 1|
          ≤ (4 / 3) * 1 := mul_le_mul hfac_le habs_x (abs_nonneg _) (by positivity)
        _ = 4 / 3 := mul_one _
    linarith [(abs_le.mp hprod).1],
  by
    have ht0 : (0 : ℝ) ≤ (ty.1 : ℝ) := ty.1.2.1
    have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
    have hy0 : (0 : ℝ) ≤ (ty.2 i : ℝ) := (ty.2 i).2.1
    have hy1 : (ty.2 i : ℝ) ≤ 1 := (ty.2 i).2.2
    have hden : (3 : ℝ) ≤ 4 - (ty.1 : ℝ) := by linarith
    have hfac_pos : 0 < 4 / (4 - (ty.1 : ℝ)) := by positivity
    have hfac_le : 4 / (4 - (ty.1 : ℝ)) ≤ 4 / 3 := by
      rw [div_le_div_iff₀ (by linarith) (by norm_num)]
      linarith
    have habs_x : |2 * (ty.2 i : ℝ) - 1| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
    have hprod : |(4 / (4 - (ty.1 : ℝ))) * (2 * (ty.2 i : ℝ) - 1)| ≤ 4 / 3 := by
      rw [abs_mul, abs_of_pos hfac_pos]
      calc (4 / (4 - (ty.1 : ℝ))) * |2 * (ty.2 i : ℝ) - 1|
          ≤ (4 / 3) * 1 := mul_le_mul hfac_le habs_x (abs_nonneg _) (by positivity)
        _ = 4 / 3 := mul_one _
    linarith [(abs_le.mp hprod).2]⟩

/-- Inverse ray-time `s(t, y) = (t/2 - u₀(phiSpace (t, y))) / (1 - u₀(phiSpace (t, y))) ∈ I`. -/
noncomputable def phiTime (ty : I × (N → I)) : I :=
  ⟨((ty.1 : ℝ) / 2 - rayStart (phiSpace ty)) / (1 - rayStart (phiSpace ty)),
    div_nonneg (sub_nonneg.mpr (rayStart_phiSpace_le_half_time ty))
      (one_sub_rayStart_pos _).le,
    by
      rw [div_le_one (one_sub_rayStart_pos _)]
      have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
      linarith⟩

/-- Section map `Φ : C(I × (N → I), I × (N → I))` satisfying `Ψ ∘ Φ = id`. -/
noncomputable def cubePhi : C(I × (N → I), I × (N → I)) where
  toFun ty := (phiTime ty, phiSpace ty)
  continuous_toFun := by
    have hphiSpace : Continuous (phiSpace (N := N)) := by
      refine continuous_pi fun i => ?_
      unfold phiSpace
      have ht : Continuous (fun ty : I × (N → I) => (ty.1 : ℝ)) :=
        continuous_subtype_val.comp continuous_fst
      have hy : Continuous (fun ty : I × (N → I) => (ty.2 i : ℝ)) :=
        continuous_subtype_val.comp ((continuous_apply i).comp continuous_snd)
      have hden : Continuous (fun ty : I × (N → I) => 4 - (ty.1 : ℝ)) :=
        continuous_const.sub ht
      have hden_ne : ∀ ty : I × (N → I), 4 - (ty.1 : ℝ) ≠ 0 := fun ty => by
        linarith [ty.1.2.2]
      exact Continuous.subtype_mk
        ((((continuous_const.div hden hden_ne).mul ((continuous_const.mul hy).sub continuous_const)).add
          continuous_const).div_const 3) _
    refine Continuous.prodMk ?_ hphiSpace
    unfold phiTime
    have ht : Continuous (fun ty : I × (N → I) => (ty.1 : ℝ)) :=
      continuous_subtype_val.comp continuous_fst
    have hrs : Continuous (fun ty : I × (N → I) => rayStart (phiSpace ty)) :=
      continuous_rayStart.comp hphiSpace
    exact Continuous.subtype_mk
      (((ht.div_const 2).sub hrs).div (continuous_const.sub hrs) fun ty =>
        (one_sub_rayStart_pos (phiSpace ty)).ne') _

end RadialCubeRetraction

end HomotopyLifting
