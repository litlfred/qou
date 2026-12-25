import Mathlib.MeasureTheory.Constructions.BorelSpace.Real
import MathlibExt.StarGramSchmidtTriangular

/-!
# Measurability of products of vectors

Sums, products and inverses of measurable functions are measurable, if the involution and the
inverse of the ring are.  No measure enters.

* `FrameIntegral.measurable_dot`, `FrameIntegral.measurable_coef`: the Gram–Schmidt products.
* `FrameIntegral.measurable_snoc`: the extension of a finite sequence by one term.
* `ProductDomination.measurable_prod_apply`: a product of functions of separate variables.
-/

namespace MathlibExt.FrameIntegral

open StarDot

variable {A : Type*} [CommRing A] [StarRing A] [MeasurableSpace A] [MeasurableAdd₂ A]
  [MeasurableMul₂ A] {n : ℕ}

/-- The product of vectors is measurable if the involution is measurable. -/
theorem measurable_dot (hs : Measurable (star : A → A)) {Ω : Type*} [MeasurableSpace Ω]
    {f g : Ω → Fin n → A} (hf : Measurable f) (hg : Measurable g) :
    Measurable fun ω => dot (f ω) (g ω) :=
  Finset.measurable_sum _ fun i _ => (hs.comp ((measurable_pi_apply i).comp hf)).mul
    ((measurable_pi_apply i).comp hg)

/-- The coefficients are measurable if the involution and the inverse are measurable. -/
theorem measurable_coef (hs : Measurable (star : A → A))
    (hi : Measurable (Ring.inverse : A → A)) {Ω : Type*} [MeasurableSpace Ω]
    {f g : Ω → Fin n → A} (hf : Measurable f) (hg : Measurable g) :
    Measurable fun ω => coef (f ω) (g ω) :=
  (hi.comp (measurable_dot hs hf hf)).mul (measurable_dot hs hf hg)

theorem measurable_snoc {X : Type*} [MeasurableSpace X] (k : ℕ) :
    Measurable fun p : (Fin k → X) × X => (Fin.snoc p.1 p.2 : Fin (k + 1) → X) := by
  refine measurable_pi_iff.2 fun i => ?_
  induction i using Fin.lastCases with
  | last => simpa only [Fin.snoc_last] using measurable_snd
  | cast i =>
    simp only [Fin.snoc_castSucc]
    exact (measurable_pi_apply i).comp measurable_fst

end MathlibExt.FrameIntegral

namespace MathlibExt.ProductDomination

open scoped ENNReal

variable {X : Type*} [MeasurableSpace X]

theorem measurable_prod_apply {V : Type*} [Fintype V] {f : V → X → ℝ≥0∞}
    (hf : ∀ i, Measurable (f i)) : Measurable fun x : V → X => ∏ i, f i (x i) :=
  Finset.measurable_prod _ fun i _ => (hf i).comp (measurable_pi_apply i)

end MathlibExt.ProductDomination
