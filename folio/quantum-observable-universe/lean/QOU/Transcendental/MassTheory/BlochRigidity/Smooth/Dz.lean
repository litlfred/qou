import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.Conj
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 20 of 23: `dz`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dz
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic
namespace SmoothNear
variable {z : ℂ} {f g : ℂ → ℂ}

theorem dz (hf : SmoothNear z f) : SmoothNear z (fun w => cOne (fderiv ℝ f w)) := by
  obtain ⟨U, hU, hz, hfU⟩ := hf
  have hd : ContDiffOn ℝ (⊤ : ℕ∞) (fun y => fderiv ℝ f y) U :=
    hfU.fderiv_of_isOpen hU (by simp)
  refine ⟨U, hU, hz, ?_⟩
  show ContDiffOn ℝ (⊤ : ℕ∞) (fun w => (fderiv ℝ f w 1 - I * fderiv ℝ f w I) / 2) U
  exact ((hd.clm_apply contDiffOn_const).sub
    (contDiffOn_const.mul (hd.clm_apply contDiffOn_const))).div_const 2

end SmoothNear


/-- **The smooth Dolbeault structure.** -/
noncomputable def smoothDolbeault : DolbeaultStructure where
  M := ℂ →L[ℝ] ℂ
  J := reebJ
  J_sq α := by ext v; simp [reebJ_apply, ← mul_assoc]
  e := eZ
  ebar := eZbar
  J_e := by ext v; simp [reebJ_apply]
  J_ebar := by ext v; simp [reebJ_apply]
  e_ne h := by have := congrArg (fun L : ℂ →L[ℝ] ℂ => L 1) h; simp at this
  ebar_ne h := by have := congrArg (fun L : ℂ →L[ℝ] ℂ => L 1) h; simp at this
  c₁ := cOne
  c₂ := cTwo
  proj₁ α := by
    ext v
    have h1 := decomp_apply α v
    have h2 := decomp_apply α (I * v)
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.sub_apply,
      reebJ_apply, eZ_apply, smul_eq_mul, map_mul, conj_I] at h2 ⊢
    rw [h1, h2]
    ring_nf; rw [I_sq]; ring
  proj₂ α := by
    ext v
    have h1 := decomp_apply α v
    have h2 := decomp_apply α (I * v)
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.add_apply,
      reebJ_apply, eZbar_apply, smul_eq_mul, map_mul, conj_I] at h2 ⊢
    rw [h1, h2]
    ring_nf; rw [I_sq]; ring
  mem := SmoothNear
  d f z := fderiv ℝ f z
  mem_congr := SmoothNear.congr
  mem_nhds := SmoothNear.nhds
  mem_add := SmoothNear.add
  mem_mul := SmoothNear.mul
  mem_holo := SmoothNear.holo
  mem_comp := SmoothNear.comp
  mem_conj := SmoothNear.conj
  mem_dz := SmoothNear.dz
  d_congr h := h.fderiv_eq
  d_add hf hg := fderiv_fun_add hf.differentiableAt hg.differentiableAt
  d_mul {z f g} hf hg := by
    ext v
    rw [fderiv_fun_mul hf.differentiableAt hg.differentiableAt]
  d_holo {z h} hh := by
    rw [(hh.differentiableAt.hasDerivAt.hasFDerivAt.restrictScalars ℝ).fderiv]
    ext v; simp [mul_comm]
  d_comp {z f g} hg hf := by
    rw [(Dolbeault.hasFDerivAt_comp_holo hf.differentiableAt
      hg.differentiableAt.hasDerivAt).fderiv]
    ext v
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_restrictScalars',
      ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.one_apply, smul_eq_mul,
      ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, eZ_apply, eZbar_apply]
    rw [decomp_apply]
    simp only [map_mul]
    ring
  d_conj {z f} hf := by
    have H : HasFDerivAt (fun w => (starRingEnd ℂ) (f w))
        (conjCLE.toContinuousLinearMap.comp (fderiv ℝ f z)) z :=
      conjCLE.hasFDerivAt.comp z hf.differentiableAt.hasFDerivAt
    rw [H.fderiv]
    ext v
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.add_apply,
      ContinuousLinearMap.smul_apply, eZ_apply, eZbar_apply, smul_eq_mul]
    rw [decomp_apply (fderiv ℝ f z) v]
    simp only [ContinuousLinearEquiv.coe_coe, conjCLE_apply, map_add, map_mul,
      Complex.conj_conj]
    ring
  d_comm {z f} hf := by
    show Dolbeault.dzbar (Dolbeault.dz f) z
      = Dolbeault.dz (Dolbeault.dzbar f) z
    exact Dolbeault.dzbar_dz_eq_dz_dzbar (hf.contDiffAt.of_le (WithTop.coe_le_coe.2 le_top))
  cont hf := hf.contDiffAt.continuousAt
  cauchyRiemann hf h := (Dolbeault.dzbar_eq_zero_iff hf.differentiableAt).1 h
  const hU hpre h z hz w hw :=
    hU.is_const_of_fderiv_eq_zero (𝕜 := ℝ) hpre
      (fun y hy => (h y hy).1.differentiableAt.differentiableWithinAt) (fun y hy => (h y hy).2)
      hz hw


end QOU.Archimedean.BlochRigidity
