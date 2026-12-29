import Mathlib.Analysis.NormedSpace.MultipliableUniformlyOn
import Mathlib.Analysis.Calculus.LogDerivUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecialFunctions.Log.Summable

/-!
# The derivative of an infinite product

One step of `PowerStateIntegral.lean`.

The logarithmic derivative of a locally uniformly convergent product is the sum of the logarithmic derivatives.

Archimedean step: T3 hasDerivAt_tprod
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The derivative of `∏ (1 + gᵢ)` for holomorphic `gᵢ` with a summable bound. -/
theorem hasDerivAt_tprod {g : ℕ → ℂ → ℂ} {u : ℕ → ℝ} {s : Set ℂ} (hs : IsOpen s) (hu : Summable u)
    (hg : ∀ i, DifferentiableOn ℂ (g i) s) (hb : ∀ i, ∀ x ∈ s, ‖g i x‖ ≤ u i) {x : ℂ} (hx : x ∈ s)
    (nz : ∀ i, 1 + g i x ≠ 0) (sm : Summable fun i => deriv (g i) x / (1 + g i x)) :
    HasDerivAt (fun y => ∏' i, (1 + g i y)) ((∏' i, (1 + g i x)) * ∑' i, deriv (g i) x / (1 + g i x)) x := by
  have mu : MultipliableLocallyUniformlyOn (fun i y => 1 + g i y) s :=
    hu.multipliableLocallyUniformlyOn_nat_one_add hs (Eventually.of_forall fun i y hy => hb i y hy)
      fun i => (hg i).continuousOn
  have dd : DifferentiableOn ℂ (fun y => ∏' i, (1 + g i y)) s := by
    refine mu.hasProdLocallyUniformlyOn.differentiableOn (Eventually.of_forall fun F => ?_) hs
    exact DifferentiableOn.fun_finset_prod fun i _ => (hg i).const_add 1
  have ne : ∏' i, (1 + g i x) ≠ 0 := by
    refine tprod_one_add_ne_zero_of_summable (fun i => nz i) ?_
    exact Summable.of_nonneg_of_le (fun i => norm_nonneg _) (fun i => hb i x hx) hu
  have ld : ∀ i, logDeriv (fun y => 1 + g i y) x = deriv (g i) x / (1 + g i x) := fun i => by
    rw [logDeriv_apply, deriv_const_add]
  have h := logDeriv_tprod_eq_tsum (s := s) hs (x := ⟨x, hx⟩) (f := fun i y => 1 + g i y) nz
    (fun i => (hg i).const_add 1) (by simpa only [ld] using sm) mu ne
  simp only [ld] at h
  rw [logDeriv_apply] at h
  have hd := (dd.differentiableAt (hs.mem_nhds hx)).hasDerivAt
  refine hd.congr_deriv ?_
  rw [← h]
  field_simp

end Complex.Faddeev
