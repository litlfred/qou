import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.ContDiffAt
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 4 of 23: `differentiableAt`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiableAt
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic
namespace SmoothNear

theorem differentiableAt {z : ℂ} {f : ℂ → ℂ} (h : SmoothNear z f) : DifferentiableAt ℝ f z :=
  h.contDiffAt.differentiableAt (by simp)

end SmoothNear


/-- The `dz`-coordinate of a real-linear map. -/
noncomputable def cOne : (ℂ →L[ℝ] ℂ) →ₗ[ℂ] ℂ where
  toFun α := (α 1 - I * α I) / 2
  map_add' α β := by simp only [ContinuousLinearMap.add_apply]; ring
  map_smul' c α := by simp only [ContinuousLinearMap.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- The `dz̄`-coordinate of a real-linear map. -/
noncomputable def cTwo : (ℂ →L[ℝ] ℂ) →ₗ[ℂ] ℂ where
  toFun α := (α 1 + I * α I) / 2
  map_add' α β := by simp only [ContinuousLinearMap.add_apply]; ring
  map_smul' c α := by simp only [ContinuousLinearMap.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- Precomposition with `reebRot`. -/
noncomputable def reebJ : (ℂ →L[ℝ] ℂ) →ₗ[ℂ] (ℂ →L[ℝ] ℂ) where
  toFun α := α.comp reebRot
  map_add' α β := by ext; simp
  map_smul' c α := by ext; simp


end QOU.Archimedean.BlochRigidity
