/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Braiding.GenPosStep

set_option autoImplicit false

/-!
# General position near any link, with no edge of turn zero

Every polygonal link in `ℝ³`, given by simple vertex positions `W`, is Δ-equivalent to one whose
positions `W'` lie in any prescribed neighbourhood of `W`, are in general position for the
vertical projection (`Shape.GenPos W' univ`), and have no edge of turn zero about the vertical
axis.

## Why

Move the vertices one at a time with `Shape.GenPos.exists_step_near`, each within `ε` of its
original position, where the ball of radius `ε` about `W` (sup distance) lies in the
neighbourhood. When vertex `b` is placed, the edges from `b` to the neighbours placed before it
get non-zero turn; an edge both of whose ends have been placed keeps its turn, so at the end
every edge has non-zero turn.

## What is a THEOREM here

* `Shape.exists_genPos_near` — **general position, with no edge of turn zero, in every
  neighbourhood of the vertex positions, by a Δ-equivalence.**

Archimedean step: T3 exists_genPos_near

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Topology

namespace Shape

variable {σ : Shape} {W : σ.Slot → R3}

/-- **General position nearby, with no edge of turn zero.** -/
theorem exists_genPos_near (hW : Simple ℝ W) :
    ∀ U ∈ nhds W, ∃ W' ∈ U, ∃ h' : Simple ℝ W', DeltaEquiv (link ℝ W hW) (link ℝ W' h') ∧
      GenPos W' univ ∧ ∀ e, turn (W' e) (W' (nx e)) ≠ 0 := by
  intro U hU
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have key : ∀ T : Finset σ.Slot, ∃ (W' : σ.Slot → R3) (h' : Simple ℝ W'),
      DeltaEquiv (link ℝ W hW) (link ℝ W' h') ∧ GenPos W' ↑T ∧ (∀ t ∈ T, pr (W' t) ≠ 0) ∧
        (∀ e ∈ T, nx e ∈ T → turn (W' e) (W' (nx e)) ≠ 0) ∧ (∀ s, s ∉ T → W' s = W s) ∧
          ∀ s, dist (W' s) (W s) < ε := by
    intro T
    induction T using Finset.induction_on with
    | empty =>
      exact ⟨W, hW, Relation.EqvGen.refl _, by simpa using genPos_empty W, by simp, by simp,
        fun _ _ => rfl, fun s => by simpa using hε⟩
    | @insert b T hb ih =>
      obtain ⟨W₁, h₁, hΔ₁, hG₁, hZ₁, hT₁, hout₁, hd₁⟩ := ih
      obtain ⟨c, hc, h₂, hΔ₂, hG₂, hc0, hcn, hcp⟩ :=
        hG₁.exists_step_near h₁ (fun t ht => hZ₁ t ht) (S := ↑T) (by exact_mod_cast hb) hε
      have hW₁b : W₁ b = W b := hout₁ b hb
      have upd : ∀ t, t ≠ b → Function.update W₁ b c t = W₁ t := fun t ht =>
        Function.update_of_ne ht _ _
      have updb : Function.update W₁ b c b = c := Function.update_self _ _ _
      refine ⟨_, h₂, Relation.EqvGen.trans _ _ _ hΔ₁ hΔ₂, by rw [Finset.coe_insert]; exact hG₂,
        ?_, ?_, ?_, ?_⟩
      · intro t ht
        rcases Finset.mem_insert.mp ht with rfl | ht
        · rw [updb]; exact hc0
        · rw [upd t (fun h => hb (h ▸ ht))]; exact hZ₁ t ht
      · intro e he hne
        by_cases heb : e = b
        · subst heb
          have hn : nx e ∈ T := (Finset.mem_insert.mp hne).resolve_left (nx_ne e)
          rw [updb, upd _ (nx_ne e)]
          exact hcn (by exact_mod_cast hn)
        · have heT : e ∈ T := (Finset.mem_insert.mp he).resolve_left heb
          by_cases hnb : nx e = b
          · have hep : e = pv b := nx_eq_iff.mp hnb
            rw [hnb, updb, upd e heb]
            rw [hep]; exact hcp (by rw [← hep]; exact_mod_cast heT)
          · have hnT : nx e ∈ T := (Finset.mem_insert.mp hne).resolve_left hnb
            rw [upd e heb, upd _ hnb]
            exact hT₁ e heT hnT
      · intro s hs
        have hsb : s ≠ b := fun h => hs (h ▸ Finset.mem_insert_self b T)
        rw [upd s hsb]
        exact hout₁ s (fun h => hs (Finset.mem_insert_of_mem h))
      · intro s
        by_cases hsb : s = b
        · subst hsb; rw [updb, ← hW₁b]; exact hc
        · rw [upd s hsb]; exact hd₁ s
  obtain ⟨W', h', hΔ, hG, -, hT, -, hd⟩ := key Finset.univ
  refine ⟨W', hball ((dist_pi_lt_iff hε).mpr hd), h', hΔ, by simpa using hG,
    fun e => hT e (Finset.mem_univ e) (Finset.mem_univ _)⟩

end Shape

end QOU.MathlibExt.PL
