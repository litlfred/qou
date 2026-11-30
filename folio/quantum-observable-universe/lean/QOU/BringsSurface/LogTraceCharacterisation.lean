import QOU.BringsSurface.ChainTraceProduct
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# The logarithm is the only regular way to turn chain traces into sums

Row 9b of the accuracy map; owner's plan of 2026-11-29, rank 1. Pure algebra and analysis;
no physical reading. The reading of `c · ln τ` as an energy is a separate premise.

On a chain word the trace is a product over its pieces
(`QOU.Brings.ChainTrace.chain_trace_prod`). Here:

* `log_chain_trace`: if every piece trace is positive, `ln τ(chain) = ∑ ln τ(a i)`.
* `eq_mul_log_of_continuousOn`: a function `f` on `(0, ∞)` with `f (x y) = f x + f y`
  that is continuous on `(0, ∞)` is `c · ln`, with `c = f e`.
* `eq_mul_log_of_monotoneOn`: the same with "monotone on `(0, ∞)`" in place of continuity.
* `exists_additive_not_linear`: the regularity hypothesis cannot be dropped. There is an
  additive `g : ℝ → ℝ` (a `ℚ`-linear coordinate in a Hamel basis, so it uses choice) that is
  not `t ↦ c t` for any `c`; then `x ↦ g (ln x)` turns products into sums and is not `c · ln`.

So "the energy of a chain word is a function of its trace and is additive over pieces" forces
`E = c · ln τ` exactly when `E` is also continuous (or monotone) in the trace.
-/

namespace QOU.Brings.LogTrace

open Real Finset

