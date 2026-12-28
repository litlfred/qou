import QOU.Transcendental.MathlibExt.Polylog.SingleValued
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogThreeGoncharov
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.SingleValuedEqBlochRamakrishnan
import QOU.Transcendental.MassTheory.DepthNPolylogLimit.TendstoCorrectedQPolylog

/-!
# The archimedean limit of the `q`-polylogarithm of weight `n`

For `n ≥ 2` the `q`-polylogarithm of weight `n`, corrected by products with powers of the logarithm, tends to `D_n` as `q → 1`; and `D_n` is, modulo products, the only
limit that continues smoothly across the unit circle.

Archimedean step: T2 depth_n_polylog_limit
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.DepthNPolylogLimit
open Polylog Complex Filter Topology Asymptotics

/-- **The archimedean limit of the `q`-polylogarithm of weight `n ≥ 2` is `D_n`, modulo products.** For coefficients `c` let `f_c` be the corrected polylogarithm
`reflectedPolylog n c`; `D_n = singleValued n` has Zagier's coefficients.

1. The same combination of `q`-polylogarithms, at `z` for `|z| ≤ 1` and at `1/z` with the sign `(-1)^(n+1)` for `|z| ≥ 1`, tends to `f_c(z)` as `q → 1`. Each `q`-polylogarithm may have
   any number of its factors `k` replaced by `[k]_q`.
2. `D_n(1/z) = (-1)^(n+1) D_n(z)`.
3. If `c 0 = 1`, then `f_c` has a Taylor expansion of order `n` across the unit circle along every ray exactly if `f_c` is `D_n` plus a combination of the products
   `log^i · D_{n-i}` with `i > 0` even.
4. For even `n` this is the function of the sign theorem.
5. Goncharov's trilogarithm is `D₃ - (1/6) log² · D₁`. -/
theorem depth_n_polylog_limit {n : ℕ} (hn : 2 ≤ n) :
    (∀ (c : ℕ → ℝ) (b : ℕ → ℕ), (∀ r < n, b r ≤ n - r) → ∀ z : ℂ,
      (‖z‖ ≤ 1 → Tendsto (fun q : ℝ => correctedQPolylog n c b q z) (𝓝 1) (𝓝 (reflectedPolylog n c z))) ∧
      (1 ≤ ‖z‖ → Tendsto (fun q : ℝ => (-1) ^ (n + 1) * correctedQPolylog n c b q z⁻¹) (𝓝 1) (𝓝 (reflectedPolylog n c z)))) ∧
    (∀ z : ℂ, z ≠ 0 → singleValued n z⁻¹ = (-1) ^ (n + 1) * singleValued n z) ∧
    (∀ c : ℕ → ℝ, c 0 = 1 →
      ((∀ u : ℂ, ‖u‖ = 1 → u ≠ 1 → ∃ p : Polynomial ℝ,
        (fun t : ℝ => reflectedPolylog n c (Complex.exp t * u) - p.eval t) =o[𝓝[≠] 0] fun t : ℝ => t ^ n) ↔
      ∃ b : ℕ → ℝ, b 0 = 1 ∧ ∀ z : ℂ, reflectedPolylog n c z =
        ∑ i ∈ (Finset.range n).filter Even, b i * Real.log ‖z‖ ^ i * singleValued (n - i) z)) ∧
    (Even n → ∀ z, singleValued n z = blochRamakrishnan n z) ∧
    ∀ z, reflectedPolylog 3 (fun r => if r = 0 then 1 else if r = 1 then -1 else if r = 2 then 1 / 3 else 0) z =
      singleValued 3 z - 1 / 6 * Real.log ‖z‖ ^ 2 * singleValued 1 z := by
  refine ⟨fun c b hb z => ⟨fun h => ?_, fun h => ?_⟩, fun z hz => reflectedPolylog_inv n _ hz, fun c hc => radial_expansion_iff hc,
    fun he z => singleValued_eq_blochRamakrishnan he z, reflectedPolylog_three_goncharov⟩
  · rw [reflectedPolylog, if_pos h]
    exact tendsto_correctedQPolylog hn _ hb h
  · have hz : z ≠ 0 := by rintro rfl; norm_num at h
    have h1 : ‖z⁻¹‖ ≤ 1 := by rw [norm_inv]; exact inv_le_one_of_one_le₀ h
    have h2 := reflectedPolylog_inv n c (inv_ne_zero hz)
    rw [inv_inv] at h2
    rw [h2, reflectedPolylog, if_pos h1]
    exact (tendsto_correctedQPolylog hn _ hb h1).const_mul _
end QOU.Transcendental.MassTheory.DepthNPolylogLimit
