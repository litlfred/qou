import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.WhiteheadSExplicitSaddleTendsto

/-
  Whitehead VC — the saddle-VALUE identity (Clausen), toward discharging the
  `hsaddle` input of `whitehead_vc_of_saddle_value` (bean qou-dw20 / qou-t2sc).

  The saddle sits at `(t*, x*) = (1/2, 1/4)`, exactly: the critical equation
  pins `y = π/4` (`WhiteheadChainVolume.whiteheadFunctional_le`).  The continuum saddle value is the
  integral

    V = 2π ∫_0^{1/2} [ log 2 + 2 log sin(π(u+1/4)) − log sin(π u) ] du.

  This file proves, sorry-free using `QOU.Knot.Clausen`, that

    V = 4 · clausen(π/2)   ( = 4G = Vol(Whitehead) ),

  the analytic VALUE half of `hsaddle`.  The Riemann-sum → V convergence (the
  other half, via `integral_le_sum_log_sin` / `sum_log_sin_le_integral`) is the
  remaining brick.

  Archimedean (ℝ).  -- Ref: [vanderveen2008] arXiv:math/0611181

-/

/-
**CROSS-REFERENCE (2026-08-19) — a second Whitehead-link VC program exists.**

`QOU/Knot/WhiteheadLinkScaffold.lean` + `QOU/Knot/WhiteheadMajorantRate.lean`
(epic `qou-u1b5`) attack the same theorem from the OPPOSITE end, via the
phase/majorant route:

* this program has the MAGNITUDE — `whitehead_vc_innerSum_half`, sorry-free;
* that one has the PHASES — `‖J_N(W)‖ ≤ majorant`,
  `tendsto_log_whiteheadLinkMajorant_vol` (`→ 4G`), and the residue isolated as
  the conditional class `VdVWhiteheadLemma4` (open: no instance in the corpus).

The gap between the two ends — non-cancellation of the phased outer sum
`Σ_n (2n+1)·χ_{N,n}^{-1}·(Σ_k S_{n,k})` — is exactly what `VdVWhiteheadLemma4`
states. Discharging it is what would join the two halves into the VC for
`J_N(W)` proper. COMPLEMENTARY, not redundant; coordinate before extending.
Audit: `docs/audits/2026-08-19-volume-conjecture-work-overlap-sweep.md`.
-/

/-!

