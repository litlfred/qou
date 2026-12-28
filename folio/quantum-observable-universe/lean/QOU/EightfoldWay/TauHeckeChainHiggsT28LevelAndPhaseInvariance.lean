import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Muon-Anchored `m_τ` Hecke Chain & Bend Exclusions, Higgs `T(2, 8)` Level Gate, and `δ_CP` Phase Invariance (`Stage T2`)

Division-free commutative-ring and strict-ordered-ring theorems addressing four Wave-12C Eightfold
Way (`qou-8lxd`) derivation-gap beans (`qou-se9w`, `qou-pvu4`, `qou-pgzo`, `qou-hjs8`) under strict
`NO FITTING, EXCEPT CAL-1/2/3`:

1. **Section 1 — `qou-se9w` & `qou-pvu4`: Muon-Anchored Hecke-Energy Chain, Universal `H_2(q)`
   Character Bend Strip `1 < χ_5² / (χ_3 χ_7) < 25 / 21`, & `[CommRing R]` Log-Convexity Exclusion.**
   * Formalises (`muon_anchored_tau_hecke_chain_cleared`) the division-free telescoping from the
     cleared figure-eight muon relation `(1 - q⁻¹)² m_μ = Vol(4₁) m_e` and dimensionless Hecke
     dressing `d_F m_τ = n_F m_μ` to `d_F (1 - q⁻¹)² m_τ = n_F Vol(4₁) m_e` and
     `d_F (q - 1)² m_τ = q² n_F Vol(4₁) m_e`, plus scale homogeneity of `d_F m_τ - n_F m_μ`.
   * Proves (`h2_lepton_bend_strip_and_chebyshev_exact`, `h2_lepton_character_bend_lt_25_over_21`)
     over `[CommRing R]` / `[IsStrictOrderedRing R]` (where `q(x) > 1` varies locally across
     spacetime patches and `q_0` is our local ambient patch benchmark) that the odd-torus `H_2(q)`
     characters `χ_n = q^n - q⁻^n` (`n = 3, 5, 7`) satisfy:
     - Chebyshev recurrence `χ_7 - (q² + q⁻²) χ_5 + χ_3 = 0`;
     - Exact lower bend identity `χ_5² - χ_3 χ_7 = (q² - q⁻²)² > 0`;
     - Exact upper bend-ceiling identity
       `25 χ_3 χ_7 - 21 χ_5² = (q - q⁻¹)⁴ (4 (q - q⁻¹)⁶ + 40 (q - q⁻¹)⁴ + 140 (q - q⁻¹)² + 175) > 0`,
       trapping `χ_5² / (χ_3 χ_7)` strictly inside `(1, 25 / 21)` for every `q(x) > 1`.
   * Lifts (`two_mode_log_convexity_commring_exclusion`) two-mode geometric log-convexity from
     fields to `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` via the exact Lagrange square
     `x(w) x(w + 4) - x(w + 2)² = c d g^w u^w (g² - u²)² ≥ 0`, and isolates zero-carrier
     `TauHeckeEnergyFactorPremise` (`selected = "none"`).

2. **Section 2 — `qou-pgzo`: Two-Strand `T(2, 7)` vs `T(2, 8)` vs `4₁` Dichotomy & Quartic /
   Reshetikhin–Turaev Level-Selection Underdetermination.**
   * Proves (`two_strand_t27_t28_and_fig8_dichotomy`) the component counts, Seifert Euler
     characteristics `2 - n`, shared Seifert genus `g = 3` of `T(2, 7)` (1-component knot) and
     `T(2, 8)` (2-component link, `lk = 4`), and the mirror-linking self-conjugacy incompatibility
     across `{T(2, 6), T(2, 7), T(2, 8), 4₁}` (zero candidates satisfy both `components = 2` and
     `-lk = lk`).
   * Proves (`higgs_quartic_and_trace_ratio_underdetermined`) over `[CommRing R]` /
     `[IsStrictOrderedRing R]` that tree-level `(g₂² + g₁²) m_W² = g₂² m_Z²` is completely
     independent of the quartic self-coupling `λ` while `g₂² m_H² = 8 λ m_W²` varies strictly
     monotonically with `λ`, and `2 P_4(h) - 2 P_2(h) = h² (4 + h²) > 0`, isolating zero-carrier
     `HiggsT28LevelSelectionPremise` (`selected = "none"`).

