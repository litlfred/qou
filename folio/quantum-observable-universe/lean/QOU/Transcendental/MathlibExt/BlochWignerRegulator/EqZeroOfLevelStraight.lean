import QOU.Transcendental.MathlibExt.BlochWignerRegulator.LevelFormEqZero

/-!
# The values of the Bloch–Wigner function at the complex places, step 4 of 6: `eq_zero_of_levelStraight`

The overview is in `QOU.Transcendental.MathlibExt.BlochWignerRegulator`.

Archimedean step: T3 `MathlibExt.BorelRegulator.eq_zero_of_levelStraight`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

section Discrete

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {φ : ∀ i, R →+* 𝕜 i} (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

variable [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

include hs hR in
/-- A linear form whose class vanishes on all levels vanishes on the part with the right sign. -/
theorem eq_zero_of_levelStraight {m : ℕ} (hm : m ≠ 0) (hb : BasicInjective φ hφ (2 * m)) {l : Dual ℝ (∀ i, 𝕜 i)}
    (h : ∀ N, levelStraight φ N (2 * m + 1) l = 0) {z : ∀ i, 𝕜 i} (hz : z ∈ signedPart 𝕜 m) : l z = 0 := by
  refine eq_zero_of_stableForm hs hR hm hb (l := l) (fun x => ?_) hz
  obtain ⟨y, hy⟩ := (levelIso hs hR (le_refl (2 * (2 * m + 1) + s + 1))).surjective x.1
  rw [← hy, stableForm_levelIso, levelForm_eq_zero hφ (h _)]
  rfl

end Discrete

end MathlibExt.BorelRegulator
