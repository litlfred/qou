import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

/-!
# Records of two experiments for the GHZ and Peres--Mermin laws

The records of `Pan et al. (2000)` (three photons) and `Kirchmair et al. (2009)` (trapped ions),
with a record for the Kauffman--Lomonaco braid gate, and two small theorems about them. The laws
themselves are `thm:ghz-peres-mermin-and-su2-braid`; their proof does not use these records.

LaTeX label: `rem:ghz-peres-mermin-and-su2-braid-comparison`
-/

set_option autoImplicit false

namespace QOU.Observations.GHZPeresMerminExperimentRecords

/-- Tier-2 empirical record for `Pan et al. (2000)` (Nature 403, 515) 3-photon GHZ test
(correlation visibility `V ≈ 71%`, Mermin `M_3 ≈ 2.84 > 2`). -/
structure Pan2000ThreePhotonGHZPremise (R : Type*) [CommRing R] where
  visibilityPercent : R
  merminObserved : R
  merminClassicalCeiling : R
  merminQuantumMax : R

/-- Tier-2 empirical record for `Kirchmair et al. (2009)` (Nature 460, 494, `arXiv:0904.1655`)
state-independent trapped-ion Peres-Mermin contextuality test (`chi_KS = 5.46 ± 0.04 > 4`,
`+36.5` sigma across `6,600` preparations). -/
structure Kirchmair2009PeresMerminPremise (R : Type*) [CommRing R] where
  chiObserved : R
  chiSigma : R
  chiNoncontextualCeiling : R
  chiQuantumValue : R

/-- Tier-2 theoretical & honesty quarantine record for `Kauffman-Lomonaco (2004)` braiding
universality and QOU Issue `#21933` (`F26` explicitly OPEN, `fakeRetirements = 0`). -/
structure KauffmanLomonacoBraidQuarantinePremise (R : Type*) [CommRing R] where
  braidOrder : Nat
  concurrenceSquared : R
  threeTangle : R
  f26GravityOpenFlag : Bool
  fakeRetirements : Nat

/-- Strict cleared hierarchy separating Mermin LHV (`2`) from quantum GHZ (`4`) and
Peres-Mermin noncontextual (`4`) from quantum state-independent (`6`). -/
theorem ghz_and_peres_mermin_strict_ceilings {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pG : Pan2000ThreePhotonGHZPremise R)
    (pK : Kirchmair2009PeresMerminPremise R)
    (hGc : pG.merminClassicalCeiling = 2) (hGq : pG.merminQuantumMax = 4)
    (hKc : pK.chiNoncontextualCeiling = 4) (hKq : pK.chiQuantumValue = 6) :
    pG.merminClassicalCeiling < pG.merminQuantumMax ∧
      pK.chiNoncontextualCeiling < pK.chiQuantumValue := by
  rw [hGc, hGq, hKc, hKq]
  constructor <;> linarith [zero_lt_one (α := R)]

/-- Constructive integer non-vacuity witness for all three Tier-2 quarantine structures
(scaled by `100` for integer representation, `F26 = true` open, `fakeRetirements = 0`). -/
theorem ghz_peres_mermin_braid_premises_nonvacuity_int :
    ∃ (pG : Pan2000ThreePhotonGHZPremise Int)
      (pK : Kirchmair2009PeresMerminPremise Int)
      (pB : KauffmanLomonacoBraidQuarantinePremise Int),
      pG.merminObserved > pG.merminClassicalCeiling ∧
      pK.chiObserved > pK.chiNoncontextualCeiling ∧
      pB.braidOrder = 8 ∧ pB.f26GravityOpenFlag = true ∧ pB.fakeRetirements = 0 := by
  refine ⟨⟨71, 284, 200, 400⟩, ⟨546, 4, 400, 600⟩, ⟨8, 1, 1, true, 0⟩, ?_⟩
  decide

end QOU.Observations.GHZPeresMerminExperimentRecords