3. **Section 3 — `qou-hjs8`: Division-Free `R[i]` Proof of `δ_CP` Phase-Rotation Invariance &
   Separation of Crossing-Energy Asymmetry from Bar-Even `e⁺/e⁻` Mass Equality.**
   * Constructs `GaussPair R` (`a + i b ∈ R × R` over `[CommRing R]`, zero complex-analysis imports)
     and proves (`crossing_discriminant_gauss_phase_invariant`) that for any `r · r⁻¹ = 1` and unit
     phase `c² + s² = 1`, `q_θ = (r c, r s)` and `q_θ⁻¹ = (r⁻¹ c, -r⁻¹ s)` satisfy `q_θ · q_θ⁻¹ = 1`,
     positive-braid squared moduli `|n q_θ|² = (n r)²` and `|-n q_θ⁻¹|² = (n r⁻¹)²` as well as
     cleared discriminant `(r² + 1)(n r - n r⁻¹) = (r² - 1)(n r + n r⁻¹)` are **identically
     independent of `(c, s)`**, and mixed-sign `(n₊, n₋)` braid squared-modulus asymmetry
     `|S_c(H)|² - |S_c(H^σ)|² = (n₊² - n₋²)(r² - r⁻²)` cancels `(c, s)` identically.
   * Proves (`topological_mass_equality_iff_rho_bar_even`) that `m₊ = m₋ ↔ ρ(q) = ρ(q⁻¹)` when the
     geometric prefactor is mirror-invariant, isolating `BarEvenMassFactorAndCpReadingPremise`
     (`selected = "none"`).
-/

namespace QOU.EightfoldWay.TauHeckeChainHiggsT28LevelAndPhaseInvariance

/-! ## Section 1: `qou-se9w` & `qou-pvu4` — Muon-Anchored Chain & `H_2` Bend Exclusions -/

