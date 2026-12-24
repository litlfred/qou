import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopFourLeLoopEnergy
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopIsRoundCircleOfLoopEnergyEqFour
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopRoundCircle
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopEnergyRoundCircle

/-!
# Bryson, Freedman, He and Wang, Theorem A

Among all rectifiable loops the round circles have the least Möbius energy, which is `4`, and a
loop with this energy parametrises a round circle. The source has loops in `ℝ³`; here they are in
any real inner product space. A loop is given in its arc length parameter (`IsLoop`), and the
energy does not depend on the parameter.

Archimedean step: T3 bryson_freedman_he_wang_theorem_A

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Set
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Bryson–Freedman–He–Wang, Theorem A.** Every rectifiable loop has Möbius energy at least `4`.
The round circle of every radius is a rectifiable loop of energy `4`. The image of a loop of
energy `4` is a round circle, and the loop runs around it once.

Cited result: arxiv-math-9301212v1#theorem:A -/
theorem bryson_freedman_he_wang_theorem_A :
    (∀ (ℓ : ℝ) (γ : ℝ → E), IsLoop ℓ γ → 4 ≤ loopEnergy ℓ γ) ∧
    (∀ (c e f : E) (ρ : ℝ), 0 < ρ → ‖e‖ = 1 → ‖f‖ = 1 → ⟪e, f⟫ = 0 →
      IsLoop (2 * Real.pi * ρ) (roundCircle c e f ρ) ∧
        loopEnergy (2 * Real.pi * ρ) (roundCircle c e f ρ) = 4) ∧
    ∀ (ℓ : ℝ) (γ : ℝ → E), IsLoop ℓ γ → loopEnergy ℓ γ = 4 →
      IsRoundCircle (range γ) ∧ InjOn γ (Ico 0 ℓ) :=
  ⟨fun _ _ h => h.four_le_loopEnergy,
    fun _ _ _ _ hρ he hf hef =>
      ⟨isLoop_roundCircle hρ he hf hef, loopEnergy_roundCircle hρ he hf hef⟩,
    fun _ _ h h4 => h.isRoundCircle_of_loopEnergy_eq_four h4⟩

end MobiusEnergy
