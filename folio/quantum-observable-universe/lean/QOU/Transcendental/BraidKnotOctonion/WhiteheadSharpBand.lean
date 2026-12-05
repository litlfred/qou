/-
  THE SHARP LEVEL BAND for the Whitehead-chain (octahedral) Kashaev sum.

  `N = 2M + 1`, `h = π/N`, `q = e^{iπ/N}`, `P_M = Σ_{k=0}^{M} S_{M,k}`.
  `WhiteheadLevelCut` gives a cut for `4G` (one regular ideal octahedron) of
  width `O(log N / N)`.  This file pins `log P_M` itself:

      log P_M = 2NG/π − log 2 + O(N^{−1/2}),

  every constant written down, so that `4G` has a cut of width `O(N^{−3/2})`.

  THE `U_q(su₂)` STEP.  `whiteheadTerm_eq_sqrt_mul_qbinom_sq` writes
  `S_{M,k} = √N · [k+M choose M]_q²`.  At `q^{2N} = 1` with `N = 2M+1` the
  quantum integers satisfy `[N − j] = [j]`, so `[k+M+1] = [M−k]` and the
  binomial recurrence collapses:

      [k+M choose M]_q = [M choose k]_q,       S_{M,k+1}/S_{M,k} = ([M−k]/[k+1])²

  (`whiteheadTerm_succ_mul`, `whiteheadTerm_reflect`).  Consequences:

  * the sum is EXACTLY symmetric, `S_{M,k} = S_{M,M−k}`: the peak sits at `M/2`
    and the odd (cubic) Laplace term vanishes identically;
  * the log-ratio is `2·(log sin(σ−t) − log sin(σ+t))`, `σ = (M+1)h/2 = π/4 + h/4`,
    `t = (2k+1−M)h/2`, whose `t`-derivative is `−2 sin 2σ/(sin²σ − sin²t)`.  So
    the term sequence is strongly log-concave with the explicit constant
    `κ_N = sin 2σ / sin² σ = 2cos(h/2)/(1 + sin(h/2))` — globally, not only near
    the peak (`log_whiteheadTerm_succ_sub_le`), and with constant
    `2/(1 − 2τ²)` from the other side inside a window `t ≤ τ`.

  THE BAND (`whiteheadKashaev_band`).  With `k₀ = ⌊M/2⌋`,

      S_{k₀}·(√(π/b) − 2T_W − 2)  ≤  P_M  ≤  S_{k₀}·(4 + √(π/(κ_N h))),

  `b = 2h/(1 − 2(Wh)²)`, `T_W = e^{−b(W+1)²}/(b(W+1))`, for any window `W` with
  `k₀ + W ≤ M` and `2(Wh)² < 1`.  Both factors are `√(N/2)·(1 + O(N^{−1/2}))`.

  THE PEAK (`abs_log_whiteheadPeak_sub_le`).  From the Kashaev-term expansion
  (`log_kashaevProd_asymptotic`, error `O(1/N²)`) at `k₀` and `k₀+M`, and Taylor
  of `Λ` at `π/4` and `3π/4`:

      log S_{k₀} = 2NG/π − ½ log 2 − ½ log N + c_N + O(1/N²),

  `c_N = whCentre M` explicit and `O(1/N)`.  The `−½ log N` (the exact
  half-product `√N`, i.e. `q^M = −q^{−1/2}`…) cancels the Gaussian width `√(N/2)`.

  The formal `h`-adic series of `log P_M` (audit
  `docs/audits/2026-12-04-octahedral-error-jets-and-level-cuts.md`) is
  `2NG/π − log 2 + h/6 + 17h³/1440 + …`; this file proves the first two terms
  with an explicit `O(N^{−1/2})` remainder.

  Archimedean (ℝ).  Lives under `QOU/Transcendental/`.
-/
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue
import QOU.Transcendental.MathlibExt.GaussianSumBounds

namespace QOU.Knot.FigureEightVolume

open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 1 — the term pin: `log S_{M,k}` through two Kashaev terms -/

/-- The main part of `log g_k` (`log_kashaevProd_asymptotic`):
`−(2N/π)Λ(kπ/N) + log(2N sin(kπ/N)) + (π/6N) cot(kπ/N)`. -/
noncomputable def kashaevTermMain (N k : ℕ) : ℝ :=
  -(2 * (N : ℝ) / π) * Lob ((k : ℝ) * π / N)
    + Real.log (2 * N * Real.sin ((k : ℝ) * π / N))
    + (π / (6 * N)) * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))

/-- The explicit `O(1/N²)` error of `log_kashaevProd_asymptotic`. -/
noncomputable def kashaevTermErr (N k : ℕ) : ℝ :=
  2 * (1 / (144 * (k : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
       + (π / N) ^ 2 / (12 * Real.sin ((k : ℝ) * π / N) ^ 2))

/-- `log S_{M,k} = log g_{k+M} − log g_k − ½ log N` exactly (`N = 2M+1`): the
numerator window is a ratio of Kashaev products and the denominator is `√N`. -/
theorem log_whiteheadTerm_eq_kashaev {M k : ℕ} (hk : k ≤ M) :
    Real.log (whiteheadTerm (2 * M + 1) M k)
      = Real.log (kashaevProd (2 * M + 1) (k + M))
        - Real.log (kashaevProd (2 * M + 1) k)
        - Real.log ((2 * M + 1 : ℕ) : ℝ) / 2 := by
  rw [log_whiteheadTerm (by omega), log_kashaevProd (by omega), log_kashaevProd (by omega)]
  have hden : ∑ j ∈ Finset.Icc 1 M, Real.log (2 * Real.sin ((j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))))
      = Real.log (whiteheadDen (2 * M + 1) M) := by
    unfold whiteheadDen
    rw [Real.log_prod]
    intro j hj
    obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
    have := sin_grid_pos (N := 2 * M + 1) (j := j) hj1 (by omega)
    exact (mul_pos two_pos this).ne'
  rw [hden, log_whiteheadDen_eq]
  ring

/-- **The term pin.**  For `1 ≤ k ≤ M`, `M ≥ 2`,
`|log S_{M,k} − (m_N(k+M) − m_N(k) − ½ log N)| ≤ e_N(k+M) + e_N(k)`,
both errors `O(1/N²)` once `k` and `k + M` are bounded away from `0` and `N`. -/
theorem abs_log_whiteheadTerm_sub_main_le {M k : ℕ} (hk1 : 1 ≤ k) (hk : k ≤ M)
    (hM : 2 ≤ M) :
    |Real.log (whiteheadTerm (2 * M + 1) M k)
        - (kashaevTermMain (2 * M + 1) (k + M) - kashaevTermMain (2 * M + 1) k
            - Real.log ((2 * M + 1 : ℕ) : ℝ) / 2)|
      ≤ kashaevTermErr (2 * M + 1) (k + M) + kashaevTermErr (2 * M + 1) k := by
  have h1 := log_kashaevProd_asymptotic (N := 2 * M + 1) (k := k + M)
    (by omega) (by omega) (by omega)
  have h2 := log_kashaevProd_asymptotic (N := 2 * M + 1) (k := k) hk1 (by omega) (by omega)
  rw [log_whiteheadTerm_eq_kashaev hk]
  unfold kashaevTermMain kashaevTermErr
  rw [abs_le] at h1 h2 ⊢
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-! ## Part 2 — the `U_q(su₂)` structure: exact ratio and exact symmetry -/

/-- The grid factor `2 sin(jπ/N)`. -/
private theorem sin_reflect {M j : ℕ} (hj : j ≤ 2 * M + 1) :
    Real.sin ((((2 * M + 1) - j : ℕ) : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)))
      = Real.sin ((j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) := by
  have hNpos : (0:ℝ) < ((2 * M + 1 : ℕ) : ℝ) := by positivity
  rw [Nat.cast_sub hj]
  have : (((2 * M + 1 : ℕ) : ℝ) - j) * (π / ((2 * M + 1 : ℕ) : ℝ))
      = π - (j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)) := by
    field_simp
  rw [this, Real.sin_pi_sub]