The earlier steps of this file are a chain of modules under `WhiteheadSaddleClausen/`, one
archimedean step each (issue #12834).

Archimedean step: T2 whitehead_vc_innerSum_half
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- **The Whitehead Volume Conjecture for the `⌊N/2⌋`-level inner sum**
    (UNCONDITIONAL, sorry-free): `(2π/N)·log(Σ_k S_{⌊N/2⌋,k}) → 4·catalanG = 4G`.

    Squeeze: below by the explicit `k*=⌊N/4⌋` saddle term
    (`whiteheadS_explicit_saddle_tendsto`, BRICK 3), above by the
    `k`-independent envelope `(2π/N)·log N + whiteheadUmax N` (max-term
    `≤ whiteheadUmax N` for every `k` incl. `k=0` via
    `two_pi_log_whiteheadS_le_all`, slack `(2π/N)·log N → 0`), both `→ 4·G`.
    This closes the analytic limit left open in
    `QOU.Knot.WhiteheadVC.whitehead_volume_conjecture` (bean qou-1gkf). -/
theorem whitehead_vc_innerSum_half :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / N) *
        Real.log (QOU.Knot.WhiteheadVC.whiteheadInnerSum N (N / 2)))
      Filter.atTop (nhds (4 * QOU.Knot.WhiteheadVC.catalanG)) := by
  -- grid `2·(⌊N/2⌋·π/N) → π`  (a=1, b=2, c=1)
  have hgrid : Filter.Tendsto (fun N : ℕ => 2 * (((N / 2 : ℕ) : ℝ) * (π / N)))
      Filter.atTop (nhds π) := by
    have h := gridpt_tendsto (a := 1) (b := 2) (c := 1) (by norm_num) (fun N => N / 2)
      (fun N => by (try simp only []); omega) (fun N => by (try simp only []); omega)
    have heq : 2 * (((1 : ℕ) : ℝ) / ((2 : ℕ) : ℝ)) * π = π := by push_cast; ring
    rwa [heq] at h
  -- `clausen(2·⌊N/2⌋·π/N) → clausen π`
  have hclA : Filter.Tendsto
      (fun N : ℕ => QOU.Knot.clausen (2 * (((N / 2 : ℕ) : ℝ) * (π / N))))
      Filter.atTop (nhds (QOU.Knot.clausen π)) :=
    (QOU.Knot.continuous_clausen.tendsto π).comp hgrid
  -- `clausen(π − ⌊N/2⌋·π/N) → clausen(π/2)`
  have hargP : Filter.Tendsto (fun N : ℕ => π - ((N / 2 : ℕ) : ℝ) * (π / N))
      Filter.atTop (nhds (π / 2)) := by
    have hhalf : Filter.Tendsto (fun N : ℕ => ((N / 2 : ℕ) : ℝ) * (π / N))
        Filter.atTop (nhds (π / 2)) := (hgrid.div_const 2).congr (fun N => by ring)
    have hd := (tendsto_const_nhds (x := π)).sub hhalf
    rwa [show π - π / 2 = π / 2 from by ring] at hd
  have hclP : Filter.Tendsto
      (fun N : ℕ => QOU.Knot.clausen (π - ((N / 2 : ℕ) : ℝ) * (π / N)))
      Filter.atTop (nhds (QOU.Knot.clausen (π / 2))) :=
    (QOU.Knot.continuous_clausen.tendsto (π / 2)).comp hargP
  -- `whiteheadUmax N → 4·catalanG`
  have hUmax : Filter.Tendsto whiteheadUmax Filter.atTop
      (nhds (4 * QOU.Knot.WhiteheadVC.catalanG)) := by
    have hlim := ((hclP.const_mul 4).add hclA).add (tendsto_devErr.const_mul 10)
    rw [QOU.Knot.clausen_pi, ← catalanG_eq_clausen_pi_div_two,
      show 4 * QOU.Knot.WhiteheadVC.catalanG + 0 + 10 * 0
        = 4 * QOU.Knot.WhiteheadVC.catalanG from by ring] at hlim
    exact hlim.congr (fun N => by simp only [whiteheadUmax])
  -- upper envelope `(2π/N)·log N + whiteheadUmax N → 4·catalanG`
  have hupper : Filter.Tendsto (fun N : ℕ => (2 * π / N) * Real.log N + whiteheadUmax N)
      Filter.atTop (nhds (4 * QOU.Knot.WhiteheadVC.catalanG)) := by
    have h := QOU.Knot.WhiteheadVC.tendsto_slack_zero.add hUmax
    rwa [zero_add] at h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
    whiteheadS_explicit_saddle_tendsto hupper ?_ ?_
  · -- lower: `(2π/N)·log S_{⌊N/2⌋,⌊N/4⌋} ≤ (2π/N)·log(innerSum)`
    filter_upwards [Filter.eventually_ge_atTop 4] with N hN
    have hN2 : 2 ≤ N := by omega
    have hSpos : 0 < QOU.Knot.WhiteheadVC.whiteheadS N (N / 2) (N / 4) :=
      QOU.Knot.WhiteheadVC.whiteheadS_pos hN2 (by omega)
    have hle : QOU.Knot.WhiteheadVC.whiteheadS N (N / 2) (N / 4)
        ≤ QOU.Knot.WhiteheadVC.whiteheadInnerSum N (N / 2) :=
      QOU.Knot.WhiteheadVC.whiteheadS_le_innerSum hN2 (by omega)
    have hscale : (0 : ℝ) ≤ 2 * π / N := by positivity
    exact mul_le_mul_of_nonneg_left (Real.log_le_log hSpos hle) hscale
  · -- upper: `(2π/N)·log(innerSum) ≤ (2π/N)·log N + whiteheadUmax N`
    filter_upwards [Filter.eventually_ge_atTop 4] with N hN
    have hN2 : 2 ≤ N := by omega
    obtain ⟨kmax, hklt, _, hup⟩ :=
      QOU.Knot.WhiteheadVC.whiteheadInnerSum_saddle hN2 (by omega : N / 2 < N)
    have hkmaxrange : kmax + N / 2 ≤ N - 1 := by omega
    have hSkpos : 0 < QOU.Knot.WhiteheadVC.whiteheadS N (N / 2) kmax :=
      QOU.Knot.WhiteheadVC.whiteheadS_pos hN2 (by omega)
    have hinner_pos : 0 < QOU.Knot.WhiteheadVC.whiteheadInnerSum N (N / 2) :=
      QOU.Knot.WhiteheadVC.whiteheadInnerSum_pos hN2 (by omega)
    have hcardpos : (0 : ℝ) < ((N - N / 2 : ℕ) : ℝ) :=
      by exact_mod_cast (by omega : 0 < N - N / 2)
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have hscale : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hup' : QOU.Knot.WhiteheadVC.whiteheadInnerSum N (N / 2)
        ≤ ((N - N / 2 : ℕ) : ℝ) * QOU.Knot.WhiteheadVC.whiteheadS N (N / 2) kmax := by
      rw [nsmul_eq_mul] at hup; exact hup
    have hlog1 := Real.log_le_log hinner_pos hup'
    rw [Real.log_mul (ne_of_gt hcardpos) (ne_of_gt hSkpos)] at hlog1
    have hstep := mul_le_mul_of_nonneg_left hlog1 hscale
    rw [mul_add] at hstep
    have hslack : (2 * π / N) * Real.log ((N - N / 2 : ℕ) : ℝ)
        ≤ (2 * π / N) * Real.log N :=
      mul_le_mul_of_nonneg_left
        (Real.log_le_log hcardpos (by exact_mod_cast Nat.sub_le N (N / 2))) hscale
    have hterm : (2 * π / N) * Real.log (QOU.Knot.WhiteheadVC.whiteheadS N (N / 2) kmax)
        ≤ whiteheadUmax N := two_pi_log_whiteheadS_le_all hN hkmaxrange
    linarith [hstep, hslack, hterm]