/-- **Division-Free Muon-Anchored Hecke-Energy Chain (`qou-se9w`).**
Given `q · q⁻¹ = 1`, the cleared figure-eight muon relation `(1 - q⁻¹)² m_μ = Vol(4₁) m_e`, and a
cleared dimensionless Hecke-energy dressing `d_F m_τ = n_F m_μ`, the electron-to-tau relation
telescopes cleanly in both `1 - q⁻¹` and `q - 1` forms, and the anchored residual scales
homogeneously. -/
theorem muon_anchored_tau_hecke_chain_cleared
    {R : Type*} [CommRing R]
    {q qi v41 mE mMu mTau nF dF : R}
    (hq : q * qi = 1)
    (hmu : (1 - qi) ^ 2 * mMu = v41 * mE)
    (htau : dF * mTau = nF * mMu) :
    dF * (1 - qi) ^ 2 * mTau = nF * v41 * mE ∧
      dF * (q - 1) ^ 2 * mTau = q ^ 2 * nF * v41 * mE ∧
      (∀ c : R, dF * (c * mTau) - nF * (c * mMu) = c * (dF * mTau - nF * mMu) ∧
        dF * (c * mTau) - nF * (c * mMu) = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (1 - qi) ^ 2 * htau + nF * hmu
  · linear_combination
      dF * mTau * (2 * q - q * qi - 1) * hq + q ^ 2 * (1 - qi) ^ 2 * htau + q ^ 2 * nF * hmu
  · intro c
    have hscale : dF * (c * mTau) - nF * (c * mMu) = c * (dF * mTau - nF * mMu) := by ring
    refine ⟨hscale, ?_⟩
    rw [hscale, htau, sub_self, mul_zero]

/-- **Exact Chebyshev & Universal Bend-Strip Polynomial Identities on `H_2(R, q)` (`qou-se9w`, `qou-pvu4`).**
For odd-torus `H_2(q)` characters `χ_n = q^n - q⁻^n` (`n = 3, 5, 7`) with `q · q⁻¹ = 1` and
`h = q - q⁻¹`:
1. `χ_7 - (q² + q⁻²) χ_5 + χ_3 = 0`;
2. `χ_5² - χ_3 χ_7 = (q² - q⁻²)²`;
3. `25 χ_3 χ_7 - 21 χ_5² = h⁴ (4 h⁶ + 40 h⁴ + 140 h² + 175)`. -/
theorem h2_lepton_bend_strip_and_chebyshev_exact
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    let chi3 := q ^ 3 - qi ^ 3
    let chi5 := q ^ 5 - qi ^ 5
    let chi7 := q ^ 7 - qi ^ 7
    let h := q - qi
    chi7 - (q ^ 2 + qi ^ 2) * chi5 + chi3 = 0 ∧
      chi5 ^ 2 - chi3 * chi7 = (q ^ 2 - qi ^ 2) ^ 2 ∧
      25 * chi3 * chi7 - 21 * chi5 ^ 2 =
        h ^ 4 * (4 * h ^ 6 + 40 * h ^ 4 + 140 * h ^ 2 + 175) := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (-q ^ 4 * qi - q ^ 3 + q * qi ^ 4 + qi ^ 3) * hq
  · linear_combination
      (q ^ 6 * qi ^ 2 + q ^ 5 * qi - 2 * q ^ 4 * qi ^ 4 + q ^ 4 - 2 * q ^ 3 * qi ^ 3 +
        q ^ 2 * qi ^ 6 - 2 * q ^ 2 * qi ^ 2 + q * qi ^ 5 + qi ^ 4) * hq
  · linear_combination
      (40 * q ^ 8 - 180 * q ^ 7 * qi + 455 * q ^ 6 * qi ^ 2 + 140 * q ^ 6 -
        840 * q ^ 5 * qi ^ 3 - 665 * q ^ 5 * qi + 1050 * q ^ 4 * qi ^ 4 +
        1400 * q ^ 4 * qi ^ 2 + 175 * q ^ 4 - 840 * q ^ 3 * qi ^ 5 -
        1750 * q ^ 3 * qi ^ 3 - 700 * q ^ 3 * qi + 455 * q ^ 2 * qi ^ 6 +
        1400 * q ^ 2 * qi ^ 4 + 1050 * q ^ 2 * qi ^ 2 - 180 * q * qi ^ 7 -
        665 * q * qi ^ 5 - 700 * q * qi ^ 3 + 40 * qi ^ 8 + 140 * qi ^ 6 +
        175 * qi ^ 4) * hq

/-- **Universal Rational Bend Strip `1 < χ_5² / (χ_3 χ_7) < 25 / 21` for All `1 < q` (`qou-se9w`, `qou-pvu4`).**
Over any strict ordered commutative ring with `q · q⁻¹ = 1` and `1 < q`, the odd-torus `H_2(q)`
characters satisfy `0 < χ_3 < χ_5 < χ_7` and `21 χ_3 χ_7 < 21 χ_5² < 25 χ_3 χ_7`. -/
theorem h2_lepton_character_bend_lt_25_over_21
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) :
    0 < q ^ 3 - qi ^ 3 ∧
      q ^ 3 - qi ^ 3 < q ^ 5 - qi ^ 5 ∧
      q ^ 5 - qi ^ 5 < q ^ 7 - qi ^ 7 ∧
      (q ^ 3 - qi ^ 3) * (q ^ 7 - qi ^ 7) < (q ^ 5 - qi ^ 5) ^ 2 ∧
      21 * (q ^ 5 - qi ^ 5) ^ 2 < 25 * (q ^ 3 - qi ^ 3) * (q ^ 7 - qi ^ 7) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_mul_pos_right (by rw [hq]; exact h1) hq_pos.le
  have hqi_lt1 : qi < 1 := by
    have hsub : q * (1 - qi) = q - 1 := by linear_combination -hq
    have hpos : 0 < 1 - qi := pos_of_mul_pos_right (by rw [hsub]; linarith) hq_pos.le
    exact sub_pos.mp hpos
  have hh_pos : 0 < q - qi := by linarith
  have hpow_gt1 : ∀ n : Nat, 1 < q ^ (n + 1) := by
    intro n
    induction n with
    | zero => simpa using hq_gt1
    | succ k ih =>
      rw [pow_succ]
      have hm : 1 * 1 < q ^ (k + 1) * q :=
        mul_lt_mul ih (le_of_lt hq_gt1) h1 (le_of_lt (lt_trans h1 ih))
      simpa only [mul_one] using hm
  have hq2_gt1 : 1 < q ^ 2 := hpow_gt1 1
  have hq3_gt1 : 1 < q ^ 3 := hpow_gt1 2
  have hq2_qi2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; norm_num
  have hq3_qi3 : q ^ 3 * qi ^ 3 = 1 := by
    calc q ^ 3 * qi ^ 3 = (q * qi) ^ 3 := by ring
      _ = 1 := by rw [hq]; norm_num
  have hqi2_lt1 : qi ^ 2 < 1 := by
    have hs : q ^ 2 * (1 - qi ^ 2) = q ^ 2 - 1 := by linear_combination -hq2_qi2
    exact sub_pos.mp (pos_of_mul_pos_right (by rw [hs]; linarith) (le_of_lt (lt_trans h1 hq2_gt1)))
  have hqi3_lt1 : qi ^ 3 < 1 := by
    have hs : q ^ 3 * (1 - qi ^ 3) = q ^ 3 - 1 := by linear_combination -hq3_qi3
    exact sub_pos.mp (pos_of_mul_pos_right (by rw [hs]; linarith) (le_of_lt (lt_trans h1 hq3_gt1)))
  have hchi3_pos : 0 < q ^ 3 - qi ^ 3 := by linarith
  have hdiff53 : (q ^ 5 - qi ^ 5) - (q ^ 3 - qi ^ 3) =
      (q ^ 2 - 1) * q ^ 3 + (1 - qi ^ 2) * qi ^ 3 := by ring
  have hchi3_lt5 : q ^ 3 - qi ^ 3 < q ^ 5 - qi ^ 5 := by
    have hp1 : 0 < (q ^ 2 - 1) * q ^ 3 := mul_pos (by linarith) (pow_pos hq_pos 3)
    have hp2 : 0 < (1 - qi ^ 2) * qi ^ 3 := mul_pos (by linarith) (pow_pos hqi_pos 3)
    linarith
  have hdiff75 : (q ^ 7 - qi ^ 7) - (q ^ 5 - qi ^ 5) =
      (q ^ 2 - 1) * q ^ 5 + (1 - qi ^ 2) * qi ^ 5 := by ring
  have hchi5_lt7 : q ^ 5 - qi ^ 5 < q ^ 7 - qi ^ 7 := by
    have hp1 : 0 < (q ^ 2 - 1) * q ^ 5 := mul_pos (by linarith) (pow_pos hq_pos 5)
    have hp2 : 0 < (1 - qi ^ 2) * qi ^ 5 := mul_pos (by linarith) (pow_pos hqi_pos 5)
    linarith
  obtain ⟨_, hlow_eq, hhigh_eq⟩ := h2_lepton_bend_strip_and_chebyshev_exact hq
  have hbend_gt1 : (q ^ 3 - qi ^ 3) * (q ^ 7 - qi ^ 7) < (q ^ 5 - qi ^ 5) ^ 2 := by
    have hq2m_pos : 0 < q ^ 2 - qi ^ 2 := by linarith
    have hsq_pos : 0 < (q ^ 2 - qi ^ 2) ^ 2 := pow_pos hq2m_pos 2
    linarith
  have hbend_lt : 21 * (q ^ 5 - qi ^ 5) ^ 2 < 25 * (q ^ 3 - qi ^ 3) * (q ^ 7 - qi ^ 7) := by
    have hh4_pos : 0 < (q - qi) ^ 4 := pow_pos hh_pos 4
    have hh6_nn : 0 ≤ (q - qi) ^ 6 := le_of_lt (pow_pos hh_pos 6)
    have hh4_nn : 0 ≤ (q - qi) ^ 4 := le_of_lt hh4_pos
    have hh2_nn : 0 ≤ (q - qi) ^ 2 := le_of_lt (pow_pos hh_pos 2)
    have hpoly_pos :
        0 < 4 * (q - qi) ^ 6 + 40 * (q - qi) ^ 4 + 140 * (q - qi) ^ 2 + 175 := by
      linarith
    have hprod_pos :
        0 < (q - qi) ^ 4 * (4 * (q - qi) ^ 6 + 40 * (q - qi) ^ 4 + 140 * (q - qi) ^ 2 + 175) :=
      mul_pos hh4_pos hpoly_pos
    linarith
  exact ⟨hchi3_pos, hchi3_lt5, hchi5_lt7, hbend_gt1, hbend_lt⟩

