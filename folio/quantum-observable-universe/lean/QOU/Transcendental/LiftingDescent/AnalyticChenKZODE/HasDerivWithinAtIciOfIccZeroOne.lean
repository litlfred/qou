import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.ContinuousOn

/-!
# `AnalyticChenKZODE`, step 2 of 12: `hasDerivWithinAt_Ici_of_Icc_zero_one`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T1 hasDerivWithinAt_Ici_of_Icc_zero_one
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section PicardAndGronwall
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

omit [CompleteSpace A] [NormOneClass A] in
lemma hasDerivWithinAt_Ici_of_Icc_zero_one {f : ℝ → A} {f' : A} {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1)
    (h : HasDerivWithinAt f f' (Icc 0 1) t) : HasDerivWithinAt f f' (Ici t) t := by
  have hmem : Icc (0 : ℝ) 1 ∈ nhdsWithin t (Ici t) :=
    Filter.mem_of_superset (Icc_mem_nhdsGE ht.2) (Icc_subset_Icc_left ht.1)
  exact (hasDerivWithinAt_inter' hmem).1 (h.mono inter_subset_right)

end PicardAndGronwall
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
