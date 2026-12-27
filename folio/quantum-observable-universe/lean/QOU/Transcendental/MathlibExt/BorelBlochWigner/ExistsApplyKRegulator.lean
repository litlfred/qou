import QOU.Transcendental.MathlibExt.BorelBlochWigner.LevelStraightImAt

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function, step 2 of 8: `exists_apply_kRegulator`

The overview is in `QOU.Transcendental.MathlibExt.BorelBlochWigner`.

Archimedean step: T3 `MathlibExt.BorelRegulator.exists_apply_kRegulator`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory PlaneBlochMap

open QOU.Archimedean PlaneConfiguration

variable {R : Type} [CommRing R] {α β : Type} [Fintype (α ⊕ β)] (φ : ∀ w : α ⊕ β, R →+* PlaceField w)

section

variable {S : Type} [CommRing S] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] (ψ : ∀ i, S →+* 𝕜 i)
  (hψ : ∀ B : ℝ, {x : S | ∀ i, ‖ψ i x‖ ≤ B}.Finite) [DecidableEq S] {s : ℕ} (hs : 1 ≤ s) (hS : StableRange s S)

/-- Every class in rational K-theory comes from a level, where the regulator is the straight class. -/
theorem exists_apply_kRegulator (m : ℕ) (x : RationalK S (2 * m + 1)) :
    ∃ (N : ℕ) (y : groupHomology (Rep.trivial ℚ (levelGL S N) ℚ) (2 * m + 1)),
      homologyMap ℚ (inStable S N) (2 * m + 1) y = x.1 ∧
        ∀ l : Dual ℝ (∀ i, 𝕜 i), l (kRegulator ψ hψ hs hS m x).1 = levelStraight ψ N (2 * m + 1) l y := by
  obtain ⟨y, hy⟩ := (levelIso hs hS (le_refl (2 * (2 * m + 1) + s + 1))).surjective x.1
  refine ⟨_, y, hy, fun l => (apply_regulator ψ hψ hs hS (2 * m + 1) l x.1).trans ?_⟩
  rw [← levelForm_eq_levelStraight ψ hψ, ← hy]
  exact stableForm_levelIso (φ := ψ) (hφ := hψ) hs hS (2 * m + 1) l y

end

end MathlibExt.BorelRegulator