/-- **Exact ratio (the quantum binomial recurrence).**  For `k < M`,
`S_{M,k+1} · (2 sin((k+1)h))² = S_{M,k} · (2 sin((k+M+1)h))²`. -/
theorem whiteheadNum_succ_mul {N M k : ℕ} :
    whiteheadNum N M (k + 1) * (2 * Real.sin (((k + 1 : ℕ) : ℝ) * (π / N))) ^ 2
      = whiteheadNum N M k * (2 * Real.sin (((k + M + 1 : ℕ) : ℝ) * (π / N))) ^ 2 := by
  unfold whiteheadNum
  set f : ℕ → ℝ := fun j => (2 * Real.sin ((j : ℝ) * (π / N))) ^ 2 with hf
  have htop : ∏ j ∈ Finset.Icc (k + 1) (k + M + 1), f j
      = (∏ j ∈ Finset.Icc (k + 1) (k + M), f j) * f (k + M + 1) :=
    Finset.prod_Icc_succ_top (by omega) f
  have hbot : ∏ j ∈ Finset.Icc (k + 1) (k + M + 1), f j
      = f (k + 1) * ∏ j ∈ Finset.Icc (k + 1 + 1) (k + 1 + M), f j := by
    rw [Finset.Icc_eq_cons_Ioc (by omega), Finset.prod_cons, ← Finset.Icc_succ_left_eq_Ioc, Nat.succ_eq_succ,
      show (k + 1).succ = k + 1 + 1 from rfl, show k + M + 1 = k + 1 + M by omega]
  have e1 : ∀ j : ℕ, f j = (2 * Real.sin ((j : ℝ) * (π / N))) ^ 2 := fun j => rfl
  calc (∏ j ∈ Finset.Icc (k + 1 + 1) (k + 1 + M), f j) * f (k + 1)
      = ∏ j ∈ Finset.Icc (k + 1) (k + M + 1), f j := by rw [hbot]; ring
    _ = (∏ j ∈ Finset.Icc (k + 1) (k + M), f j) * f (k + M + 1) := htop

/-- **Exact symmetry `S_{M,k} = S_{M,M−k}`** (`N = 2M+1`): the reflection
`j ↦ N − j` maps the window `(k, k+M]` onto `(M−k, 2M−k]`, and
`sin(π − x) = sin x`.  In `U_q(su₂)` terms `[k+M choose M]_q = [M choose k]_q`. -/
theorem whiteheadTerm_reflect {M k : ℕ} (hk : k ≤ M) :
    whiteheadTerm (2 * M + 1) M (M - k) = whiteheadTerm (2 * M + 1) M k := by
  unfold whiteheadTerm
  congr 1
  unfold whiteheadNum
  refine Finset.prod_nbij' (fun j => (2 * M + 1) - j) (fun j => (2 * M + 1) - j)
    ?_ ?_ ?_ ?_ ?_
  · intro j hj; simp only [Finset.mem_Icc] at hj ⊢; omega
  · intro j hj; simp only [Finset.mem_Icc] at hj ⊢; omega
  · intro j hj; simp only [Finset.mem_Icc] at hj; dsimp only; omega
  · intro j hj; simp only [Finset.mem_Icc] at hj; dsimp only; omega
  · intro j hj
    simp only [Finset.mem_Icc] at hj
    dsimp only
    rw [sin_reflect (by omega)]

/-! ## Part 3 — strong log-concavity with explicit constants -/

/-- The log-ratio function `ψ(s) = log sin(σ − s) − log sin(σ + s)`. -/
private noncomputable def psiLR (σ s : ℝ) : ℝ :=
  Real.log (Real.sin (σ - s)) - Real.log (Real.sin (σ + s))

private theorem psiLR_zero (σ : ℝ) : psiLR σ 0 = 0 := by
  simp [psiLR]

/-- `ψ′(s) = −sin 2σ / (sin(σ−s)·sin(σ+s))` on `|s| < σ ≤ π/2`. -/
private theorem hasDerivAt_psiLR {σ s : ℝ} (h1 : 0 < σ - s) (h2 : σ + s < π)
    (h3 : 0 < σ + s) (h4 : σ - s < π) :
    HasDerivAt (psiLR σ)
      (-(Real.sin (2 * σ) / (Real.sin (σ - s) * Real.sin (σ + s)))) s := by
  have hp : 0 < Real.sin (σ - s) := Real.sin_pos_of_pos_of_lt_pi h1 h4
  have hq : 0 < Real.sin (σ + s) := Real.sin_pos_of_pos_of_lt_pi h3 h2
  have da : HasDerivAt (fun x => σ - x) (-1) s := by
    simpa using (hasDerivAt_id' s).const_sub σ
  have db : HasDerivAt (fun x => σ + x) 1 s := by
    simpa using (hasDerivAt_id' s).const_add σ
  have hA := (da.sin).log hp.ne'
  have hB := (db.sin).log hq.ne'
  have h := hA.sub hB
  unfold psiLR
  convert h using 1
  have h2σ : Real.sin (2 * σ)
      = Real.sin (σ + s) * Real.cos (σ - s) + Real.cos (σ + s) * Real.sin (σ - s) := by
    rw [← Real.sin_add]; ring_nf
  rw [h2σ]
  field_simp
  ring

/-- `sin(σ−s)·sin(σ+s) = sin²σ − sin²s`. -/
private theorem sin_sub_mul_sin_add (σ s : ℝ) :
    Real.sin (σ - s) * Real.sin (σ + s) = Real.sin σ ^ 2 - Real.sin s ^ 2 := by
  rw [Real.sin_sub, Real.sin_add]
  have h1 := Real.sin_sq_add_cos_sq σ
  have h2 := Real.sin_sq_add_cos_sq s
  nlinarith [h1, h2]

/-- **Global strong log-concavity.**  For `0 < σ ≤ π/2` and `0 ≤ t < σ`,
`log sin(σ−t) − log sin(σ+t) ≤ −(sin 2σ / sin²σ)·t`. -/
theorem psi_le_neg_curv_mul {σ t : ℝ} (hσ : 0 < σ) (hσ2 : σ ≤ π / 2) (ht : 0 ≤ t)
    (htσ : t < σ) :
    Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t))
      ≤ -(Real.sin (2 * σ) / Real.sin σ ^ 2) * t := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le ht with h0 | htpos
  · subst h0; simp
  have hsσ : 0 < Real.sin σ := Real.sin_pos_of_pos_of_lt_pi hσ (by linarith)
  have hs2 : 0 ≤ Real.sin (2 * σ) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hderiv : ∀ x ∈ Set.Icc (0:ℝ) t, HasDerivAt (psiLR σ)
      (-(Real.sin (2 * σ) / (Real.sin (σ - x) * Real.sin (σ + x)))) x := by
    intro x hx
    exact hasDerivAt_psiLR (by linarith [hx.2]) (by linarith [hx.2]) (by linarith [hx.1])
      (by linarith [hx.1])
  have hcont : ContinuousOn (psiLR σ) (Set.Icc 0 t) :=
    fun x hx => (hderiv x hx).continuousAt.continuousWithinAt
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (psiLR σ)
    (fun x => -(Real.sin (2 * σ) / (Real.sin (σ - x) * Real.sin (σ + x))))
    htpos hcont (fun x hx => hderiv x ⟨hx.1.le, hx.2.le⟩)
  have hp : 0 < Real.sin (σ - c) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.2]) (by linarith [hc.1])
  have hq : 0 < Real.sin (σ + c) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
  have hpq : Real.sin (σ - c) * Real.sin (σ + c) ≤ Real.sin σ ^ 2 := by
    rw [sin_sub_mul_sin_add]; nlinarith [sq_nonneg (Real.sin c)]
  have hfrac : Real.sin (2 * σ) / Real.sin σ ^ 2
      ≤ Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c)) :=
    div_le_div_of_nonneg_left hs2 (by positivity) hpq
  have hslope : psiLR σ t - psiLR σ 0
      = -(Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))) * t := by
    rw [hcd, sub_zero, div_mul_cancel₀ _ htpos.ne']
  rw [psiLR_zero] at hslope
  have : psiLR σ t = Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t)) := rfl
  rw [← this]
  nlinarith [hslope, hfrac, htpos]

