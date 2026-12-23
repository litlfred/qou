/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePhase
import Mathlib.Topology.UnitInterval

set_option autoImplicit false

/-!
# The bending family moves its vertices continuously

The vertices of the family `Bridge.V B s` of `BridgePhase` are rational in `s ∈ [0, 1]` with
denominators `qq (len B) s y` that stay positive on the strip (`Bridge.qq_pos`), and polynomial
in `s` at the closing corners. So each vertex moves continuously in `s`. This is the one analytic
input of `Bridge.genClosure_deltaEquiv_angS` (`QOU.BraidsAndKnots.Braiding.BridgePhaseClosure`).

## What is a THEOREM here

* `Bridge.V_continuous` — **every vertex of the bending family moves continuously.**

Archimedean step: T3 Bridge.V_continuous

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace Bridge

variable {n K : ℕ}

/-- **Every vertex of the bending family moves continuously in `s ∈ [0, 1]`.** -/
theorem V_continuous {B : GenBraid n K} (hG : Good B) (p : Fin n) (k : ℕ) :
    Continuous fun t : unitInterval => V B t p k := by
  have hm := len_pos hG
  unfold V U
  split_ifs with hk
  · have hy := pt_y_gt hG p hk
    have hq : ∀ t : unitInterval, qq (len B) t (B.pt p k 0 1) ≠ 0 := fun t =>
      (qq_pos hm ⟨t.2.1, t.2.2⟩ hy).ne'
    refine Continuous.sub ?_ (continuous_subtype_val.smul continuous_const)
    refine continuous_pi fun i => ?_
    have hqc : Continuous fun t : unitInterval => qq (len B) t (B.pt p k 0 1) := by
      unfold qq lam; fun_prop
    fin_cases i
    · simp only [Fin.zero_eta, proj_zero']
      exact continuous_const.add (((continuous_const.sub (continuous_subtype_val.div_const _)).mul
        continuous_const).div hqc hq)
    · simp only [Fin.mk_one, proj_one']
      exact continuous_const.div hqc hq
    · simp only [Fin.reduceFinMk, proj_two']
      exact continuous_const.div hqc hq
  · refine Continuous.sub ?_ (continuous_subtype_val.smul continuous_const)
    refine continuous_pi fun i => ?_
    obtain ⟨j, e⟩ : ∃ j, k - K = j := ⟨_, rfl⟩
    rw [e]
    rcases j with _ | _ | _ | _ | j <;> fin_cases i <;>
      simp only [corner, dl, mu, tt, rho, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons] <;> fun_prop

end Bridge

end QOU.MathlibExt.PL
