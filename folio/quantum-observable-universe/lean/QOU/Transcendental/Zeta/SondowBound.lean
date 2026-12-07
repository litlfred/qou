import QOU.Transcendental.Zeta.BoxIntegralBound

/-!
# Sondow's bound on the forward differences of `n^{−s}`

Archimedean step: T3 QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le

For real `x > 0`, complex `s` and `k` with `Re s + k ≥ 0`,
`‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ (∏_{l < k} ‖s + l‖) · x^{−(Re s + k)}`,
with `Δ_k g = Σ_{l ≤ k} (−1)^l C(k,l) g(l)` (`QOU.Core.NewtonDifference.fwdDiff`). The product
is `‖s (s+1) ⋯ (s+k−1)‖`, the norm of the rising factorial `(s)_k`: a finite product, with no Γ.

This is Sondow's estimate (Proc. AMS 120 (1994) 421–424, §3, eq. (6)). It is a corollary of an
equation: Sondow's identity `Δ_k (l ↦ (x + l)^{−s}) = (∏_{l<k} (s + l)) · B_k(−(s+k), x)`, with
`B_k` the `k`-fold box integral (`QOU.Transcendental.Zeta.SondowIdentity`), and the corner bound
`‖B_k(c, x)‖ ≤ x^{Re c}` for `Re c ≤ 0` (`QOU.Transcendental.Zeta.BoxIntegralBound`). No
Γ-function and no Mellin transform enter.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.SondowBound

open QOU.Core.NewtonDifference Finset

/-- **Sondow's bound.** For `x > 0` and `Re s + k ≥ 0`,
`‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ (∏_{l<k} ‖s + l‖) · x^{−(Re s + k)}`. -/
theorem norm_fwdDiff_cpow_le (k : ℕ) {s : ℂ} {x : ℝ} (hx : 0 < x) (hk : 0 ≤ s.re + k) :
    ‖fwdDiff k (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))‖
      ≤ (∏ l ∈ range k, ‖s + l‖) * Real.rpow x (-(s.re + k)) := by
  rw [QOU.Transcendental.Zeta.SondowIdentity.fwdDiff_cpow_eq_boxIntegral k s hx, norm_mul,
    norm_prod]
  refine mul_le_mul_of_nonneg_left ?_ (prod_nonneg fun _ _ => norm_nonneg _)
  have h := QOU.Transcendental.Zeta.BoxIntegralBound.norm_boxIntegral_le k
    (c := -(s + k)) (by simp only [Complex.neg_re, Complex.add_re, Complex.natCast_re]; linarith) hx
  simpa only [Complex.neg_re, Complex.add_re, Complex.natCast_re] using h

end QOU.Transcendental.Zeta.SondowBound
