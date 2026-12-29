/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PadicPolylog.WittVectors
import QOU.Transcendental.MathlibExt.PadicPolylog.ColemanRiemannSums

/-!
# Besser, Proposition 2.1, over a perfect ring

Archimedean step: T3 `besser_proposition_2_1_of_detects`

The Riemann sums of Coleman's formula of level `p^m` lie in `W` and are correct up to `p^{-m}`. The
map `W → R` detects divisibility by `p^m` and `W` is `p`-adically complete, so the limit lies in
`W`. The Riemann sum of level `p` gives the reduction.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset Filter Topology WittVector

variable {p : ℕ} [hp : Fact p.Prime] {k : Type*} [CommRing k] [CharP k p]
  [PerfectRing k p] {R : Type*} [NormedCommRing R] [NormOneClass R] [NormedAlgebra ℚ_[p] R]
  [IsUltrametricDist R] [CompleteSpace R]

/-- **Besser, Proposition 2.1, over a perfect ring.** Let `k` be a perfect commutative ring of
characteristic `p`, and let `W = 𝕎 k → R` be norm-decreasing and detect divisibility by powers of
`p`. If `1 - z` is a unit of `W`, then `Li_n(z) - Li_n(z^p) / p^n` lies in `W` and reduces modulo
`p` to `(1 - z^p)⁻¹ li_n(z)`. -/
theorem besser_proposition_2_1_of_detects (ι : WittVector p k →+* R) (hι : ∀ w, ‖ι w‖ ≤ 1)
    (hdet : ∀ (w : WittVector p k) (m : ℕ), ‖ι w‖ ≤ (p : ℝ) ^ (-m : ℤ) →
        (p : WittVector p k) ^ m ∣ w)
    {n : ℕ} {Li : R → R}
    (hLi : IsColemanPolylog p n Li) {z : WittVector p k} (hz : IsUnit (1 - z)) :
    ∃ y : WittVector p k, ι y = Li (ι z) - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * Li (ι z ^ p) ∧
      constantCoeff y =
        Ring.inverse (1 - constantCoeff z ^ p) * finitePolylog p n (constantCoeff z) := by
  set I := Li (ι z) - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * Li (ι z ^ p) with hI
  set y : ℕ → WittVector p k := fun m => Ring.inverse (1 - z ^ p ^ m) *
    ∑ a ∈ range (p ^ m), wittInvPow p k n a * z ^ a with hy
  have hap (m : ℕ) : ‖I - ι (y m)‖ ≤ (p : ℝ) ^ (-m : ℤ) := by
    have h0 := hLi.norm_sub_riemann_le (hι z) (hι (Ring.inverse (1 - z)))
      (by rw [← map_one ι, ← map_sub, ← map_mul, Ring.inverse_mul_cancel _ hz]) m
    have h1 := congrArg ι (Ring.inverse_mul_cancel _ (isUnit_one_sub_pow (p := p) hz m))
    rw [map_mul, map_sub, map_one, map_pow] at h1
    have h2 : ι (∑ a ∈ range (p ^ m), wittInvPow p k n a * z ^ a) =
        ∑ a ∈ range (p ^ m), coeff p R (invPow p n a) * ι z ^ a := by
      rw [map_sum]
      exact sum_congr rfl fun a _ => by rw [map_mul, map_pow, map_wittInvPow]
    have e : I - ι (y m) = ((1 - ι z ^ p ^ m) * I -
        ∑ a ∈ range (p ^ m), coeff p R (invPow p n a) * ι z ^ a) *
          ι (Ring.inverse (1 - z ^ p ^ m)) := by
      rw [hy, map_mul, h2]
      linear_combination -I * h1
    rw [e]
    exact (norm_mul_le_left (hι _)).trans h0
  have hdiv {m m' : ℕ} (hm : m ≤ m') : (p : WittVector p k) ^ m ∣ y m - y m' := by
    refine hdet _ _ ?_
    have e : ι (y m - y m') = (I - ι (y m')) - (I - ι (y m)) := by rw [map_sub]; ring
    rw [e, sub_eq_add_neg]
    refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ((hap m').trans ?_)
      ((norm_neg _).trans_le (hap m)))
    exact zpow_le_zpow_right₀ (by exact_mod_cast hp.out.one_lt.le) (by omega)
  obtain ⟨L, hL⟩ := IsPrecomplete.prec' (I := Ideal.span {(p : WittVector p k)})
      (M := WittVector p k) y (by
    intro m m' hm
    rw [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top, Ideal.span_singleton_pow,
      Ideal.mem_span_singleton]
    exact hdiv hm)
  have hL' (m : ℕ) : (p : WittVector p k) ^ m ∣ y m - L := by
    have := hL m
    rwa [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top, Ideal.span_singleton_pow,
      Ideal.mem_span_singleton] at this
  refine ⟨L, ?_, ?_⟩
  · have hb (m : ℕ) : ‖ι L - I‖ ≤ ((p : ℝ)⁻¹) ^ m := by
      obtain ⟨c, hc⟩ := hL' m
      have e : ι L - I = -((I - ι (y m)) + (p : R) ^ m * ι c) := by
        have : ι (y m) - ι L = (p : R) ^ m * ι c := by
          rw [← map_sub, hc, map_mul, map_pow, map_natCast]
        linear_combination -this
      have hz1 : (p : ℝ) ^ (-m : ℤ) = ((p : ℝ)⁻¹) ^ m := by
        rw [zpow_neg, zpow_natCast, inv_pow]
      rw [e, norm_neg, ← hz1]
      refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (hap m) ?_)
      rw [norm_p_pow_mul]
      exact mul_le_of_le_one_right (zpow_nonneg (Nat.cast_nonneg p) _) (hι c)
    have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one (r := (p : ℝ)⁻¹) (by positivity)
      (inv_lt_one_of_one_lt₀ (mod_cast hp.out.one_lt))
    exact sub_eq_zero.1 (norm_le_zero_iff.1 (ge_of_tendsto' hlim hb))
  · obtain ⟨c, hc⟩ := hL' 1
    have h1 : constantCoeff (y 1) = constantCoeff L := by
      have : constantCoeff (y 1) - constantCoeff L = (0 : k) := by
        rw [← map_sub, hc, map_mul, map_pow, map_natCast, CharP.cast_eq_zero, pow_one, zero_mul]
      exact sub_eq_zero.1 this
    have h2 := map_ringInverse constantCoeff (isUnit_one_sub_pow (p := p) hz 1)
    rw [map_sub, map_one, map_pow] at h2
    rw [← h1, hy]
    simp only [pow_one] at h2 ⊢
    rw [map_mul, constantCoeff_sum_wittInvPow, h2]

end MathlibExt.PadicPolylog