/-- **Stage-`T2` `[CommRing R]` Positive Two-Mode Log-Convexity Exclusion (`qou-pvu4`).**
Lifts `twoMode_log_convex` from fields to any strict ordered commutative ring `R`: every two-mode
sum `x(w) = c · g^w + d · u^w` (`c, d ≥ 0`, `g, u > 0`) satisfies
`x(w + 2)² ≤ x(w) · x(w + 4)`, so no such sum can realise a strictly log-concave triple
`x(w) · x(w + 4) < x(w + 2)²`. -/
theorem two_mode_log_convexity_commring_exclusion
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c d g u : R) (hc : 0 ≤ c) (hd : 0 ≤ d) (hg : 0 < g) (hu : 0 < u) (w : Nat) :
    (c * g ^ w + d * u ^ w) * (c * g ^ (w + 4) + d * u ^ (w + 4)) -
        (c * g ^ (w + 2) + d * u ^ (w + 2)) ^ 2 =
      c * d * g ^ w * u ^ w * (g ^ 2 - u ^ 2) ^ 2 ∧
    (c * g ^ (w + 2) + d * u ^ (w + 2)) ^ 2 ≤
      (c * g ^ w + d * u ^ w) * (c * g ^ (w + 4) + d * u ^ (w + 4)) := by
  have hkey :
      (c * g ^ w + d * u ^ w) * (c * g ^ (w + 4) + d * u ^ (w + 4)) -
          (c * g ^ (w + 2) + d * u ^ (w + 2)) ^ 2 =
        c * d * g ^ w * u ^ w * (g ^ 2 - u ^ 2) ^ 2 := by
    simp only [pow_add]
    ring
  have hnn : 0 ≤ c * d * g ^ w * u ^ w * (g ^ 2 - u ^ 2) ^ 2 :=
    mul_nonneg
      (mul_nonneg (mul_nonneg (mul_nonneg hc hd) (le_of_lt (pow_pos hg w)))
        (le_of_lt (pow_pos hu w)))
      (sq_nonneg _)
  exact ⟨hkey, by linarith⟩

