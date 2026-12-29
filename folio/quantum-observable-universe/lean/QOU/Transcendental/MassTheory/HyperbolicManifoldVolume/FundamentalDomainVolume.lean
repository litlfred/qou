import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.PreimageSmul

/-!
# `HyperbolicManifoldVolume`, step 2 of 11: `hypVolume_eq_of_isFundamentalDomain`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 hypVolume_eq_of_isFundamentalDomain
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-! ## A countable subgroup, its fundamental domains and its covolume -/

/-- The discrete σ-algebra on a subgroup (a Kleinian group is discrete). -/
instance instMeasurableSpace (Γ : Subgroup SL2C) : MeasurableSpace Γ := ⊤

instance (Γ : Subgroup SL2C) : DiscreteMeasurableSpace Γ :=
  ⟨fun _ => MeasurableSpace.measurableSet_top⟩

/-- `g • ·` is measurable: the Poincaré extension is continuous on `H³`
(`isVolumeIsometry_poincareExt`) and the identity off it. The piecewise split is decided
by the order on `ℝ` (no `classical`). -/
noncomputable instance instMeasurableSMul (Γ : Subgroup SL2C) : MeasurableSMul Γ (Fin 3 → ℝ) where
  measurable_const_smul g := by
    haveI : DecidablePred (· ∈ upperHalfSpace) := fun p => inferInstanceAs (Decidable (0 < p 2))
    have hiso := isVolumeIsometry_poincareExt (g : SL2C).2
    have hEq : (fun p : Fin 3 → ℝ => g • p) =
        upperHalfSpace.piecewise (poincareExt ((g : SL2C) : Matrix (Fin 2) (Fin 2) ℂ)) id := by
      funext p
      by_cases hp : p ∈ upperHalfSpace
      · rw [piecewise_eq_of_mem _ _ _ hp, Subgroup.smul_def, smul_def, mobiusSMul_of_mem hp]
      · rw [piecewise_eq_of_notMem _ _ _ hp, Subgroup.smul_def, smul_def,
          mobiusSMul_of_not_mem hp]; rfl
    rw [hEq]
    exact hiso.continuousOn.measurable_piecewise continuousOn_id measurableSet_upperHalfSpace
  measurable_smul_const _ := Measurable.of_discrete

instance instSMulInvariantMeasure (Γ : Subgroup SL2C) :
    SMulInvariantMeasure Γ (Fin 3 → ℝ) hypVolume where
  measure_preimage_smul g _ hA := hypVolume_preimage_smul (g : SL2C) hA

/-- **The hyperbolic volume of `H³/Γ`**: the `hypVolume` of a fundamental domain for `Γ`
(Mathlib's `covolume`; `0` if there is none). -/
noncomputable def quotientVolume (Γ : Subgroup SL2C) : ENNReal := covolume Γ (Fin 3 → ℝ) hypVolume

variable (Γ : Subgroup SL2C)

/-- **Well-definedness.** Any two fundamental domains for a countable `Γ` have the same
hyperbolic volume. -/
theorem hypVolume_eq_of_isFundamentalDomain [Countable Γ] {D₁ D₂ : Set (Fin 3 → ℝ)}
    (h₁ : IsFundamentalDomain Γ D₁ hypVolume) (h₂ : IsFundamentalDomain Γ D₂ hypVolume) :
    hypVolume D₁ = hypVolume D₂ :=
  h₁.measure_eq h₂

end QOU.Archimedean.HyperbolicManifoldVolume
