/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.Defs
import QOU.Transcendental.MathlibExt.ResidueTheorem.PrincipalPart

/-!
# A meromorphic function has a polar part

Archimedean step: T3 `exists_hasPolarPart`
-/

set_option autoImplicit false

open Set Filter Topology Polynomial

namespace Complex.SeparatedContour
open Complex.LineResidue

/-- A function that is meromorphic at `p` has a polar part there. -/
theorem exists_hasPolarPart {f : ℂ → ℂ} {p : ℂ} (h : MeromorphicAt f p) : ∃ A, HasPolarPart f p A := by
  obtain ⟨N, c, g, hg, e⟩ := ResidueTheorem.exists_principal_part h
  refine ⟨∑ k ∈ Finset.range (N + 1), C (c k) * X ^ (k + 1), g, hg, ?_⟩
  filter_upwards [e] with z hz
  rw [hz, eval_finset_sum]
  simp [ResidueTheorem.principal]

end Complex.SeparatedContour
