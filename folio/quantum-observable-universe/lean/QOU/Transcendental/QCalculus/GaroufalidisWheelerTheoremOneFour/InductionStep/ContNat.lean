/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InductionStep.ContStep

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cont_nat`

Continuation of the cocycle of every matrix with lower left entry `c ≥ 0`, by induction on `c`.

Archimedean step: T3 `cont_nat`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT entries_det jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant)

open scoped MatrixGroups

variable {n : ℕ}

theorem cont_nat (N : ℕ) : ∀ γ : SL(2, ℤ), γ 1 0 = N → (N = 0 → γ 1 1 = 1) → ∃ F F', CocycleCont (n := n) γ F F' :=
  euclid_nat (fun γ hc hd => ⟨_, _, cont_one γ hc hd⟩) (fun _ k hs ⟨_, _, hF⟩ => ⟨_, _, cont_step hF k hs⟩) N

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
