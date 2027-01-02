import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma3
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate.NatMulMasterErrLe

/-!
# Whitehead chains: `lemma_2b`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_2b

-- Ref: [vanderveen2008] van der Veen, *Proof of the volume conjecture for Whitehead chains*,
--      AGT 8 (2008) 603–624, arXiv math/0611181: Lemmas 2, 4 and 5
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **van der Veen, Lemma 2 (b).** Let `1/2 < δ < 1`. There are `C, ε > 0` such that
`S_{n,k} / S̃_N < C exp(−ε N^{2δ−1})` for all large `N` and all `n`, `k` with
`|n − ⌊N/2⌋| + |k − ⌊N/4⌋| ≥ N^δ`.

Cited result: arxiv-math-0611181v2#lemma:2 -/
theorem lemma_2b {δ : ℝ} (h1 : 1 / 2 < δ) (h2 : δ < 1) :
    ∃ C ε : ℝ, 0 < C ∧ 0 < ε ∧ ∀ᶠ N : ℕ in atTop, ∀ n k : ℕ, n + k < N →
      (N : ℝ) ^ δ ≤ |(n : ℝ) - (N / 2 : ℕ)| + |(k : ℝ) - (N / 4 : ℕ)| →
        whiteheadTerm N n k / whiteheadTerm N (N / 2) (N / 4)
          < C * Real.exp (-ε * (N : ℝ) ^ (2 * δ - 1)) := by
  have l2 : ∀ᶠ N : ℕ in atTop, (N : ℝ) ^ (δ - 1) ≤ 1 / 6 := by
    have h := (tendsto_rpow_neg_atTop (y := 1 - δ) (by linarith)).comp
      (tendsto_natCast_atTop_atTop (R := ℝ))
    filter_upwards [h.eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 6))] with N hN
    rw [show δ - 1 = -(1 - δ) by ring]; exact hN
  have l3 : ∀ᶠ N : ℕ in atTop, (4 : ℝ) < (N : ℝ) ^ δ :=
    ((tendsto_rpow_atTop (by linarith : 0 < δ)).comp
      (tendsto_natCast_atTop_atTop (R := ℝ))).eventually_gt_atTop 4
  have l4 : ∀ᶠ N : ℕ in atTop, (31232 : ℝ) ≤ (N : ℝ) ^ (2 * δ - 1) :=
    ((tendsto_rpow_atTop (by linarith : 0 < 2 * δ - 1)).comp
      (tendsto_natCast_atTop_atTop (R := ℝ))).eventually_ge_atTop _
  have l5 : ∀ᶠ N : ℕ in atTop, Real.log N ≤ 1 / 30720 * (N : ℝ) ^ (2 * δ - 1) := by
    have h := (isLittleO_log_rpow_atTop (by linarith : 0 < 2 * δ - 1)).bound
      (by norm_num : (0 : ℝ) < 1 / 30720)
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually h, eventually_ge_atTop 1]
      with N hN hN1
    rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (Real.rpow_nonneg (Nat.cast_nonneg N) _)]
      at hN
    exact (le_abs_self _).trans hN
  refine ⟨2, 1 / 64, two_pos, by norm_num, ?_⟩
  filter_upwards [l2, l3, l4, l5, eventually_ge_atTop 24] with N hN2 hN3 hN4 hN5 hN n k hnk hd
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  set t : ℝ := (N : ℝ) ^ δ with ht
  have htN : 6 * t ≤ N := by
    rw [Real.rpow_sub hNpos, Real.rpow_one, ← ht, div_le_iff₀ hNpos] at hN2
    linarith
  have hrate : (N : ℝ) ^ (2 * δ - 1) = t ^ 2 / N := by
    rw [Real.rpow_sub hNpos, ht, ← Real.rpow_natCast (n := 2), ← Real.rpow_mul hNpos.le,
      Real.rpow_one]
    push_cast; ring_nf
  rw [hrate] at hN4 hN5 ⊢
  have a1 := abs_half_sub N
  have a2 := abs_quarter_sub N
  rw [show (1 : ℝ) / 2 * N = N / 2 by ring] at a1
  rw [show (1 : ℝ) / 4 * N = N / 4 by ring] at a2
  have hout : t / 4 < |(n : ℝ) - N / 2| ∨ t / 4 < |(k : ℝ) - N / 4| := by
    by_contra hc
    obtain ⟨c1, c2⟩ := not_or.mp hc
    have d1 := abs_sub_le (n : ℝ) (N / 2) ((N / 2 : ℕ) : ℝ)
    have d2 := abs_sub_le (k : ℝ) (N / 4) ((N / 4 : ℕ) : ℝ)
    rw [abs_sub_comm (N / 2 : ℝ)] at d1
    rw [abs_sub_comm (N / 4 : ℝ)] at d2
    linarith [not_lt.mp c1, not_lt.mp c2]
  have hL := log_term_le_tail hN (by omega) (by linarith : 0 ≤ t / 4) (by linarith) hout
  have hM := nat_mul_masterErr_le (by omega : 4 ≤ N)
  have hs1 : 0 < whiteheadTerm N n k := whiteheadTerm_pos (by omega)
  have hs2 : 0 < whiteheadTerm N (N / 2) (N / 4) := whiteheadTerm_pos (by omega)
  have e1 : (t / 4) ^ 2 / (2 * N) = 1 / 32 * (t ^ 2 / N) := by ring
  rw [e1] at hL
  have hle : whiteheadTerm N n k / whiteheadTerm N (N / 2) (N / 4)
      ≤ Real.exp (-(1 / 64) * (t ^ 2 / N)) := by
    rw [← Real.log_le_iff_le_exp (div_pos hs1 hs2), Real.log_div hs1.ne' hs2.ne']
    linarith
  linarith [Real.exp_pos (-(1 / 64) * (t ^ 2 / N))]

end QOU.Knot.WhiteheadChain
