/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.ModularClause

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `theorem_one_four`

The proof of the theorem as stated in `GWTheorem14`, with the empty exceptional set.

Archimedean step: T3 `theorem_one_four`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul cutPlane latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric

open scoped MatrixGroups

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

/-- **Theorem 1.4** (Garoufalidis–Wheeler), with the empty exceptional set, for every `n`.

The first clause is the connection formula and the second is the modular law of the monodromy. The
third follows from these two. For the last one, the cocycle of `S T^k` is continued across the cut by
moving the contour of the state integral past the poles, and the cocycle relation passes from
smaller to larger lower-left entries of `γ` by Euclid's algorithm; Osgood's lemma turns separate
analyticity into joint analyticity.

Cited result: modularqholonomicmodules#theorem:1.4 -/
theorem theorem_one_four (n : ℕ) : GWTheorem14 n := by
  refine ⟨∅, isClosed_empty, interior_empty, fun p _ z τ hU hV => ?_, fun p _ γ z τ h _ _ => Mexp_modular γ z p h, fun p _ γ z τ hB => ?_, modular_clause ∅⟩
  · exact QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection.connection_formula z p τ hU hV
  · exact cocycles_eq_of_monodromy (jfac_ne γ hB.1.1) hB (fun z p τ hU hV => QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection.connection_formula z p τ hU hV)
      (Mexp_modular γ z p hB.1.1)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
