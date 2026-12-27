import QOU.Transcendental.MathlibExt.StableTraceForm.StableFormLevelIso

/-!
# The trace forms on the homology of `GL(R)`, step 8 of 10: `stableForm_level`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.stableForm_level`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

section Stable

variable [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

theorem stableForm_level {N p : ℕ} (hp : 2 ≤ p) (hN : 2 * p + s + 1 ≤ N) (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (levelGL R N) ℚ) p) :
    stableForm φ hφ hs hR p l
      (homologyMap ℚ (Subgroup.inclusion (levelGL_le_stableGL R N)) p x) = levelForm φ hφ N p l x := by
  induction N, hN using Nat.le_induction with
  | base => exact stableForm_levelIso φ hφ hs hR p l x
  | succ N hN ih =>
    obtain ⟨y, rfl⟩ := (homologyMap_levelGL_bijective_of_stableRange ℚ hs hR hN).2 x
    rw [levelForm_succ φ hφ hp, ← ih, ← homologyMap_comp]
    rfl

end Stable

end MathlibExt.BorelRegulator
