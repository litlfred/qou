import QOU.Transcendental.MathlibExt.SiegelBump.NormLeAbsReAddAbsIm

/-!
# A bump function on a Siegel set, step 5 of 12: `IsSiegel.norm_coordAt_le`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.IsSiegel.norm_coordAt_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Defs

variable {A : Type} [NormedRing A] (π : ∀ i, A →+* Op (𝕜 i) N)

variable {π}

theorem IsSiegel.norm_coordAt_le {c : ℝ} {x : A} (h : IsSiegel π c x) (i : ι) {k l : ℕ} (hk : k < N)
    (hl : l < N) : ‖coordAt (π i) k l x‖ ≤ c + c :=
  (norm_le_abs_re_add_abs_im _).trans
    (add_le_add (h (.inl (i, ⟨k, hk⟩, ⟨l, hl⟩, true))) (h (.inl (i, ⟨k, hk⟩, ⟨l, hl⟩, false))))

end Defs

end MathlibExt.GramCoordinates