/-- Zero-carrier open premise for a derived higher-strand / binding-subtracted dimensionless
Hecke-energy factor `F_τ = n_F / d_F` closing `m_τ = m_μ F_τ` (`qou-se9w`, `qou-pvu4`,
`selected = "none"`). -/
class TauHeckeEnergyFactorPremise (R : Type*) [CommRing R] where
  numeratorF : R
  denominatorF : R
  strandRank : Nat
  higher_strand : 3 ≤ strandRank

/-! ## Section 2: `qou-pgzo` — Higgs `T(2, 7)` / `T(2, 8)` / `4₁` Dichotomy & Level Gate -/

/-- Number of link components of the 2-strand torus closure `T(2, n)` (`1` for odd `n`, `2` for even `n`). -/
def twoStrandComponents (n : Nat) : Nat :=
  if n % 2 == 0 then 2 else 1

/-- Canonical 2-strand Seifert-surface Euler characteristic `χ(T(2, n)) = 2 - n`. -/
def twoStrandSeifertEuler (n : Nat) : Int :=
  2 - (n : Int)

/-- Canonical 2-strand Seifert genus `g(T(2, n)) = (n - 1) / 2` (`2 - 2g - c = 2 - n` for `n ≥ 1`). -/
def twoStrandSeifertGenus (n : Nat) : Nat :=
  (n - 1) / 2

/-- **Two-Strand `T(2, 7)` Knot vs `T(2, 8)` Link vs `4₁` Self-Conjugacy Dichotomy (`qou-pgzo`).**
`T(2, 7)` (`1` component) and `T(2, 8)` (`2` components, `lk = 4`) share Seifert genus `g = 3`,
satisfy `2 - 2g - c = χ_Seifert`, and across `{T(2, 6) (2, lk=3), T(2, 7) (1, lk=0),
T(2, 8) (2, lk=4), 4₁ (1, lk=0)}` no candidate satisfies both `components = 2` (boson component
rule) and `-lk = lk` (mirror self-conjugacy). -/
theorem two_strand_t27_t28_and_fig8_dichotomy :
    twoStrandComponents 7 = 1 ∧
      twoStrandComponents 8 = 2 ∧
      twoStrandSeifertGenus 7 = 3 ∧
      twoStrandSeifertGenus 8 = 3 ∧
      2 - 2 * (twoStrandSeifertGenus 7 : Int) - (twoStrandComponents 7 : Int) =
        twoStrandSeifertEuler 7 ∧
      2 - 2 * (twoStrandSeifertGenus 8 : Int) - (twoStrandComponents 8 : Int) =
        twoStrandSeifertEuler 8 ∧
      ¬ (2 = 2 ∧ (-(3 : Int) = 3)) ∧
      ¬ (1 = 2 ∧ (-(0 : Int) = 0)) ∧
      ¬ (2 = 2 ∧ (-(4 : Int) = 4)) := by
  decide

/-- **Tree-Level Quartic Self-Coupling & `T(2, 8) / T(2, 4)` Trace-Ratio Underdetermination (`qou-pgzo`).**
1. From `4 m_W² = g₂² v²`, `4 m_Z² = (g₂² + g₁²) v²`, and `m_H² = 2 λ v²`, the gauge ratio
   `(g₂² + g₁²) m_W² = g₂² m_Z²` holds identically for all `λ`, while `g₂² m_H² = 8 λ m_W²`, and
   `λ₁ < λ₂` with `0 < v²` strictly separates `2 λ₁ v² < 2 λ₂ v²` at identical `(m_W², m_Z²)`;
