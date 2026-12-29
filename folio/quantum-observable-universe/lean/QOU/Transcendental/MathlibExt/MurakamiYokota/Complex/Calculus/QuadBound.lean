import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Complex.Basic

/-!
# Two lemmas on critical points: `quad_bound`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `quad_bound`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

/-- A function with `f'' ≤ -m` and `f' = 0` at `y₀` is below a parabola. -/
theorem quad_bound {f f' f'' : ℝ → ℝ} {a b y₀ m : ℝ} (hy : y₀ ∈ Icc a b)
    (h1 : ∀ y ∈ Icc a b, HasDerivAt f (f' y) y) (h2 : ∀ y ∈ Icc a b, HasDerivAt f' (f'' y) y)
    (h0 : f' y₀ = 0) (hm : ∀ y ∈ Icc a b, f'' y ≤ -m) {y : ℝ} (h : y ∈ Icc a b) :
    f y ≤ f y₀ - m / 2 * (y - y₀) ^ 2 := by
  have k1 : ∀ y ∈ Icc a b, HasDerivAt (fun y => f' y + m * (y - y₀)) (f'' y + m) y := fun y hy => by
    exact ((h2 y hy).add (((hasDerivAt_id y).sub_const y₀).const_mul m)).congr_deriv (by simp)
  have k2 : ∀ y ∈ Icc a b, HasDerivAt (fun y => f y + m / 2 * (y - y₀) ^ 2)
      (f' y + m * (y - y₀)) y := fun y hy => by
    have := (h1 y hy).add ((((hasDerivAt_id y).sub_const y₀).pow 2).const_mul (m / 2))
    refine this.congr_deriv ?_
    simp only [id]; push_cast; ring
  have anti : AntitoneOn (fun y => f' y + m * (y - y₀)) (Icc a b) :=
    antitoneOn_of_deriv_nonpos (convex_Icc a b)
      (fun y hy => (k1 y hy).continuousAt.continuousWithinAt)
      (fun y hy => (k1 y (interior_subset hy)).differentiableAt.differentiableWithinAt)
      fun y hy => by
        rw [(k1 y (interior_subset hy)).deriv]; linarith [hm y (interior_subset hy)]
  have e0 : f' y₀ + m * (y₀ - y₀) = 0 := by rw [h0]; ring
  have hd : ∀ s ⊆ Icc a b, ∀ y ∈ s, ContinuousWithinAt (fun y => f y + m / 2 * (y - y₀) ^ 2) s y :=
    fun s hs y hy => (k2 y (hs hy)).continuousAt.continuousWithinAt
  suffices f y + m / 2 * (y - y₀) ^ 2 ≤ f y₀ + m / 2 * (y₀ - y₀) ^ 2 by
    rw [sub_self] at this; linarith
  rcases le_total y y₀ with g | g
  · have hs : Icc y y₀ ⊆ Icc a b := Icc_subset_Icc h.1 hy.2
    refine monotoneOn_of_deriv_nonneg (convex_Icc y y₀) (hd _ hs)
      (fun z hz => (k2 z (hs (interior_subset hz))).differentiableAt.differentiableWithinAt)
      (fun z hz => ?_) ⟨le_rfl, g⟩ ⟨g, le_rfl⟩ g
    have hz := interior_subset hz
    rw [(k2 z (hs hz)).deriv, ← e0]
    exact anti (hs hz) hy hz.2
  · have hs : Icc y₀ y ⊆ Icc a b := Icc_subset_Icc hy.1 h.2
    refine antitoneOn_of_deriv_nonpos (convex_Icc y₀ y) (hd _ hs)
      (fun z hz => (k2 z (hs (interior_subset hz))).differentiableAt.differentiableWithinAt)
      (fun z hz => ?_) ⟨le_rfl, g⟩ ⟨g, le_rfl⟩ g
    have hz := interior_subset hz
    rw [(k2 z (hs hz)).deriv, ← e0]
    exact anti hy (hs hz) hz.1

end MathlibExt.MurakamiYokota
