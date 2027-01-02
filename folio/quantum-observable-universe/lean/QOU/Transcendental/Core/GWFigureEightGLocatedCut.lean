import QOU.Transcendental.Core.ComplexRatioMajorantLocatedCut
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight

/-!
# The Garoufalidis–Wheeler `t = ∞` solutions `g^{(0,0)}`, `g^{(0,1)}` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Write `q = e(τ)` with `‖q‖ < 1`, `s = e(z)⁻¹`, `δ = 1 − ‖q‖` and
`h_k = (−1)^k q^{k(k+1)/2} s^{k+1} / (q;q)_k²`. Consecutive terms satisfy
`h_{k+1} = h_k · (−q^{k+1} s)/(1 − q^{k+1})²`, and `‖1 − q^{k+1}‖ ≥ δ`, so
`‖h_{k+1}‖ ≤ ‖h_k‖/4` once `‖q‖^{k+1}‖s‖ ≤ δ²/4`. That gives a halving majorant for
`g^{(0,0)} = Σ h_k`, and also for `g^{(0,1)} = Σ (C + H_k) h_k` with the majorant
`(‖C‖ + 2(k+1)/δ)‖h_k‖`, since the harmonic sum `H_k` has `‖H_k‖ ≤ 2k/δ`.
`ComplexRatioMajorantLocatedCut` then makes the real and imaginary parts located cuts.

Archimedean step: T2 gwG_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GWFigureEightGLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.ComplexRatioMajorantLocatedCut
  QOU.QCalculus.GaroufalidisWheelerFigureEight QOU.QCalculus.GaroufalidisWheelerSlash
  MathlibExt.QPochhammerTheta

