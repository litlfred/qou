import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.CatEventuallyEqRight

/-!
# Crossings of a disc with joined and reversed curves: `continuousOn_cat`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 continuousOn_cat
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma continuousOn_cat [TopologicalSpace Y] (ha : 0 ≤ a) (ha' : 0 ≤ a')
    (h : ContinuousOn η (Icc 0 a)) (h' : ContinuousOn η' (Icc 0 a')) (he : η a = η' 0) :
    ContinuousOn (cat a η η') (Icc 0 (a + a')) := by
  have e : Icc 0 (a + a') = Icc 0 a ∪ Icc a (a + a') :=
    (Icc_union_Icc_eq_Icc ha (by linarith)).symm
  rw [e]
  refine ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc
  · exact h.congr fun t ht => cat_of_le he ht.2
  · refine (h'.comp (f := fun t => t - a) (by fun_prop) fun t ht =>
      ⟨by linarith [ht.1], by linarith [ht.2]⟩).congr fun t ht => cat_of_ge ht.1

end

end MathlibExt.KhesinClosed
