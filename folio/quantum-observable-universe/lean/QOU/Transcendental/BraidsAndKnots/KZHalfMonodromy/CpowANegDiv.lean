import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.LogNegDiv

/-!
# `KZHalfMonodromy`, step 4 of 11: `cpowA_neg_div`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `cpowA_neg_div`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem cpowA_neg_div (A : R) {z : ℂ} (hz : 0 < z.im) :
    cpowA A (-z / (1 - z)) =
      cpowA (-A) (1 - z) * (cpowA A z * NormedSpace.exp ((-(Real.pi * Complex.I)) • A)) := by
  have hc : ∀ a b : ℂ, Commute (a • A) (b • A) := fun a b =>
    ((Commute.refl A).smul_left a).smul_right b
  unfold cpowA
  have hb : ∀ x : R, x ∈ Metric.eball (0 : R) (NormedSpace.expSeries ℂ R).radius := fun x => by
    rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _
  rw [← NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℂ) (hc _ _) (hb _) (hb _),
    ← NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℂ) _ (hb _) (hb _)]
  · rw [log_neg_div hz]; congr 1
    simp only [smul_neg, sub_smul, neg_smul]; abel
  · rw [smul_neg, ← neg_smul]; exact (hc _ _).add_right (hc _ _)

end QOU.KZ.KZHalfMonodromy