/-- **`g^{(0,0)}` and `g^{(0,1)}` are located cuts** for `‖e(τ)‖ < 1`: the real and imaginary
parts of their partial sums converge with an explicit geometric rate. -/
theorem gwG_convergesTo {z τ : ℂ} (hq : ‖e τ‖ < 1) :
    (ConvergesTo (fun n => (∑ k ∈ Finset.range n, ((-1) ^ k * e τ ^ (k * (k + 1) / 2) /
        qPochFin (e τ) (e τ) k ^ 2 * (e z)⁻¹ ^ (k + 1))).re) (g00 z τ).re ∧
      ConvergesTo (fun n => (∑ k ∈ Finset.range n, ((-1) ^ k * e τ ^ (k * (k + 1) / 2) /
        qPochFin (e τ) (e τ) k ^ 2 * (e z)⁻¹ ^ (k + 1))).im) (g00 z τ).im) ∧
    (ConvergesTo (fun n => (∑ k ∈ Finset.range n,
        ((E1 (e τ) / 2 - 1 / 2 - thetaPrime (e z)⁻¹ (e τ) / jacobiTheta (e z)⁻¹ (e τ) +
          harm (e τ) k) * ((-1) ^ k * e τ ^ (k * (k + 1) / 2) /
            qPochFin (e τ) (e τ) k ^ 2 * (e z)⁻¹ ^ (k + 1)))).re) (g01 z τ).re ∧
      ConvergesTo (fun n => (∑ k ∈ Finset.range n,
        ((E1 (e τ) / 2 - 1 / 2 - thetaPrime (e z)⁻¹ (e τ) / jacobiTheta (e z)⁻¹ (e τ) +
          harm (e τ) k) * ((-1) ^ k * e τ ^ (k * (k + 1) / 2) /
            qPochFin (e τ) (e τ) k ^ 2 * (e z)⁻¹ ^ (k + 1)))).im) (g01 z τ).im) := by
  set q := e τ with hqdef
  set s := (e z)⁻¹ with hsdef
  set C := E1 q / 2 - 1 / 2 - thetaPrime s q / jacobiTheta s q with hC
  set h : ℕ → ℂ := fun k => (-1) ^ k * q ^ (k * (k + 1) / 2) / qPochFin q q k ^ 2 * s ^ (k + 1)
    with hh
  set δ : ℝ := 1 - ‖q‖ with hδ
  have hδ0 : 0 < δ := by rw [hδ]; linarith
  have hq0 : 0 ≤ ‖q‖ := norm_nonneg _
  -- the lower bound `‖1 − q^j‖ ≥ δ` for `j ≥ 1`
  have hlow : ∀ j : ℕ, 1 ≤ j → δ ≤ ‖1 - q ^ j‖ := by
    intro j hj
    have h1 : ‖q ^ j‖ ≤ ‖q‖ := by
      rw [norm_pow]; exact pow_le_of_le_one hq0 hq.le (by omega)
    have h2 : ‖(1 : ℂ)‖ - ‖q ^ j‖ ≤ ‖1 - q ^ j‖ := norm_sub_norm_le _ _
    rw [norm_one] at h2; rw [hδ]; linarith
  -- the step identity
  have hstep : ∀ k, h (k + 1) = h k * (-(q ^ (k + 1) * s) / (1 - q ^ (k + 1)) ^ 2) := by
    intro k
    have he : (k + 1) * (k + 1 + 1) / 2 = k * (k + 1) / 2 + (k + 1) := by
      rw [show (k + 1) * (k + 1 + 1) = k * (k + 1) + (k + 1) * 2 by ring,
        Nat.add_mul_div_right _ _ (by norm_num : 0 < 2)]
    simp only [hh, qPochFin, Finset.prod_range_succ, he, pow_add, pow_succ, div_eq_mul_inv,
      mul_pow, mul_inv]
    ring
  -- an index past which consecutive terms shrink by `1/4`
  obtain ⟨K₀, hK₀⟩ := exists_pow_lt_of_lt_one
    (show (0 : ℝ) < δ ^ 2 / (4 * (‖s‖ + 1)) by positivity) hq
  have hquarter : ∀ k, K₀ ≤ k → ‖h (k + 1)‖ ≤ ‖h k‖ / 4 := by
    intro k hk
    have hp : ‖q‖ ^ (k + 1) ≤ ‖q‖ ^ K₀ := pow_le_pow_of_le_one hq0 hq.le (by omega)
    have hK : ‖q‖ ^ K₀ * (4 * (‖s‖ + 1)) < δ ^ 2 := by
      rwa [lt_div_iff₀ (by positivity)] at hK₀
    have hd : δ ^ 2 ≤ ‖1 - q ^ (k + 1)‖ ^ 2 := by
      have := hlow (k + 1) (by omega); gcongr
    have hd0 : 0 < ‖1 - q ^ (k + 1)‖ ^ 2 := lt_of_lt_of_le (by positivity) hd
    have hr : ‖-(q ^ (k + 1) * s) / (1 - q ^ (k + 1)) ^ 2‖ ≤ 1 / 4 := by
      rw [norm_div, norm_neg, norm_mul, norm_pow, norm_pow, div_le_iff₀ hd0]
      nlinarith [norm_nonneg s, pow_nonneg hq0 (k + 1), pow_nonneg hq0 K₀]
    rw [hstep, norm_mul]
    calc ‖h k‖ * ‖-(q ^ (k + 1) * s) / (1 - q ^ (k + 1)) ^ 2‖ ≤ ‖h k‖ * (1 / 4) := by
          gcongr
      _ = ‖h k‖ / 4 := by ring
  -- `g^{(0,0)}`
  have h00 := convergesTo_re_im_tsum_of_halving_majorant (f := h) (g := fun k => ‖h k‖)
    (K₀ := K₀) (fun k => le_rfl) (fun k hk => by
      have := hquarter k hk; have := norm_nonneg (h k); (try simp only); linarith)
  -- `g^{(0,1)}`: the harmonic bound
  have hharm : ∀ k, ‖harm q k‖ ≤ 2 * k / δ := by
    intro k
    unfold harm
    calc ‖∑ j ∈ Finset.Icc 1 k, (1 + q ^ j) / (1 - q ^ j)‖
        ≤ ∑ j ∈ Finset.Icc 1 k, ‖(1 + q ^ j) / (1 - q ^ j)‖ := norm_sum_le _ _
      _ ≤ ∑ j ∈ Finset.Icc 1 k, 2 / δ := by
          refine Finset.sum_le_sum fun j hj => ?_
          have hj1 : 1 ≤ j := (Finset.mem_Icc.mp hj).1
          have hl := hlow j hj1
          rw [norm_div]
          have hn : ‖1 + q ^ j‖ ≤ 2 := by
            calc ‖1 + q ^ j‖ ≤ ‖(1 : ℂ)‖ + ‖q ^ j‖ := norm_add_le _ _
              _ ≤ 1 + 1 := by
                rw [norm_one, norm_pow]; gcongr; exact pow_le_one₀ hq0 hq.le
              _ = 2 := by norm_num
          calc ‖1 + q ^ j‖ / ‖1 - q ^ j‖ ≤ 2 / ‖1 - q ^ j‖ := by gcongr
            _ ≤ 2 / δ := by gcongr
      _ = 2 * k / δ := by simp; ring
  set A : ℝ := ‖C‖ with hA
  set G : ℕ → ℝ := fun k => (A + 2 * (k + 1) / δ) * ‖h k‖ with hG
  have h01 := convergesTo_re_im_tsum_of_halving_majorant
    (f := fun k => (C + harm q k) * h k) (g := G) (K₀ := K₀)
    (fun k => by
      simp only [hG, norm_mul]
      gcongr
      calc ‖C + harm q k‖ ≤ ‖C‖ + ‖harm q k‖ := norm_add_le _ _
        _ ≤ A + 2 * k / δ := by gcongr; exact hharm k
        _ ≤ A + 2 * (k + 1) / δ := by gcongr; linarith)
    (fun k hk => by
      simp only [hG]
      have hq4 := hquarter k hk
      have hA0 : 0 ≤ A := norm_nonneg _
      have hhk := norm_nonneg (h k)
      have hc : A + 2 * ((k + 1 : ℕ) + 1 : ℝ) / δ ≤ 2 * (A + 2 * (k + 1) / δ) := by
        have e1 : 2 * (((k + 1 : ℕ) : ℝ) + 1) / δ = 2 * k / δ + 2 * (2 / δ) := by push_cast; ring
        have e2 : 2 * ((k : ℝ) + 1) / δ = 2 * k / δ + 2 / δ := by ring
        have : 0 ≤ 2 * (k : ℝ) / δ := by positivity
        rw [e1, e2]; linarith
      calc (A + 2 * ((k + 1 : ℕ) + 1 : ℝ) / δ) * ‖h (k + 1)‖
          ≤ (2 * (A + 2 * (k + 1) / δ)) * (‖h k‖ / 4) := by
            gcongr
      _ = (A + 2 * (k + 1) / δ) * ‖h k‖ / 2 := by ring)
  exact ⟨⟨h00.1, h00.2.1⟩, ⟨h01.1, h01.2.1⟩⟩

end QOU.Transcendental.GWFigureEightGLocatedCut
