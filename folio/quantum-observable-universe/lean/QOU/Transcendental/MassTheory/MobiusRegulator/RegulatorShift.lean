import QOU.Transcendental.MassTheory.MobiusRegulator.BfhwMinusMinimalSubtraction
import QOU.Transcendental.MassTheory.MobiusRegulator.BfhwRegulatorSubMsRegulatorEqNegFour

/-!
# `MobiusRegulator`, step 4 of 4: `regulator_shift`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regulator_shift
-/


open Filter Topology intervalIntegral

namespace QOU.MobiusRegulator

variable {Γ : Type*}


/-- **The finite part is free.**  Given any regulator `R` of the admissible
shape (a function of `(ε, length)` only) and any target shift `k`, the
regulator `R' = R − k` has the same shape, differs from `R` by a constant (so
has the same divergent part), and moves the energy of *every* curve on which
the `R`-limit exists by exactly `k`.  Hence no value of an additive
classical-limit constant follows from the energy density `A` alone: it is
fixed only by choosing the regulator's finite part. -/
theorem regulator_shift (A : Γ → ℝ → ℝ) (L : Γ → ℝ) (R : ℝ → ℝ → ℝ) (k : ℝ) :
    (∀ ℓ, Tendsto (fun ε => R ε ℓ - (R ε ℓ - k)) (𝓝[>] 0) (𝓝 k)) ∧
    ∀ γ : Γ, (∃ E, Tendsto (fun ε => A γ ε - R ε (L γ)) (𝓝[>] 0) (𝓝 E)) →
      regEnergy A L (fun ε ℓ => R ε ℓ - k) γ = regEnergy A L R γ + k := by
  refine ⟨fun ℓ => ?_, fun γ ⟨E, hE⟩ => ?_⟩
  · refine tendsto_const_nhds.congr ?_
    intro ε
    ring
  · have hE' : Tendsto (fun ε => A γ ε - (fun ε ℓ => R ε ℓ - k) ε (L γ)) (𝓝[>] 0)
        (𝓝 (E + k)) := by
      refine (hE.add_const k).congr ?_
      intro ε
      simp only
      ring
    unfold regEnergy
    rw [hE.limUnder_eq, hE'.limUnder_eq]


end QOU.MobiusRegulator
