import QOU.MassTheory.FiveTwoOffset.Bounds
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.FunctionSeries
import QOU.Core.CutLimit

/-!
# The `E`-sums of the 5₂ towers (bean qou-sdx1)

`E_l⁽ⁿ⁾(q) = Σ_{s≥1} s^{l−1} q^{s(n+1)} / (1 − q^s)` (GGM eq 79) on `[0, 1/10]`: continuous,
in `[0, 5/18]`, and within `(25/18)(1/5)^{S+1}` of its first `S` summands. The summand bound
`0 ≤ eTerm ≤ (10/9)(1/5)^{s+1}` is algebraic (`QOU.Mass.FiveTwoOffset.eTerm_le`).

Archimedean step: T2 `eSum_facts` (an integer-index tower summed at a point, with the
geometric rate `1/5`).
-/

namespace QOU.Transcendental.FiveTwoOffset

open QOU.Mass.FiveTwoOffset QOU.Core.CutLimit

/-- `E_l⁽ⁿ⁾(q)`. -/
noncomputable def eSum (l n : ℕ) (q : ℝ) : ℝ := ∑' s, eTerm l n s q

/-- **The `E`-sums on `[0, 1/10]`**: continuous, between `0` and `5/18`, within
`(25/18)(1/5)^{S+1}` of the partial sum of their first `S` summands, and so the located cut of
those partial sums (geometric rate `1/5`). -/
theorem eSum_facts {l : ℕ} (hl : l ≤ 2) (n : ℕ) :
    ContinuousOn (eSum l n) (Set.Icc 0 (1 / 10)) ∧
    ∀ q ∈ Set.Icc (0 : ℝ) (1 / 10), 0 ≤ eSum l n q ∧ eSum l n q ≤ 5 / 18 ∧
      (∀ S : ℕ, |eSum l n q - ∑ s ∈ Finset.range S, eTerm l n s q| ≤ 25 / 18 * (1 / 5) ^ (S + 1)) ∧
      ConvergesTo (fun S => ∑ s ∈ Finset.range S, eTerm l n s q) (eSum l n q) := by
  have hg : Summable (fun s : ℕ => (10 / 9 : ℝ) * (1 / 5) ^ (s + 1)) := by
    have h := (summable_geometric_of_lt_one (r := (1 / 5 : ℝ)) (by norm_num) (by norm_num)).mul_left
      (10 / 9 * (1 / 5))
    refine h.congr (fun s => ?_)
    rw [pow_succ]; ring
  have hgsum : ∀ S : ℕ, ∑' s : ℕ, (10 / 9 : ℝ) * (1 / 5) ^ (s + S + 1) = 25 / 18 * (1 / 5) ^ (S + 1) := by
    intro S
    have e : (fun s : ℕ => (10 / 9 : ℝ) * (1 / 5) ^ (s + S + 1)) =
        fun s => (10 / 9 * (1 / 5) ^ (S + 1)) * (1 / 5 : ℝ) ^ s := by
      funext s; rw [show s + S + 1 = s + (S + 1) by omega, pow_add]; ring
    rw [e, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num; ring
  have hs : ∀ q ∈ Set.Icc (0 : ℝ) (1 / 10), Summable (fun s => eTerm l n s q) := fun q hq =>
    Summable.of_nonneg_of_le (fun s => eTerm_nonneg hq.1 hq.2 l n s)
      (fun s => eTerm_le hq.1 hq.2 hl n s) hg
  have htail : ∀ q ∈ Set.Icc (0 : ℝ) (1 / 10), ∀ S : ℕ,
      |eSum l n q - ∑ s ∈ Finset.range S, eTerm l n s q| ≤ 25 / 18 * (1 / 5) ^ (S + 1) := by
    intro q hq S
    have hsplit := (hs q hq).sum_add_tsum_nat_add S
    have htail0 : 0 ≤ ∑' s, eTerm l n (s + S) q :=
      tsum_nonneg (fun s => eTerm_nonneg hq.1 hq.2 l n _)
    have htail : ∑' s, eTerm l n (s + S) q ≤ 25 / 18 * (1 / 5) ^ (S + 1) := by
      rw [← hgsum S]
      exact ((summable_nat_add_iff S).mpr (hs q hq)).tsum_le_tsum
        (fun s => eTerm_le hq.1 hq.2 hl n (s + S)) ((summable_nat_add_iff S).mpr hg |>.congr
          (fun s => by ring_nf))
    unfold eSum
    rw [← hsplit, add_sub_cancel_left, abs_of_nonneg htail0]
    exact htail
  refine ⟨?_, fun q hq => ⟨tsum_nonneg (fun s => eTerm_nonneg hq.1 hq.2 l n s), ?_, htail q hq,
    convergesTo_of_geometric (r := 1 / 5) (C := 5 / 18) (K₀ := 0) (by norm_num) (by norm_num) fun S _ => ?_⟩⟩
  · apply continuousOn_tsum (u := fun s : ℕ => (10 / 9 : ℝ) * (1 / 5) ^ (s + 1)) _ hg
    · intro s q hq
      rw [Real.norm_eq_abs, abs_of_nonneg (eTerm_nonneg hq.1 hq.2 l n s)]
      exact eTerm_le hq.1 hq.2 hl n s
    · intro s
      unfold eTerm
      apply ContinuousOn.div (by fun_prop) (by fun_prop)
      intro q hq
      have : q ^ (s + 1) ≤ q := pow_le_of_le_one hq.1 (by linarith [hq.2]) (by omega)
      linarith [hq.2]
  · have := (hs q hq).tsum_le_tsum (fun s => eTerm_le hq.1 hq.2 hl n s) hg
    have h0 := hgsum 0
    simp only [add_zero] at h0
    unfold eSum; linarith
  · rw [abs_sub_comm, Nat.sub_zero]
    calc _ ≤ 25 / 18 * (1 / 5 : ℝ) ^ (S + 1) := htail q hq S
      _ = 5 / 18 * (1 / 5) ^ S := by rw [pow_succ]; ring

end QOU.Transcendental.FiveTwoOffset
