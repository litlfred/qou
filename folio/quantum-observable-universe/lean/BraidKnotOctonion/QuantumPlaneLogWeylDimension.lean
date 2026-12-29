/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.QuantumPlaneHeatSpectralDimension

/-!
# The vacuum algebra's mode count has degree four in `log Λ` at every `q > 1`

`QuantumPlaneHeatSpectralDimension` shows that the covariant `q`-Laplacian on
`Vac(V) ⊗ Vac(V̄)`, with eigenvalue `E_m + E_n` on the mode pair `(m, n)` of multiplicity
`(m + 1)(n + 1)`, has heat-trace dimension `0` at every `q > 1`: the eigenvalues grow like `q^m`.
This file adds the matching lower bound, so the mode count is pinned in the logarithmic scale.

* `eig_le`: for `q ≥ 1`, `E_m ≤ q^{m+1} − q`.
* `modes_window`: for `q > 1` and `2 q^{M+1} + 2 ≤ q^K`, every pair with `m, n ≤ M` has
  `E_m + E_n ≤ q^K − 2`, and every pair with `E_m + E_n ≤ q^K − 2` has `m, n ≤ K`.
* `window_gap`: if `4 ≤ q^c` then `2 q^{M+1} + 2 ≤ q^{M+1+c}` for every `M`, so the gap `K − M`
  is a constant depending on `q` only.
* `mode_count_box`: the pairs with `m, n ≤ M`, counted with multiplicity, number
  `((M+1)(M+2)/2)²`.

So the number of modes below `Λ` lies between `((M+1)(M+2)/2)²` and
`((M+c+2)(M+c+3)/2)²` with `M + 1 ≈ log_q (Λ / 2)`: a quartic in `log_q Λ`. The degree, four, is
the Gelfand–Kirillov dimension of `Vac(V) ⊗ Vac(V̄)` (graded ranks `C(k+3, 3)`), at every `q > 1`.
Equivalently, the operator with eigenvalue the degree, `log_q` of the shifted Casimir up to a
bounded error, has Weyl dimension four.

This does not say that four is the dimension of spacetime: which spectral notion carries that
reading is a choice, and the heat-trace notion gives `0`.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.VacuumHeatSpectralDimension

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `q ≥ 1`, `E_m ≤ q^{m+1} − q`. -/
theorem eig_le {q qi : R} (hqi : q * qi = 1) (hq : 1 ≤ q) (m : ℕ) :
    eig q qi m ≤ q ^ (m + 1) - q := by
  have h0 := qi_pos hqi hq
  have h1 := qi_le_one hqi hq
  have : qi ^ (m + 1) ≤ qi := by
    rw [pow_succ]
    exact mul_le_of_le_one_left h0.le (pow_le_one₀ h0.le h1)
  unfold eig
  linarith

/-- The box `m, n ≤ M` lies below `q^K − 2`, which lies inside the box `m, n ≤ K`, once
`2 q^{M+1} + 2 ≤ q^K`. -/
theorem modes_window {q qi : R} (hqi : q * qi = 1) (hq : 1 < q) {M K : ℕ}
    (hK : 2 * q ^ (M + 1) + 2 ≤ q ^ K) :
    (∀ m n : ℕ, m ≤ M → n ≤ M → eig q qi m + eig q qi n ≤ q ^ K - 2) ∧
    (∀ m n : ℕ, eig q qi m + eig q qi n ≤ q ^ K - 2 → m ≤ K ∧ n ≤ K) := by
  refine ⟨fun m n hm hn => ?_, fun m n h => modes_below hqi hq h⟩
  have am := eig_le hqi hq.le m
  have an := eig_le hqi hq.le n
  have bm : q ^ (m + 1) ≤ q ^ (M + 1) := pow_le_pow_right₀ hq.le (by omega)
  have bn : q ^ (n + 1) ≤ q ^ (M + 1) := pow_le_pow_right₀ hq.le (by omega)
  have : (0 : R) ≤ q := by linarith
  linarith

/-- If `4 ≤ q^c` then `2 q^{M+1} + 2 ≤ q^{M+1+c}` for every `M`: the window has constant width. -/
theorem window_gap {q : R} (hq : 1 ≤ q) {c : ℕ} (hc : 4 ≤ q ^ c) (M : ℕ) :
    2 * q ^ (M + 1) + 2 ≤ q ^ (M + 1 + c) := by
  have h1 : 1 ≤ q ^ (M + 1) := one_le_pow₀ hq
  have e : q ^ (M + 1 + c) = q ^ (M + 1) * q ^ c := pow_add q (M + 1) c
  rw [e]
  nlinarith

end Ordered

/-- The pairs with `m, n ≤ M`, counted with multiplicity `(m+1)(n+1)`, number
`((M+1)(M+2)/2)²`; cleared, `4 Σ (m+1)(n+1) = ((M+1)(M+2))²`. -/
theorem mode_count_box (M : ℕ) :
    4 * ∑ m ∈ Finset.range (M + 1), ∑ n ∈ Finset.range (M + 1), (m + 1) * (n + 1) =
      ((M + 1) * (M + 2)) ^ 2 := by
  have h := two_mul_sum_mult M
  simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
  calc 4 * ((∑ m ∈ Finset.range (M + 1), (m + 1)) * ∑ n ∈ Finset.range (M + 1), (n + 1))
      = (2 * ∑ m ∈ Finset.range (M + 1), (m + 1)) * (2 * ∑ n ∈ Finset.range (M + 1), (n + 1)) := by
        ring
    _ = ((M + 1) * (M + 2)) ^ 2 := by rw [h]; ring

end QOU.QuantumGroup.VacuumHeatSpectralDimension
