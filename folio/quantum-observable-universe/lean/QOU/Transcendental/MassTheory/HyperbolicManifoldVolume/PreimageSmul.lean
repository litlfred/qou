import Mathlib.MeasureTheory.Group.FundamentalDomain
import QOU.Transcendental.MassTheory.HyperbolicMobiusAction
import QOU.Transcendental.MassTheory.IdealTetVolumeChimneyBridge
import QOU.Transcendental.MassTheory.HyperbolicQuotient
import QOU.Transcendental.MassTheory.HyperbolicQuotient.HypVolumeEqSlabOfIsAddFundamentalDomain

/-!
# `HyperbolicManifoldVolume`, step 1 of 11: `hypVolume_preimage_smul`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 hypVolume_preimage_smul
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

-- The ring-first action keeps its old names here (`qou-lean-rules` §7e).
export QOU.Core.QuaternionPoincare (SL2C mobiusSMul mobiusSMul_of_mem mobiusSMul_of_not_mem
  mobiusSMul_mem_iff mobiusAction smul_def smul_set_inter parabolicZ parabolicGroup
  parabolicZ_smul parabolicZ_smul_zero)

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **`SL(2, ℂ)` preserves `hypVolume`** in the sense Mathlib's fundamental-domain theory
consumes: preimages of measurable sets have the same volume. -/
theorem hypVolume_preimage_smul (g : SL2C) {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A) :
    hypVolume ((fun p => g • p) ⁻¹' A) = hypVolume A := by
  have hsi : (g⁻¹ • A) ∩ upperHalfSpace =
      poincareExt ((g⁻¹ : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) '' (A ∩ upperHalfSpace) :=
    smul_set_inter g⁻¹ A
  rw [Set.preimage_smul, ← measure_inter_conull hypVolume_compl_eq_zero, hsi,
    hypVolume_poincareExt_image (g⁻¹).2 (hA.inter measurableSet_upperHalfSpace)
      inter_subset_right, measure_inter_conull hypVolume_compl_eq_zero]

end QOU.Archimedean.HyperbolicManifoldVolume
