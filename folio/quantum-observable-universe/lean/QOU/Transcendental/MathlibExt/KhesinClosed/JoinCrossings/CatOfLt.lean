import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.DifferentiableAtShift

/-!
# Crossings of a disc with joined and reversed curves: `cat_of_lt`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 cat_of_lt
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- First `η` on `[0, a]`, then `η'`. -/
noncomputable def cat {Y : Type*} (a : ℝ) (η η' : ℝ → Y) (t : ℝ) : Y :=
  if t < a then η t else η' (t - a)

/-- The reversed curve. -/
def rev {Y : Type*} (a : ℝ) (η : ℝ → Y) (t : ℝ) : Y := η (a - t)

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma cat_of_lt {t : ℝ} (h : t < a) : cat a η η' t = η t := if_pos h

end

end MathlibExt.KhesinClosed
