import QOU.Core.RileyKnotGroups
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.BraidKnotOctonion.BlochWignerNonneg

/-!
# `KnotComplementVolume`, step 1 of 9: `omega_sq_add`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T2 omega_sq_add
-/

namespace QOU.Archimedean.KnotComplementVolume

-- The ring-first group theory keeps its old names here (`qou-lean-rules` §7e).
export QOU.Core.RileyKnotGroups (rX rY coe_rX_inv coe_rY_inv figureEight_relation_SL
  fiveTwo_relation_SL countable_freeGroup countable_presentedGroup figureEightRelator
  figureEightKnotGroup rileyGens relator_eq_one fiveTwoRelator fiveTwoKnotGroup
  rileyHolonomy₅₂ rileyGroup₅₂)

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- `ω = −1/2 + (√3/2) i`. -/
noncomputable def omega : ℂ := ⟨-1 / 2, Real.sqrt 3 / 2⟩

theorem omega_sq_add : omega ^ 2 + omega + 1 = 0 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  apply Complex.ext <;> simp [omega, pow_two] <;> nlinarith [h3]

end QOU.Archimedean.KnotComplementVolume
