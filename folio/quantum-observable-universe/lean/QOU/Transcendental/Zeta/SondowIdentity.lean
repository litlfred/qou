import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Sondow's identity: the forward differences of `(x + l)^{−s}` as a box integral

Archimedean step: T3 QOU.Transcendental.Zeta.SondowIdentity.fwdDiff_cpow_eq_boxIntegral

For real `x > 0` and every complex `s` and `k`,
`Δ_k (l ↦ (x + l)^{−s}) = s (s+1) ⋯ (s+k−1) · ∫_{[0,1]^k} (x + t_1 + ⋯ + t_k)^{−s−k} dt`,
an equation, with `Δ_k g = Σ_{l ≤ k} (−1)^l C(k,l) g(l)`
(`QOU.Core.NewtonDifference.fwdDiff`). This is Sondow's formula (Proc. AMS 120 (1994)
421–424, §3, eq. (6)), the B-spline (Hermite–Genocchi) form of a forward difference.

The `k`-fold integral is built one coordinate at a time (`boxIntegral`):
`B_0(c, x) = x^c` and `B_{k+1}(c, x) = ∫_0^1 B_k(c, x + t) dt`. The proof is one step of the
fundamental theorem of calculus per coordinate: `Δ_{k+1} g = Δ_k g − Δ_k (g ∘ succ)`
(`fwdDiff_succ`), and in the base point `y`, `Δ_k (y + ·)^{−s}` has derivative
`−s Δ_k (y + ·)^{−s−1}`. No Γ-function, no Mellin transform, and no inequality.
Sondow's bound (`QOU.Transcendental.Zeta.SondowBound`) is this identity plus
`‖B_k(c, x)‖ ≤ x^{Re c}` for `Re c ≤ 0` (`QOU.Transcendental.Zeta.BoxIntegralBound`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.SondowIdentity

open QOU.Core.NewtonDifference Finset

/-- The `k`-fold box integral `B_k(c, x) = ∫_{[0,1]^k} (x + t_1 + ⋯ + t_k)^c dt`, one
coordinate at a time. -/
noncomputable def boxIntegral : ℕ → ℂ → ℝ → ℂ
  | 0, c, x => ((x : ℝ) : ℂ) ^ c
  | k + 1, c, x => ∫ t in (0 : ℝ)..1, boxIntegral k c (x + t)

/-- **Sondow's identity.** For `x > 0`,
`Δ_k (l ↦ (x + l)^{−s}) = (∏_{l<k} (s + l)) · B_k(−(s + k), x)`. -/
theorem fwdDiff_cpow_eq_boxIntegral (k : ℕ) (s : ℂ) {x : ℝ} (hx : 0 < x) :
    fwdDiff k (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))
      = (∏ l ∈ range k, (s + l)) * boxIntegral k (-(s + k)) x := by
  induction k generalizing s x with
  | zero =>
    simp only [fwdDiff_zero, CharP.cast_eq_zero, add_zero, prod_range_zero, one_mul, boxIntegral]
  | succ k ih =>
    set D : ℂ → ℝ → ℂ := fun c y => fwdDiff k (fun l : ℕ => (((y + l : ℝ)) : ℂ) ^ c) with hD
    have hderiv : ∀ c : ℂ, ∀ y : ℝ, 0 < y →
        HasDerivAt (D c) (c * D (c - 1) y) y := fun c y hy => by
      simp only [hD, fwdDiff, Finset.mul_sum]
      refine HasDerivAt.fun_sum fun l _ => ?_
      have hpos : 0 < y + l := by positivity
      have h1 : HasDerivAt (fun z : ℂ => z ^ c) (c * (((y + l : ℝ)) : ℂ) ^ (c - 1))
          (((y + l : ℝ)) : ℂ) :=
        (Complex.hasStrictDerivAt_cpow_const (Complex.ofReal_mem_slitPlane.2 hpos)).hasDerivAt
      have h2 := (h1.comp_ofReal).comp_add_const y (l : ℝ)
      have h3 := h2.const_mul ((-1 : ℂ) ^ l * (k.choose l : ℂ))
      convert h3 using 1
      ring
    have hcont : ∀ c : ℂ, ContinuousOn (D c) (Set.Ici x) := fun c y hy =>
      (hderiv c y (lt_of_lt_of_le hx hy)).continuousAt.continuousWithinAt
    have hstep : fwdDiff (k + 1) (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))
        = D (-s) x - D (-s) (x + 1) := by
      rw [fwdDiff_succ]
      congr 1
      simp only [hD]
      congr 1
      funext l
      push_cast
      ring_nf
    have hftc : ∫ t in x..x + 1, (-s) * D (-s - 1) t = D (-s) (x + 1) - D (-s) x := by
      refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => ?_) ?_
      · have : x ≤ t := by
          rw [Set.uIcc_of_le (by linarith)] at ht; exact ht.1
        exact hderiv (-s) t (by linarith)
      · refine (ContinuousOn.intervalIntegrable ?_)
        rw [Set.uIcc_of_le (by linarith)]
        exact (continuousOn_const.mul (hcont _)).mono Set.Icc_subset_Ici_self
    have hval : fwdDiff (k + 1) (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))
        = ∫ t in x..x + 1, s * D (-(s + 1)) t := by
      rw [hstep, show -(s + 1) = -s - 1 by ring, ← neg_sub, ← hftc, ← intervalIntegral.integral_neg]
      congr 1
      funext t
      ring
    -- the induction hypothesis at `s + 1`, on `[x, x + 1]`
    have hin : ∀ t ∈ Set.uIcc x (x + 1), s * D (-(s + 1)) t
        = (s * ∏ l ∈ range k, (s + 1 + l)) * boxIntegral k (-(s + 1 + k)) t := fun t ht => by
      have hxt : x ≤ t := by
        rw [Set.uIcc_of_le (by linarith)] at ht; exact ht.1
      rw [show D (-(s + 1)) t = _ from ih (s + 1) (lt_of_lt_of_le hx hxt)]
      ring
    rw [hval, intervalIntegral.integral_congr hin, intervalIntegral.integral_const_mul,
      prod_range_succ', Nat.cast_zero, add_zero]
    have hp : ∏ l ∈ range k, (s + 1 + (l : ℂ)) = ∏ l ∈ range k, (s + ((l + 1 : ℕ) : ℂ)) :=
      prod_congr rfl fun l _ => by push_cast; ring
    have hc : -(s + 1 + (k : ℂ)) = -(s + ((k + 1 : ℕ) : ℂ)) := by push_cast; ring
    rw [hp, hc, boxIntegral]
    have hshift : ∫ t in x..x + 1, boxIntegral k (-(s + ((k + 1 : ℕ) : ℂ))) t
        = ∫ t in (0 : ℝ)..1, boxIntegral k (-(s + ((k + 1 : ℕ) : ℂ))) (x + t) := by
      rw [intervalIntegral.integral_comp_add_left, add_zero]
    rw [hshift]
    ring

end QOU.Transcendental.Zeta.SondowIdentity
