import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.BraidsAndKnots.NeumannFrames.ContDiffAtSmul

/-!
# A smooth choice of the sign of an invariant frame can be moved by the group

Archimedean step: T3 IsSheet.smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **Moving a smooth choice of the sign.** -/
theorem IsSheet.smul {u : (Fin 3 → ℝ) → SL2C} {G : SL2C} {U' : Set (Fin 3 → ℝ)}
    (hu : ∀ p ∈ upperHalfSpace, G • p ∈ U' → SameFrame (u (G • p)) (G * u p)) {β' : (Fin 3 → ℝ) → SL2C} (h' : IsSheet u U' β') :
    ContinuousOn (fun p : Fin 3 → ℝ => G • p) upperHalfSpace ∧ IsSheet u (upperHalfSpace ∩ (fun p => G • p) ⁻¹' U') fun p => G⁻¹ * β' (G • p) := by
  have hUo : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  let β₃ : (Fin 3 → ℝ) → SL2C := fun p => G⁻¹ * β' (G • p)
  have hcs : ∀ p ∈ upperHalfSpace, ContDiffAt ℝ 2 (fun q => G • q) p := fun p hp => contDiffAt_smul (Γ := ⊤) ⟨G, trivial⟩ hp
  have hcont : ContinuousOn (fun p : Fin 3 → ℝ => G • p) upperHalfSpace := fun p hp => (hcs p hp).continuousAt.continuousWithinAt
  have hO : IsOpen (upperHalfSpace ∩ (fun p => G • p) ⁻¹' U') := hcont.isOpen_inter_preimage hUo h'.isOpen
  exact ⟨hcont,
    { isOpen := hO
      smooth := fun i j => by
        have e : (fun q => β₃ q i j) = fun q => G⁻¹ i 0 * β' (G • q) 0 j + G⁻¹ i 1 * β' (G • q) 1 j := funext fun q => by
          show (G⁻¹ * β' (G • q)) i j = _
          rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
        rw [e]
        have : ∀ i, ContDiffOn ℝ 2 (fun q => β' (G • q) i j) (upperHalfSpace ∩ (fun p => G • p) ⁻¹' U') := fun i =>
          (h'.smooth i j).comp (fun p hp => (hcs p hp.1).contDiffWithinAt) fun p hp => hp.2
        exact (contDiffOn_const.mul (this 0)).add (contDiffOn_const.mul (this 1))
      same := fun p hp => by
        have h1 := h'.same _ hp.2
        rcases hu p hp.1 hp.2 with h2 | h2 <;> rcases h1 with h1 | h1
        · exact Or.inl (by show u p = G⁻¹ * β' (G • p); rw [← h1, h2, inv_mul_cancel_left])
        · exact Or.inr (by show u p = -(G⁻¹ * β' (G • p)); rw [← mul_neg, ← h1, h2, inv_mul_cancel_left])
        · exact Or.inr (by show u p = -(G⁻¹ * β' (G • p)); rw [← h1, h2, mul_neg, neg_neg, inv_mul_cancel_left])
        · exact Or.inl (by show u p = G⁻¹ * β' (G • p); rw [show β' (G • p) = -u (G • p) by rw [h1, neg_neg], h2, neg_neg, inv_mul_cancel_left]) }⟩

end QOU.HyperbolicVolume.Neumann
