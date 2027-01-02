import QOU.Transcendental.BraidsAndKnots.KZFunctorial
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `KZFunctorial`, step 2 of 3: `map_tpow`

Split from `QOU.Transcendental.BraidsAndKnots.KZFunctorial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 map_tpow
-/


namespace QOU.KZ.KZFunctorial

open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
variable {R S : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
  [NormedRing S] [NormedAlgebra ℂ S] [CompleteSpace S]


omit [CompleteSpace S] in
theorem map_tpow (f : R →ₐ[ℂ] S) (hf : Continuous f) (A : R) (t : ℝ) :
    f (tpow A t) = tpow (f A) t := by
  unfold tpow
  rw [NormedSpace.map_exp_of_mem_ball (𝕂 := ℂ) f hf _ (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _), map_real_smul f hf]


end QOU.KZ.KZFunctorial
