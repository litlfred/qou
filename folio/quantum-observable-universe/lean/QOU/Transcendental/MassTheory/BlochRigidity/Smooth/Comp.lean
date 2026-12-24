import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.Holo
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 18 of 23: `comp`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 comp
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic
namespace SmoothNear
variable {z : ℂ} {f g : ℂ → ℂ}

theorem comp (hg : AnalyticAt ℂ g z) (hf : SmoothNear (g z) f) :
    SmoothNear z (fun w => f (g w)) := by
  obtain ⟨t, htop, hzt, ht⟩ := analyticNhd hg
  obtain ⟨U, hU, hgz, hfU⟩ := hf
  have hgc : ContinuousOn g t := ht.continuousOn
  have hgs : ContDiffOn ℝ (⊤ : ℕ∞) g t :=
    (ht.contDiffOn (n := ((⊤ : ℕ∞) : WithTop ℕ∞)) htop.uniqueDiffOn).restrict_scalars ℝ
  exact ⟨t ∩ g ⁻¹' U, hgc.isOpen_inter_preimage htop hU, ⟨hzt, hgz⟩,
    hfU.comp (hgs.mono Set.inter_subset_left) fun y hy => hy.2⟩

end SmoothNear

end QOU.Archimedean.BlochRigidity
