import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.BorelCoeffAddTwo
import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PhiEqAdd
import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut

/-!
# The `q`-Borel transform of the square is a pair of located cuts

The terms of `φ` are at most `C |q|^(-n)`, so the partial sums of `φ`, and of `φ` without one term,
converge with the rate `|q|^(-1)`.

Archimedean step: T2 phi_convergesTo
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.CutLimit QOU.Transcendental.ComplexGeometricMajorantLocatedCut

variable {q : ℂ}

/-- **`φ` and `φ` without its `m`-th term are pairs of located cuts**, with the rate `|q|^(-1)`. -/
theorem phi_convergesTo (hq : 1 < ‖q‖) (m : ℕ) (ξ : ℂ) :
    (ConvergesTo (fun N => (∑ n ∈ range N, phiTerm q ξ n).re) (phi q ξ).re ∧
      ConvergesTo (fun N => (∑ n ∈ range N, phiTerm q ξ n).im) (phi q ξ).im) ∧
    ConvergesTo (fun N => (∑ n ∈ range N, Set.indicator {m}ᶜ (phiTerm q ξ) n).re)
      (phiRest q m ξ).re ∧
    ConvergesTo (fun N => (∑ n ∈ range N, Set.indicator {m}ᶜ (phiTerm q ξ) n).im)
      (phiRest q m ξ).im := by
  have hq0 : 0 < ‖q‖ := by linarith
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (2 * (‖ξ‖ + 1)) hq
  have hs : Summable fun n => ‖q‖ ^ n * ‖phiTerm q ξ n‖ := by
    refine (summable_nat_add_iff N).1 (Summable.of_nonneg_of_le (fun n => by positivity)
      (fun n => ?_) (((summable_nat_add_iff N).2
        (summable_gauss hq (by positivity : 0 ≤ ‖q‖ * ‖ξ‖))).mul_left (1 + 2 / 1)))
    have h1 := norm_sub_norm_le (q ^ (n + N)) ξ
    have h2 : ‖q‖ ^ N ≤ ‖q ^ (n + N)‖ := by
      rw [norm_pow]; exact pow_le_pow_right₀ hq.le (Nat.le_add_left _ _)
    have h3 := norm_nonneg ξ
    have h4 := norm_phiTerm_le hq one_pos (n + N) (ξ := ξ) (by linarith) fun h0 => by
      rw [h0] at h2; linarith
    have h5 : ‖q‖ ^ (n + N) ≤ ‖q‖ ^ (2 * (n + N)) := pow_le_pow_right₀ hq.le (by omega)
    calc _ ≤ ‖q‖ ^ (2 * (n + N)) *
          ((1 + 2 / 1) * ((‖q‖ ^ (n + N) ^ 2)⁻¹ * ‖ξ‖ ^ (2 * (n + N)))) := by gcongr
      _ = _ := by rw [mul_pow]; ring
  obtain ⟨C, hC⟩ : ∃ C, ∀ n, ‖phiTerm q ξ n‖ ≤ C * ‖q‖⁻¹ ^ n := by
    refine ⟨∑' n, ‖q‖ ^ n * ‖phiTerm q ξ n‖, fun n => ?_⟩
    have h := hs.le_tsum n fun j _ => by positivity
    rw [inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_comm]
    exact h
  have h1 := convergesTo_re_im_tsum_of_geometric_majorant (inv_nonneg.2 hq0.le)
    (inv_lt_one_of_one_lt₀ hq) hC
  have h2 := convergesTo_re_im_tsum_of_geometric_majorant (inv_nonneg.2 hq0.le)
    (inv_lt_one_of_one_lt₀ hq) (f := Set.indicator {m}ᶜ (phiTerm q ξ))
    fun n => (norm_indicator_le_norm_self _ _).trans (hC n)
  exact ⟨⟨h1.1, h1.2.1⟩, h2.1, h2.2.1⟩

end MathlibExt.TwoLevel
