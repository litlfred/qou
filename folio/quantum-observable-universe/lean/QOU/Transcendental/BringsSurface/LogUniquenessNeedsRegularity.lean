import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# The regularity hypothesis in the log uniqueness cannot be dropped

Part of row 9b; overview in `QOU.Transcendental.BringsSurface.LogTraceCharacterisation`.

Archimedean step: T3 exists_mul_add_not_mul_log
-/

namespace QOU.Brings.LogTrace

open Real Finset

/-- **The regularity hypothesis is needed.** Some `f` on `(0, ∞)` turns products into sums and is
not `c · ln` for any `c`: `f = g ∘ ln` with `g` a `ℚ`-linear Hamel coordinate (uses choice). -/
theorem exists_mul_add_not_mul_log :
    ∃ f : ℝ → ℝ, (∀ x y, 0 < x → 0 < y → f (x * y) = f x + f y) ∧
      ¬ ∃ c : ℝ, ∀ x, 0 < x → f x = c * Real.log x := by
  obtain ⟨g, hadd, hnot⟩ :
      ∃ g : ℝ → ℝ, (∀ s t, g (s + t) = g s + g t) ∧ ¬ ∃ c : ℝ, ∀ t, g t = c * t := by
      classical
      let b := Module.Basis.ofVectorSpace ℚ ℝ
      let ι := Module.Basis.ofVectorSpaceIndex ℚ ℝ
      -- `1` has a nonzero coordinate at some basis index `i`
      have h1 : b.repr 1 ≠ 0 := by
        intro h; have := b.repr.injective (h.trans (map_zero b.repr).symm); exact one_ne_zero this
      obtain ⟨i, hi⟩ : ∃ i, b.repr 1 i ≠ 0 := by
        by_contra hcon; push_neg at hcon; exact h1 (Finsupp.ext hcon)
      -- the index set has a second element: otherwise every real is a rational multiple of `b i`
      obtain ⟨j, hj⟩ : ∃ j, j ≠ i := by
        by_contra hcon; push_neg at hcon
        haveI : Subsingleton ι := ⟨fun x y => (hcon x).trans (hcon y).symm⟩
        haveI : Fintype ι := Fintype.ofFinite ι
        have hspan : ∀ t : ℝ, t = (b.repr t i : ℝ) * b i := by
          intro t
          have := b.sum_repr t
          rw [Fintype.sum_subsingleton _ i, Rat.smul_def] at this
          exact this.symm
        have h1' := hspan 1
        have h2' := hspan (Real.sqrt 2)
        have hc1 : (b.repr 1 i : ℝ) ≠ 0 := by exact_mod_cast hi
        apply irrational_sqrt_two
        refine ⟨b.repr (Real.sqrt 2) i / b.repr 1 i, ?_⟩
        push_cast
        rw [div_eq_iff hc1]
        linear_combination (b.repr (Real.sqrt 2) i : ℝ) * h1' - (b.repr 1 i : ℝ) * h2'
      let g : ℝ → ℝ := fun t => (b.repr t i : ℝ)
      refine ⟨g, fun s t => by simp [g, map_add], ?_⟩
      rintro ⟨c, hc⟩
      have hbj : g (b j) = 0 := by simp [g, Module.Basis.repr_self, hj.symm]
      have hbi : g (b i) = 1 := by simp [g, Module.Basis.repr_self]
      have hbj0 : (b j : ℝ) ≠ 0 := b.ne_zero j
      have hc0 : c = 0 := by
        have := hc (b j); rw [hbj] at this
        rcases mul_eq_zero.mp this.symm with h | h
        · exact h
        · exact absurd h hbj0
      have := hc (b i); rw [hbi, hc0, zero_mul] at this
      exact one_ne_zero this
  refine ⟨fun x => g (Real.log x), fun x y hx hy => by
    simp only [Real.log_mul hx.ne' hy.ne', hadd], ?_⟩
  rintro ⟨c, hc⟩
  exact hnot ⟨c, fun t => by simpa [Real.log_exp] using hc (Real.exp t) (Real.exp_pos t)⟩

end QOU.Brings.LogTrace
