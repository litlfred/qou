import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-6 Zero-Fit Low-Energy `sin²θ_W(Q²)` Running, Muon/Tau Lifetimes (`τ_μ, τ_τ`) & Hadronic Tau Ratio (`R_τ`)

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` formalization of the algebraic,
sign, monotonicity, and threshold fixed-point theorems underpinning QOU's Wave-6 zero-fit
low-energy electroweak and lepton-decay bridge:

1. **Michel Phase-Space Polynomial & Muon Lifetime (`§1`):**
   - Exact factorization `P_Michel(x) = 1 - 8 x + 8 x³ - x⁴ = (1 - x²)(1 - 8 x + x²)`,
     boundary zeros `P(0) = 1, P(1) = P(-1) = 0`, and calculus-free strict bounds
     `0 < P_Michel(x) < 1` on `(0, 1/8)` (covering both `x_e = m_e²/m_μ²` and `x_{μτ} = m_μ²/m_τ²`).
   - Exact Kinoshita–Sirlin 1-loop QED width reduction `0 < Γ_1L < Γ_0` and lifetime
     enhancement `τ_0 < τ_1L` (since `25/4 < π²`).
   - Exact quartic VEV scaling equivalence `192 π³ Γ_0 = G_F² m⁵ ↔ 384 π³ v⁴ Γ_0 = m⁵`
     under `sqrt2² = 2` and `G_F (sqrt2 v²) = 1`.
2. **Tau Leptonic Universality & Braaten–Narison–Pich Hadronic Ratio `R_τ` (`§2`):**
   - Branching-fraction unitarity `B_e + B_μ + B_had = 1` and `0 < B_μ < B_e` for `0 < r < 1`.
   - Strict monotonicity of the 3-loop FOPT perturbative series `a + c₂ a² + c₃ a³` in `α_s(m_τ)`,
     strict anti-monotonicity of `τ_τ` in `R_τ`, and `N_c = 3` lower bound `3 V_row < R_τ`.
3. **Erler–Ramsey-Musolf Low-Energy `sin²θ_W(Q²)` Running (`§3`):**
   - Exact cleared-denominator γ–Z mixing fixed points:
     `λ_lep = 1/4`, `λ_u = 3/8`, `λ_d = 3/4`, complete generation `λ_gen = 3/8` (SU(5) GUT value),
     and 5-quark threshold `λ_5q = 21/44`.
   - Exact convex running identity `s_low - s_high = (λ - s_high) Δα_ratio` and calculus-free
     strict infrared increase `s_high < s_low < λ` whenever `s_high < λ` and `0 < Δα_ratio < 1`.
4. **Low-Energy Weak Charges `Q_W(p)`, `Q_W(Z, N)`, `Q_W(e)` (`§4`):**
   - Exact quark-to-nucleus decomposition `-2[(2Z+N) C_1u + (Z+2N) C_1d] = Z(1 - 4 s²) - N`.
   - Exact tree proton/electron mirror identity `Q_W(p) + Q_W(e) = 0`, opposing signs for `s² < 1/4`,
     strict suppression of `Q_W(p)` under IR `sin²θ_W` running, and `Q_W(¹³³Cs) < -23`.
5. **Unified Conditional Bridge (`§5`):**
   - `Wave6WeakRunningAndTauModel` (`§3b-cond`, NO global instance) unifying all 4 pillars.

Zero `sorry`, zero `[Field]` / `ℝ` / `ℂ` / `ℚ`, zero custom axioms.
-/

namespace QOU.StandardModel.WeakRunningAndTauLifetimeBridge

/-! ## §1. Michel Phase-Space Polynomial & Muon Lifetime -/

section MichelAndMuonRing

variable {R : Type*} [CommRing R]

/-- Polynomial core of the Michel 3-body leptonic decay phase-space function
`F(x) = 1 - 8 x - 12 x² ln x + 8 x³ - x⁴` (without the logarithmic tail `-12 x² ln x ≥ 0`). -/
def michelPoly (x : R) : R := 1 - 8 * x + 8 * x ^ 3 - x ^ 4

/-- **Exact factorization of the Michel phase-space polynomial:**
`1 - 8 x + 8 x³ - x⁴ = (1 - x²) (1 - 8 x + x²) = (1 - x) (1 + x) (1 - 8 x + x²)`. -/
theorem michel_poly_factorization (x : R) :
    michelPoly x = (1 - x ^ 2) * (1 - 8 * x + x ^ 2) ∧
    michelPoly x = (1 - x) * (1 + x) * (1 - 8 * x + x ^ 2) := by
  unfold michelPoly
  exact ⟨by ring, by ring⟩

/-- **Boundary values and unit complement of the Michel polynomial:**
`P(0) = 1`, `P(1) = 0`, `P(-1) = 0`, and `1 - P(x) = x (8 (1 - x²) + x³)`. -/
theorem michel_poly_boundary_and_complement (x : R) :
    michelPoly (0 : R) = 1 ∧
    michelPoly (1 : R) = 0 ∧
    michelPoly (-1 : R) = 0 ∧
    1 - michelPoly x = x * (8 * (1 - x ^ 2) + x ^ 3) := by
  unfold michelPoly
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Exact quartic electroweak VEV scaling of the tree-level muon decay width:**
Under `sqrt2² = 2` and `G_F (sqrt2 v²) = 1`, the Fermi-constant width
`192 π³ Γ_0 = G_F² m⁵` and the VEV width `384 π³ v⁴ Γ_0 = m⁵` are algebraically equivalent
over any commutative ring `R`, proving the quartic `τ_μ ∝ v_weak⁴` sensitivity law. -/
theorem muon_lifetime_vev_quartic_scaling (p v sqrt2 GF m Γ0 : R)
    (hsq : sqrt2 ^ 2 = 2)
    (hGF : GF * (sqrt2 * v ^ 2) = 1) :
    (192 * p ^ 3 * Γ0 = GF ^ 2 * m ^ 5) ↔
    (384 * p ^ 3 * v ^ 4 * Γ0 = m ^ 5) := by
  have hG2 : GF ^ 2 * (2 * v ^ 4) = 1 := by
    linear_combination (GF * (sqrt2 * v ^ 2) + 1) * hGF - GF ^ 2 * v ^ 4 * hsq
  constructor
  · intro h
    linear_combination 2 * v ^ 4 * h + m ^ 5 * hG2
  · intro h
    linear_combination GF ^ 2 * h - 192 * p ^ 3 * Γ0 * hG2

end MichelAndMuonRing

section MichelAndMuonOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict unit-interval bounds `0 < michelPoly x < 1` for `0 < x < 1/8`:**
Applies directly to both `μ → e ν ν̄` (`x_e ≈ 2.34 × 10⁻⁵`) and `τ → μ ν ν̄` (`x_{μτ} ≈ 3.53 × 10⁻³`). -/
theorem michel_poly_positive_below_eighth (x : K) (h0 : 0 < x) (h8 : 8 * x < 1) :
    0 < michelPoly x ∧ michelPoly x < 1 := by
  have hx1 : x < 1 := by linarith
  have h1mx : 0 < 1 - x := sub_pos.mpr hx1
  have h1px : 0 < 1 + x := by linarith
  have h1mx2 : 0 < 1 - x ^ 2 := by
    have hfac : 1 - x ^ 2 = (1 - x) * (1 + x) := by ring
    rw [hfac]
    exact mul_pos h1mx h1px
  have hquad : 0 < 1 - 8 * x + x ^ 2 := by
    have hsq : 0 < x ^ 2 := sq_pos_of_pos h0
    linarith
  have hpos : 0 < michelPoly x := by
    rw [(michel_poly_factorization x).1]
    exact mul_pos h1mx2 hquad
  have hcomp : 0 < 1 - michelPoly x := by
    rw [(michel_poly_boundary_and_complement x).2.2.2]
    have hx3 : 0 < x ^ 3 := pow_pos h0 3
    exact mul_pos h0 (by linarith)
  exact ⟨hpos, by linarith⟩

/-- **Kinoshita–Sirlin 1-loop QED reduction of the muon decay width & lifetime enhancement:**
Because `c = 25/4 < π² = p²`, the 1-loop QED factor `1 + (α / 2π) (25/4 - π²)` satisfies
`0 < Γ_1L < Γ_0` and `τ_0 < τ_1L` whenever `α (p² - c) < 2 p`. -/
theorem kinoshita_sirlin_reduces_muon_width (p a c Γ0 Γ1 τ0 τ1 ħ : K)
    (hp : 0 < p) (ha : 0 < a) (hΓ0 : 0 < Γ0) (hħ : 0 < ħ)
    (hKS : c < p ^ 2)
    (hpert : a * (p ^ 2 - c) < 2 * p)
    (hΓ1 : 2 * p * Γ1 = Γ0 * (2 * p + a * (c - p ^ 2)))
    (hτ0 : τ0 * Γ0 = ħ)
    (hτ1 : τ1 * Γ1 = ħ) :
    0 < Γ1 ∧ Γ1 < Γ0 ∧ τ0 < τ1 := by
  have h2p : 0 < 2 * p := by linarith
  have hfac_pos : 0 < 2 * p + a * (c - p ^ 2) := by
    have hrew : 2 * p + a * (c - p ^ 2) = 2 * p - a * (p ^ 2 - c) := by ring
    linarith
  have hΓ1_pos : 0 < Γ1 := by
    have hprod : 0 < 2 * p * Γ1 := by rw [hΓ1]; exact mul_pos hΓ0 hfac_pos
    rcases le_or_gt Γ1 0 with hle | hgt
    · have hnp : 2 * p * Γ1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h2p.le hle
      linarith
    · exact hgt
  have hdiff_neg : a * (c - p ^ 2) < 0 := by
    have hpc : 0 < p ^ 2 - c := sub_pos.mpr hKS
    have hpos : 0 < a * (p ^ 2 - c) := mul_pos ha hpc
    have hrew : a * (c - p ^ 2) = -(a * (p ^ 2 - c)) := by ring
    linarith
  have hΓ1_lt : Γ1 < Γ0 := by
    have hsub : 2 * p * (Γ0 - Γ1) = Γ0 * (a * (p ^ 2 - c)) := by
      linear_combination -hΓ1
    have hpos : 0 < 2 * p * (Γ0 - Γ1) := by
      rw [hsub]
      exact mul_pos hΓ0 (mul_pos ha (sub_pos.mpr hKS))
    rcases le_or_gt (Γ0 - Γ1) 0 with hle | hgt
    · have hnp : 2 * p * (Γ0 - Γ1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h2p.le hle
      linarith
    · linarith
  have hτ0_pos : 0 < τ0 := by
    rcases le_or_gt τ0 0 with hle | hgt
    · have hnp : τ0 * Γ0 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ0.le
      linarith
    · exact hgt
  have hτ_lt : τ0 < τ1 := by
    have hsub : (τ1 - τ0) * Γ1 = τ0 * (Γ0 - Γ1) := by
      linear_combination hτ1 - hτ0
    have hpos : 0 < (τ1 - τ0) * Γ1 := by
      rw [hsub]
      exact mul_pos hτ0_pos (sub_pos.mpr hΓ1_lt)
    rcases le_or_gt (τ1 - τ0) 0 with hle | hgt
    · have hnp : (τ1 - τ0) * Γ1 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ1_pos.le
      linarith
    · linarith
  exact ⟨hΓ1_pos, hΓ1_lt, hτ_lt⟩

end MichelAndMuonOrdered

/-! ## §2. Tau Leptonic Universality & Braaten–Narison–Pich Hadronic Ratio `R_τ` -/

section TauLifetimeOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Braaten–Narison–Pich 3-loop FOPT perturbative series `a + c₂ a² + c₃ a³`. -/
def bnpFopt3 (c2 c3 a : K) : K := a + c2 * a ^ 2 + c3 * a ^ 3

/-- **Tau branching-fraction unitarity and `μ/e` phase-space ordering:**
Under `D = 1 + r + R_τ` with `0 < r < 1` and `0 < R_τ`, `B_e + B_μ + B_had = 1`
(cleared) and `0 < B_μ < B_e`. -/
theorem tau_branching_unitarity_and_ordering (r Rtau D Be Bmu Bhad : K)
    (hr0 : 0 < r) (hr1 : r < 1) (hR : 0 < Rtau)
    (hD : D = 1 + r + Rtau)
    (hBe : D * Be = 1) (hBmu : D * Bmu = r) (hBhad : D * Bhad = Rtau) :
    D * (Be + Bmu + Bhad) = D ∧ 0 < Bmu ∧ Bmu < Be := by
  have hDpos : 0 < D := by linarith
  have hsum : D * (Be + Bmu + Bhad) = D := by
    linear_combination hBe + hBmu + hBhad - hD
  have hBmu_pos : 0 < Bmu := by
    rcases le_or_gt Bmu 0 with hle | hgt
    · have hnp : D * Bmu ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hDpos.le hle
      linarith
    · exact hgt
  have hBmu_lt : Bmu < Be := by
    have hsub : D * (Be - Bmu) = 1 - r := by linear_combination hBe - hBmu
    have hpos : 0 < D * (Be - Bmu) := by rw [hsub]; linarith
    rcases le_or_gt (Be - Bmu) 0 with hle | hgt
    · have hnp : D * (Be - Bmu) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hDpos.le hle
      linarith
    · linarith
  exact ⟨hsum, hBmu_pos, hBmu_lt⟩

/-- **Strict monotonicity of Braaten–Narison–Pich 3-loop FOPT `δ_pert(a_τ)` in `a_τ = α_s(m_τ)/π`:**
Since `c₂ > 0` and `c₃ > 0`, `0 < a₁ < a₂ → bnpFopt3 c₂ c₃ a₁ < bnpFopt3 c₂ c₃ a₂`. -/
theorem tau_hadronic_ratio_fopt_monotone_in_alphas (c2 c3 a1 a2 : K)
    (hc2 : 0 < c2) (hc3 : 0 < c3) (ha1 : 0 < a1) (hlt : a1 < a2) :
    bnpFopt3 c2 c3 a1 < bnpFopt3 c2 c3 a2 := by
  have ha2 : 0 < a2 := lt_trans ha1 hlt
  have hdiff : bnpFopt3 c2 c3 a2 - bnpFopt3 c2 c3 a1 =
      (a2 - a1) * (1 + c2 * (a2 + a1) + c3 * (a2 ^ 2 + a2 * a1 + a1 ^ 2)) := by
    unfold bnpFopt3
    ring
  have hfac : 0 < 1 + c2 * (a2 + a1) + c3 * (a2 ^ 2 + a2 * a1 + a1 ^ 2) := by
    have t1 : 0 < c2 * (a2 + a1) := mul_pos hc2 (by linarith)
    have t2 : 0 < c3 * (a2 ^ 2 + a2 * a1 + a1 ^ 2) := by
      have hq : 0 < a2 ^ 2 + a2 * a1 + a1 ^ 2 := by
        have h1 : 0 < a2 ^ 2 := sq_pos_of_pos ha2
        have h2 : 0 < a2 * a1 := mul_pos ha2 ha1
        have h3 : 0 < a1 ^ 2 := sq_pos_of_pos ha1
        linarith
      exact mul_pos hc3 hq
    linarith
  have hpos : 0 < bnpFopt3 c2 c3 a2 - bnpFopt3 c2 c3 a1 := by
    rw [hdiff]
    exact mul_pos (sub_pos.mpr hlt) hfac
  linarith

/-- **Tau total lifetime strictly decreases as hadronic ratio `R_τ` increases:**
Larger perturbative QCD enhancement `R_τ` strictly shortens `τ_τ = ħ / (Γ_e (1 + r + R_τ))`. -/
theorem tau_lifetime_decreases_with_rtau (Γe r R1 R2 τ1 τ2 ħ : K)
    (hΓe : 0 < Γe) (hr : 0 < r) (hR1 : 0 < R1) (hRlt : R1 < R2) (hħ : 0 < ħ)
    (hτ1 : τ1 * (Γe * (1 + r + R1)) = ħ)
    (hτ2 : τ2 * (Γe * (1 + r + R2)) = ħ) :
    0 < τ2 ∧ τ2 < τ1 := by
  have hD1 : 0 < Γe * (1 + r + R1) := mul_pos hΓe (by linarith)
  have hD2 : 0 < Γe * (1 + r + R2) := mul_pos hΓe (by linarith)
  have hτ2_pos : 0 < τ2 := by
    rcases le_or_gt τ2 0 with hle | hgt
    · have hnp : τ2 * (Γe * (1 + r + R2)) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hD2.le
      linarith
    · exact hgt
  have hlt : τ2 < τ1 := by
    have hsub : (τ1 - τ2) * (Γe * (1 + r + R1)) = τ2 * (Γe * (R2 - R1)) := by
      linear_combination hτ1 - hτ2
    have hpos : 0 < (τ1 - τ2) * (Γe * (1 + r + R1)) := by
      rw [hsub]
      exact mul_pos hτ2_pos (mul_pos hΓe (sub_pos.mpr hRlt))
    rcases le_or_gt (τ1 - τ2) 0 with hle | hgt
    · have hnp : (τ1 - τ2) * (Γe * (1 + r + R1)) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hD1.le
      linarith
    · linarith
  exact ⟨hτ2_pos, hlt⟩

/-- **Exact `N_c = 3` QCD + EW enhancement lower bound on `R_τ`:**
For `N_c = 3`, `S_EW > 1`, `V_row > 0`, and `δ > 0`, `3 * V_row < 3 * S_EW * V_row * (1 + δ)`. -/
theorem tau_hadronic_ratio_exceeds_nc_tree (Sew Vrow δ : K)
    (hS : 1 < Sew) (hV : 0 < Vrow) (hδ : 0 < δ) :
    3 * Vrow < 3 * Sew * Vrow * (1 + δ) := by
  have hprod : 1 < Sew * (1 + δ) := by
    have h1 : Sew * 1 < Sew * (1 + δ) := mul_lt_mul_of_pos_left (by linarith) (by linarith)
    linarith
  have h3V : 0 < 3 * Vrow := by linarith
  have hmul : (3 * Vrow) * 1 < (3 * Vrow) * (Sew * (1 + δ)) := mul_lt_mul_of_pos_left hprod h3V
  have hrew : (3 * Vrow) * (Sew * (1 + δ)) = 3 * Sew * Vrow * (1 + δ) := by ring
  linarith

end TauLifetimeOrdered

/-! ## §3. Erler–Ramsey-Musolf Low-Energy `sin²θ_W(Q²)` Running (`M_Z → 0`) -/

section WeinbergRunningRing

variable {R : Type*} [CommRing R]

/-- **Exact cleared-denominator γ–Z mixing fixed points `λ₁ = (∑ N_c Q_f T_3f) / (2 ∑ N_c Q_f²)`:**
Proves over any commutative ring `R` (using scaled integers `6 Q_f`, `2 T_3f` to stay division-free):
1. Charged lepton (`Q = -1, T_3 = -1/2, N_c = 1`): `λ_lep = 1/4` (`4 * num = 1 * den`).
2. Up-type quark (`Q = 2/3, T_3 = 1/2, N_c = 3`): `λ_u = 3/8` (`8 * num = 3 * den`).
3. Down-type quark (`Q = -1/3, T_3 = -1/2, N_c = 3`): `λ_d = 3/4` (`4 * num = 3 * den`).
4. Complete SM generation (`e, u, d`): `λ_gen = 3/8` (exact `SU(5)` GUT Weinberg angle!).
5. Five light quarks below `M_Z` (`u, c, d, s, b`): `λ_5q = 21/44` (`44 * num = 21 * den`). -/
theorem weinberg_running_fixed_points_exact :
    -- Using exact cleared integers: num = 6 * ∑ N_c Q_f T_3f, den = 12 * ∑ N_c Q_f² (so λ₁ = num / den)
    let numLep : R := 3        -- 6 * (1 * (-1) * (-1/2)) = 3
    let denLep : R := 12       -- 12 * (1 * 1) = 12
    let numU : R := 6          -- 6 * (3 * (2/3) * (1/2)) = 6
    let denU : R := 16         -- 12 * (3 * 4/9) = 16
    let numD : R := 3          -- 6 * (3 * (-1/3) * (-1/2)) = 3
    let denD : R := 4          -- 12 * (3 * 1/9) = 4
    let numGen : R := numLep + numU + numD
    let denGen : R := denLep + denU + denD
    let num5q : R := 2 * numU + 3 * numD
    let den5q : R := 2 * denU + 3 * denD
    4 * numLep = 1 * denLep ∧
    8 * numU = 3 * denU ∧
    4 * numD = 3 * denD ∧
    8 * numGen = 3 * denGen ∧
    44 * num5q = 21 * den5q := by
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **Exact convex running identity for 1-loop Erler–Ramsey-Musolf `sin²θ_W(μ)`:**
If `s_low = s_high * (1 - Δα) + λ₁ * Δα`, then `s_low - s_high = (λ₁ - s_high) * Δα`
and `λ₁ - s_low = (λ₁ - s_high) * (1 - Δα)`. -/
theorem weinberg_running_exact_convex_identity (sHigh sLow lam dAlpha : R)
    (h : sLow = sHigh * (1 - dAlpha) + lam * dAlpha) :
    sLow - sHigh = (lam - sHigh) * dAlpha ∧
    lam - sLow = (lam - sHigh) * (1 - dAlpha) := by
  refine ⟨by linear_combination h, by linear_combination -h⟩

end WeinbergRunningRing

section WeinbergRunningOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Calculus-free strict infrared increase of `sin²θ_W(Q²)` from `M_Z` to `Q = 0`:**
Whenever `s_high < λ₁` and `0 < Δα < 1`, the infrared value `s_low` satisfies
`s_high < s_low < λ₁` (monotonically increasing toward the IR without crossing `λ₁`). -/
theorem weinberg_running_strictly_increases_toward_ir (sHigh sLow lam dAlpha : K)
    (hsl : sHigh < lam) (hd0 : 0 < dAlpha) (hd1 : dAlpha < 1)
    (h : sLow = sHigh * (1 - dAlpha) + lam * dAlpha) :
    sHigh < sLow ∧ sLow < lam := by
  have hid := weinberg_running_exact_convex_identity sHigh sLow lam dAlpha h
  have h1 : 0 < sLow - sHigh := by
    rw [hid.1]
    exact mul_pos (sub_pos.mpr hsl) hd0
  have h2 : 0 < lam - sLow := by
    rw [hid.2]
    exact mul_pos (sub_pos.mpr hsl) (sub_pos.mpr hd1)
  exact ⟨by linarith, by linarith⟩

/-- **Combined leptonic (`λ = 1/4`) + 5-quark (`λ = 21/44`) running shift is strictly positive:**
In cleared integer form `44 * Δs² = 11 * (1 - 4 s_Z) * Δα_lep + (21 - 44 s_Z) * Δα_had`,
strictly positive for every `s_Z < 1/4` and `Δα_lep > 0, Δα_had > 0`. -/
theorem weinberg_running_threshold_sum_positive (sZ dLep dHad ds : K)
    (hsZ : 4 * sZ < 1) (hL : 0 < dLep) (hH : 0 < dHad)
    (hds : 44 * ds = 11 * (1 - 4 * sZ) * dLep + (21 - 44 * sZ) * dHad) :
    0 < ds := by
  have h1 : 0 < 1 - 4 * sZ := by linarith
  have h2 : 0 < 21 - 44 * sZ := by linarith
  have ht1 : 0 < 11 * (1 - 4 * sZ) * dLep := mul_pos (by linarith) hL
  have ht2 : 0 < (21 - 44 * sZ) * dHad := mul_pos h2 hH
  linarith

end WeinbergRunningOrdered

/-! ## §4. Low-Energy Weak Charges `Q_W(p)`, `Q_W(Z, N)`, `Q_W(e)` -/

section WeakChargesRing

variable {R : Type*} [CommRing R]

/-- Tree-level weak charge of a nucleus `(Z, N)`: `Q_W(Z, N) = Z (1 - 4 s²) - N`. -/
def weakChargeNucleusTree (Z N s2 : R) : R := Z * (1 - 4 * s2) - N

/-- Tree-level proton weak charge `Q_W(p) = 1 - 4 s²`. -/
def weakChargeProtonTree (s2 : R) : R := 1 - 4 * s2

/-- Tree-level electron weak charge `Q_W(e) = -1 + 4 s²`. -/
def weakChargeElectronTree (s2 : R) : R := -1 + 4 * s2

/-- **Exact quark-to-nucleus weak-charge unification (`[CommRing R]`):**
Under cleared tree quark couplings `6 C_1u = -3 + 8 s²` and `6 C_1d = 3 - 4 s²`,
`-6 * 2 * ((2 Z + N) C_1u + (Z + 2 N) C_1d) = 6 * (Z (1 - 4 s²) - N)` identically. -/
theorem weak_charge_nucleus_quark_decomposition (Z N s2 C1u C1d : R)
    (hu : 6 * C1u = -3 + 8 * s2)
    (hd : 6 * C1d = 3 - 4 * s2) :
    6 * (-2 * ((2 * Z + N) * C1u + (Z + 2 * N) * C1d)) =
      6 * weakChargeNucleusTree Z N s2 := by
  unfold weakChargeNucleusTree
  linear_combination -2 * (2 * Z + N) * hu - 2 * (Z + 2 * N) * hd

/-- **Exact proton–electron mirror identity & specialization of nuclear weak charge:** -/
theorem weak_charge_proton_electron_mirror (s2 : R) :
    weakChargeProtonTree s2 + weakChargeElectronTree s2 = 0 ∧
    weakChargeNucleusTree 1 0 s2 = weakChargeProtonTree s2 ∧
    weakChargeNucleusTree 0 1 s2 = -1 := by
  unfold weakChargeProtonTree weakChargeElectronTree weakChargeNucleusTree
  refine ⟨by ring, by ring, by ring⟩

end WeakChargesRing

section WeakChargesOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Opposite signs of proton and electron weak charges for `s² < 1/4`:** -/
theorem weak_charge_proton_pos_electron_neg (s2 : K) (hs : 4 * s2 < 1) :
    0 < weakChargeProtonTree s2 ∧ weakChargeElectronTree s2 < 0 := by
  unfold weakChargeProtonTree weakChargeElectronTree
  exact ⟨by linarith, by linarith⟩

/-- **Infrared running of `sin²θ_W` strictly suppresses the tree proton weak charge:**
For `s₁ < s₂`, `Q_W^tree(p, s₂) < Q_W^tree(p, s₁)` with exact slope `-4`. -/
theorem weak_charge_proton_decreases_with_s2 (s1 s2 : K) (hlt : s1 < s2) :
    weakChargeProtonTree s2 < weakChargeProtonTree s1 := by
  unfold weakChargeProtonTree
  linarith

/-- **Strict negativity and quantitative window for `¹³³Cs` (`Z = 55, N = 78`) weak charge:**
For any `0 < s² < 1/4`, `-78 < Q_W^tree(¹³³Cs) < -23`; and on the physical low-energy window
`23 / 100 < s² < 1/4` (cleared: `23 < 100 s² ∧ 4 s² < 1`), `-78 < Q_W^tree(¹³³Cs) < -73.6`. -/
theorem weak_charge_cs133_bounds (s2 : K) (hlo : 23 < 100 * s2) (hhi : 4 * s2 < 1) :
    -78 < weakChargeNucleusTree 55 78 s2 ∧
    10 * weakChargeNucleusTree 55 78 s2 < -736 := by
  unfold weakChargeNucleusTree
  exact ⟨by linarith, by linarith⟩

end WeakChargesOrdered

/-! ## §5. Unified Wave-6 Conditional Bridge Carrier (`§3b-cond`, NO global instance) -/

section UnifiedWave6Bridge

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Conditional Wave-6 Bridge Carrier (`§3b-cond`, NO global instance):**
Bundles Michel phase-space, Kinoshita–Sirlin 1-loop QED width reduction, tau branching
unitarity, infrared `sin²θ_W` running, and proton/electron weak charges over an ordered ring `K`. -/
class Wave6WeakRunningAndTauModel
    (x p a c Γ0 Γ1 τ0 τ1 ħ r Rtau D Be Bmu Bhad sZ dLep dHad ds s0 : K) : Prop where
  x_pos : 0 < x
  x_lt_eighth : 8 * x < 1
  p_pos : 0 < p
  a_pos : 0 < a
  Γ0_pos : 0 < Γ0
  ħ_pos : 0 < ħ
  ks_sign : c < p ^ 2
  ks_pert : a * (p ^ 2 - c) < 2 * p
  Γ1_eq : 2 * p * Γ1 = Γ0 * (2 * p + a * (c - p ^ 2))
  τ0_eq : τ0 * Γ0 = ħ
  τ1_eq : τ1 * Γ1 = ħ
  r_pos : 0 < r
  r_lt_one : r < 1
  Rtau_pos : 0 < Rtau
  D_eq : D = 1 + r + Rtau
  Be_eq : D * Be = 1
  Bmu_eq : D * Bmu = r
  Bhad_eq : D * Bhad = Rtau
  sZ_lt_quarter : 4 * sZ < 1
  dLep_pos : 0 < dLep
  dHad_pos : 0 < dHad
  ds_eq : 44 * ds = 11 * (1 - 4 * sZ) * dLep + (21 - 44 * sZ) * dHad
  s0_eq : s0 = sZ + ds
  s0_lt_quarter : 4 * s0 < 1

/-- **Unified Wave-6 Consequences (`Wave6WeakRunningAndTauModel`):**
Every model satisfying `Wave6WeakRunningAndTauModel` obeys:
1. `0 < michelPoly x < 1` (Michel phase-space unit-interval positivity),
2. `0 < Γ_1L < Γ_0 ∧ τ_0 < τ_1L` (Kinoshita–Sirlin width reduction & lifetime enhancement),
3. `0 < B_μ < B_e` (tau leptonic phase-space ordering),
4. `s_Z < s_0` (strict infrared increase of `sin²θ_W`),
5. `0 < Q_W^tree(p, s_0) < Q_W^tree(p, s_Z)` and `Q_W^tree(e, s_0) < 0`
   (IR suppression of proton weak charge & electron/proton sign opposition). -/
theorem wave6_weak_running_and_tau_consequences
    (x p a c Γ0 Γ1 τ0 τ1 ħ r Rtau D Be Bmu Bhad sZ dLep dHad ds s0 : K)
    [h : Wave6WeakRunningAndTauModel
      x p a c Γ0 Γ1 τ0 τ1 ħ r Rtau D Be Bmu Bhad sZ dLep dHad ds s0] :
    (0 < michelPoly x ∧ michelPoly x < 1) ∧
    (0 < Γ1 ∧ Γ1 < Γ0 ∧ τ0 < τ1) ∧
    (0 < Bmu ∧ Bmu < Be) ∧
    sZ < s0 ∧
    (0 < weakChargeProtonTree s0 ∧
      weakChargeProtonTree s0 < weakChargeProtonTree sZ ∧
      weakChargeElectronTree s0 < 0) := by
  have hM := michel_poly_positive_below_eighth x h.x_pos h.x_lt_eighth
  have hKS := kinoshita_sirlin_reduces_muon_width p a c Γ0 Γ1 τ0 τ1 ħ
    h.p_pos h.a_pos h.Γ0_pos h.ħ_pos h.ks_sign h.ks_pert h.Γ1_eq h.τ0_eq h.τ1_eq
  have hTau := tau_branching_unitarity_and_ordering r Rtau D Be Bmu Bhad
    h.r_pos h.r_lt_one h.Rtau_pos h.D_eq h.Be_eq h.Bmu_eq h.Bhad_eq
  have hds : 0 < ds := weinberg_running_threshold_sum_positive sZ dLep dHad ds
    h.sZ_lt_quarter h.dLep_pos h.dHad_pos h.ds_eq
  have hs_inc : sZ < s0 := by linarith [h.s0_eq]
  have hQW := weak_charge_proton_pos_electron_neg s0 h.s0_lt_quarter
  have hQW_dec := weak_charge_proton_decreases_with_s2 sZ s0 hs_inc
  exact ⟨hM, hKS, ⟨hTau.2.1, hTau.2.2⟩, hs_inc, ⟨hQW.1, hQW_dec, hQW.2⟩⟩

end UnifiedWave6Bridge

end QOU.StandardModel.WeakRunningAndTauLifetimeBridge
