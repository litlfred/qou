/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog

/-!
# Centres of the residue discs

Archimedean step: T3 `exists_centre`

Choose a representative of every class of the relation `‖z - w‖ < 1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- One can choose a centre in every open ball of radius `1`, depending only on the ball. -/
theorem exists_centre : ∃ r : K → K, (∀ z, ‖z - r z‖ < 1) ∧ ∀ z w, ‖z - w‖ < 1 → r z = r w := by
  let s : Setoid K := ⟨fun a b => ‖a - b‖ < 1, ⟨fun a => by simp, fun {a b} h => by
    rwa [norm_sub_rev], fun {a b c} h1 h2 => by
      have e : a - c = (a - b) + (b - c) := by ring
      rw [e]
      exact (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt h1 h2)⟩⟩
  refine ⟨fun z => (Quotient.mk s z).out, fun z => ?_, fun z w h => ?_⟩
  · have : s.r (Quotient.mk s z).out z := Quotient.mk_out z
    rw [norm_sub_rev]; exact this
  · exact congrArg Quotient.out (Quotient.sound h)

end MathlibExt.ColemanPolylog
