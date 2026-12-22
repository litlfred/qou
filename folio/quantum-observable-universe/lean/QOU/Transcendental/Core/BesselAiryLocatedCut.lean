import QOU.Transcendental.Core.RatioMajorantLocatedCut
import QOU.Transcendental.MathlibExt.BesselAiryReal
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero

/-!
# The Bessel and Airy power series as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
The terms of `besselSeries ν x`, `airyF x` and `airyG x` are bounded by exponential
majorants `C·X^k/k!` (with `X = |x|` or `|x|³`; for Bessel from the index `N ≥ 1 − ν`
on, where `Γ(m+ν+1) ≥ 1`). Their ratio `X/(k+1)` is at most `1/2` once `k + 1 ≥ 2X`,
so `convergesTo_tsum_of_halving_majorant` gives the located cuts.

Archimedean step: T2 besselAiry_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.BesselAiryLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.RatioMajorantLocatedCut MathlibExt.BesselAiry
open scoped Nat

/-- **The Bessel series and the two Airy solutions are located cuts, with a geometric
rate, for every real order and argument.** -/
theorem besselAiry_convergesTo :
    (∀ ν x : ℝ, ConvergesTo (fun n => ∑ m ∈ Finset.range n, besselSeriesTerm ν x m)
      (besselSeries ν x)) ∧
    (∀ x : ℝ, ConvergesTo (fun n => ∑ k ∈ Finset.range n, airyA k * x ^ (3 * k)) (airyF x)) ∧
    (∀ x : ℝ, ConvergesTo (fun n => ∑ k ∈ Finset.range n, airyB k * x ^ (3 * k + 1))
      (airyG x)) := by
  -- `C·X^k/k!` halves once `k + 1 ≥ 2X`
  have halving : ∀ C X : ℝ, 0 ≤ C → 0 ≤ X → ∀ K₀ : ℕ, 2 * X ≤ K₀ → ∀ k, K₀ ≤ k →
      C * (X ^ (k + 1) / ((k + 1) ! : ℝ)) ≤ C * (X ^ k / (k ! : ℝ)) / 2 := by
    intro C X hC hX K₀ hK k hk
    have hkR : (K₀ : ℝ) ≤ k := by exact_mod_cast hk
    have hf : (0 : ℝ) < (k ! : ℝ) := by exact_mod_cast Nat.factorial_pos k
    have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
    have heq : X ^ (k + 1) / ((k + 1) ! : ℝ) = X / ((k : ℝ) + 1) * (X ^ k / (k ! : ℝ)) := by
      rw [Nat.factorial_succ, pow_succ]; push_cast; field_simp
    have hr : X / ((k : ℝ) + 1) ≤ 1 / 2 := by
      rw [div_le_iff₀ hk1]; linarith
    rw [heq]
    have h0 : 0 ≤ X ^ k / (k ! : ℝ) := by positivity
    calc C * (X / ((k : ℝ) + 1) * (X ^ k / (k ! : ℝ)))
        ≤ C * (1 / 2 * (X ^ k / (k ! : ℝ))) := by gcongr
      _ = C * (X ^ k / (k ! : ℝ)) / 2 := by ring
  refine ⟨fun ν x => ?_, fun x => ?_, fun x => ?_⟩
  · obtain ⟨N, hN⟩ := exists_nat_ge (1 - ν)
    obtain ⟨M, hM⟩ := exists_nat_ge (2 * |x|)
    set g : ℕ → ℝ := fun m =>
      if m < N then |besselSeriesTerm ν x m| else |x| ^ m / (m ! : ℝ) with hg
    refine convergesTo_tsum_of_halving_majorant (K₀ := max N M) (g := g)
      (fun m => ?_) (fun m hm => ?_)
    · simp only [hg]
      split_ifs with h
      · exact le_rfl
      · have hmN : (N : ℝ) ≤ m := by exact_mod_cast (not_lt.mp h)
        have hG : 1 ≤ Real.Gamma (m + ν + 1) := one_le_Gamma_of_two_le (by linarith)
        have hfac : (0 : ℝ) < (m ! : ℝ) := by exact_mod_cast Nat.factorial_pos m
        rw [besselSeriesTerm, abs_div, abs_mul, abs_pow, abs_of_pos hfac,
          abs_of_pos (by linarith : (0 : ℝ) < Real.Gamma (m + ν + 1))]
        apply div_le_div_of_nonneg_left (pow_nonneg (abs_nonneg x) m) hfac
        nlinarith
    · have h1 : ¬ (m + 1 < N) := by omega
      have h2 : ¬ (m < N) := by omega
      simp only [hg, h1, h2, if_false]
      simpa using halving 1 |x| zero_le_one (abs_nonneg x) (max N M)
        (hM.trans (by exact_mod_cast le_max_right N M)) m hm
  · obtain ⟨M, hM⟩ := exists_nat_ge (2 * |x| ^ 3)
    refine convergesTo_tsum_of_halving_majorant (K₀ := M)
      (g := fun k => 1 * ((|x| ^ 3) ^ k / (k ! : ℝ))) (fun k => ?_)
      (halving 1 (|x| ^ 3) zero_le_one (by positivity) M hM)
    obtain ⟨h0, h1⟩ := airyA_nonneg_le k
    show _ ≤ 1 * _
    rw [one_mul, abs_mul, abs_of_nonneg h0, abs_pow, pow_mul, div_eq_mul_one_div, mul_comm]
    exact mul_le_mul_of_nonneg_left h1 (by positivity)
  · obtain ⟨M, hM⟩ := exists_nat_ge (2 * |x| ^ 3)
    refine convergesTo_tsum_of_halving_majorant (K₀ := M)
      (g := fun k => |x| * ((|x| ^ 3) ^ k / (k ! : ℝ))) (fun k => ?_)
      (halving |x| (|x| ^ 3) (abs_nonneg x) (by positivity) M hM)
    obtain ⟨h0, h1⟩ := airyB_nonneg_le k
    rw [abs_mul, abs_of_nonneg h0, abs_pow, pow_succ, pow_mul]
    calc airyB k * ((|x| ^ 3) ^ k * |x|) ≤ 1 / (k ! : ℝ) * ((|x| ^ 3) ^ k * |x|) :=
          mul_le_mul_of_nonneg_right h1 (by positivity)
      _ = |x| * ((|x| ^ 3) ^ k / k !) := by ring

end QOU.Transcendental.BesselAiryLocatedCut
