import QOU.Transcendental.MathlibExt.GelfondSchneider.RationalOfExp
import Mathlib.RingTheory.Algebraic.Integral

/-!
# The Gelfond–Schneider theorem (Hilbert's seventh problem)

Archimedean step: T1 transcendental_exp

The proof follows Gelfond. Siegel's lemma gives a nonzero exponential sum whose derivatives vanish to high order at many integers, and the first
derivative that does not vanish is an algebraic number, up to a power of `L`. The maximum principle makes it too small for an algebraic number of its size.
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open IntermediateField

/-- **The Gelfond–Schneider theorem**, for every value of the power: if `L ≠ 0` is a logarithm of an algebraic number and `b` is algebraic and
irrational, then `exp (b L)` is transcendental. The number `exp L` may be `1`, for example with `L = 2 π i`. -/
theorem transcendental_exp {L b : ℂ} (hL : L ≠ 0) (ha : IsAlgebraic ℚ (Complex.exp L)) (hb : IsAlgebraic ℚ b) (hirr : ∀ r : ℚ, b ≠ r) :
    Transcendental ℚ (Complex.exp (b * L)) := fun hc => by
  let S : Set ℂ := {Complex.exp L, b, Complex.exp (b * L)}
  have hS : ∀ x ∈ S, IsIntegral ℚ x := by
    rintro x (rfl | rfl | rfl)
    exacts [ha.isIntegral, hb.isIntegral, hc.isIntegral]
  haveI : Finite S := Set.toFinite S
  haveI : FiniteDimensional ℚ (adjoin ℚ S) := finiteDimensional_adjoin hS
  haveI : NumberField (adjoin ℚ S) := ⟨⟩
  have h1 : Complex.exp L ∈ adjoin ℚ S := subset_adjoin ℚ S (by simp [S])
  have h2 : b ∈ adjoin ℚ S := subset_adjoin ℚ S (by simp [S])
  have h3 : Complex.exp (b * L) ∈ adjoin ℚ S := subset_adjoin ℚ S (by simp [S])
  obtain ⟨t, ht⟩ := exists_rat_of_exp (algebraMap (adjoin ℚ S) ℂ) (α := ⟨_, h1⟩) (β := ⟨b, h2⟩) (γ := ⟨_, h3⟩) hL rfl rfl
  exact hirr t (by simpa using congrArg (algebraMap (adjoin ℚ S) ℂ) ht)

end MathlibExt.GelfondSchneider
