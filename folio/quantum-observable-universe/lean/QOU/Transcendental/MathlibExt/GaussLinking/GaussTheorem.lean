import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation
import QOU.Transcendental.MathlibExt.GaussLinking.CrossingCount
import QOU.Transcendental.MathlibExt.AsymptoticLinking.KhesinTheoremR3

/-!
# Gauss's linking integral: the theorem

`gauss_linking` collects the three statements: Gauss's integral of two disjoint closed curves is an
integer, it is constant along continuous deformations through disjoint closed curves, and it is the
signed crossing count of every projection with transversal crossings.

`exists_int_closedOrbit` applies it to the closed-up orbits of a flow, the loops of Arnold's
asymptotic linking theorem.

Archimedean step: T2 Gauss's linking integral
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- **Gauss's linking integral** of two disjoint closed curves in `ℝ³`, each continuous and
differentiable outside a countable set with bounded derivative. -/
theorem gauss_linking {a b : ℝ} :
    -- it is an integer
    (∀ γ η : ℝ → E3, ClosedCurve a γ → ClosedCurve b η →
      (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) → ∃ n : ℤ, gaussInt a b γ η = n) ∧
    -- it is constant along deformations through disjoint closed curves
    (∀ Γ H : ℝ → ℝ → E3,
      ContinuousOn (fun p : ℝ × ℝ => Γ p.1 p.2) (Icc 0 1 ×ˢ Icc 0 a) →
      ContinuousOn (fun p : ℝ × ℝ => H p.1 p.2) (Icc 0 1 ×ˢ Icc 0 b) →
      (∀ τ ∈ Icc (0 : ℝ) 1, ClosedCurve a (Γ τ)) → (∀ τ ∈ Icc (0 : ℝ) 1, ClosedCurve b (H τ)) →
      (∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, Γ τ s ≠ H τ t) →
      gaussInt a b (Γ 0) (H 0) = gaussInt a b (Γ 1) (H 1)) ∧
    -- it counts the crossings of a projection, with signs
    (∀ γ η : ℝ → E3, ClosedCurve a γ → ClosedCurve b η →
      (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) →
      ∀ N : E3, N ⬝ᵥ N = 1 → ∀ X : Finset (ℝ × ℝ),
        (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, (∃ c : ℝ, 0 ≤ c ∧ η t = γ s + c • N) ↔ (s, t) ∈ X) →
        (∀ p ∈ X, p.1 ∈ Ioo 0 a ∧ p.2 ∈ Ioo 0 b) →
        (∀ p ∈ X, DifferentiableAt ℝ γ p.1 ∧ DifferentiableAt ℝ η p.2) →
        (∀ p ∈ X, N ⬝ᵥ (deriv η p.2 ⨯₃ deriv γ p.1) ≠ 0) →
        gaussInt a b γ η =
          ∑ p ∈ X, (SignType.sign (N ⬝ᵥ (deriv η p.2 ⨯₃ deriv γ p.1)) : ℝ)) :=
  ⟨fun _ _ hγ hη hd => exists_int_gaussInt hγ hη hd,
    fun _ _ h1 h2 h3 h4 h5 => gaussInt_deform h1 h2 h3 h4 h5,
    fun _ _ hγ hη hd _ hN _ h1 h2 h3 h4 => gaussInt_eq_sum_crossings hγ hη hd hN h1 h2 h3 h4⟩

/-- An orbit of a bounded field, closed by a chord, is a closed curve. -/
lemma closedCurve_closedOrbit {ξ : E3 → E3} {B : ℝ} (hB : ∀ x, ‖ξ x‖ ≤ B) {g : ℝ → E3 → E3}
    (h0 : ∀ x, g 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t) {S : ℝ}
    (hS : 0 ≤ S) (x : E3) : ClosedCurve (S + 1) (closedOrbit g S x) where
  nonneg := by linarith
  cont := by
    have h1 : Continuous fun s => g s x :=
      continuous_iff_continuousAt.2 fun t => (hd x t).continuousAt
    have h2 : Continuous (closedOrbit g S x) :=
      Continuous.if_le h1 (by fun_prop) continuous_id continuous_const fun s hs => by
        rw [hs, sub_self, zero_smul, add_zero]
    exact h2.continuousOn
  closed := by
    unfold closedOrbit
    rw [if_neg (by linarith), if_pos hS, h0, add_sub_cancel_left, one_smul, add_sub_cancel]
  ex := by
    refine ⟨{S}, countable_singleton S, max B ‖x - g S x‖, fun t ht => ?_⟩
    rcases lt_or_gt_of_ne (fun e => ht.2 e : t ≠ S) with h | h
    · have h1 : HasDerivAt (closedOrbit g S x) (ξ (g t x)) t :=
        (hd x t).congr_of_eventuallyEq (by
          filter_upwards [gt_mem_nhds h] with s hs using if_pos hs.le)
      exact ⟨h1.differentiableAt, h1.deriv ▸ (hB _).trans (le_max_left _ _)⟩
    · have h2 : HasDerivAt (fun s : ℝ => g S x + (s - S) • (x - g S x)) (x - g S x) t := by
        simpa using (((hasDerivAt_id t).sub_const S).smul_const (x - g S x)).const_add (g S x)
      have h1 : HasDerivAt (closedOrbit g S x) (x - g S x) t :=
        h2.congr_of_eventuallyEq (by
          filter_upwards [lt_mem_nhds h] with s hs using if_neg hs.not_ge)
      exact ⟨h1.differentiableAt, h1.deriv ▸ le_max_right _ _⟩

/-- The linking integral of two disjoint closed-up orbits is an integer. -/
theorem exists_int_closedOrbit {ξ : E3 → E3} {B : ℝ} (hB : ∀ x, ‖ξ x‖ ≤ B) {g : ℝ → E3 → E3}
    (h0 : ∀ x, g 0 x = x) (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t) {S T : ℝ}
    (hS : 0 ≤ S) (hT : 0 ≤ T) {x y : E3}
    (hxy : ∀ s ∈ Icc 0 (S + 1), ∀ t ∈ Icc 0 (T + 1), closedOrbit g S x s ≠ closedOrbit g T y t) :
    ∃ n : ℤ, gaussInt (S + 1) (T + 1) (closedOrbit g S x) (closedOrbit g T y) = n :=
  exists_int_gaussInt (closedCurve_closedOrbit hB h0 hd hS x)
    (closedCurve_closedOrbit hB h0 hd hT y) hxy

end MathlibExt.GaussLinking
