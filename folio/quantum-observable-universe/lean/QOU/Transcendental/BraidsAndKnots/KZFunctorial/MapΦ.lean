import QOU.Transcendental.BraidsAndKnots.KZFunctorial.MapTpow
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `KZFunctorial`, step 3 of 3: `map_Φ`

Split from `QOU.Transcendental.BraidsAndKnots.KZFunctorial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 map_Φ
-/


namespace QOU.KZ.KZFunctorial

open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ QOU.KZ.KZPentagon
variable {R S : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
  [NormedRing S] [NormedAlgebra ℂ S] [CompleteSpace S]


/-- **Functoriality of `Φ_KZ`.** -/
theorem map_Φ (f : R →ₐ[ℂ] S) (hf : Continuous f) (A B : R) (hA : NonResonant A)
    (hB : NonResonant B) (hfA : NonResonant (f A)) (hfB : NonResonant (f B)) :
    f (Φ A B hA hB) = Φ (f A) (f B) hfA hfB := by
  obtain ⟨hu, hΦ⟩ := phiKZ_spec A B (H0 A B hA) (H0 B A hB) (H0_zero _ _ hA) (H0_gauge _ _ hA)
    (H0_zero _ _ hB) (H0_gauge _ _ hB)
  have e₀ := map_H0 f A B hA hfA
  have e₁ := map_H0 f B A hB hfB
  refine ((kz_associator (f A) (f B) (H0 (f A) (f B) hfA) (H0 (f B) (f A) hfB)
    (H0_zero _ _ hfA) (H0_gauge _ _ hfA) (H0_zero _ _ hfB) (H0_gauge _ _ hfB)).unique
    ⟨hu.map f, fun t ht => ?_⟩ (phiKZ_spec _ _ _ _ _ _ _ _))
  have h := congrArg f (hΦ t ht)
  have ht0 : |t| < 1 := by rw [abs_of_pos ht.1]; exact ht.2
  have ht1 : |1 - t| < 1 := by rw [abs_of_pos (by linarith [ht.2])]; linarith [ht.1]
  simp only [G₀, G₁, map_mul, map_series f hf (boundedOn_H0 A B hA) ht0,
    map_series f hf (boundedOn_H0 B A hB) ht1, map_tpow f hf, e₀, e₁] at h
  simpa only [G₀, G₁, Φ] using h


end QOU.KZ.KZFunctorial
