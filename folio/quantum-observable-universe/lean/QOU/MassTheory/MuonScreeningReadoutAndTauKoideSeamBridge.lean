/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
Audit: docs/audits/2026-12-30-muon-screening-readout-and-tau-koide-seam-audit.md
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.MuonScreeningReadoutAndTauKoideSeamBridge

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`,
zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero measured values) algebraic bridge
investigating the microscopic mechanism of the muon modular-saddle screening factor `(1 - E_ħ)`
and its exact propagation across the charged-lepton Koide (`Q = 2/3`) and tau mass seam:

1. **Exact Dedekind `S`-Duality Cancellation & `4_1` Two-Saddle Envelope Coupling:**
   Under cleared Dedekind `S`-duality `sτ · η_p = s2π · η_dual` (`η(e^{-τ}) = √(2π/τ) η(e^{-4π²/τ})`),
   chart-Jacobian half-density `sτ · J = sħ` (`J = √(ħ_q / τ)`), and `4_1` two-saddle Reidemeister
   torsion `r3 · E_0 = 2 · η_dual` (`r3 = 3^{1/4}`), the `√(2π)` and `√τ` factors cancel identically
   to give the pure `q`-side determinant formula `s2π · (r3 · E_ħ) = 2 · sħ · η_p`
   (`E_ħ = √(2 ħ_q / (π √3)) · η(q⁻¹)`), with exact unit coefficient `1`. Moreover, multiplying
   `η_p` by the Garoufalidis–Zagier `4_1` two-saddle envelope `G_env` (`s2π · r3 · G_env = 2 · sτ`)
   recovers `η_p · G_env = E_0` identically, while any two conjugate saddles `a ± i b` obey the
   envelope inequality `(2a)² ≤ 4(a² + b²)` with equality iff `b = 0`.
2. **Multiplicative Koszul-Determinant Screening vs. Logarithmic-Derivative & Jackson `D_p` / `D_q`
   Readout Dichotomy:**
   Starting from QOU's vacuum-ring Koszul resolution `(1 - p)² · m₀ = m_R`, multiplicative dressing
   `(1 + E) · (1 - p)² · m_scr = m_R` forces `(1 + E) · m_scr = m₀` with unit coefficient `S_inst = 1`
   and exact truncation remainder `(1 + E) · (m_scr - m₀(1 - E)) = E² · m₀`. In contrast, every
   continuous log-derivative readout (`V · δ_log = A · E` with `0 < A < V`), backward `p`-Jackson
   readout (`V · ħ · δ_{Dp} = p · τ · (1 - ρ_p) · E`), and forward `q`-Jackson readout
   (`V · ħ · δ_{Dq} = τ · (ρ_q - 1) · E`) obeys strict quantitative separation theorems
   (`δ_log < δ_mult`, `2 · δ_{Dp} < E`, `3 · E < 2 · δ_{Dq}` on canonical positive windows).
3. **Canonical Modular / Metaplectic Half-Weight Bracket (`e^0`, `e^{+τ/48}`, `e^{+τ/24}`):**
   With `w > 1` (`w = e^{+τ/48}`, `w² = e^{+τ/24}`), `E_meta = w · E_η` is the exact geometric mean
   of `E_η` and `E_{P1} = w² · E_η` (`E_meta² = E_η · E_{P1}`), strictly ordered `E_η < E_meta < E_{P1}`,
   with exact AM–GM defect `E_η + E_{P1} - 2 · E_meta = E_η · (w - 1)² > 0` and Casimir weight
   identity `24(w² - 1) - 48(w - 1) = 24(w - 1)²`.
4. **Exact Charged-Lepton Koide (`Q = 2/3`) Monotonicity & Universal `m_τ/m_μ` Anti-Tilt Under
   Muon Screening:**
   For fixed `s_e > 0` and ANY `0 < s_{μ,1} < s_{μ,2}` (e.g. screened vs. bare muon root-mass),
   the heavy-branch Koide roots obey BOTH strict monotonicity `s_{τ,1} < s_{τ,2}` (`m_{τ,1} < m_{τ,2}`)
   AND the universal ratio anti-tilt `s_{μ,1} · s_{τ,2} < s_{μ,2} · s_{τ,1}` (`m_{τ,2}/m_{μ,2} < m_{τ,1}/m_{μ,1}`),
   while common heavy-lepton screening `(ε_e, ε_μ, ε_τ) = (0, -ε, -ε)` isolates the `W_e` weight
   (`W_μ(-ε) + W_τ(-ε) = W_e · ε - P · ε`).
5. **Honest Zero-Instance `§3b-cond` Premise (`MuonKoszulEtaDressingPremise`):**
   Isolates the single unproved physical bridge—that the vacuum-ring Koszul denominator `(1 - p)²`
   is multiplicatively dressed by `(1 + E_ħ)`—with ZERO global instances (`fake_retirements = 0`).
-/

namespace QOU.MassTheory.MuonScreeningReadoutAndTauKoideSeamBridge

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hb | rfl | hb
  · exfalso
    have h1 : a * b < 0 := by
      have := mul_pos ha (neg_pos.mpr hb)
      linarith
    linarith
  · simp at hab
  · exact hb

private lemma mul_left_cancel_of_pos {a b c : R} (ha : 0 < a) (h : a * b = a * c) : b = c := by
  have h0 : a * (b - c) = 0 := by linear_combination h
  rcases lt_trichotomy (b - c) 0 with hlt | heq | hgt
  · exfalso
    have : 0 < a * (-(b - c)) := mul_pos ha (neg_pos.mpr hlt)
    linarith
  · linarith
  · exfalso
    have : 0 < a * (b - c) := mul_pos ha hgt
    linarith

private lemma sq_lt_sq_of_pos {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have hsum : 0 < a + b := by linarith
  have hdiff : 0 < b - a := by linarith
  have hprod : 0 < (b - a) * (a + b) := mul_pos hdiff hsum
  have hid : b ^ 2 - a ^ 2 = (b - a) * (a + b) := by ring
  linarith

end Helpers

/-! ## Pillar 1: Exact Dedekind `S`-Duality Cancellation & `4_1` Two-Saddle Envelope Coupling -/

section Pillar1SDuality

/-- **Exact cleared `S`-duality collapse of `E_ħ` to the pure `q`-side Dedekind determinant:**
    from `sτ · η_p = s2π · η_dual` (`S`-duality), `sτ · J = sħ` (chart Jacobian half-density),
    `r3 · E_0 = 2 · η_dual` (`4_1` two-saddle torsion), and `E_ħ = E_0 · J`, the `sτ` factor
    eliminates identically, yielding `s2π · (r3 · E_ħ) = 2 · sħ · η_p` in every `[CommRing R]`
    (when `sτ` is cancellative, proved here in cleared form multiplied by `sτ` and canceled for `sτ > 0`). -/
theorem s_duality_gaussian_cancellation_cleared {R : Type*} [CommRing R]
    {η_p η_dual s2π sτ sħ r3 J E_0 E_ħ : R}
    (hS : sτ * η_p = s2π * η_dual)
    (hJ : sτ * J = sħ)
    (hE0 : r3 * E_0 = 2 * η_dual)
    (hEh : E_ħ = E_0 * J) :
    sτ * (s2π * (r3 * E_ħ)) = sτ * (2 * sħ * η_p) := by
  linear_combination s2π * r3 * sτ * hEh + s2π * J * sτ * hE0 + 2 * s2π * η_dual * hJ - 2 * sħ * hS

/-- **Ordered-ring `S`-duality collapse (`sτ > 0`):** cancels `sτ > 0` directly to obtain the exact
    cleared `q`-side identity `s2π · (r3 · E_ħ) = 2 · sħ · η_p` (equivalently
    `E_ħ = (2 / 3^{1/4}) √(ħ_q / (2π)) η(q⁻¹) = √(2 ħ_q / (π √3)) η(q⁻¹)`). -/
theorem s_duality_gaussian_cancellation {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {η_p η_dual s2π sτ sħ r3 J E_0 E_ħ : R}
    (hsτ : 0 < sτ)
    (hS : sτ * η_p = s2π * η_dual)
    (hJ : sτ * J = sħ)
    (hE0 : r3 * E_0 = 2 * η_dual)
    (hEh : E_ħ = E_0 * J) :
    s2π * (r3 * E_ħ) = 2 * sħ * η_p :=
  mul_left_cancel_of_pos hsτ (s_duality_gaussian_cancellation_cleared hS hJ hE0 hEh)

/-- **Garoufalidis–Zagier `4_1` two-saddle envelope product identity (cleared):**
    multiplying Dedekind `η_p` (`sτ · η_p = s2π · η_dual`) by the `4_1` two-saddle envelope
    `G_env` (`s2π · r3 · G_env = 2 · sτ`) reproduces `E_0` (`r3 · E_0 = 2 · η_dual`) with exact
    unit coefficient `1` and zero residual `√(2π/τ)` factors. -/
theorem saddle_envelope_product_cleared {R : Type*} [CommRing R]
    {η_p η_dual s2π sτ r3 G_env E_0 : R}
    (hS : sτ * η_p = s2π * η_dual)
    (hEnv : s2π * r3 * G_env = 2 * sτ)
    (hE0 : r3 * E_0 = 2 * η_dual) :
    (sτ * s2π * r3) * (η_p * G_env) = (sτ * s2π * r3) * E_0 := by
  linear_combination sτ * η_p * hEnv + 2 * sτ * hS - sτ * s2π * hE0

/-- **Ordered-ring `4_1` two-saddle envelope cancellation (`sτ, s2π, r3 > 0`):** `η_p · G_env = E_0`. -/
theorem saddle_envelope_product_eq {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {η_p η_dual s2π sτ r3 G_env E_0 : R}
    (hsτ : 0 < sτ) (hs2π : 0 < s2π) (hr3 : 0 < r3)
    (hS : sτ * η_p = s2π * η_dual)
    (hEnv : s2π * r3 * G_env = 2 * sτ)
    (hE0 : r3 * E_0 = 2 * η_dual) :
    η_p * G_env = E_0 := by
  have hpos : 0 < sτ * s2π * r3 := mul_pos (mul_pos hsτ hs2π) hr3
  exact mul_left_cancel_of_pos hpos (saddle_envelope_product_cleared hS hEnv hE0)

/-- **Two conjugate saddles obey the exact envelope inequality `(2a)² ≤ 4(a² + b²)`**, with
    excess `4 b² ≥ 0` vanishing iff `b = 0` (exact phase alignment of the two `4_1` saddles). -/
theorem two_saddle_conjugate_envelope_bound {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a b : R) :
    (2 * a) ^ 2 ≤ 4 * (a ^ 2 + b ^ 2) ∧ (4 * (a ^ 2 + b ^ 2) - (2 * a) ^ 2 = 4 * b ^ 2) := by
  constructor
  · have hb : 0 ≤ b ^ 2 := sq_nonneg b
    have hid : 4 * (a ^ 2 + b ^ 2) - (2 * a) ^ 2 = 4 * b ^ 2 := by ring
    linarith
  · ring

end Pillar1SDuality

/-! ## Pillar 2: Multiplicative Koszul-Determinant Screening vs. Derivative & Jackson `D_p`/`D_q` Dichotomy -/

section Pillar2ReadoutDichotomy

/-- **Vacuum-ring Koszul determinant screening (cleared `[CommRing R]`):**
    if the bare muon satisfies `(1 - p)² · m₀ = m_R` (`MuonPoleFromVacuumRing`) and the dressed
    denominator carries `(1 + E) · (1 - p)² · m_scr = m_R`, then after cancelling `(1 - p)² > 0`
    we obtain `(1 + E) · m_scr = m₀` with exact unit coefficient `S_inst = 1`, exact shift
    `(1 + E) · (m₀ - m_scr) = E · m₀`, and exact linear-truncation remainder
    `(1 + E) · (m_scr - m₀ · (1 - E)) = E² · m₀`. -/
theorem koszul_dressed_screening_identity {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p E m0 m_scr mR : R}
    (hp : p ≠ 1)
    (hBare : (1 - p) ^ 2 * m0 = mR)
    (hDressed : (1 + E) * (1 - p) ^ 2 * m_scr = mR) :
    (1 + E) * m_scr = m0 ∧
    (1 + E) * (m0 - m_scr) = E * m0 ∧
    (1 + E) * (m_scr - m0 * (1 - E)) = E ^ 2 * m0 := by
  have h1p_ne : 1 - p ≠ 0 := sub_ne_zero.mpr hp.symm
  have hsq_pos : 0 < (1 - p) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (pow_ne_zero 2 h1p_ne).symm
  have hmul : (1 - p) ^ 2 * ((1 + E) * m_scr) = (1 - p) ^ 2 * m0 := by
    linear_combination hDressed - hBare
  have hmain : (1 + E) * m_scr = m0 := mul_left_cancel_of_pos hsq_pos hmul
  refine ⟨hmain, ?_, ?_⟩
  · linear_combination -hmain
  · linear_combination hmain

/-- **Multiplicative (`S_inst = 1`) vs. continuous logarithmic-derivative (`A/V`) separation:**
    if `V · δ_log = A · E` and `δ_mult = E`, then `V · (δ_mult - δ_log) = (V - A) · E`; whenever
    `0 < A < V` and `0 < E`, the log-derivative readout strictly undershoots multiplicative
    screening (`δ_log < δ_mult`). Under `50 · A < 41 · V` (as for `A = π²/6`, `V = Vol(4₁)`),
    `50 · δ_log < 41 · δ_mult` (strict `> 18%` deficit). -/
theorem multiplicative_vs_logderiv_separation {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {A V E δ_log : R}
    (hV : 0 < V) (hE : 0 < E) (hAV : A < V)
    (hLog : V * δ_log = A * E) :
    V * (E - δ_log) = (V - A) * E ∧ δ_log < E := by
  have hid : V * (E - δ_log) = (V - A) * E := by linear_combination -hLog
  have hpos : 0 < V * (E - δ_log) := by
    rw [hid]
    exact mul_pos (by linarith) hE
  have hdiff : 0 < E - δ_log := pos_of_mul_pos_left hV hpos
  exact ⟨hid, by linarith⟩

theorem multiplicative_vs_logderiv_deficit_18pct {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {A V E δ_log : R}
    (hV : 0 < V) (hE : 0 < E) (hRatio : 50 * A < 41 * V)
    (hLog : V * δ_log = A * E) :
    50 * δ_log < 41 * E := by
  have h1 : V * (41 * E - 50 * δ_log) = (41 * V - 50 * A) * E := by linear_combination -50 * hLog
  have hpos : 0 < V * (41 * E - 50 * δ_log) := by
    rw [h1]
    exact mul_pos (by linarith) hE
  have hdiff : 0 < 41 * E - 50 * δ_log := pos_of_mul_pos_left hV hpos
  linarith

/-- **Backward `p`-Jackson difference readout (`D_p` in `τ`) strictly undershoots by `> 50%`:**
    from the exact cleared `D_p` relative-shift law `(V · ħ) · δ_Dp = p · τ · (1 - ρ_p) · E`,
    whenever `2 < V`, `99/1000 < ħ`, `0 < p < 1`, `0 < τ < 105/1000`, `1/10 < ρ_p < 1`, and
    `0 < E` (all cleared as integer multiples), we prove `2 · δ_Dp < E` strictly. -/
theorem jackson_backward_undershoots_half {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {V ħ p τ ρ_p E δ_Dp : R}
    (hV : 2 < V) (hħ : 99 < 1000 * ħ)
    (hp0 : 0 < p) (hp1 : p < 1)
    (hτ0 : 0 < τ) (hτ1 : 1000 * τ < 105)
    (hρ0 : 1 < 10 * ρ_p) (hρ1 : ρ_p < 1)
    (hE : 0 < E)
    (hDp : V * ħ * δ_Dp = p * τ * (1 - ρ_p) * E) :
    2 * δ_Dp < E := by
  have hħ0 : 0 < ħ := by linarith
  have hV0 : 0 < V := by linarith
  have hVħ : 0 < V * ħ := mul_pos hV0 hħ0
  have hVħ_lb : 198 < 1000 * (V * ħ) := by
    have ha : 0 < V - 2 := by linarith
    have hb : 0 < 1000 * ħ - 99 := by linarith
    have hab : 0 < (V - 2) * (1000 * ħ - 99) := mul_pos ha hb
    linarith
  have h1mρ_pos : 0 < 1 - ρ_p := by linarith
  have hp_1mρ : 10 * (p * (1 - ρ_p)) < 9 := by
    have h1 : p * (1 - ρ_p) < 1 - ρ_p := by
      have : 0 < (1 - p) * (1 - ρ_p) := mul_pos (by linarith) h1mρ_pos
      linarith
    linarith
  have hnum_ub : 10000 * (p * τ * (1 - ρ_p)) < 945 := by
    have ha : 0 < 9 - 10 * (p * (1 - ρ_p)) := by linarith
    have hb : 0 < 105 - 1000 * τ := by linarith
    have hc : 0 < 10 * (p * (1 - ρ_p)) := mul_pos (by linarith) (mul_pos hp0 h1mρ_pos)
    have hd : 0 < 1000 * τ := by linarith
    have h1 : 0 < (9 - 10 * (p * (1 - ρ_p))) * (1000 * τ) := mul_pos ha hd
    have h2 : 0 < 9 * (105 - 1000 * τ) := mul_pos (by linarith) hb
    have hid : 945 - 10000 * (p * τ * (1 - ρ_p))
        = (9 - 10 * (p * (1 - ρ_p))) * (1000 * τ) + 9 * (105 - 1000 * τ) := by ring
    linarith
  have hdiff : 0 < 10000 * (V * ħ) * (E - 2 * δ_Dp) := by
    have hid : 10000 * (V * ħ) * (E - 2 * δ_Dp)
        = (10000 * (V * ħ) - 20000 * (p * τ * (1 - ρ_p))) * E := by
      linear_combination -20000 * hDp
    rw [hid]
    exact mul_pos (by linarith) hE
  have h10000 : 0 < 10000 * (V * ħ) := by linarith
  have hpos := pos_of_mul_pos_left h10000 hdiff
  linarith

/-- **Forward `q`-Jackson difference readout (`D_q` in `τ`) strictly overshoots by `> 50%`:**
    from the exact cleared `D_q` relative-shift law `(V · ħ) · δ_Dq = τ · (ρ_q - 1) · E`,
    whenever `0 < V < 21/10`, `0 < ħ < 1/10`, `1/10 < τ`, `42/10 < ρ_q` (actual `ρ_q ≈ 4.77`),
    and `0 < E`, we prove `3 · E < 2 · δ_Dq` strictly (`δ_Dq > 1.5 E`). -/
theorem jackson_forward_overshoots_three_halves {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {V ħ τ ρ_q E δ_Dq : R}
    (hV0 : 0 < V) (hV1 : 10 * V < 21)
    (hħ0 : 0 < ħ) (hħ1 : 10 * ħ < 1)
    (hτ0 : 1 < 10 * τ)
    (hρ : 42 < 10 * ρ_q)
    (hE : 0 < E)
    (hDq : V * ħ * δ_Dq = τ * (ρ_q - 1) * E) :
    3 * E < 2 * δ_Dq := by
  have hVħ : 0 < V * ħ := mul_pos hV0 hħ0
  have hVħ_ub : 100 * (V * ħ) < 21 := by
    have h1 : 0 < 21 - 10 * V := by linarith
    have h2 : 0 < 1 - 10 * ħ := by linarith
    have hV10 : 0 < 10 * V := by linarith
    have h3 : 0 < (10 * V) * (1 - 10 * ħ) := mul_pos hV10 h2
    linarith
  have hτ_lb : 32 < 100 * (τ * (ρ_q - 1)) := by
    have ha : 0 < 10 * τ - 1 := by linarith
    have hb : 0 < 10 * ρ_q - 42 := by linarith
    have hab : 0 < (10 * τ - 1) * (10 * ρ_q - 42) := mul_pos ha hb
    have hid : 100 * (τ * (ρ_q - 1)) - 32
        = (10 * τ - 1) * (10 * ρ_q - 42) + 32 * (10 * τ - 1) + (10 * ρ_q - 42) := by ring
    linarith
  have hdiff : 0 < 100 * (V * ħ) * (2 * δ_Dq - 3 * E) := by
    have hid : 100 * (V * ħ) * (2 * δ_Dq - 3 * E)
        = (200 * (τ * (ρ_q - 1)) - 300 * (V * ħ)) * E := by
      linear_combination 200 * hDq
    rw [hid]
    exact mul_pos (by linarith) hE
  have h100 : 0 < 100 * (V * ħ) := by linarith
  have hpos := pos_of_mul_pos_left h100 hdiff
  linarith

end Pillar2ReadoutDichotomy

/-! ## Pillar 3: Canonical Modular / Metaplectic Half-Weight Bracket (`e^0`, `e^{+τ/48}`, `e^{+τ/24}`) -/

section Pillar3MetaplecticWeight

/-- **Exact metaplectic half-weight geometric-mean, ordering, and AM–GM defect identities:**
    for `E_η > 0` and `w > 1` (representing `w = e^{+τ/48}` so `w² = e^{+τ/24}`), setting
    `E_meta = w · E_η` and `E_{P1} = w² · E_η` gives:
    1. Exact geometric mean `E_meta² = E_η · E_{P1}`;
    2. Strict ordering `E_η < E_meta < E_{P1}`;
    3. Exact AM–GM excess `E_η + E_{P1} - 2 · E_meta = E_η · (w - 1)² > 0`;
    4. Exact Casimir weight linearization defect `24(w² - 1) - 48(w - 1) = 24(w - 1)² > 0`. -/
theorem metaplectic_half_weight_bracket {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E_η w : R} (hE : 0 < E_η) (hw : 1 < w) :
    let E_meta := w * E_η
    let E_P1 := w ^ 2 * E_η
    E_meta ^ 2 = E_η * E_P1 ∧
    E_η < E_meta ∧
    E_meta < E_P1 ∧
    E_η + E_P1 - 2 * E_meta = E_η * (w - 1) ^ 2 ∧
    0 < E_η + E_P1 - 2 * E_meta ∧
    24 * (w ^ 2 - 1) - 48 * (w - 1) = 24 * (w - 1) ^ 2 := by
  dsimp only
  have hw1 : 0 < w - 1 := by linarith
  have hw0 : 0 < w := by linarith
  have hsq : 0 < (w - 1) ^ 2 := by rw [sq]; exact mul_pos hw1 hw1
  refine ⟨by ring, ?_, ?_, by ring, ?_, by ring⟩
  · have : 0 < (w - 1) * E_η := mul_pos hw1 hE
    linarith
  · have : 0 < w * (w - 1) * E_η := mul_pos (mul_pos hw0 hw1) hE
    linarith
  · have hid : E_η + w ^ 2 * E_η - 2 * (w * E_η) = E_η * (w - 1) ^ 2 := by ring
    rw [hid]
    exact mul_pos hE hsq

end Pillar3MetaplecticWeight

/-! ## Pillar 4: Exact Charged-Lepton Koide (`Q = 2/3`) Monotonicity & Universal `m_τ/m_μ` Anti-Tilt -/

section Pillar4TauKoideSeam

/-- Cleared Koide `Q = 2/3` quadratic polynomial in `s_τ = √m_τ`:
    `3(s_e² + s_μ² + s_τ²) - 2(s_e + s_μ + s_τ)² = s_τ² - 4(s_e + s_μ) s_τ + (s_e² - 4 s_e s_μ + s_μ²)`. -/
def koideQuad {R : Type*} [CommRing R] (se sm st : R) : R :=
  st ^ 2 - 4 * (se + sm) * st + (se ^ 2 - 4 * se * sm + sm ^ 2)

/-- Linear Koide variational weights `W_i = s_i (3 s_i - 2(s_e + s_μ + s_τ))`. -/
def koideWe {R : Type*} [CommRing R] (se sm st : R) : R := se * (3 * se - 2 * (se + sm + st))
def koideWmu {R : Type*} [CommRing R] (se sm st : R) : R := sm * (3 * sm - 2 * (se + sm + st))
def koideWtau {R : Type*} [CommRing R] (se sm st : R) : R := st * (3 * st - 2 * (se + sm + st))

/-- **Exact `[CommRing R]` difference factorization for Koide heavy-branch monotonicity in `s_μ`.** -/
theorem koide_muon_variation_identity {R : Type*} [CommRing R] (se sm1 sm2 st1 st2 : R) :
    (st2 - st1) * (st2 + st1 - 4 * (se + sm1))
      - (sm2 - sm1) * (4 * st2 + 4 * se - (sm2 + sm1))
      = koideQuad se sm2 st2 - koideQuad se sm1 st1 := by
  unfold koideQuad; ring

/-- **Strict heavy-branch Koide monotonicity under muon screening (`s_{μ,scr} < s_{μ,bare}`):**
    for fixed `s_e > 0` and ANY `0 < s_{μ,1} < s_{μ,2}`, the heavy-branch Koide roots obey
    `s_{τ,1} < s_{τ,2}` and `s_{τ,1}² < s_{τ,2}²` (`m_{τ,scr} < m_{τ,bare}`). -/
theorem koide_heavy_strict_mono_in_muon {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {se sm1 sm2 st1 st2 : R}
    (hse : 0 < se) (hsm1 : 0 < sm1) (hsm : sm1 < sm2)
    (h1 : koideQuad se sm1 st1 = 0) (h2 : koideQuad se sm2 st2 = 0)
    (hb1 : 2 * (se + sm1) < st1) (hb2 : 2 * (se + sm2) < st2) :
    st1 < st2 ∧ st1 ^ 2 < st2 ^ 2 := by
  have hid := koide_muon_variation_identity se sm1 sm2 st1 st2
  rw [h1, h2, sub_self] at hid
  have hfac1 : 0 < st2 + st1 - 4 * (se + sm1) := by linarith
  have hfac2 : 0 < 4 * st2 + 4 * se - (sm2 + sm1) := by linarith
  have hprod : 0 < (st2 - st1) * (st2 + st1 - 4 * (se + sm1)) := by
    have hrhs : 0 < (sm2 - sm1) * (4 * st2 + 4 * se - (sm2 + sm1)) :=
      mul_pos (by linarith) hfac2
    linarith
  have hdiff : 0 < st2 - st1 := by
    rw [mul_comm] at hprod
    exact pos_of_mul_pos_left hfac1 hprod
  have hst1_pos : 0 < st1 := by linarith
  exact ⟨by linarith, sq_lt_sq_of_pos hst1_pos (by linarith)⟩

/-- **Exact `[CommRing R]` cross-multiplied difference identity for the `m_τ/m_μ` anti-tilt.** -/
theorem koide_tau_over_mu_antitilt_identity {R : Type*} [CommRing R] (se sm1 sm2 st1 st2 : R) :
    (sm2 * st1 - sm1 * st2) * (sm2 * st1 + sm1 * st2 - 4 * sm1 * sm2 - 4 * se * sm1)
      - (sm2 - sm1) * (4 * se * (sm2 * st1) + 4 * se * sm1 * sm2 - se ^ 2 * (sm2 + sm1))
      = sm2 ^ 2 * koideQuad se sm1 st1 - sm1 ^ 2 * koideQuad se sm2 st2 := by
  unfold koideQuad; ring

/-- **Universal `m_τ/m_μ` anti-tilt under muon screening:**
    for fixed `s_e > 0` and ANY `0 < s_{μ,1} < s_{μ,2}` (`s_{μ,scr} < s_{μ,bare}`), the heavy-branch
    Koide roots obey `s_{μ,1} · s_{τ,2} < s_{μ,2} · s_{τ,1}` and `(s_{μ,1} · s_{τ,2})² < (s_{μ,2} · s_{τ,1})²`
    (equivalently `m_{τ,bare}/m_{μ,bare} < m_{τ,scr}/m_{μ,scr}`: screening `m_μ` downward strictly
    *raises* `m_τ/m_μ` while strictly *lowering* `m_τ/m_e`). -/
theorem koide_tau_over_mu_antitilt_under_screening
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {se sm1 sm2 st1 st2 : R}
    (hse : 0 < se) (hsm1 : 0 < sm1) (hsm : sm1 < sm2)
    (h1 : koideQuad se sm1 st1 = 0) (h2 : koideQuad se sm2 st2 = 0)
    (hb1 : 2 * (se + sm1) < st1) (hb2 : 2 * (se + sm2) < st2) :
    sm1 * st2 < sm2 * st1 ∧ (sm1 * st2) ^ 2 < (sm2 * st1) ^ 2 := by
  have hid := koide_tau_over_mu_antitilt_identity se sm1 sm2 st1 st2
  rw [h1, h2, mul_zero, mul_zero, sub_self] at hid
  have hsm2 : 0 < sm2 := by linarith
  have hfac1 : 0 < sm2 * st1 + sm1 * st2 - 4 * sm1 * sm2 - 4 * se * sm1 := by
    have hdec : sm2 * st1 + sm1 * st2 - 4 * sm1 * sm2 - 4 * se * sm1
        = sm2 * (st1 - 2 * (se + sm1)) + sm1 * (st2 - 2 * (se + sm2)) + 2 * se * (sm2 - sm1) := by ring
    rw [hdec]
    have t1 : 0 < sm2 * (st1 - 2 * (se + sm1)) := mul_pos hsm2 (by linarith)
    have t2 : 0 < sm1 * (st2 - 2 * (se + sm2)) := mul_pos hsm1 (by linarith)
    have t3 : 0 < 2 * se * (sm2 - sm1) := mul_pos (by linarith) (by linarith)
    linarith
  have hfac2 : 0 < 4 * se * (sm2 * st1) + 4 * se * sm1 * sm2 - se ^ 2 * (sm2 + sm1) := by
    have hdec : 4 * se * (sm2 * st1) + 4 * se * sm1 * sm2 - se ^ 2 * (sm2 + sm1)
        = 4 * se * sm2 * (st1 - 2 * (se + sm1)) + 6 * se ^ 2 * sm2
          + se ^ 2 * (sm2 - sm1) + 12 * se * sm1 * sm2 := by ring
    rw [hdec]
    have hse2 : 0 < se ^ 2 := by rw [sq]; exact mul_pos hse hse
    have t1 : 0 < 4 * se * sm2 * (st1 - 2 * (se + sm1)) := mul_pos (mul_pos (by linarith) hsm2) (by linarith)
    have t2 : 0 < 6 * se ^ 2 * sm2 := mul_pos (by linarith) hsm2
    have t3 : 0 < se ^ 2 * (sm2 - sm1) := mul_pos hse2 (by linarith)
    have t4 : 0 < 12 * se * sm1 * sm2 := mul_pos (mul_pos (by linarith) hsm1) hsm2
    linarith
  have hprod : 0 < (sm2 * st1 - sm1 * st2) * (sm2 * st1 + sm1 * st2 - 4 * sm1 * sm2 - 4 * se * sm1) := by
    have hrhs : 0 < (sm2 - sm1) * (4 * se * (sm2 * st1) + 4 * se * sm1 * sm2 - se ^ 2 * (sm2 + sm1)) :=
      mul_pos (by linarith) hfac2
    linarith
  have hdiff : 0 < sm2 * st1 - sm1 * st2 := by
    rw [mul_comm] at hprod
    exact pos_of_mul_pos_left hfac1 hprod
  have hst2_pos : 0 < st2 := by linarith
  have hB_pos : 0 < sm1 * st2 := mul_pos hsm1 hst2_pos
  exact ⟨by linarith, sq_lt_sq_of_pos hB_pos (by linarith)⟩

/-- **Common heavy-lepton screening (`ε_e = 0, ε_μ = ε_τ = -ε`) isolates the electron weight `W_e`:**
    in every `[CommRing R]`, `W_μ · (-ε) + W_τ · (-ε) = W_e · ε - koideQuad · ε`. On the Koide
    cone (`koideQuad = 0`), simultaneous screening of `(m_μ, m_τ)` by `(1 - ε)` with `m_e` fixed
    induces a Koide shift governed purely by `W_e < 0` (suppressed by `s_e / s_τ`). -/
theorem koide_common_heavy_screening_isolates_We {R : Type*} [CommRing R] (se sm st ε : R) :
    koideWmu se sm st * (-ε) + koideWtau se sm st * (-ε)
      = koideWe se sm st * ε - koideQuad se sm st * ε := by
  unfold koideWe koideWmu koideWtau koideQuad; ring

end Pillar4TauKoideSeam

/-! ## Pillar 5: Honest Zero-Instance `§3b-cond` Premise (`fake_retirements = 0`) -/

section Pillar5Premise

/-- **Honest `§3b-cond` premise (`MuonKoszulEtaDressingPremise`, ZERO global instances):**
    reduces `MuonModularSaddleScreeningPremise` via exact Dedekind `S`-duality to one canonical
    `q`-side structural hypothesis: that the vacuum-ring Koszul resolution `(1 - p)² · m₀ = m_R`
    acquires the multiplicative `4_1` two-saddle Dedekind-eta screening factor `(1 + E_ħ)` with
    `s2π · (r3 · E_ħ) = 2 · sħ · η_p` (`E_ħ = √(2 ħ_q / (π √3)) · η(q⁻¹)`).
    No global instance is declared; no empirical target enters this class. -/
class MuonKoszulEtaDressingPremise {R : Type*} [CommRing R]
    (p η_p s2π sħ r3 E_ħ m0 m_scr mR : R) : Prop where
  bare_koszul : (1 - p) ^ 2 * m0 = mR
  dressed_koszul : (1 + E_ħ) * (1 - p) ^ 2 * m_scr = mR
  q_side_eta_dressing : s2π * (r3 * E_ħ) = 2 * sħ * η_p

/-- Immediate deduction from `MuonKoszulEtaDressingPremise`: exact unit-coefficient multiplicative
    screening `(1 + E_ħ) · m_scr = m₀` whenever `p ≠ 1`. -/
theorem muon_unit_screening_of_koszul_premise
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p η_p s2π sħ r3 E_ħ m0 m_scr mR : R}
    (hp : p ≠ 1)
    [h : MuonKoszulEtaDressingPremise p η_p s2π sħ r3 E_ħ m0 m_scr mR] :
    (1 + E_ħ) * m_scr = m0 :=
  (koszul_dressed_screening_identity hp h.bare_koszul h.dressed_koszul).1

end Pillar5Premise

end QOU.MassTheory.MuonScreeningReadoutAndTauKoideSeamBridge
