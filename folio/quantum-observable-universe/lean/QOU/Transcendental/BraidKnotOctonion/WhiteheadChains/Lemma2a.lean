import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma3

/-!
# Whitehead chains: `lemma_2a`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_2a

-- Ref: [vanderveen2008] van der Veen, *Proof of the volume conjecture for Whitehead chains*,
--      AGT 8 (2008) 603–624, arXiv math/0611181: Lemmas 2, 4 and 5
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

set_option maxHeartbeats 1000000 in
/-- **van der Veen, Lemma 2 (a).** Let `1/2 < δ < 2/3`, and let `x = n − ⌊N/2⌋`, `y = k − ⌊N/4⌋` be
the signed distances from the centre. If `|x| + |y| < N^δ`, then `S_{n,k} / S̃_N = exp(−(π/N)(x² +
2xy + 2y²)) + O(N^{3δ−2})`, uniformly in `n` and `k`.

The source writes this with the absolute values of `x` and `y`. That is correct only if `xy ≥ 0`:
the second derivative at the centre gives the term `2xy` with its sign.

Cited result: arxiv-math-0611181v2#lemma:2 -/
theorem lemma_2a {δ : ℝ} (h1 : 1 / 2 < δ) (h2 : δ < 2 / 3) :
    ∃ C : ℝ, ∀ᶠ N : ℕ in atTop, ∀ n k : ℕ, n + k < N →
      |(n : ℝ) - (N / 2 : ℕ)| + |(k : ℝ) - (N / 4 : ℕ)| < (N : ℝ) ^ δ →
        |whiteheadTerm N n k / whiteheadTerm N (N / 2) (N / 4)
            - Real.exp (-(π / N) * Qf ((n : ℝ) - (N / 2 : ℕ)) ((k : ℝ) - (N / 4 : ℕ)))|
          ≤ C * (N : ℝ) ^ (3 * δ - 2) := by
  have hpi := Real.pi_pos
  set K : ℝ := 24 * π + 3840 * π ^ 2 with hK
  have hK0 : 0 < K := by positivity
  have l1 : ∀ᶠ N : ℕ in atTop, K * (N : ℝ) ^ (3 * δ - 2) ≤ 1 := by
    have h := ((tendsto_rpow_neg_atTop (y := 2 - 3 * δ) (by linarith)).comp
      (tendsto_natCast_atTop_atTop (R := ℝ))).const_mul K
    rw [mul_zero] at h
    filter_upwards [h.eventually (ge_mem_nhds one_pos)] with N hN
    rw [show 3 * δ - 2 = -(2 - 3 * δ) by ring]; exact hN
  have l2 : ∀ᶠ N : ℕ in atTop, (N : ℝ) ^ (δ - 1) ≤ 1 / 96 := by
    have h := (tendsto_rpow_neg_atTop (y := 1 - δ) (by linarith)).comp
      (tendsto_natCast_atTop_atTop (R := ℝ))
    filter_upwards [h.eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 96))] with N hN
    rw [show δ - 1 = -(1 - δ) by ring]; exact hN
  refine ⟨2 * K, ?_⟩
  filter_upwards [l1, l2, eventually_ge_atTop 24] with N hN1 hN2 hN n k hnk hd
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN1' : (1 : ℝ) ≤ N := by exact_mod_cast (by omega : 1 ≤ N)
  set t : ℝ := (N : ℝ) ^ δ with ht
  have ht1 : 1 ≤ t := Real.one_le_rpow hN1' (by linarith)
  have htN : 96 * t ≤ N := by
    rw [Real.rpow_sub hNpos, Real.rpow_one, ← ht, div_le_iff₀ hNpos] at hN2
    linarith
  have htt : (N : ℝ) ≤ t ^ 2 := by
    rw [ht, ← Real.rpow_natCast, ← Real.rpow_mul hNpos.le]
    calc (N : ℝ) = (N : ℝ) ^ (1 : ℝ) := (Real.rpow_one _).symm
      _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hN1' (by push_cast; linarith)
  have hrate : (N : ℝ) ^ (3 * δ - 2) = t ^ 3 / N ^ 2 := by
    rw [Real.rpow_sub hNpos, ht, ← Real.rpow_natCast (n := 3), ← Real.rpow_mul hNpos.le,
      ← Real.rpow_natCast (n := 2)]
    push_cast; ring_nf
  rw [hrate] at hN1 ⊢
  have a1 := abs_half_sub N
  have a2 := abs_quarter_sub N
  rw [show (1 : ℝ) / 2 * N = N / 2 by ring] at a1
  rw [show (1 : ℝ) / 4 * N = N / 4 by ring] at a2
  set x' : ℝ := (n : ℝ) - (N / 2 : ℕ) with hx'
  set y' : ℝ := (k : ℝ) - (N / 4 : ℕ) with hy'
  set x₀ : ℝ := ((N / 2 : ℕ) : ℝ) - N / 2 with hx₀
  set y₀ : ℝ := ((N / 4 : ℕ) : ℝ) - N / 4 with hy₀
  have ex : (n : ℝ) - N / 2 = x' + x₀ := by rw [hx', hx₀]; ring
  have ey : (k : ℝ) - N / 4 = y' + y₀ := by rw [hy', hy₀]; ring
  have p1 := abs_nonneg x'
  have p2 := abs_nonneg y'
  have hw := Dw_window (n := n) (k := k) (R := t + 1) (by omega : 0 < N) (by linarith)
    (by linarith)
    (by rw [ex]; exact (abs_add_le _ _).trans (by linarith))
    (by rw [ey]; exact (abs_add_le _ _).trans (by linarith))
  set B : ℝ := 2 * x' * x₀ + 2 * x' * y₀ + 2 * x₀ * y' + 4 * y' * y₀ with hB
  have hBt : |B| ≤ 6 * t := by
    have b1 : |x' * x₀| ≤ |x'| := by
      rw [abs_mul]; exact mul_le_of_le_one_right p1 a1
    have b2 : |x' * y₀| ≤ |x'| := by
      rw [abs_mul]; exact mul_le_of_le_one_right p1 a2
    have b3 : |y' * x₀| ≤ |y'| := by
      rw [abs_mul]; exact mul_le_of_le_one_right p2 a1
    have b4 : |y' * y₀| ≤ |y'| := by
      rw [abs_mul]; exact mul_le_of_le_one_right p2 a2
    rw [abs_le] at b1 b2 b3 b4 ⊢
    have hB' : B = 2 * (x' * x₀) + 2 * (x' * y₀) + 2 * (y' * x₀) + 4 * (y' * y₀) := by
      rw [hB]; ring
    obtain ⟨b1, b1'⟩ := b1
    obtain ⟨b2, b2'⟩ := b2
    obtain ⟨b3, b3'⟩ := b3
    obtain ⟨b4, b4'⟩ := b4
    rw [hB']
    constructor <;> linarith
  set E : ℝ := Dw N n k - Dw N (N / 2) (N / 4) - (π / N) * B with hE
  have hs1 : 0 < whiteheadTerm N n k := whiteheadTerm_pos (by omega)
  have hs2 : 0 < whiteheadTerm N (N / 2) (N / 4) := whiteheadTerm_pos (by omega)
  have hr : whiteheadTerm N n k / whiteheadTerm N (N / 2) (N / 4)
      = Real.exp (-(π / N) * Qf x' y') * Real.exp E := by
    rw [← Real.exp_add, ← Real.exp_log (div_pos hs1 hs2), Real.log_div hs1.ne' hs2.ne', hE]
    unfold Dw Qf
    rw [ex, ey, ← hx₀, ← hy₀, hB]
    congr 1; ring
  have hEb : |E| ≤ K * (t ^ 3 / N ^ 2) := by
    have c1 : t / N ≤ t ^ 3 / N ^ 2 := by
      rw [div_le_div_iff₀ hNpos (by positivity)]
      nlinarith [mul_le_mul_of_nonneg_left htt (by positivity : 0 ≤ t * N)]
    have c2 : stepErr N (t + 1 + 2) * (2 * (t + 1) + 2)
        ≤ 12 * π * (t / N) + 3840 * π ^ 2 * (t ^ 3 / N ^ 2) := by
      have d1 : stepErr N (t + 1 + 2) ≤ 2 * π / N + 40 * π ^ 2 * (4 * t) ^ 2 / N ^ 2 := by
        unfold stepErr; gcongr; linarith
      calc _ ≤ (2 * π / N + 40 * π ^ 2 * (4 * t) ^ 2 / N ^ 2) * (6 * t) := by
            refine mul_le_mul d1 (by linarith) (by linarith) (by positivity)
        _ = _ := by ring
    have c3 : |(π / N) * B| ≤ 6 * π * (t / N) := by
      rw [abs_mul, abs_of_pos (by positivity : 0 < π / (N : ℝ))]
      calc π / N * |B| ≤ π / N * (6 * t) := by gcongr
        _ = _ := by ring
    have c4 : |E| ≤ |Dw N n k - Dw N (N / 2) (N / 4)| + |(π / N) * B| := abs_sub _ _
    have c5 := mul_le_mul_of_nonneg_left c1 hpi.le
    have c6 : 0 ≤ π * (t ^ 3 / N ^ 2) := by positivity
    have c7 : K * (t ^ 3 / N ^ 2)
        = 24 * (π * (t ^ 3 / N ^ 2)) + 3840 * π ^ 2 * (t ^ 3 / N ^ 2) := by rw [hK]; ring
    rw [c7]
    linarith
  have hE1 : |E| ≤ 1 := hEb.trans hN1
  have hq : Real.exp (-(π / N) * Qf x' y') ≤ 1 := by
    rw [Real.exp_le_one_iff]
    have : 0 ≤ Qf x' y' := QOU.Core.WhiteheadWindowAlgebra.quad_nonneg x' y'
    have : 0 ≤ π / N * Qf x' y' := by positivity
    linarith
  rw [hr, show ∀ g e : ℝ, g * e - g = g * (e - 1) from fun g e => by ring, abs_mul,
    abs_of_pos (Real.exp_pos _)]
  calc _ ≤ 1 * (2 * |E|) := by
        gcongr
        exact Real.abs_exp_sub_one_le hE1
    _ ≤ _ := by linarith

end QOU.Knot.WhiteheadChain
