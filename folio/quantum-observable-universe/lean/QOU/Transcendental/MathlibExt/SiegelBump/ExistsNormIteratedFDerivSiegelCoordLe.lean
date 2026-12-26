import QOU.Transcendental.MathlibExt.SiegelBump.ContDiffAtSiegelCoord

/-!
# A bump function on a Siegel set, step 10 of 12: `exists_norm_iteratedFDeriv_siegelCoord_le`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.exists_norm_iteratedFDeriv_siegelCoord_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Growth

variable {A : Type} [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))

include hπ hs

/-- **The growth of the derivatives of the coordinates on a Siegel set.** -/
theorem exists_norm_iteratedFDeriv_siegelCoord_le (c : ℝ) (j : SiegelIndex ι N) (n : ℕ) :
    ∃ C, ∀ a : Aˣ, IsSiegel π c (sandwich (a : A) (star (a : A)) (1 : Herm A) : Herm A) →
      ‖iteratedFDeriv ℝ (n + 1) (fun x : Herm A =>
        siegelCoord π j (sandwich (a : A) (star (a : A)) x : Herm A)) 1‖ ≤
          C * (‖(a : A)‖ * ‖(↑a⁻¹ : A)‖) ^ (n + 1) := by
  have hc {i : ι} {k l : ℕ} (hk : k < N) (hl : l < N) : ∃ C, 0 ≤ C ∧ ∀ a : Aˣ,
      IsSiegel π c (sandwich (a : A) (star (a : A)) (1 : Herm A) : Herm A) →
      ‖iteratedFDeriv ℝ (n + 1) (fun x : Herm A =>
        coordAt (π i) k l (sandwich (a : A) (star (a : A)) x : Herm A)) 1‖ ≤
          C * (‖(a : A)‖ * ‖(↑a⁻¹ : A)‖) ^ (n + 1) := by
    obtain ⟨C, hC, h⟩ := (exists_norm_iteratedFDeriv_coordAt_le (π i) (hπ i) (hs i) hk hl).2
      (c + c) (n + 1)
    refine ⟨C, hC, fun a ha => (h a fun m hm => ?_).trans
      (mul_le_mul_of_nonneg_left (le_self_pow₀ (one_le_norm_mul_norm_inv a) n.succ_ne_zero) hC)⟩
    rw [sandwich_one] at ha
    exact ha.norm_coordAt_le i hm hl
  match j with
  | .inl (i, k, l, true) =>
    obtain ⟨C, hC, h⟩ := hc (i := i) k.2 l.2
    obtain ⟨B, hB, hT⟩ := exists_norm_iteratedFDeriv_clm_comp_le (E := Herm A)
      (RCLike.reCLM (K := 𝕜 i))
    refine ⟨B * C, fun a ha => (hT _ _ ((exists_norm_iteratedFDeriv_coordAt_le (π i) (hπ i) (hs i)
      k.2 l.2).1 a) (n + 1)).trans ?_⟩
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (h a ha) hB
  | .inl (i, k, l, false) =>
    obtain ⟨C, hC, h⟩ := hc (i := i) k.2 l.2
    obtain ⟨B, hB, hT⟩ := exists_norm_iteratedFDeriv_clm_comp_le (E := Herm A)
      (RCLike.imCLM (K := 𝕜 i))
    refine ⟨B * C, fun a ha => (hT _ _ ((exists_norm_iteratedFDeriv_coordAt_le (π i) (hπ i) (hs i)
      k.2 l.2).1 a) (n + 1)).trans ?_⟩
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (h a ha) hB
  | .inr (i, i', p) =>
    obtain ⟨C, hC, h⟩ := (exists_norm_iteratedFDeriv_ratio_le (π i) (hπ i) (hs i) (π i') (hπ i')
      (hs i') p.1.1.2 p.1.2.2).2 (n + 1)
    refine ⟨C * c, fun a ha => (h a).trans ?_⟩
    have h₁ := ha (.inr (i, i', p))
    rw [sandwich_one] at h₁
    have hc₀ : 0 ≤ C * c := mul_nonneg hC ((abs_nonneg _).trans h₁)
    exact (mul_le_mul_of_nonneg_left h₁ hC).trans
      (le_mul_of_one_le_right hc₀ (one_le_pow₀ (one_le_norm_mul_norm_inv a)))

end Growth

end MathlibExt.GramCoordinates
