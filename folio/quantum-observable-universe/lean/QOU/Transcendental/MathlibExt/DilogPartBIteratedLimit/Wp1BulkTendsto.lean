import QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit
import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf
import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwo

/-!
# `DilogPartBIteratedLimit`, step 2 of 3: `wp1_bulk_tendsto`

Split from `QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 wp1_bulk_tendsto
-/


namespace DilogPartBIteratedLimit

open _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer


/-- **INNER bulk closure of Dilog Part B W-P1.**  For fixed `x ∈ (0,1)` and a fixed
    *interior* target `ρ ∈ (x,1)`, with the bulk floor index `n(q) = ⌊log(ρ/x)/log q⌋`,
    the positive-factor rescaled log-sum converges to the interior dilog difference

    `−(1−q)·Σ_{k<n(q)} log(1−xqᵏ)  ⟶  Li₂(x) − Li₂(ρ)`   as `q → 1⁺`.

    Proof: `wp1_riemann_bound` gives `0 ≤ (Li₂(xq^{n}) − Li₂ x) − (1−q)Σ ≤ E(q)`.  The
    dilog difference `→ Li₂(ρ) − Li₂ x` (endpoint `x q^{n(q)} → ρ` by
    `tendsto_nOfQ_mul_pow`, then continuity of `Li₂` at the interior `ρ`).  The majorant
    `E(q) = (q−1)(−log(1−xq^{n})) − (q−1)q^{n}(−log(1−x)) → 0` because both boundary
    factors stay **bounded** away from the branch point (`x q^{n} ≤ ρ < 1` and
    `q^{n} ≤ ρ/x`), so the width `q−1 → 0` kills them — **no Diophantine input**.  Hence
    `(1−q)Σ = (Li₂(xq^{n}) − Li₂ x) − [error ∈ [0,E]] → Li₂(ρ) − Li₂ x`, and negating
    gives `Li₂(x) − Li₂(ρ)`.  This is the INNER limit of the iterated-limit route; the
    OUTER `ρ → 1⁻` limit (`Li₂ x − Li₂ ρ → Li₂ x − π²/6`) is the Abel brick
    `tendsto_LiTwo_nhdsWithin_lt_one`. -/
theorem wp1_bulk_tendsto {x ρ : ℝ} (hx0 : 0 < x) (hxρ : x < ρ) (hρ1 : ρ < 1) :
    Tendsto (fun q => -((1 - q) * ∑ k ∈ Finset.range (nOfQ x q ρ),
        Real.log (1 - x * q ^ k))) (𝓝[>] (1 : ℝ)) (𝓝 (LiTwo x - LiTwo ρ)) := by
  have hρ0 : 0 < ρ := lt_trans hx0 hxρ
  have hx1 : x < 1 := lt_trans hxρ hρ1
  have hself : ∀ᶠ q in 𝓝[>] (1 : ℝ), (1 : ℝ) < q := by
    filter_upwards [self_mem_nhdsWithin] with q hq; exact hq
  have hupper : ∀ᶠ q in 𝓝[>] (1 : ℝ), x * q ^ (nOfQ x q ρ) ≤ ρ := by
    filter_upwards [hself] with q hq; exact nOfQ_mul_pow_le hx0 hxρ hq
  have hbelow : ∀ᶠ q in 𝓝[>] (1 : ℝ), x * q ^ (nOfQ x q ρ) < 1 := by
    filter_upwards [hupper] with q hq; linarith
  -- endpoint limit x q^{n(q)} → ρ
  have hxqn := tendsto_nOfQ_mul_pow hx0 hxρ hρ1
  -- q − 1 → 0
  have hq1_sub : Tendsto (fun q : ℝ => q - 1) (𝓝[>] (1 : ℝ)) (𝓝 0) := by
    have h : Tendsto (fun q : ℝ => q - 1) (𝓝 (1 : ℝ)) (𝓝 (1 - 1)) := tendsto_id.sub_const 1
    simp only [sub_self] at h
    exact h.mono_left nhdsWithin_le_nhds
  -- D(q) = Li₂(x q^{n(q)}) − Li₂ x → Li₂ ρ − Li₂ x  (continuity of Li₂ at interior ρ)
  have hcontρ : ContinuousAt LiTwo ρ := (hasDerivAt_LiTwo hρ0 hρ1).continuousAt
  have hLcomp : Tendsto (fun q => LiTwo (x * q ^ (nOfQ x q ρ))) (𝓝[>] (1 : ℝ))
      (𝓝 (LiTwo ρ)) := hcontρ.tendsto.comp hxqn
  have hD : Tendsto (fun q => LiTwo (x * q ^ (nOfQ x q ρ)) - LiTwo x) (𝓝[>] (1 : ℝ))
      (𝓝 (LiTwo ρ - LiTwo x)) := hLcomp.sub_const (LiTwo x)
  -- T1 = (q−1)·(−log(1−xq^{n})) → 0  (bounded: −log(1−xq^n) ≤ −log(1−ρ))
  have hT1 : Tendsto (fun q => (q - 1) * (-Real.log (1 - x * q ^ (nOfQ x q ρ))))
      (𝓝[>] (1 : ℝ)) (𝓝 0) := by
    have hub : Tendsto (fun q : ℝ => (q - 1) * (-Real.log (1 - ρ))) (𝓝[>] (1 : ℝ)) (𝓝 0) := by
      have := hq1_sub.mul_const (-Real.log (1 - ρ)); simpa using this
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hub ?_ ?_
    · filter_upwards [hself, hupper] with q hq hqu
      have hqnn : 0 ≤ q - 1 := by linarith
      have hxqn_pos : 0 < x * q ^ (nOfQ x q ρ) := mul_pos hx0 (pow_pos (by linarith) _)
      have hlognonpos : Real.log (1 - x * q ^ (nOfQ x q ρ)) ≤ 0 :=
        Real.log_nonpos (by linarith) (by linarith)
      exact mul_nonneg hqnn (by linarith)
    · filter_upwards [hself, hupper] with q hq hqu
      have hqnn : 0 ≤ q - 1 := by linarith
      have h1ρ : (0 : ℝ) < 1 - ρ := by linarith
      have h1ρle : 1 - ρ ≤ 1 - x * q ^ (nOfQ x q ρ) := by linarith
      have hlogle : Real.log (1 - ρ) ≤ Real.log (1 - x * q ^ (nOfQ x q ρ)) :=
        Real.log_le_log h1ρ h1ρle
      exact mul_le_mul_of_nonneg_left (by linarith) hqnn
  -- T2 = (q−1)·q^{n}·(−log(1−x·1)) → 0  (bounded: q^{n} ≤ ρ/x)
  have hT2 : Tendsto (fun q => (q - 1) * q ^ (nOfQ x q ρ) * (-Real.log (1 - x * 1)))
      (𝓝[>] (1 : ℝ)) (𝓝 0) := by
    have hub : Tendsto (fun q : ℝ => (q - 1) * ((ρ / x) * (-Real.log (1 - x * 1))))
        (𝓝[>] (1 : ℝ)) (𝓝 0) := by
      have := hq1_sub.mul_const ((ρ / x) * (-Real.log (1 - x * 1))); simpa using this
    have hlognn : 0 ≤ -Real.log (1 - x * 1) := by
      have : Real.log (1 - x * 1) ≤ 0 := Real.log_nonpos (by nlinarith) (by nlinarith)
      linarith
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hub ?_ ?_
    · filter_upwards [hself] with q hq
      have hqnn : 0 ≤ q - 1 := by linarith
      have hqn_nn : 0 ≤ q ^ (nOfQ x q ρ) := le_of_lt (pow_pos (by linarith) _)
      exact mul_nonneg (mul_nonneg hqnn hqn_nn) hlognn
    · filter_upwards [hself, hupper] with q hq hqu
      have hqnn : 0 ≤ q - 1 := by linarith
      have hqn_le : q ^ (nOfQ x q ρ) ≤ ρ / x := by
        rw [le_div_iff₀ hx0]; nlinarith [hqu]
      calc (q - 1) * q ^ (nOfQ x q ρ) * (-Real.log (1 - x * 1))
          ≤ (q - 1) * (ρ / x) * (-Real.log (1 - x * 1)) :=
            mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hqn_le hqnn) hlognn
        _ = (q - 1) * ((ρ / x) * (-Real.log (1 - x * 1))) := by ring
  -- E = T1 − T2 → 0
  have hE : Tendsto (fun q => (q - 1) * (-Real.log (1 - x * q ^ (nOfQ x q ρ)))
      - (q - 1) * q ^ (nOfQ x q ρ) * (-Real.log (1 - x * 1))) (𝓝[>] (1 : ℝ)) (𝓝 0) := by
    have h := hT1.sub hT2
    rwa [sub_zero] at h
  -- err(q) = D(q) − (1−q)Σ → 0  (squeezed by wp1_riemann_bound between 0 and E)
  have herr : Tendsto (fun q => (LiTwo (x * q ^ (nOfQ x q ρ)) - LiTwo x)
      - (1 - q) * ∑ k ∈ Finset.range (nOfQ x q ρ), Real.log (1 - x * q ^ k))
      (𝓝[>] (1 : ℝ)) (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hE ?_ ?_
    · filter_upwards [hself, hbelow] with q hq hb
      exact (wp1_riemann_bound hx0 hq (nOfQ x q ρ) hb).1
    · filter_upwards [hself, hbelow] with q hq hb
      exact (wp1_riemann_bound hx0 hq (nOfQ x q ρ) hb).2
  -- Sraw = D − err → (Li₂ ρ − Li₂ x) − 0
  have hSraw : Tendsto (fun q => (1 - q) * ∑ k ∈ Finset.range (nOfQ x q ρ),
      Real.log (1 - x * q ^ k)) (𝓝[>] (1 : ℝ)) (𝓝 (LiTwo ρ - LiTwo x)) := by
    have hcomb := hD.sub herr
    rw [sub_zero] at hcomb
    exact hcomb.congr (fun q => by ring)
  -- target = −Sraw → −(Li₂ ρ − Li₂ x) = Li₂ x − Li₂ ρ
  have hfin := hSraw.neg
  rw [show -(LiTwo ρ - LiTwo x) = LiTwo x - LiTwo ρ from by ring] at hfin
  exact hfin


end DilogPartBIteratedLimit
