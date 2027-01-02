import QOU.Transcendental.BraidsAndKnots.KZHexagon
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral

/-!
# `e^{−iπX}` is natural along continuous algebra maps

Bean `qou-tnz5`.

Archimedean step: T2 map_eπ

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.AssociatorLaws

open QOU.KZ.KZHexagon

theorem map_eπ {R S : Type u} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
    [NormedRing S] [NormedAlgebra ℂ S] [CompleteSpace S] (f : R →ₐ[ℂ] S) (hf : Continuous f)
    (A : R) : f (eπ A) = eπ (f A) := by
  unfold eπ
  rw [NormedSpace.map_exp_of_mem_ball (𝕂 := ℂ) f hf _ (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _), map_smul]

end QOU.KZ.AssociatorLaws
