import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.RegCat

/-!
# Crossings of a disc with joined and reversed curves: `hasDerivAt_rev`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 hasDerivAt_rev
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a a' : ℝ} {η η' : ℝ → E3}

lemma hasDerivAt_rev {t : ℝ} (h : DifferentiableAt ℝ η (a - t)) :
    HasDerivAt (rev a η) (-deriv η (a - t)) t := by
  have h1 : HasDerivAt (fun s => a - s) (-1 : ℝ) t := by simpa using (hasDerivAt_id t).const_sub a
  have h2 := h.hasDerivAt.scomp t h1
  simp only [Function.comp_def, neg_one_smul] at h2
  exact h2

end

end MathlibExt.KhesinClosed
