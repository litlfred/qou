/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePhase
import QOU.Transcendental.BraidKnotOctonion.Braiding.UnrollPassIsotopy

set_option autoImplicit false

/-!
# A generic braid closure is Δ-equivalent to an angular closed braid

The family `Bridge.V B s` of `BridgePhase` moves its vertices continuously in `s ∈ [0, 1]` (the
denominators of the projective map stay positive), keeps `K + 5` vertices per pass and the
permutation of `B`, and its passes never meet (`Bridge.V_passInjective`). Pass isotopy
(`deltaEquiv_passClosure_of_isotopy`) joins its ends: the closure of `B` (`Bridge.V_zero`,
`GenBraid.genClosure_eq_passClosure`) and the angular closed braid
`angVert (Bridge.dirS B) (Bridge.datS B)` (`Bridge.V_one`).

## What is a THEOREM here

* `Bridge.genClosure_deltaEquiv_angS` — **the closure of a generic braid with a strip piece and
  strands at `y > -x K / 2` is Δ-equivalent to the angular closed braid
  `angVert (dirS B) (datS B)`.**

Archimedean step: T3 Bridge.genClosure_deltaEquiv_angS

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

lemma passClosure_congr {n M : ℕ} {σ : Equiv.Perm (Fin n)} {V W : Fin n → ℕ → Fin 3 → ℝ}
    (hM : 3 ≤ M) (e : V = W) (h : PassInjective M σ V) (h' : PassInjective M σ W) :
    passClosure M σ V hM h = passClosure M σ W hM h' := by
  subst e; rfl

namespace Bridge

variable {n K : ℕ}

/-- **The closure of a generic braid is Δ-equivalent to the angular closed braid at the end of
the bending family.** -/
theorem genClosure_deltaEquiv_angS (B : GenBraid n K) (hG : Good B) (hB : B.Distinct) :
    DeltaEquiv (B.genClosure hB)
      (passClosure (K + 5) B.perm (angVert (dirS B) (datS B)) (by omega)
        (angS_passInjective hG hB)) := by
  have hm := len_pos hG
  have hcont : ∀ p k, Continuous fun t : unitInterval => V B t p k := by
    intro p k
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
  have h := deltaEquiv_passClosure_of_isotopy (K + 5) (by omega) B.perm (fun t => V B t) hcont
    (fun t => V_passInjective hG hB ⟨t.2.1, t.2.2⟩)
  rw [GenBraid.genClosure_eq_passClosure]
  have e0 : V B ((0 : unitInterval) : ℝ) = fun p k => B.pt p k 0 := by
    rw [Set.Icc.coe_zero]; exact V_zero
  have e1 : V B ((1 : unitInterval) : ℝ) = angVert (dirS B) (datS B) := by
    rw [Set.Icc.coe_one]; exact V_one hG
  rwa [passClosure_congr (by omega) e0 _ (B.passInjective hB),
    passClosure_congr (by omega) e1 _ (angS_passInjective hG hB)] at h

end Bridge

end QOU.MathlibExt.PL