/-- **Log-concavity from the other side, inside a window.**  For
`π/4 ≤ σ ≤ π/2`, `0 ≤ t ≤ τ`, `t < σ`, `2τ² < 1`:
`log sin(σ−t) − log sin(σ+t) ≥ −2t/(1 − 2τ²)`. -/
theorem neg_two_mul_div_le_psi {σ t τ : ℝ} (hσ : π / 4 ≤ σ) (hσ2 : σ ≤ π / 2)
    (ht : 0 ≤ t) (htτ : t ≤ τ) (htσ : t < σ) (hτ : 2 * τ ^ 2 < 1) :
    -(2 * t / (1 - 2 * τ ^ 2))
      ≤ Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t)) := by
  have hpi := Real.pi_pos
  have hden : 0 < 1 - 2 * τ ^ 2 := by linarith
  rcases eq_or_lt_of_le ht with h0 | htpos
  · subst h0; simp
  -- `sin²σ ≥ ½`
  have hsσ : Real.sqrt 2 / 2 ≤ Real.sin σ := by
    rw [← Real.sin_pi_div_four]
    exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) hσ2 hσ
  have hsq2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hsσ2 : 1 / 2 ≤ Real.sin σ ^ 2 := by
    have h0 : 0 ≤ Real.sqrt 2 / 2 := by positivity
    nlinarith [hsσ, h0]
  have hderiv : ∀ x ∈ Set.Icc (0:ℝ) t, HasDerivAt (psiLR σ)
      (-(Real.sin (2 * σ) / (Real.sin (σ - x) * Real.sin (σ + x)))) x := by
    intro x hx
    exact hasDerivAt_psiLR (by linarith [hx.2]) (by linarith [hx.2]) (by linarith [hx.1])
      (by linarith [hx.1])
  have hcont : ContinuousOn (psiLR σ) (Set.Icc 0 t) :=
    fun x hx => (hderiv x hx).continuousAt.continuousWithinAt
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (psiLR σ)
    (fun x => -(Real.sin (2 * σ) / (Real.sin (σ - x) * Real.sin (σ + x))))
    htpos hcont (fun x hx => hderiv x ⟨hx.1.le, hx.2.le⟩)
  -- `sin² c ≤ c² ≤ τ²`
  have hsc : Real.sin c ^ 2 ≤ τ ^ 2 := by
    have h1 : Real.sin c ≤ c := Real.sin_le hc.1.le
    have h2 : 0 ≤ Real.sin c :=
      Real.sin_nonneg_of_nonneg_of_le_pi hc.1.le (by linarith [hc.2])
    nlinarith [hc.2]
  have hpq : 1 / 2 - τ ^ 2 ≤ Real.sin (σ - c) * Real.sin (σ + c) := by
    rw [sin_sub_mul_sin_add]; linarith
  have hpq0 : 0 < 1 / 2 - τ ^ 2 := by linarith
  have hs2 : Real.sin (2 * σ) ≤ 1 := Real.sin_le_one _
  have hs20 : 0 ≤ Real.sin (2 * σ) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hfrac : Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))
      ≤ 1 / (1 / 2 - τ ^ 2) := by
    calc Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))
        ≤ 1 / (Real.sin (σ - c) * Real.sin (σ + c)) :=
          div_le_div_of_nonneg_right hs2 (by linarith)
      _ ≤ 1 / (1 / 2 - τ ^ 2) := one_div_le_one_div_of_le hpq0 hpq
  have hslope : psiLR σ t - psiLR σ 0
      = -(Real.sin (2 * σ) / (Real.sin (σ - c) * Real.sin (σ + c))) * t := by
    rw [hcd, sub_zero, div_mul_cancel₀ _ htpos.ne']
  rw [psiLR_zero] at hslope
  have : psiLR σ t = Real.log (Real.sin (σ - t)) - Real.log (Real.sin (σ + t)) := rfl
  rw [← this]
  have hconv : 2 * t / (1 - 2 * τ ^ 2) = 1 / (1 / 2 - τ ^ 2) * t := by
    field_simp; try ring
  rw [hconv]
  nlinarith [hslope, hfrac, htpos]

/-! ### The discrete log-ratio -/

/-- The half-angle `σ_M = (M+1)h/2 = π/4 + h/4`. -/
noncomputable def whSigma (M : ℕ) : ℝ := ((M : ℝ) + 1) * (π / ((2 * M + 1 : ℕ) : ℝ)) / 2

/-- The offset `t_k = (2k+1−M)h/2`. -/
noncomputable def whOffset (M k : ℕ) : ℝ :=
  (2 * (k : ℝ) + 1 - M) * (π / ((2 * M + 1 : ℕ) : ℝ)) / 2

/-- The global curvature constant `κ_N = sin 2σ / sin²σ`. -/
noncomputable def whCurv (M : ℕ) : ℝ := Real.sin (2 * whSigma M) / Real.sin (whSigma M) ^ 2

theorem whSigma_eq (M : ℕ) : whSigma M = π / 4 + π / ((2 * M + 1 : ℕ) : ℝ) / 4 := by
  unfold whSigma
  have hN : (0:ℝ) < ((2 * M + 1 : ℕ) : ℝ) := by positivity
  push_cast at hN ⊢
  field_simp
  ring

theorem whSigma_bounds (M : ℕ) : π / 4 ≤ whSigma M ∧ whSigma M ≤ π / 2 := by
  rw [whSigma_eq]
  have hpi := Real.pi_pos
  have hN : (1:ℝ) ≤ ((2 * M + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ 2 * M + 1)
  have h : π / ((2 * M + 1 : ℕ) : ℝ) ≤ π := div_le_self hpi.le hN
  have h0 : 0 ≤ π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  constructor <;> linarith

/-- **The log-ratio of consecutive terms**, exactly:
`log S_{k+1} − log S_k = 2·(log sin(σ − t_k) − log sin(σ + t_k))`. -/
theorem log_whiteheadTerm_succ_sub {M k : ℕ} (hk : k < M) :
    Real.log (whiteheadTerm (2 * M + 1) M (k + 1)) - Real.log (whiteheadTerm (2 * M + 1) M k)
      = 2 * (Real.log (Real.sin (whSigma M - whOffset M k))
              - Real.log (Real.sin (whSigma M + whOffset M k))) := by
  set N := 2 * M + 1 with hNdef
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < ((N : ℕ) : ℝ) := by positivity
  have hnum1 := whiteheadNum_pos (N := N) (M := M) (k := k + 1) (by omega)
  have hnum0 := whiteheadNum_pos (N := N) (M := M) (k := k) (by omega)
  have hden := whiteheadDen_pos (N := N) (M := M) (by omega)
  have hsA := sin_grid_pos (N := N) (j := k + 1) (by omega) (by omega)
  have hsB := sin_grid_pos (N := N) (j := k + M + 1) (by omega) (by omega)
  have hrat := whiteheadNum_succ_mul (N := N) (M := M) (k := k)
  have hlog := congrArg Real.log hrat
  rw [Real.log_mul hnum1.ne' (by positivity), Real.log_mul hnum0.ne' (by positivity),
    Real.log_pow, Real.log_pow, Real.log_mul two_ne_zero hsA.ne',
    Real.log_mul two_ne_zero hsB.ne'] at hlog
  -- the angles: (k+1)h = σ + t, (k+M+1)h = π − (σ − t)
  have hA : ((k + 1 : ℕ) : ℝ) * (π / N) = whSigma M + whOffset M k := by
    unfold whSigma whOffset; rw [hNdef]; push_cast; ring
  have hB : Real.sin (((k + M + 1 : ℕ) : ℝ) * (π / N))
      = Real.sin (whSigma M - whOffset M k) := by
    have : ((k + M + 1 : ℕ) : ℝ) * (π / N) = π - (whSigma M - whOffset M k) := by
      unfold whSigma whOffset
      have hNr : ((N : ℕ) : ℝ) = 2 * (M : ℝ) + 1 := by rw [hNdef]; push_cast; ring
      rw [hNr]
      have hne : 2 * (M : ℝ) + 1 ≠ 0 := by positivity
      push_cast
      field_simp
      ring
    rw [this, Real.sin_pi_sub]
  rw [hA] at hlog
  rw [hB] at hlog
  unfold whiteheadTerm
  rw [Real.log_div hnum1.ne' hden.ne', Real.log_div hnum0.ne' hden.ne']
  push_cast at hlog
  linarith [hlog]

/-- The peak index `k₀ = ⌊M/2⌋`. -/
def whPeak (M : ℕ) : ℕ := M / 2

theorem whOffset_peak_add (M j : ℕ) :
    whOffset M (whPeak M + j) = ((2 * (j : ℝ)) + (2 * (whPeak M : ℝ) + 1 - M))
      * (π / ((2 * M + 1 : ℕ) : ℝ)) / 2 := by
  unfold whOffset; push_cast; ring

/-- `2k₀ + 1 − M ∈ {0, 1}`. -/
theorem peak_parity (M : ℕ) :
    0 ≤ 2 * (whPeak M : ℝ) + 1 - M ∧ 2 * (whPeak M : ℝ) + 1 - M ≤ 1 := by
  unfold whPeak
  have h1 : M ≤ 2 * (M / 2) + 1 := by omega
  have h2 : 2 * (M / 2) ≤ M := by omega
  have h1' : (M : ℝ) ≤ 2 * ((M / 2 : ℕ) : ℝ) + 1 := by exact_mod_cast h1
  have h2' : 2 * ((M / 2 : ℕ) : ℝ) ≤ M := by exact_mod_cast h2
  constructor <;> linarith

/-- **Gaussian majorant on the right of the peak** (global, every `m`):
`log S_{k₀+m} ≤ log S_{k₀} − κ_N h·m(m−1)`. -/
theorem log_whiteheadTerm_peak_add_le {M m : ℕ} (hm : whPeak M + m ≤ M) :
    Real.log (whiteheadTerm (2 * M + 1) M (whPeak M + m))
      ≤ Real.log (whiteheadTerm (2 * M + 1) M (whPeak M))
        - whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ)) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hm' : whPeak M + m < M := by omega
    have ih' := ih (by omega)
    have hstep := log_whiteheadTerm_succ_sub (M := M) (k := whPeak M + m) hm'
    obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
    have hpi := Real.pi_pos
    have hh : 0 < π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
    obtain ⟨hp0, hp1⟩ := peak_parity M
    have ht0 : (m : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)) ≤ whOffset M (whPeak M + m) := by
      rw [whOffset_peak_add]; nlinarith
    have ht0' : 0 ≤ whOffset M (whPeak M + m) := le_trans (by positivity) ht0
    have htσ : whOffset M (whPeak M + m) < whSigma M := by
      unfold whOffset whSigma
      have : (2 * ((whPeak M + m : ℕ) : ℝ) + 1 - M) < (M : ℝ) + 1 := by
        have : ((whPeak M + m : ℕ) : ℝ) < M := by exact_mod_cast hm'
        linarith
      have := mul_lt_mul_of_pos_right this hh
      linarith
    have hpsi := psi_le_neg_curv_mul (by linarith) hσ2 ht0' htσ
    have hκ : 0 ≤ whCurv M := by
      unfold whCurv
      apply div_nonneg
      · exact Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
      · positivity
    have hmono : whCurv M * ((m : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ)))
        ≤ whCurv M * whOffset M (whPeak M + m) := mul_le_mul_of_nonneg_left ht0 hκ
    rw [show whPeak M + (m + 1) = whPeak M + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    unfold whCurv at hmono hpsi ih' ⊢
    nlinarith [hstep, hpsi, hmono, ih']

/-- **Gaussian minorant on the right of the peak**, inside a window `m ≤ W`
with `2(Wh)² < 1`: `log S_{k₀+m} ≥ log S_{k₀} − (2h/(1 − 2(Wh)²))·m²`. -/
theorem le_log_whiteheadTerm_peak_add {M m W : ℕ} (hm : m ≤ W) (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1) :
    Real.log (whiteheadTerm (2 * M + 1) M (whPeak M))
        - 2 * (π / ((2 * M + 1 : ℕ) : ℝ))
          / (1 - 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2) * (m : ℝ) ^ 2
      ≤ Real.log (whiteheadTerm (2 * M + 1) M (whPeak M + m)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hm' : whPeak M + m < M := by omega
    have ih' := ih (by omega)
    have hstep := log_whiteheadTerm_succ_sub (M := M) (k := whPeak M + m) hm'
    obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
    have hpi := Real.pi_pos
    set h := π / ((2 * M + 1 : ℕ) : ℝ) with hhdef
    have hh : 0 < h := by positivity
    obtain ⟨hp0, hp1⟩ := peak_parity M
    have ht0 : 0 ≤ whOffset M (whPeak M + m) := by
      rw [whOffset_peak_add]; positivity
    have ht1 : whOffset M (whPeak M + m) ≤ (2 * (m : ℝ) + 1) * h / 2 := by
      rw [whOffset_peak_add]; nlinarith
    have hmW : (m : ℝ) + 1 ≤ W := by exact_mod_cast hm
    have htτ : whOffset M (whPeak M + m) ≤ (W : ℝ) * h := by nlinarith
    have htσ : whOffset M (whPeak M + m) < whSigma M := by
      unfold whOffset whSigma
      have : (2 * ((whPeak M + m : ℕ) : ℝ) + 1 - M) < (M : ℝ) + 1 := by
        have : ((whPeak M + m : ℕ) : ℝ) < M := by exact_mod_cast hm'
        linarith
      have := mul_lt_mul_of_pos_right this hh
      linarith
    have hpsi := neg_two_mul_div_le_psi hσ1 hσ2 ht0 htτ htσ hτ
    have hden : 0 < 1 - 2 * ((W : ℝ) * h) ^ 2 := by linarith
    set ρ := 1 / (1 - 2 * ((W : ℝ) * h) ^ 2) with hρ
    have hρ0 : 0 < ρ := by positivity
    have hconv : 2 * whOffset M (whPeak M + m) / (1 - 2 * ((W : ℝ) * h) ^ 2)
        = 2 * ρ * whOffset M (whPeak M + m) := by rw [hρ]; field_simp
    have hconv2 : 2 * h / (1 - 2 * ((W : ℝ) * h) ^ 2) = 2 * ρ * h := by rw [hρ]; field_simp
    rw [hconv] at hpsi
    rw [hconv2] at ih' ⊢
    have hb : 2 * ρ * whOffset M (whPeak M + m) ≤ ρ * ((2 * (m : ℝ) + 1) * h) := by
      nlinarith
    rw [show whPeak M + (m + 1) = whPeak M + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    nlinarith [hstep, hpsi, hb, ih']

/-! ## Part 4 — the band for `P_M` -/

/-- Each term past the peak is at most the peak term. -/
theorem whiteheadTerm_peak_add_le {M m : ℕ} (hm : whPeak M + m ≤ M) :
    whiteheadTerm (2 * M + 1) M (whPeak M + m) ≤ whiteheadTerm (2 * M + 1) M (whPeak M) := by
  have h := log_whiteheadTerm_peak_add_le hm
  have hκ : 0 ≤ whCurv M := by
    obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
    have hpi := Real.pi_pos
    unfold whCurv
    apply div_nonneg
    · exact Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
    · positivity
  have hmm : 0 ≤ (m : ℝ) * ((m : ℝ) - 1) := by
    rcases Nat.eq_zero_or_pos m with h0 | h0
    · subst h0; simp
    · have : (1:ℝ) ≤ m := by exact_mod_cast h0
      nlinarith
  have hh : 0 ≤ π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  have hpos1 := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M + m) (by omega)
  have hpos0 := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M)
    (by unfold whPeak; omega)
  have : Real.log (whiteheadTerm (2 * M + 1) M (whPeak M + m))
      ≤ Real.log (whiteheadTerm (2 * M + 1) M (whPeak M)) := by
    have := mul_nonneg (mul_nonneg hκ hh) hmm
    linarith
  exact (Real.log_le_log_iff hpos1 hpos0).mp this

/-- The right half `A = Σ_{m ≤ M−k₀} S_{k₀+m}`. -/
noncomputable def whRight (M : ℕ) : ℝ :=
  ∑ m ∈ Finset.range (M + 1 - whPeak M), whiteheadTerm (2 * M + 1) M (whPeak M + m)

/-- **The symmetric split.**  `P_M = 2A − E` with `0 ≤ E ≤ 2 S_{k₀}`. -/
theorem whiteheadKashaev_eq_two_right_sub (M : ℕ) :
    ∃ E : ℝ, 0 ≤ E ∧ E ≤ 2 * whiteheadTerm (2 * M + 1) M (whPeak M)
      ∧ whiteheadKashaev (2 * M + 1) M = 2 * whRight M - E := by
  set k₀ := whPeak M with hk₀
  set S := whiteheadTerm (2 * M + 1) M with hS
  have hk₀M : 2 * k₀ ≤ M := by rw [hk₀]; unfold whPeak; omega
  have hk₀M' : M ≤ 2 * k₀ + 1 := by rw [hk₀]; unfold whPeak; omega
  set e := M + 1 - 2 * k₀ with he
  -- P = Σ_{k<k₀} S_k + A
  have hP : whiteheadKashaev (2 * M + 1) M
      = ∑ x ∈ Finset.range k₀, S x + whRight M := by
    unfold whiteheadKashaev whRight
    rw [← hk₀, show M + 1 = k₀ + (M + 1 - k₀) by omega, Finset.sum_range_add]
    congr 1
    refine Finset.sum_congr (by congr 1; omega) fun x _ => rfl
  -- left half by reflection
  have hB : ∑ x ∈ Finset.range k₀, S x
      = ∑ x ∈ Finset.range k₀, S (k₀ + e + x) := by
    rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun x hx => ?_
    have hx' := Finset.mem_range.mp hx
    rw [hS, ← whiteheadTerm_reflect (M := M) (k := k₀ - 1 - x) (by omega)]
    congr 1
    omega
  -- A = E + B
  have hA : whRight M = ∑ m ∈ Finset.range e, S (k₀ + m)
      + ∑ x ∈ Finset.range k₀, S (k₀ + e + x) := by
    unfold whRight
    rw [← hk₀, show M + 1 - k₀ = e + k₀ by omega, Finset.sum_range_add]
    congr 1
    refine Finset.sum_congr rfl fun x _ => by congr 1; omega
  refine ⟨∑ m ∈ Finset.range e, S (k₀ + m), ?_, ?_, ?_⟩
  · exact Finset.sum_nonneg fun m hm =>
      (whiteheadTerm_pos (by have := Finset.mem_range.mp hm; omega)).le
  · have hle : ∀ m ∈ Finset.range e, S (k₀ + m) ≤ S k₀ := fun m hm => by
      have := Finset.mem_range.mp hm
      exact whiteheadTerm_peak_add_le (by omega)
    have h1 := Finset.sum_le_sum hle
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at h1
    have he2 : (e : ℝ) ≤ 2 := by exact_mod_cast (by omega : e ≤ 2)
    have hS0 : 0 < S k₀ := whiteheadTerm_pos (by omega)
    nlinarith
  · rw [hP, hB, hA]; ring

/-- **Upper band.**  `P_M ≤ S_{k₀}·(4 + √(π/(κ_N h)))`. -/
theorem whiteheadKashaev_le_peak_mul {M : ℕ} (hM1 : 1 ≤ M) :
    whiteheadKashaev (2 * M + 1) M
      ≤ whiteheadTerm (2 * M + 1) M (whPeak M)
        * (4 + Real.sqrt (π / (whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ))))) := by
  obtain ⟨E, hE0, _, hP⟩ := whiteheadKashaev_eq_two_right_sub M
  set S0 := whiteheadTerm (2 * M + 1) M (whPeak M) with hS0
  set h := π / ((2 * M + 1 : ℕ) : ℝ) with hh
  have hpi := Real.pi_pos
  have hh0 : 0 < h := by positivity
  obtain ⟨hσ1, hσ2⟩ := whSigma_bounds M
  have hκ : 0 < whCurv M := by
    unfold whCurv
    apply div_pos
    · apply Real.sin_pos_of_pos_of_lt_pi (by linarith)
      have hN3 : (3:ℝ) ≤ ((2 * M + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 3 ≤ 2 * M + 1)
      have : π / ((2 * M + 1 : ℕ) : ℝ) ≤ π / 3 := div_le_div_of_nonneg_left hpi.le (by norm_num) hN3
      rw [whSigma_eq]; linarith
    · have : 0 < Real.sin (whSigma M) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
      positivity
  set a := whCurv M * h with ha
  have ha0 : 0 < a := by positivity
  have hS0pos : 0 < S0 := whiteheadTerm_pos (by unfold whPeak; omega)
  -- each term of A under the Gaussian
  have hterm : ∀ m ∈ Finset.range (M + 1 - whPeak M),
      whiteheadTerm (2 * M + 1) M (whPeak M + m)
        ≤ S0 * Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := by
    intro m hm
    have hm' := Finset.mem_range.mp hm
    have hl := log_whiteheadTerm_peak_add_le (M := M) (m := m) (by omega)
    have hpos := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M + m) (by omega)
    rw [← Real.exp_log hpos, ← Real.exp_log hS0pos, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [ha]; linarith
  -- the Gaussian sum, shifted by two
  have hgauss : ∀ n : ℕ, ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
      ≤ 2 + Real.sqrt (π / a) / 2 := by
    intro n
    have hmono : ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
        ≤ ∑ m ∈ Finset.range (2 + n), Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
        (fun _ _ _ => (Real.exp_pos _).le)
    rw [Finset.sum_range_add] at hmono
    have h2 : ∑ m ∈ Finset.range 2, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) = 2 := by
      simp [Finset.sum_range_succ]; norm_num
    have hshift : ∑ x ∈ Finset.range n, Real.exp (-a * (((2 + x : ℕ) : ℝ) * (((2 + x : ℕ) : ℝ) - 1)))
        ≤ ∑ x ∈ Finset.range n, Real.exp (-a * ((x : ℝ) + 1) ^ 2) := by
      refine Finset.sum_le_sum fun x _ => Real.exp_le_exp.mpr ?_
      push_cast
      have hx : (0:ℝ) ≤ x := by positivity
      nlinarith
    have hG := MathlibExt.sum_exp_neg_mul_succ_sq_le ha0 n
    linarith
  have hA : whRight M ≤ S0 * (2 + Real.sqrt (π / a) / 2) := by
    unfold whRight
    calc ∑ m ∈ Finset.range (M + 1 - whPeak M), whiteheadTerm (2 * M + 1) M (whPeak M + m)
        ≤ ∑ m ∈ Finset.range (M + 1 - whPeak M),
            S0 * Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := Finset.sum_le_sum hterm
      _ = S0 * ∑ m ∈ Finset.range (M + 1 - whPeak M),
            Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) := by rw [Finset.mul_sum]
      _ ≤ S0 * (2 + Real.sqrt (π / a) / 2) :=
          mul_le_mul_of_nonneg_left (hgauss _) hS0pos.le
  rw [hP]
  nlinarith [hA, hE0]

