import QOU.Transcendental.MathlibExt.SiegelBump.OneLeNormMulNormInv

/-!
# A bump function on a Siegel set, step 9 of 12: `contDiffAt_siegelCoord`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.contDiffAt_siegelCoord`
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

omit [NormOneClass A] in
theorem contDiffAt_siegelCoord (j : SiegelIndex ι N) (a : Aˣ) : ContDiffAt ℝ ∞
    (fun x : Herm A => siegelCoord π j (sandwich (a : A) (star (a : A)) x : Herm A)) 1 :=
  match j with
  | .inl (i, k, l, true) => (RCLike.reCLM (K := 𝕜 i)).contDiff.contDiffAt.comp (1 : Herm A)
      ((exists_norm_iteratedFDeriv_coordAt_le (π i) (hπ i) (hs i) k.2 l.2).1 a)
  | .inl (i, k, l, false) => (RCLike.imCLM (K := 𝕜 i)).contDiff.contDiffAt.comp (1 : Herm A)
      ((exists_norm_iteratedFDeriv_coordAt_le (π i) (hπ i) (hs i) k.2 l.2).1 a)
  | .inr (i, i', p) => (exists_norm_iteratedFDeriv_ratio_le (π i) (hπ i) (hs i) (π i') (hπ i')
      (hs i') p.1.1.2 p.1.2.2).1 a

end Growth

end MathlibExt.GramCoordinates
