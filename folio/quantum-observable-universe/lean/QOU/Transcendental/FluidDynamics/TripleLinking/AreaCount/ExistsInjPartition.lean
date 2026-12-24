import Mathlib.MeasureTheory.Function.Jacobian

/-!
# The area formula with an integer multiplicity: `exists_inj_partition`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.AreaCount`.

Archimedean step: T2 `exists_inj_partition`

-- Ref: H. Federer, *Geometric measure theory*, 3.2.3.
-/

set_option autoImplicit false

open MeasureTheory Set Function
open scoped NNReal ENNReal

namespace QOU.TripleLinking

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  (μ : Measure E) [μ.IsAddHaarMeasure]

/-- A map with invertible derivatives is injective on the pieces of a countable measurable partition. -/
lemma exists_inj_partition {Φ : E → E} {Φ' : E → E →L[ℝ] E} {s : Set E} (hd : ∀ x ∈ s, HasFDerivWithinAt Φ (Φ' x) s x)
    (hdet : ∀ x ∈ s, (Φ' x).det ≠ 0) :
    ∃ t : ℕ → Set E, Pairwise (Disjoint on t) ∧ (∀ n, MeasurableSet (t n)) ∧ s ⊆ ⋃ n, t n ∧ ∀ n, InjOn Φ (s ∩ t n) := by
  rcases subsingleton_or_nontrivial E with hE | hE
  · exact ⟨fun n => if n = 0 then univ else ∅, fun i j hij => by
      rcases eq_or_ne i 0 with rfl | hi
      · simp [Function.onFun, hij.symm]
      · simp [Function.onFun, hi], fun n => by dsimp only; split_ifs <;> simp, fun x _ => mem_iUnion.2 ⟨0, by simp⟩,
      fun n x _ y _ _ => Subsingleton.elim x y⟩
  let r : (E →L[ℝ] E) → ℝ≥0 := fun A => if h : A.det ≠ 0 then ‖((A.toContinuousLinearEquivOfDetNeZero h).symm : E →L[ℝ] E)‖₊⁻¹ / 2 else 1
  have pos : ∀ (A : E →L[ℝ] E) (h : A.det ≠ 0), 0 < ‖((A.toContinuousLinearEquivOfDetNeZero h).symm : E →L[ℝ] E)‖₊⁻¹ := fun A h =>
    inv_pos.2 (ContinuousLinearEquiv.nnnorm_symm_pos _)
  obtain ⟨t, A, ht, hm, hc, ha, hA⟩ := exists_partition_approximatesLinearOn_of_hasFDerivWithinAt Φ s Φ' hd r fun A => by
    simp only [r]; split_ifs with h
    · exact (half_pos (pos A h)).ne'
    · exact one_ne_zero
  refine ⟨t, ht, hm, hc, fun n => ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp
  obtain ⟨y, hy, hAy⟩ := hA hs n
  have h : (A n).det ≠ 0 := hAy ▸ hdet y hy
  have hn := ha n
  have e : r (A n) = ‖(((A n).toContinuousLinearEquivOfDetNeZero h).symm : E →L[ℝ] E)‖₊⁻¹ / 2 := by simp only [r, dif_pos h]
  rw [e] at hn
  exact ApproximatesLinearOn.injOn (f' := (A n).toContinuousLinearEquivOfDetNeZero h) hn (Or.inr (half_lt_self (pos _ h)))

end QOU.TripleLinking
