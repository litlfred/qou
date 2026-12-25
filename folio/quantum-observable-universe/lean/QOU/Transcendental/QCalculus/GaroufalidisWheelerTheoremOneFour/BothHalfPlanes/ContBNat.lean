/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.ContBStep

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contB_nat`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `contB_nat`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem contB_nat (N : ℕ) : ∀ γ : SL(2, ℤ), γ 1 0 = N → (N = 0 → γ 1 1 = 1) → ∃ F F', ContBoth (n := n) γ F F' :=
  euclid_nat (fun γ hc hd => ⟨_, _, contB_one γ hc hd⟩) (fun _ k hs ⟨_, _, hF⟩ => ⟨_, _, contB_step hF k hs⟩) N

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