2. For `1 < q` (`q · q⁻¹ = 1`, `h = q - q⁻¹`), the cleared `T(2, 4)` and `T(2, 8)` trace
   polynomials `2 P₂(h) = 2 + h²` and `2 P₄(h) = 2 + 5 h² + h⁴` satisfy
   `2 P₄(h) - 2 P₂(h) = h² (4 + h²) > 0` (`0 < 2 P₂(h) < 2 P₄(h)`). -/
theorem higgs_quartic_and_trace_ratio_underdetermined
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi g2Sq g1Sq vSq mWSq mZSq mHSq lam lam1 lam2 : R}
    (hq : q * qi = 1) (hq_gt1 : 1 < q)
    (hmW : 4 * mWSq = g2Sq * vSq)
    (hmZ : 4 * mZSq = (g2Sq + g1Sq) * vSq)
    (hmH : mHSq = 2 * lam * vSq)
    (hv_pos : 0 < vSq) (hlam_lt : lam1 < lam2) :
    (g2Sq + g1Sq) * mWSq = g2Sq * mZSq ∧
      g2Sq * mHSq = 8 * lam * mWSq ∧
      2 * lam1 * vSq < 2 * lam2 * vSq ∧
      (2 + 5 * (q - qi) ^ 2 + (q - qi) ^ 4) - (2 + (q - qi) ^ 2) =
        (q - qi) ^ 2 * (4 + (q - qi) ^ 2) ∧
      0 < 2 + (q - qi) ^ 2 ∧
      2 + (q - qi) ^ 2 < 2 + 5 * (q - qi) ^ 2 + (q - qi) ^ 4 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_lt1 : qi < 1 := by
    have hsub : q * (1 - qi) = q - 1 := by linear_combination -hq
    exact sub_pos.mp (pos_of_mul_pos_right (by rw [hsub]; linarith) hq_pos.le)
  have hh2_pos : 0 < (q - qi) ^ 2 := pow_pos (by linarith) 2
  have hgauge : (g2Sq + g1Sq) * mWSq = g2Sq * mZSq := by
    have hfour : 4 * ((g2Sq + g1Sq) * mWSq - g2Sq * mZSq) = 0 := by
      linear_combination (g2Sq + g1Sq) * hmW - g2Sq * hmZ
    rcases mul_eq_zero.mp hfour with h40 | hsub
    · exfalso; norm_num at h40
    · exact sub_eq_zero.mp hsub
  have hhiggs : g2Sq * mHSq = 8 * lam * mWSq := by
    linear_combination g2Sq * hmH - 2 * lam * hmW
  have hlam_sep : 2 * lam1 * vSq < 2 * lam2 * vSq := by
    have hdiff : 2 * lam2 * vSq - 2 * lam1 * vSq = 2 * (lam2 - lam1) * vSq := by ring
    have hpos : 0 < 2 * (lam2 - lam1) * vSq :=
      mul_pos (mul_pos (by norm_num) (sub_pos.mpr hlam_lt)) hv_pos
    linarith
  have htr_diff :
      (2 + 5 * (q - qi) ^ 2 + (q - qi) ^ 4) - (2 + (q - qi) ^ 2) =
        (q - qi) ^ 2 * (4 + (q - qi) ^ 2) := by ring
  have hP2_pos : 0 < 2 + (q - qi) ^ 2 := by linarith
  have hP4_gt : 2 + (q - qi) ^ 2 < 2 + 5 * (q - qi) ^ 2 + (q - qi) ^ 4 := by
    have h4_pos : 0 < 4 + (q - qi) ^ 2 := by linarith
    have hp : 0 < (q - qi) ^ 2 * (4 + (q - qi) ^ 2) := mul_pos hh2_pos h4_pos
    linarith
  exact ⟨hgauge, hhiggs, hlam_sep, htr_diff, hP2_pos, hP4_gt⟩

/-- Zero-carrier open premise for a derived Reshetikhin–Turaev level selection `k` and
invariant-to-quartic self-coupling map `λ` for the `Vol = 0` scalar boson sector (`qou-pgzo`,
`selected = "none"`). -/
class HiggsT28LevelSelectionPremise (R : Type*) [CommRing R] where
  rtLevel : Nat
  derivedQuarticLambda : R
  level_ge_two : 2 ≤ rtLevel

/-! ## Section 3: `qou-hjs8` — Algebraic `R[i]` Phase Invariance of `δ_CP` & Bar-Even `ρ` Split -/

