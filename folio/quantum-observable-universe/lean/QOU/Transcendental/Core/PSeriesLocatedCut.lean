import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo
import Mathlib.Analysis.SumIntegralComparisons
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The `p`-series constant `C(δ) = ∑ (m+1)^{−(1+δ)}` as a located cut, with rate `n^{−δ}/δ`

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `δ > 0` the tail after `n ≥ 1` is bounded by the integral of the antitone function
`x ↦ x^{−(1+δ)}` over `[n, ∞)` (`AntitoneOn.sum_le_integral`, `integral_rpow`):
`|∑_{m<n} (m+1)^{−(1+δ)} − C(δ)| ≤ n^{−δ}/δ`. The theorem records this tail bound too,
so that series dominated by a `p`-series (the multiple zeta values) can use the rate. The modulus is the first `N ≥ 1` with
`N > (1/(δ ε))^{1/δ}`.

Archimedean step: T3 compConst_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.PSeriesLocatedCut

open QOU.Core.CutLimit

/-- **`C(δ)` is a located cut for `δ > 0`, with the explicit rate `n^{−δ}/δ`**: the
tail bound from `n ≥ 1` on, and the located cut it gives. -/
theorem compConst_convergesTo {δ : ℝ} (hδ : 0 < δ) :
    (∀ n : ℕ, 1 ≤ n → |(∑ m ∈ Finset.range n, ((m : ℝ) + 1) ^ (-(1 + δ))) - MZV.compConst δ|
        ≤ (n : ℝ) ^ (-δ) / δ) ∧
    ConvergesTo (fun n => ∑ m ∈ Finset.range n, ((m : ℝ) + 1) ^ (-(1 + δ)))
      (MZV.compConst δ) := by
  set f : ℕ → ℝ := fun m => ((m : ℝ) + 1) ^ (-(1 + δ)) with hf
  have hS : Summable f := MZV.summable_succ_rpow_neg (by linarith)
  have hf0 : ∀ m, 0 ≤ f m := fun m => by positivity
  -- the tail bound
  have htail : ∀ n : ℕ, 1 ≤ n →
      |(∑ m ∈ Finset.range n, f m) - MZV.compConst δ| ≤ (n : ℝ) ^ (-δ) / δ := by
    intro n hn
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    have hsplit := hS.sum_add_tsum_nat_add n
    have hT : Summable (fun i => f (i + n)) := (summable_nat_add_iff n).mpr hS
    have hT0 : 0 ≤ ∑' i, f (i + n) := tsum_nonneg fun i => hf0 _
    have hC : MZV.compConst δ = ∑' m, f m := rfl
    rw [hC, ← hsplit, sub_add_cancel_left, abs_neg, abs_of_nonneg hT0]
    refine hT.tsum_le_of_sum_range_le fun K => ?_
    set g : ℝ → ℝ := fun x => x ^ (-(1 + δ))
    have hanti : AntitoneOn g (Set.Icc (n : ℝ) (n + K)) := by
      intro x hx y hy hxy
      exact Real.rpow_le_rpow_of_nonpos (lt_of_lt_of_le hn0 hx.1) hxy (by linarith)
    have hsum := hanti.sum_le_integral
    have heq : ∑ i ∈ Finset.range K, f (i + n) =
        ∑ i ∈ Finset.range K, g ((n : ℝ) + ((i + 1 : ℕ) : ℝ)) := by
      refine Finset.sum_congr rfl fun i _ => ?_
      simp only [hf, g]; push_cast; ring_nf
    rw [heq]
    refine hsum.trans (le_of_eq_of_le (b := (n : ℝ) ^ (-δ) / δ - ((n : ℝ) + K) ^ (-δ) / δ) ?_ ?_)
    · have hnot : (0 : ℝ) ∉ Set.uIcc (n : ℝ) (n + K) := by
        rw [Set.uIcc_of_le (by linarith [(Nat.cast_nonneg K : (0 : ℝ) ≤ K)])]
        exact fun h => absurd h.1 (not_le.mpr hn0)
      simp only [g]
      rw [integral_rpow (Or.inr ⟨by intro h; linarith, hnot⟩)]
      rw [show -(1 + δ) + 1 = -δ by ring]
      field_simp
      ring
    · have : 0 ≤ ((n : ℝ) + K) ^ (-δ) / δ := by positivity
      linarith
  refine ⟨htail, ?_⟩
  -- the modulus
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  set X : ℝ := 1 / (δ * ε)
  have hX : 0 < X := by positivity
  obtain ⟨N₀, hN₀⟩ := exists_nat_gt (X ^ δ⁻¹)
  refine ⟨max N₀ 1, fun n hn => ?_⟩
  have hn1 : 1 ≤ n := le_trans (le_max_right _ _) hn
  have hnN : (N₀ : ℝ) ≤ n := by exact_mod_cast le_trans (le_max_left _ _) hn
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  refine lt_of_le_of_lt (htail n hn1) ?_
  have hXn : X < (n : ℝ) ^ δ := by
    have h1 : X ^ δ⁻¹ < n := lt_of_lt_of_le hN₀ hnN
    have h2 := Real.rpow_lt_rpow (by positivity) h1 hδ
    rwa [Real.rpow_inv_rpow hX.le hδ.ne'] at h2
  rw [Real.rpow_neg hn0.le, div_lt_iff₀ hδ, inv_lt_comm₀ (by positivity) (by positivity)]
  calc (ε * δ)⁻¹ = X := by simp only [X]; rw [one_div, mul_comm]
    _ < (n : ℝ) ^ δ := hXn
  
end QOU.Transcendental.PSeriesLocatedCut
