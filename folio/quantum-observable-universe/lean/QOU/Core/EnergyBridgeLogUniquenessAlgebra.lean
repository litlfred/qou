import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.ReviewSalvage.EnergyBridgeLogUniqueness`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.ReviewSalvage.EnergyBridgeLogUniqueness`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.MassTheory.ReviewSalvage

/-- `g` turns products of positive reals into sums. -/
def MulToAddOnPos (g : ℝ → ℝ) : Prop :=
  ∀ x y : ℝ, 0 < x → 0 < y → g (x * y) = g x + g y

/-- The same energy is additive on any pair on which `τ` is multiplicative
(for example across a cut, #10484 `chain_paired_tr`). -/
theorem energy_additive {W : Type*} [Mul W] (τ E : W → ℝ) (g : ℝ → ℝ)
    (hfac : ∀ w, E w = g (τ w)) (hpos : ∀ w, 0 < τ w)
    (hadd : MulToAddOnPos g) (a b : W) (hmul : τ (a * b) = τ a * τ b) :
    E (a * b) = E a + E b := by
  rw [hfac, hfac, hfac, hmul]; exact hadd _ _ (hpos a) (hpos b)

end QOU.MassTheory.ReviewSalvage

