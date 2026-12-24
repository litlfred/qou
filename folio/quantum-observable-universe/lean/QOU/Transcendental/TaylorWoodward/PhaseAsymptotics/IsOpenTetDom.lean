/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.AbsEOfMem

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `isOpen_tetDom`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace EdgeSpace

theorem isOpen_tetDom : IsOpen tetDom := by
  have e : tetDom = edgeDom ∩ {y | 0 < y.1 ∧ 0 < y.2.1 ∧ 0 < y.2.2.1 ∧ 0 < y.2.2.2.1 ∧ 0 < y.2.2.2.2.1 ∧ 0 < y.2.2.2.2.2} :=
    Subset.antisymm (fun y h => ⟨tetDom_subset h, h.1⟩) fun y h => mem_tetDom h.2 h.1
  rw [e]
  refine isOpen_dom.inter ?_
  have c : ∀ g : EdgeSpace → ℝ, Continuous g → IsOpen {y | 0 < g y} := fun g h => isOpen_lt continuous_const h
  exact (c (fun y => y.1) (by fun_prop)).inter ((c (fun y => y.2.1) (by fun_prop)).inter ((c (fun y => y.2.2.1) (by fun_prop)).inter
    ((c (fun y => y.2.2.2.1) (by fun_prop)).inter ((c (fun y => y.2.2.2.2.1) (by fun_prop)).inter
      (c (fun y => y.2.2.2.2.2) (by fun_prop))))))

end EdgeSpace

end

end QOU.TaylorWoodward
