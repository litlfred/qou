import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight
import QOU.Core.CutLimit

/-!
# The continued `½`-q-Borel transform `B(ξ)` (Garoufalidis–Wheeler) as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
`Bcont τ ξ` is defined as `limUnder` of the fuelled recursion `Bfuel τ n ξ`. That recursion
applies the functional equation and falls back to the series once `‖ξ‖ < 1`. Write
`σ = ‖e(τ/2)‖ < 1`. One step replaces `ξ` by `e(τ)ξ` and `e(τ/2)ξ`, and both have norm at
most `σ‖ξ‖` because `e(τ) = e(τ/2)²`.

By induction on `m`: if `‖ξ‖σ^m < 1`, then `Bfuel τ (n + m + 1) ξ = Bfuel τ (m + 1) ξ` for
every `n`. So the sequence is **eventually constant** from an explicit index (any `m` with
`σ^m < ‖ξ‖⁻¹`). Its `limUnder` is that constant, and the real and imaginary parts of
`Bfuel τ n ξ` are located cuts converging to those of `Bcont τ ξ`. No limit is taken:
the classical `limUnder` is replaced by a constructive stabilisation.

Archimedean step: T2 Bcont_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GWBcontLocatedCut

open QOU.Core.CutLimit QOU.QCalculus.GaroufalidisWheelerFigureEight
  QOU.QCalculus.GaroufalidisWheelerSlash Filter

/-- **`B(ξ) = Bcont τ ξ` is a pair of located cuts** for `‖e(τ/2)‖ < 1`: the fuelled
recursion is eventually constant from an explicit index, with value `Bcont τ ξ`. -/
theorem Bcont_convergesTo {τ ξ : ℂ} (hσ : ‖e (τ / 2)‖ < 1) :
    ConvergesTo (fun n => (Bfuel τ n ξ).re) (Bcont τ ξ).re ∧
    ConvergesTo (fun n => (Bfuel τ n ξ).im) (Bcont τ ξ).im := by
  set σ : ℝ := ‖e (τ / 2)‖ with hσdef
  have hσ0 : 0 ≤ σ := norm_nonneg _
  have heτ : e τ = e (τ / 2) * e (τ / 2) := by rw [← e_add]; ring_nf
  have hnτ : ‖e τ‖ ≤ σ := by
    rw [heτ, norm_mul]
    calc σ * σ ≤ σ * 1 := by gcongr
      _ = σ := mul_one σ
  -- stabilisation
  have hstab : ∀ m : ℕ, ∀ ξ : ℂ, ‖ξ‖ * σ ^ m < 1 →
      ∀ n, Bfuel τ (n + m + 1) ξ = Bfuel τ (m + 1) ξ := by
    intro m
    induction m with
    | zero =>
      intro ξ hξ n
      simp only [pow_zero, mul_one] at hξ
      simp [Bfuel, hξ]
    | succ m ih =>
      intro ξ hξ n
      rw [show n + (m + 1) + 1 = (n + m + 1) + 1 by ring]
      have h1 : ‖e τ * ξ‖ * σ ^ m < 1 := by
        rw [norm_mul]
        calc ‖e τ‖ * ‖ξ‖ * σ ^ m ≤ σ * ‖ξ‖ * σ ^ m := by gcongr
          _ = ‖ξ‖ * σ ^ (m + 1) := by ring
          _ < 1 := hξ
      have h2 : ‖e (τ / 2) * ξ‖ * σ ^ m < 1 := by
        rw [norm_mul, ← hσdef]
        calc σ * ‖ξ‖ * σ ^ m = ‖ξ‖ * σ ^ (m + 1) := by ring
          _ < 1 := hξ
      rw [Bfuel.eq_2 τ ξ (n + m + 1), Bfuel.eq_2 τ ξ (m + 1), ih _ h1 n, ih _ h2 n]
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < 1 / (‖ξ‖ + 1) by positivity) hσ
  have hξm : ‖ξ‖ * σ ^ m < 1 := by
    rw [lt_div_iff₀ (by positivity)] at hm
    nlinarith [pow_nonneg hσ0 m, norm_nonneg ξ]
  have hev : ∀ n, m + 1 ≤ n → Bfuel τ n ξ = Bfuel τ (m + 1) ξ := by
    intro n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + m + 1 := ⟨n - (m + 1), by omega⟩
    exact hstab m ξ hξm k
  have hlim : Bcont τ ξ = Bfuel τ (m + 1) ξ := by
    unfold Bcont
    refine Tendsto.limUnder_eq ?_
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (m + 1)] with n hn
    exact (hev n hn).symm
  rw [hlim]
  constructor
  · refine convergesTo_of_tendstoEps fun ε hε => ⟨m + 1, fun n hn => ?_⟩
    rw [hev n hn, sub_self, abs_zero]; exact hε
  · refine convergesTo_of_tendstoEps fun ε hε => ⟨m + 1, fun n hn => ?_⟩
    rw [hev n hn, sub_self, abs_zero]; exact hε

end QOU.Transcendental.GWBcontLocatedCut
