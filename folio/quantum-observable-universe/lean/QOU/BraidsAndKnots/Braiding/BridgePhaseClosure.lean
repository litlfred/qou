/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Braiding.BridgePhaseIsotopy
import QOU.Transcendental.BraidKnotOctonion.Braiding.UnrollPassIsotopy

set_option autoImplicit false

/-!
# A generic braid closure is Δ-equivalent to an angular closed braid

The family `Bridge.V B s` of `BridgePhase` moves its vertices continuously in `s ∈ [0, 1]`
(`Bridge.V_continuous`), keeps `K + 5` vertices per pass and the permutation of `B`, and its
passes never meet (`Bridge.V_passInjective`). Pass isotopy (`deltaEquiv_passClosure_of_isotopy`)
joins its ends: the closure of `B` (`Bridge.V_zero`, `GenBraid.genClosure_eq_passClosure`) and the
angular closed braid `angVert (Bridge.dirS B) (Bridge.datS B)` (`Bridge.V_one`).

## What is a THEOREM here

* `Bridge.genClosure_deltaEquiv_angS` — **the closure of a generic braid with a strip piece and
  strands at `y > -x K / 2` is Δ-equivalent to the angular closed braid
  `angVert (dirS B) (datS B)`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Bridge

variable {n K : ℕ}

/-- **The closure of a generic braid is Δ-equivalent to the angular closed braid at the end of
the bending family.** -/
theorem genClosure_deltaEquiv_angS (B : GenBraid n K) (hG : Good B) (hB : B.Distinct) :
    DeltaEquiv (B.genClosure hB)
      (passClosure (K + 5) B.perm (angVert (dirS B) (datS B)) (by omega)
        (angS_passInjective hG hB)) := by
  have h := deltaEquiv_passClosure_of_isotopy (K + 5) (by omega) B.perm (fun t => V B t)
    (V_continuous hG) (fun t => V_passInjective hG hB ⟨t.2.1, t.2.2⟩)
  rw [GenBraid.genClosure_eq_passClosure]
  have e0 : V B ((0 : unitInterval) : ℝ) = fun p k => B.pt p k 0 := by
    rw [Set.Icc.coe_zero]; exact V_zero
  have e1 : V B ((1 : unitInterval) : ℝ) = angVert (dirS B) (datS B) := by
    rw [Set.Icc.coe_one]; exact V_one hG
  rwa [passClosure_congr (by omega) e0 _ (B.passInjective hB),
    passClosure_congr (by omega) e1 _ (angS_passInjective hG hB)] at h

end Bridge

end QOU.MathlibExt.PL