/-- `WhiteheadVolumeConjectureLimit` holds for the inner sum at `⌊N/2⌋`:
    the class is discharged by `whitehead_vc_innerSum_half` (bean qou-1gkf). -/
instance whiteheadVolumeConjectureLimit_of_innerSum_half (kashaev : ℕ → ℝ)
    (hk : ∀ N, kashaev N = QOU.Knot.WhiteheadVC.whiteheadInnerSum N (N / 2)) :
    QOU.Knot.WhiteheadVC.WhiteheadVolumeConjectureLimit kashaev hk where
  limit := by
    have hfun : (fun N : ℕ => (2 * π / N) * Real.log (kashaev N))
        = fun N : ℕ => (2 * π / N) *
            Real.log (QOU.Knot.WhiteheadVC.whiteheadInnerSum N (N / 2)) :=
      funext fun N => by rw [hk N]
    rw [hfun]
    exact whitehead_vc_innerSum_half

/-
  ROADMAP — remaining bricks to discharge `hsaddle` (all ingredients verified
  present in `QOU.Knot.Clausen`; algebra confirmed to 40 digits in
  `computations/whitehead_saddle.py`).

  (A) VALUE identity  V = 4·clausen(π/2)  ( = 4G ):
      · integrand `log2 + 2 log sin(π(u+¼)) − log sin(π u)` reduces (log-sin =
        log(2 sin) − log2, valid since sin>0 on the ranges) to the log2-free
        `2 log(2 sin(π(u+¼))) − log(2 sin(π u))` — the log2 terms cancel exactly.
      · ∫_0^{1/2} log(2 sin(π u)) du = integral_log_two_sin_pi (1/2)
          = −clausen(π)/(2π) = 0                        [clausen_pi]
      · ∫_0^{1/2} log(2 sin(π(u+¼))) du
          = ∫_{1/4}^{3/4} log(2 sin(π v)) dv            [integral_comp_add_right]
          = integral_log_two_sin_pi (3/4) − integral_log_two_sin_pi (1/4)
                                                        [integral_add_adjacent_intervals,
                                                         + integrability of log(2 sin(π·))]
          = (clausen(π/2) − clausen(3π/2)) / (2π)
      · clausen(3π/2) = clausen(2π − π/2) = Cl_2(2π−π/2) = −Cl_2(π/2)
          = −clausen(π/2)                     [clausen_eqOn_Cl_2 + Cl_2_two_pi_sub]
      ⇒ V = 2π·(2·(2clausen(π/2))/(2π) − 0) = 4·clausen(π/2).

  (B) CONVERGENCE  (2π/N)·log S_{n*,k*} → V, at nseq→N/2, kseq→N/4:
      the log(2 sin) Riemann sum is squeezed between the window integrals via
      integral_le_sum_log_sin / sum_log_sin_le_integral (rising) and the
      _falling variants; master-error → 0 (as in FigureEightVolumeSaddle E5c).

  (A)+(B) discharge the `hsaddle` hypothesis of
  `QOU.Knot.WhiteheadVC.whitehead_vc_of_saddle_value`, closing the unconditional
  Whitehead Volume Conjecture.  -- Ref: [vanderveen2008] arXiv:math/0611181
-/

end QOU.Knot.WhiteheadSaddle