/-- Division-free algebraic Gaussian pair `a + i b ∈ R × R` representing `R[i]` over `[CommRing R]`
with zero real/complex analytical imports. -/
structure GaussPair (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace GaussPair

def mul {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩

def conj {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  ⟨z.re, -z.im⟩

def neg {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  ⟨-z.re, -z.im⟩

def sub {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  ⟨z.re - w.re, z.im - w.im⟩

def smul {R : Type*} [CommRing R] (c : R) (z : GaussPair R) : GaussPair R :=
  ⟨c * z.re, c * z.im⟩

def normSq {R : Type*} [CommRing R] (z : GaussPair R) : R :=
  z.re ^ 2 + z.im ^ 2

theorem normSq_mul {R : Type*} [CommRing R] (z w : GaussPair R) :
    normSq (mul z w) = normSq z * normSq w := by
  simp only [normSq, mul]
  ring

end GaussPair

/-- **Stage-`T2` `[CommRing R]` Phase-Rotation Invariance of `δ_CP` (`qou-hjs8`).**
Over any commutative ring `R`, let `r · r⁻¹ = 1` be the positive/invertible radial modulus and
`(c, s)` be *any* unit-circle phase rotation (`c² + s² = 1`), defining `q_θ = (r c, r s)` and
`q_θ⁻¹ = (r⁻¹ c, -r⁻¹ s)`:
1. `q_θ · q_θ⁻¹ = (1, 0)` in `GaussPair R`;
2. On any positive `n`-crossing braid (`S_c = n q_θ`, mirror `S_c^σ = -n q_θ⁻¹`), the squared
   moduli `|n q_θ|² = (n r)²` and `|-n q_θ⁻¹|² = (n r⁻¹)²` are **identically independent of
   `(c, s)`**, and the cleared modulus discriminant satisfies
   `(r² + 1) (n r - n r⁻¹) = (r² - 1) (n r + n r⁻¹)` (`δ_CP = (r² - 1)/(r² + 1)`, zero `(c, s)` or
   `n` dependence);
3. Even on a general mixed-sign `(n₊, n₋)` braid (`S_c(H) = n₊ q_θ - n₋ q_θ⁻¹`,
   `S_c(H^σ) = -(n₊ q_θ⁻¹ - n₋ q_θ) = n₋ q_θ - n₊ q_θ⁻¹`), the squared-modulus asymmetry
   `|S_c(H)|² - |S_c(H^σ)|² = (n₊² - n₋²)(r² - r⁻²)` cancels `(c, s)` identically. -/
theorem crossing_discriminant_gauss_phase_invariant
    {R : Type*} [CommRing R]
    {r ri c s : R} (hr : r * ri = 1) (hunit : c ^ 2 + s ^ 2 = 1)
    (n np nm : R) :
    let qTh : GaussPair R := ⟨r * c, r * s⟩
    let qiTh : GaussPair R := ⟨ri * c, -ri * s⟩
    let scH : GaussPair R := GaussPair.sub (GaussPair.smul np qTh) (GaussPair.smul nm qiTh)
    let scMir : GaussPair R := GaussPair.sub (GaussPair.smul nm qTh) (GaussPair.smul np qiTh)
    GaussPair.mul qTh qiTh = ⟨1, 0⟩ ∧
      GaussPair.normSq (GaussPair.smul n qTh) = (n * r) ^ 2 ∧
      GaussPair.normSq (GaussPair.neg (GaussPair.smul n qiTh)) = (n * ri) ^ 2 ∧
      (r ^ 2 + 1) * (n * r - n * ri) = (r ^ 2 - 1) * (n * r + n * ri) ∧
      GaussPair.normSq scH - GaussPair.normSq scMir =
        (np ^ 2 - nm ^ 2) * (r ^ 2 - ri ^ 2) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp only [GaussPair.mul, GaussPair.mk.injEq]
    refine ⟨?_, by ring⟩
    linear_combination (c ^ 2 + s ^ 2) * hr + hunit
  · simp only [GaussPair.normSq, GaussPair.smul]
    linear_combination n ^ 2 * r ^ 2 * hunit
  · simp only [GaussPair.normSq, GaussPair.neg, GaussPair.smul]
    linear_combination n ^ 2 * ri ^ 2 * hunit
  · linear_combination (-2 * n * r) * hr
  · simp only [GaussPair.normSq, GaussPair.sub, GaussPair.smul]
    linear_combination ((np ^ 2 - nm ^ 2) * (r ^ 2 - ri ^ 2)) * hunit

/-- **Separation of Topological Mass Equality (`e⁺ / e⁻`) from Crossing-Energy `δ_CP` (`qou-hjs8`).**
When particle and mirror-antiparticle topological masses share the mirror-invariant geometric
prefactor `coeff > 0` (`m_e · Vol(K) / ħ_q²`, since `Vol(K^σ) = Vol(K)`), `m₊ = coeff · ρ(q)` and
`m₋ = coeff · ρ(q⁻¹)` coincide if and only if `ρ` is bar-even (`ρ(q) = ρ(q⁻¹)`), regardless of the
non-zero crossing-energy modulus discriminant `(q² - 1)/(q² + 1) > 0`. -/
theorem topological_mass_equality_iff_rho_bar_even
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {coeff rhoPlus rhoMinus mPlus mMinus : R}
    (hcoeff : 0 < coeff)
    (hmPlus : mPlus = coeff * rhoPlus)
    (hmMinus : mMinus = coeff * rhoMinus) :
    mPlus = mMinus ↔ rhoPlus = rhoMinus := by
  rw [hmPlus, hmMinus]
  constructor
  · intro heq
    have hzero : coeff * (rhoPlus - rhoMinus) = 0 := by linear_combination heq
    rcases mul_eq_zero.mp hzero with hc0 | hsub
    · exfalso; exact ne_of_gt hcoeff hc0
    · exact sub_eq_zero.mp hsub
  · intro hrho
    rw [hrho]

/-- Zero-carrier open premise for bar-evenness of the topological `ρ` factor on charged leptons and
selection among the authoring readings of `conj:complex-chirality-rotation` / `cp-violation-evidence`
(`qou-hjs8`, `selected = "none"`). -/
class BarEvenMassFactorAndCpReadingPremise (R : Type*) [CommRing R] where
  rhoParticle : R
  rhoMirror : R
  rho_bar_even : rhoParticle = rhoMirror

/-- **Every item of the page on the bend strip.** Let `χ n = q ^ n − q⁻¹ ^ n` and `h = q − q⁻¹`. For
odd `n`, `χ n` is the sum of the `n`-th powers of the two characters `q` and `−q⁻¹`, for which the
quadratic relation of the Hecke algebra holds. (1) The two identities over every commutative ring.
(2) The order of `χ 3, χ 5, χ 7` and the strip, for `q > 1` in a strictly ordered ring. (3) The
values at `w, w + 2, w + 4` of a sum of two positive exponentials are log-convex. -/
theorem bend_strip_every_item :
    (∀ {R : Type*} [CommRing R] (q : Rˣ),
      let χ : ℕ → R := fun n => (q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n
      let h : R := q - ((q⁻¹ : Rˣ) : R)
      (∀ x : R, x = q ∨ x = -((q⁻¹ : Rˣ) : R) → x ^ 2 = h * x + 1) ∧
      (∀ n : ℕ, Odd n → (q : R) ^ n + (-((q⁻¹ : Rˣ) : R)) ^ n = χ n) ∧
      χ 5 ^ 2 - χ 3 * χ 7 = ((q : R) ^ 2 - ((q⁻¹ : Rˣ) : R) ^ 2) ^ 2 ∧
      25 * χ 3 * χ 7 - 21 * χ 5 ^ 2
        = h ^ 4 * (4 * h ^ 6 + 40 * h ^ 4 + 140 * h ^ 2 + 175)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : Rˣ), 1 < (q : R) →
      let χ : ℕ → R := fun n => (q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n
      0 < χ 3 ∧ χ 3 < χ 5 ∧ χ 5 < χ 7 ∧ χ 3 * χ 7 < χ 5 ^ 2 ∧
        21 * χ 5 ^ 2 < 25 * χ 3 * χ 7) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (c d g u : R),
      0 ≤ c → 0 ≤ d → 0 < g → 0 < u →
      let x : ℕ → R := fun w => c * g ^ w + d * u ^ w
      ∀ w, x (w + 2) ^ 2 ≤ x w * x (w + 4)) := by
  refine ⟨fun {R} _ q => ?_, fun {R} _ _ _ q hq => ?_, fun {R} _ _ _ c d g u hc hd hg hu => ?_⟩
  · have e := q.mul_inv
    obtain ⟨-, h2, h3⟩ := h2_lepton_bend_strip_and_chebyshev_exact e
    refine ⟨?_, fun n hn => ?_, h2, h3⟩
    · rintro x (rfl | rfl)
      · linear_combination e
      · linear_combination e
    · change _ = (q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n
      rw [hn.neg_pow, sub_eq_add_neg]
  · exact h2_lepton_character_bend_lt_25_over_21 q.mul_inv hq
  · exact fun w => (two_mode_log_convexity_commring_exclusion c d g u hc hd hg hu w).2

end QOU.EightfoldWay.TauHeckeChainHiggsT28LevelAndPhaseInvariance