/-- The lower-band Gaussian rate `b_W = 2h/(1 − 2(Wh)²)`. -/
noncomputable def whLowRate (M W : ℕ) : ℝ :=
  2 * (π / ((2 * M + 1 : ℕ) : ℝ)) / (1 - 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2)

/-- The Gaussian tail `T_W = e^{−b(W+1)²}/(b(W+1))`. -/
noncomputable def whTail (M W : ℕ) : ℝ :=
  Real.exp (-whLowRate M W * ((W : ℝ) + 1) ^ 2) / (whLowRate M W * ((W : ℝ) + 1))

/-- **Lower band.**  For a window `W` with `k₀ + W ≤ M` and `2(Wh)² < 1`,
`S_{k₀}·(√(π/b_W) − 2T_W − 2) ≤ P_M`. -/
theorem peak_mul_le_whiteheadKashaev {M W : ℕ} (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1) :
    whiteheadTerm (2 * M + 1) M (whPeak M)
        * (Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
      ≤ whiteheadKashaev (2 * M + 1) M := by
  obtain ⟨E, _, hE2, hP⟩ := whiteheadKashaev_eq_two_right_sub M
  set S0 := whiteheadTerm (2 * M + 1) M (whPeak M) with hS0
  have hpi := Real.pi_pos
  have hh0 : 0 < π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  have hb : 0 < whLowRate M W := by unfold whLowRate; apply div_pos (by positivity); linarith
  set b := whLowRate M W with hbdef
  have hS0pos : 0 < S0 := whiteheadTerm_pos (by unfold whPeak; omega)
  have hterm : ∀ m ∈ Finset.range (W + 1),
      S0 * Real.exp (-b * (m : ℝ) ^ 2) ≤ whiteheadTerm (2 * M + 1) M (whPeak M + m) := by
    intro m hm
    have hm' := Finset.mem_range.mp hm
    have hl := le_log_whiteheadTerm_peak_add (M := M) (m := m) (W := W) (by omega) hW hτ
    have hpos := whiteheadTerm_pos (N := 2 * M + 1) (M := M) (k := whPeak M + m) (by omega)
    rw [← Real.exp_log hpos, ← Real.exp_log hS0pos, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [hbdef]; unfold whLowRate; linarith
  have hsub : ∑ m ∈ Finset.range (W + 1), whiteheadTerm (2 * M + 1) M (whPeak M + m)
      ≤ whRight M := by
    unfold whRight
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
      (fun m hm _ => (whiteheadTerm_pos (by have := Finset.mem_range.mp hm; omega)).le)
  have hG := MathlibExt.half_sqrt_sub_tail_le_sum_exp_neg_mul_sq hb W
  have hA : S0 * (Real.sqrt (π / b) / 2 - whTail M W) ≤ whRight M := by
    calc S0 * (Real.sqrt (π / b) / 2 - whTail M W)
        ≤ S0 * ∑ m ∈ Finset.range (W + 1), Real.exp (-b * (m : ℝ) ^ 2) :=
          mul_le_mul_of_nonneg_left (by unfold whTail; rw [← hbdef]; exact hG) hS0pos.le
      _ = ∑ m ∈ Finset.range (W + 1), S0 * Real.exp (-b * (m : ℝ) ^ 2) := by
          rw [Finset.mul_sum]
      _ ≤ ∑ m ∈ Finset.range (W + 1), whiteheadTerm (2 * M + 1) M (whPeak M + m) :=
          Finset.sum_le_sum hterm
      _ ≤ whRight M := hsub
  rw [hP]
  nlinarith [hA, hE2]

/-! ## Part 5 — the peak value -/

/-- `1/sin²x ≤ 4` on `[π/6, 5π/6]`. -/
theorem one_div_sin_sq_le_four {x : ℝ} (h1 : π / 6 ≤ x) (h2 : x ≤ 5 * π / 6) :
    1 / Real.sin x ^ 2 ≤ 4 := by
  have hpi := Real.pi_pos
  have hs : 1 / 2 ≤ Real.sin x := by
    rw [← Real.sin_pi_div_six]
    rcases le_total x (π / 2) with hx | hx
    · exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) hx h1
    · rw [← Real.sin_pi_sub x]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  have hs2 : 1 / 4 ≤ Real.sin x ^ 2 := by nlinarith
  rw [div_le_iff₀ (by linarith)]
  linarith

/-- `Λ(π/4) = G/2`. -/
theorem Lob_pi_div_four : Lob (π / 4) = Cl_2 (π / 2) / 2 := by
  unfold Lob; congr 2; ring

/-- `Λ(3π/4) = −G/2`. -/
theorem Lob_three_pi_div_four : Lob (3 * π / 4) = -Cl_2 (π / 2) / 2 := by
  unfold Lob
  rw [show 2 * (3 * π / 4) = 2 * π - π / 2 by ring, Cl_2_two_pi_sub]

theorem sin_three_pi_div_four : Real.sin (3 * π / 4) = Real.sqrt 2 / 2 := by
  rw [show 3 * π / 4 = π - π / 4 by ring, Real.sin_pi_sub, Real.sin_pi_div_four]

theorem cos_three_pi_div_four : Real.cos (3 * π / 4) = -(Real.sqrt 2 / 2) := by
  rw [show 3 * π / 4 = π - π / 4 by ring, Real.cos_pi_sub, Real.cos_pi_div_four]

theorem log_two_mul_sqrt_two_div_two :
    Real.log (2 * (Real.sqrt 2 / 2)) = Real.log 2 / 2 := by
  rw [show 2 * (Real.sqrt 2 / 2) = Real.sqrt 2 by ring, Real.log_sqrt (by norm_num)]

/-- The peak angle `θ = k₀π/N` and its partner `θ' = (k₀+M)π/N`. -/
noncomputable def whTheta (M : ℕ) : ℝ := ((whPeak M : ℕ) : ℝ) * π / ((2 * M + 1 : ℕ) : ℝ)
noncomputable def whTheta' (M : ℕ) : ℝ :=
  ((whPeak M + M : ℕ) : ℝ) * π / ((2 * M + 1 : ℕ) : ℝ)

/-- **The centre** `c_N`: the explicit `O(1/N)` part of `log S_{k₀}` beyond
`2NG/π − ½ log 2 − ½ log N`. -/
noncomputable def whCentre (M : ℕ) : ℝ :=
  Real.log (2 * ((2 * M + 1 : ℕ) : ℝ) * Real.sin (whTheta' M))
    - Real.log (2 * ((2 * M + 1 : ℕ) : ℝ) * Real.sin (whTheta M))
    + (π / (6 * ((2 * M + 1 : ℕ) : ℝ)))
        * (Real.cos (whTheta' M) / Real.sin (whTheta' M)
           - Real.cos (whTheta M) / Real.sin (whTheta M))
    - (((2 * M + 1 : ℕ) : ℝ) / π)
        * ((whTheta M - π / 4) ^ 2 + (whTheta' M - 3 * π / 4) ^ 2)

/-- **The peak error** `e_N`, `O(1/N²)`. -/
noncomputable def whPeakErr (M : ℕ) : ℝ :=
  kashaevTermErr (2 * M + 1) (whPeak M + M) + kashaevTermErr (2 * M + 1) (whPeak M)
    + (2 * ((2 * M + 1 : ℕ) : ℝ) / π)
        * (4 * |whTheta M - π / 4| ^ 3 / 6 + 4 * |whTheta' M - 3 * π / 4| ^ 3 / 6)

/-- The peak offsets: `θ − π/4 ∈ [−3h/4, 0]`, `θ' − 3π/4 ∈ [−5h/4, 0]`, and
`(θ' − 3π/4) − (θ − π/4) = −h/2`. -/
theorem whTheta_offsets (M : ℕ) :
    -(3 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) ≤ whTheta M - π / 4
      ∧ whTheta M - π / 4 ≤ 0
      ∧ -(5 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) ≤ whTheta' M - 3 * π / 4
      ∧ whTheta' M - 3 * π / 4 ≤ 0
      ∧ (whTheta' M - 3 * π / 4) - (whTheta M - π / 4) = -(π / ((2 * M + 1 : ℕ) : ℝ)) / 2 := by
  have hpi := Real.pi_pos
  have hN : (0:ℝ) < ((2 * M + 1 : ℕ) : ℝ) := by positivity
  obtain ⟨hp0, hp1⟩ := peak_parity M
  have hNr : ((2 * M + 1 : ℕ) : ℝ) = 2 * (M : ℝ) + 1 := by push_cast; ring
  have e1 : whTheta M - π / 4
      = ((2 * (whPeak M : ℝ) + 1 - M) / 2 - 3 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) := by
    unfold whTheta; rw [hNr]; field_simp; ring
  have e2 : whTheta' M - 3 * π / 4
      = ((2 * (whPeak M : ℝ) + 1 - M) / 2 - 5 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) := by
    unfold whTheta'; rw [hNr]; push_cast; field_simp; ring
  have hh : 0 < π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  rw [e1, e2]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · nlinarith
  · nlinarith
  · nlinarith
  · nlinarith
  · ring

set_option maxHeartbeats 1000000 in
/-- **The peak value.**  For `M ≥ 7` (`N ≥ 15`),
`|log S_{k₀} − (2NG/π − ½ log 2 − ½ log N + c_N)| ≤ e_N`. -/
theorem abs_log_whiteheadPeak_sub_le {M : ℕ} (hM : 7 ≤ M) :
    |Real.log (whiteheadTerm (2 * M + 1) M (whPeak M))
        - (2 * ((2 * M + 1 : ℕ) : ℝ) * Cl_2 (π / 2) / π - Real.log 2 / 2
            - Real.log ((2 * M + 1 : ℕ) : ℝ) / 2 + whCentre M)|
      ≤ whPeakErr M := by
  set N : ℝ := ((2 * M + 1 : ℕ) : ℝ) with hNdef
  have hpi := Real.pi_pos
  have hN : 0 < N := by positivity
  have hN15 : (15 : ℝ) ≤ N := by rw [hNdef]; exact_mod_cast (by omega : 15 ≤ 2 * M + 1)
  set h := π / N with hhdef
  have hh : 0 < h := by positivity
  have hh15 : h ≤ π / 15 := div_le_div_of_nonneg_left hpi.le (by norm_num) hN15
  have hpin := abs_log_whiteheadTerm_sub_main_le (M := M) (k := whPeak M)
    (by unfold whPeak; omega) (by unfold whPeak; omega) (by omega)
  obtain ⟨o1, o2, o3, o4, o5⟩ := whTheta_offsets M
  rw [← hNdef, ← hhdef] at o1 o3 o5
  -- Taylor of Λ at π/4 and 3π/4
  set θ := whTheta M with hθ
  set θ' := whTheta' M with hθ'
  have hT1 := abs_Lob_taylor_two (θ := θ) (θ₀ := π / 4) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> nlinarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> nlinarith)
  have hT2 := abs_Lob_taylor_two (θ := θ') (θ₀ := 3 * π / 4) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> nlinarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> nlinarith)
  rw [Lob_pi_div_four, Real.sin_pi_div_four, Real.cos_pi_div_four,
    log_two_mul_sqrt_two_div_two] at hT1
  rw [Lob_three_pi_div_four, sin_three_pi_div_four, cos_three_pi_div_four,
    log_two_mul_sqrt_two_div_two] at hT2
  have hs2 : Real.sqrt 2 / 2 ≠ 0 := by positivity
  rw [div_self hs2] at hT1
  rw [neg_div (Real.sqrt 2 / 2) (Real.sqrt 2 / 2), div_self hs2] at hT2
  -- name the Taylor remainders
  set e := θ - π / 4 with he
  set e' := θ' - 3 * π / 4 with he'
  set R1 := Lob θ - (Cl_2 (π / 2) / 2 - Real.log 2 / 2 * e - 1 * (e ^ 2 / 2)) with hR1
  set R2 := Lob θ' - (-Cl_2 (π / 2) / 2 - Real.log 2 / 2 * e' - -1 * (e' ^ 2 / 2)) with hR2
  have hθe : |θ - π / 4| = |e| := rfl
  rw [hθe] at hT1
  -- the main-part difference
  set X := 2 * N / π with hX
  have hX0 : 0 < X := by positivity
  have hmain : kashaevTermMain (2 * M + 1) (whPeak M + M) - kashaevTermMain (2 * M + 1) (whPeak M)
      = X * Cl_2 (π / 2) - Real.log 2 / 2 + (whCentre M)
        - X * (R2 - R1) := by
    have hXe : X * (Real.log 2 / 2 * (e' - e)) = -(Real.log 2 / 2) := by
      rw [o5, hX, hhdef]; field_simp
    have hXsq : X * ((e ^ 2 + e' ^ 2) / 2) = (N / π) * (e ^ 2 + e' ^ 2) := by
      rw [hX]; field_simp
    unfold kashaevTermMain whCentre
    rw [← hθ, ← hθ', ← hNdef]
    simp only [whTheta, whTheta'] at hθ hθ'
    rw [← hθ, ← hθ']
    have : -X * Lob θ' - -X * Lob θ
        = X * Cl_2 (π / 2) + X * (Real.log 2 / 2 * (e' - e)) - X * ((e ^ 2 + e' ^ 2) / 2)
          - X * (R2 - R1) := by
      rw [hR1, hR2]; ring
    rw [← hX] at *
    rw [← he, ← he']
    linarith [this, hXe, hXsq]
  -- remainder bound
  have hR : |X * (R2 - R1)| ≤ X * (4 * |e| ^ 3 / 6 + 4 * |e'| ^ 3 / 6) := by
    rw [abs_mul, abs_of_pos hX0]
    apply mul_le_mul_of_nonneg_left _ hX0.le
    calc |R2 - R1| ≤ |R2| + |R1| := abs_sub _ _
      _ ≤ 4 * |e'| ^ 3 / 6 + 4 * |e| ^ 3 / 6 := by
          linarith [hT1, hT2]
      _ = 4 * |e| ^ 3 / 6 + 4 * |e'| ^ 3 / 6 := by ring
  have hXG : X * Cl_2 (π / 2) = 2 * N * Cl_2 (π / 2) / π := by rw [hX]; ring
  unfold whPeakErr
  rw [← hNdef, ← hθ, ← hθ', ← hX]
  rw [abs_le] at hpin hR ⊢
  constructor <;> linarith [hpin.1, hpin.2, hR.1, hR.2, hmain, hXG]

/-! ## Part 6 — the sharp band -/

/-- **The sharp Whitehead band.**  For `M ≥ 7` and any window `W` with
`k₀ + W ≤ M`, `2(Wh)² < 1` and a positive lower factor,

    c_N − e_N + log((√(π/b_W) − 2T_W − 2)/√(N/2))
        ≤ log P_M − 2NG/π + log 2 ≤
    c_N + e_N + log((4 + √(π/(κ_N h)))/√(N/2)).

Both logarithms tend to `0`: the Gaussian widths `√(π/b_W)`, `√(π/(κ_N h))`
are `√(N/2)·(1 + O(N^{−1/2}))`. -/
theorem whiteheadKashaev_band {M W : ℕ} (hM : 7 ≤ M) (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1)
    (hlow : 0 < Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2) :
    whCentre M - whPeakErr M
        + Real.log ((Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
            / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2))
      ≤ Real.log (whiteheadKashaev (2 * M + 1) M)
          - 2 * ((2 * M + 1 : ℕ) : ℝ) * Cl_2 (π / 2) / π + Real.log 2
    ∧ Real.log (whiteheadKashaev (2 * M + 1) M)
          - 2 * ((2 * M + 1 : ℕ) : ℝ) * Cl_2 (π / 2) / π + Real.log 2
      ≤ whCentre M + whPeakErr M
        + Real.log ((4 + Real.sqrt (π / (whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ)))))
            / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2)) := by
  set N : ℝ := ((2 * M + 1 : ℕ) : ℝ) with hNdef
  have hN : 0 < N := by positivity
  set S0 := whiteheadTerm (2 * M + 1) M (whPeak M) with hS0
  have hS0pos : 0 < S0 := whiteheadTerm_pos (by unfold whPeak; omega)
  have hpk := abs_le.mp (abs_log_whiteheadPeak_sub_le hM)
  rw [← hNdef, ← hS0] at hpk
  have hup := whiteheadKashaev_le_peak_mul (M := M) (by omega)
  have hlo := peak_mul_le_whiteheadKashaev hW hτ
  set U := 4 + Real.sqrt (π / (whCurv M * (π / N))) with hU
  set L := Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2 with hL
  have hU0 : 0 < U := by rw [hU]; positivity
  have hP0 : 0 < whiteheadKashaev (2 * M + 1) M := whiteheadKashaev_pos (by omega)
  -- log √(N/2) = (log N − log 2)/2
  have hsq : Real.log (Real.sqrt (N / 2)) = Real.log N / 2 - Real.log 2 / 2 := by
    rw [Real.log_sqrt (by positivity), Real.log_div hN.ne' (by norm_num)]; ring
  have hsqpos : 0 < Real.sqrt (N / 2) := Real.sqrt_pos.mpr (by positivity)
  have hlogU : Real.log (whiteheadKashaev (2 * M + 1) M) ≤ Real.log S0 + Real.log U := by
    rw [← Real.log_mul hS0pos.ne' hU0.ne']; exact Real.log_le_log hP0 hup
  have hlogL : Real.log S0 + Real.log L ≤ Real.log (whiteheadKashaev (2 * M + 1) M) := by
    rw [← Real.log_mul hS0pos.ne' hlow.ne']; exact Real.log_le_log (by positivity) hlo
  rw [Real.log_div hU0.ne' hsqpos.ne', Real.log_div hlow.ne' hsqpos.ne', hsq]
  constructor <;> linarith [hpk.1, hpk.2]

/-- **The octahedral volume `4G` as a sharp level cut.**  Multiplying the band
by `2π/N`: `4G` lies in an interval of width `(2π/N)·(band width)` around
`(2π/N)·(log P_M + log 2 − c_N)`, i.e. `O(N^{−3/2})`. -/
theorem fourG_mem_whitehead_sharp_cut {M W : ℕ} (hM : 7 ≤ M) (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1)
    (hlow : 0 < Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2) :
    (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * (Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M - whPeakErr M
          - Real.log ((4 + Real.sqrt (π / (whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ)))))
              / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2)))
      ≤ 4 * Cl_2 (π / 2)
    ∧ 4 * Cl_2 (π / 2)
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * (Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M + whPeakErr M
          - Real.log ((Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
              / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2))) := by
  obtain ⟨hl, hu⟩ := whiteheadKashaev_band hM hW hτ hlow
  set N : ℝ := ((2 * M + 1 : ℕ) : ℝ) with hNdef
  have hpi := Real.pi_pos
  have hN : 0 < N := by positivity
  have hk : (2 * π / N) * (2 * N * Cl_2 (π / 2) / π) = 4 * Cl_2 (π / 2) := by
    field_simp; ring
  have h2 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M - whPeakErr M
          - Real.log ((4 + Real.sqrt (π / (whCurv M * (π / N)))) / Real.sqrt (N / 2))
          ≤ 2 * N * Cl_2 (π / 2) / π by linarith) h2
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show 2 * N * Cl_2 (π / 2) / π
          ≤ Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M + whPeakErr M
            - Real.log ((Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
                / Real.sqrt (N / 2)) by linarith) h2
    linarith

end QOU.Knot.FigureEightVolume
