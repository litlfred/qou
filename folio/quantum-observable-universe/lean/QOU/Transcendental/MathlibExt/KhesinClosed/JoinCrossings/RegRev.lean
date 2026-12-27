import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.HasDerivAtRev

/-!
# Crossings of a disc with joined and reversed curves: `Reg.rev`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 Reg.rev
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a a' : ℝ} {η η' : ℝ → E3}

lemma Reg.rev (h : Reg a η) : Reg a (rev a η) := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  refine ⟨continuousOn_rev h1, (fun t => a - t) '' C, hC.image _, B, fun t ht => ?_⟩
  obtain ⟨h2, h3⟩ := hB (a - t) ⟨⟨by linarith [ht.1.2], by linarith [ht.1.1]⟩, fun h =>
    ht.2 ⟨a - t, h, sub_sub_cancel a t⟩⟩
  have h4 := hasDerivAt_rev h2
  exact ⟨h4.differentiableAt, by rw [h4.deriv, norm_neg]; exact h3⟩

end

end MathlibExt.KhesinClosed