/-- **Log of a chain trace is the sum of the piece logs**, for positive piece traces. -/
theorem log_chain_trace {A : Type*} [Ring A] [Algebra ℝ A] (τ : A →ₗ[ℝ] ℝ) (hone : τ 1 = 1)
    (a : ℕ → A) (H : QOU.Brings.ChainTrace.Cuts τ a) (n : ℕ) (hpos : ∀ i, 0 < τ (a i)) :
    Real.log (τ (QOU.Brings.ChainTrace.chain a n)) = ∑ i ∈ range n, Real.log (τ (a i)) := by
  rw [QOU.Brings.ChainTrace.chain_trace_prod τ hone a H n]
  exact Real.log_prod _ _ (fun i _ => (hpos i).ne')

/-- Additive and continuous on `ℝ` means linear. -/
theorem additive_continuous_eq_mul (g : ℝ → ℝ) (hadd : ∀ s t, g (s + t) = g s + g t)
    (hc : Continuous g) (t : ℝ) : g t = g 1 * t := by
  let G : ℝ →+ ℝ := { toFun := g, map_zero' := by
                        have := hadd 0 0; simp at this; linarith
                      map_add' := hadd }
  have h := (G.toRealLinearMap hc).map_smul t 1
  simp only [smul_eq_mul, mul_one] at h
  have : G.toRealLinearMap hc t = g t := rfl
  have h1 : G.toRealLinearMap hc 1 = g 1 := rfl
  rw [this, h1] at h
  rw [h, mul_comm]

/-- **Uniqueness of the logarithm (continuous form).** -/
theorem eq_mul_log_of_continuousOn (f : ℝ → ℝ)
    (hmul : ∀ x y, 0 < x → 0 < y → f (x * y) = f x + f y)
    (hc : ContinuousOn f (Set.Ioi 0)) :
    ∀ x, 0 < x → f x = f (Real.exp 1) * Real.log x := by
  set g : ℝ → ℝ := fun t => f (Real.exp t)
  have hadd : ∀ s t, g (s + t) = g s + g t := by
    intro s t; simp only [g, Real.exp_add]; exact hmul _ _ (Real.exp_pos s) (Real.exp_pos t)
  have hg : Continuous g :=
    hc.comp_continuous Real.continuous_exp (fun t => Real.exp_pos t)
  intro x hx
  have := additive_continuous_eq_mul g hadd hg (Real.log x)
  simp only [g, Real.exp_log hx] at this
  exact this

/-- Additive and monotone on `ℝ` means linear. -/
theorem additive_monotone_eq_mul (g : ℝ → ℝ) (hadd : ∀ s t, g (s + t) = g s + g t)
    (hm : Monotone g) (t : ℝ) : g t = g 1 * t := by
  -- additive maps are `ℚ`-linear
  let G : ℝ →+ ℝ := { toFun := g, map_zero' := by
                        have := hadd 0 0; simp at this; linarith
                      map_add' := hadd }
  have hq : ∀ r : ℚ, g r = g 1 * r := by
    intro r
    have := map_ratCast_smul G ℚ ℚ r (1 : ℝ)
    rw [Rat.smul_def, mul_one, Rat.smul_def] at this
    simp only [Rat.cast_id] at this
    have e : G (r : ℝ) = g r := rfl
    have e1 : G 1 = g 1 := rfl
    rw [e, e1] at this
    rw [this, mul_comm]
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · -- g t < g 1 * t : pick a rational r with t < r and g 1 * r < ... ; use monotonicity
    have h1 : 0 ≤ g 1 := by
      have := hm (show (0:ℝ) ≤ 1 by norm_num)
      have h0 : g 0 = 0 := G.map_zero
      linarith
    rcases eq_or_lt_of_le h1 with h0 | hpos
    · -- slope zero: g constant zero on ℚ, so on ℝ by monotonicity squeeze
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show t - 1 < t by linarith)
      have := hm hr2.le
      rw [hq r, ← h0] at this
      rw [← h0] at hlt
      linarith
    · obtain ⟨r, hr1, hr2⟩ :=
        exists_rat_btwn (show g t / g 1 < t by
          rw [div_lt_iff₀ hpos]; linarith)
      have := hm hr2.le
      rw [hq r] at this
      rw [div_lt_iff₀ hpos] at hr1
      linarith
  · have h1 : 0 ≤ g 1 := by
      have := hm (show (0:ℝ) ≤ 1 by norm_num)
      have h0 : g 0 = 0 := G.map_zero
      linarith
    rcases eq_or_lt_of_le h1 with h0 | hpos
    · obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show t < t + 1 by linarith)
      have := hm hr1.le
      rw [hq r, ← h0] at this
      rw [← h0] at hgt
      linarith
    · obtain ⟨r, hr1, hr2⟩ :=
        exists_rat_btwn (show t < g t / g 1 by
          rw [lt_div_iff₀ hpos]; linarith)
      have := hm hr1.le
      rw [hq r] at this
      rw [lt_div_iff₀ hpos] at hr2
      linarith

/-- **Uniqueness of the logarithm (monotone form).** -/
theorem eq_mul_log_of_monotoneOn (f : ℝ → ℝ)
    (hmul : ∀ x y, 0 < x → 0 < y → f (x * y) = f x + f y)
    (hm : MonotoneOn f (Set.Ioi 0)) :
    ∀ x, 0 < x → f x = f (Real.exp 1) * Real.log x := by
  set g : ℝ → ℝ := fun t => f (Real.exp t)
  have hadd : ∀ s t, g (s + t) = g s + g t := by
    intro s t; simp only [g, Real.exp_add]; exact hmul _ _ (Real.exp_pos s) (Real.exp_pos t)
  have hg : Monotone g := fun s t hst =>
    hm (Real.exp_pos s) (Real.exp_pos t) (Real.exp_le_exp.mpr hst)
  intro x hx
  have := additive_monotone_eq_mul g hadd hg (Real.log x)
  simp only [g, Real.exp_log hx] at this
  exact this

/-- **The regularity hypothesis is needed.** Some additive `g : ℝ → ℝ` is not linear. -/
theorem exists_additive_not_linear :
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

end QOU.Brings.LogTrace
