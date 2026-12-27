import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.DerivShift

/-!
# Crossings of a disc with joined and reversed curves: `Reg.cat`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 Reg.cat
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a a' : ℝ} {η η' : ℝ → E3}

lemma Reg.cat (ha : 0 ≤ a) (ha' : 0 ≤ a') (h : Reg a η) (h' : Reg a' η') (he : η a = η' 0) :
    Reg (a + a') (cat a η η') := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  obtain ⟨h2, C', hC', B', hB'⟩ := h'
  refine ⟨continuousOn_cat ha ha' h1 h2 he, insert a (C ∪ (fun t => t + a) '' C'),
    (hC.union (hC'.image _)).insert a, max B B', fun t ht => ?_⟩
  obtain ⟨ht1, ht2⟩ := ht
  rw [mem_insert_iff, mem_union, not_or, not_or] at ht2
  rcases lt_or_gt_of_ne ht2.1 with h3 | h3
  · have h4 := cat_eventuallyEq_left (η := η) (η' := η') h3
    obtain ⟨h5, h6⟩ := hB t ⟨⟨ht1.1, h3⟩, ht2.2.1⟩
    exact ⟨h4.differentiableAt_iff.2 h5, by rw [h4.deriv_eq]; exact h6.trans (le_max_left _ _)⟩
  · have h4 := cat_eventuallyEq_right (η := η) (η' := η') h3
    obtain ⟨h5, h6⟩ := hB' (t - a) ⟨⟨by linarith, by linarith [ht1.2]⟩, fun h =>
      ht2.2.2 ⟨t - a, h, sub_add_cancel t a⟩⟩
    have h7 : DifferentiableAt ℝ (fun s => η' (s - a)) t :=
      differentiableAt_shift h5
    exact ⟨h4.differentiableAt_iff.2 h7, by
      rw [h4.deriv_eq, deriv_shift]; exact h6.trans (le_max_right _ _)⟩

end

end MathlibExt.KhesinClosed
