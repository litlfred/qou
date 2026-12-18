import QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.StandardModel.NeutronProtonTraceToMassSignLockN5N26`

Division-free commutative-ring and strict-ordered-ring formalisation of the `N5` + `N26`
neutron–proton trace-to-mass sign lock and mirror-branch exclusion (tracking issue `#15377`),
with zero fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)` (`selected = "none"`):

1. **Section 1 — Exact `[CommRing R]` Sum-of-Squares Factorization & Galois Anti-Symmetry of the
   Quark-Ordering Traced-Volume Fidelity Split (`def:neutron-proton-mass-splitting`):**
   - Note that the deformation field `q(x) > 1` varies locally across spacetime patches, with
     `q₀` serving solely as our local ambient patch benchmark; all ring and ordered-ring
     identities hold universally across `R`.
   - Starting directly from the cleared two-row Markov parameter equation `(q² + 1) · z = q³`,
     derives the common `4 q³ (q² + 1)²`-cleared polynomial channel-fidelity numerators for
     `uud` (`N_uud(q) = q² (q⁴ + q² + 2)(q⁴ + 1)`) and `udd` (`N_udd(q) = (q² + 1)³` in the
     all-pairs reading, alongside `N_udd^suf(q) = 2 (2q⁴ + q² + 1)` in the suffix-pairing
     comparison reading with `selected = "none"`).
   - Proves the exact `[CommRing R]` sum-of-squares factorization
     `N_uud(q) - N_udd(q) = (q² - 1)((q⁴ + q² + 1)² + q⁴)`
     (and for the suffix-pairing reading
     `N_uud(q) - N_udd^suf(q) = (q² - 1)((q⁴ + q² + 1)² + 2q⁴ + 1)`), together with the Laurent
     (`q * qᵢ = 1`) bar-symmetric identity
     `laurentClearedXUUD q qᵢ - laurentClearedXUDD q qᵢ = (q - qᵢ)((q² + 1 + qᵢ²)² + 1)`
     representing `4 (q + q⁻¹)² (X_uud(q) - X_udd(q)) = (q - q⁻¹)((q² + 1 + q⁻²)² + 1)`.
   - Proves exact Galois root-swap anti-symmetry under `(q, q⁻¹) ↦ (q⁻¹, q)`:
     `X_uud(q⁻¹) - X_udd(q⁻¹) = -(X_uud(q) - X_udd(q))`.
   - Proves over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` for `q > 0`:
     * `N_udd(q) < N_uud(q) ↔ 1 < q` (and `N_uud(q) < N_udd(q) ↔ q < 1`, `N_uud(1) = N_udd(1) = 8`);
     * strict sub-vacuum ordering `0 < N_udd(q) < N_uud(q) < 4 q³ (q² + 1)²`
       (`0 < X_udd(q) < X_uud(q) < 1`) across all `1 < q` with `2 q ≤ 3` (`q ∈ (1, 3/2]`).

2. **Section 2 — `N18` + `N24` Vacuum-Passivity Excitation Sign Eliminating `|ΔΦ|` and
   Transcendental-Free Algebraic Lower Bound `Δm_np^vol > m_e` (`Q_{β⁻}(n) > 0`):**
   - Formalises `N18` + `N24` vacuum-passive excitation functionals (`E_exc(D_vol) = 0` at the
     unknot vacuum `X = 1`, strictly decreasing `0 < x < y → E_exc y < E_exc x` in channel
     fidelity), eliminating the unsigned absolute-value bar `|Φ(udd) - Φ(uud)|` and proving for
     every `q > 0`:
     `0 < E_exc(N_udd(q)) - E_exc(N_uud(q)) ↔ 1 < q`.
   - Proves the transcendental-free first-order logarithmic lower bound
     (`ln(y/x) ≥ (y - x)/y`, cleared as `N_uud(q) · Δm_vol ≥ α · (N_uud(q) - N_udd(q))`) coupled
     with the two-term Leibniz lower bound on Catalan's constant (`9 G_L2 = 8 ⟹ 8 G > 64/9 > 7`,
     so `α = 8 G m_e ≥ 7 m_e` cancels `m_e` identically!) and the all-positive polynomial
     certificate in `d = 5 q² - 6 ≥ 0`:
     `3125 (6 N_uud(q) - 7 N_udd(q)) = 6 d⁵ + 210 d⁴ + 3155 d³ + 22515 d² + 66375 d + 21811 > 0`
     (and `3125 (6 N_uud(q) - 7 N_udd^suf(q)) = 6 d⁵ + 210 d⁴ + 3330 d³ + 24790 d² + 79150 d + 32486 > 0`),
     proving `Δm_vol > m_e` (`Q_{β⁻}^vol(n) > 0`) over **every** `[IsStrictOrderedRing R]`
     across all `10 q ≥ 11` (including `(11, 10)` and `(111, 100)` enclosing `q₀ ≈ 1.10997858`)
     without `Real` or `Real.log`.

3. **Section 3 — Two-Channel Mirror-Branch Impossibility with Intra-Nucleon Coulomb Split,
   Composition with `N26`, and Zero-Instance `N5TraceOnlyNucleonMassPremise`:**
   - Formalises cleared fractional quark charges `(3 q_u = 2, 3 q_d = -1)` and proves that all
     three electromagnetic charge differences between `udd` and `uud` are strictly negative:
     `9 (Q_pair(n) - Q_pair(p)) = -3 < 0`, `9 (Q_self(n) - Q_self(p)) = -3 < 0`, and
     `Q_tot(n)² - Q_tot(p)² = -1 < 0`, forcing `ΔE_EM(n - p) ≤ 0` (`< 0` for `κ_EM > 0`).
   - Proves that on the mirror/boundary regime `0 < q ≤ 1`, **both** `Δm_vol(q) ≤ 0` (`< 0` for
     `0 < q < 1`) and `ΔE_EM(n - p) ≤ 0` are non-positive, making `m_n ≤ m_p` (`m_n < m_p` for
     `0 < q < 1` or `κ_EM > 0`) and forbidding free-neutron `β⁻` decay; hence `m_n > m_p`
     (a fortiori `m_n > m_p + m_e`) **uniquely selects `1 < q`**, composing directly with
     `BorromeanPureBraidUniquenessAndNeutronOrientationN26.coupled_n5_n26_orientation_and_beta_threshold`.
   - Isolates the remaining open hypotheses of `N5` (hypothesis `(H_α)` that nucleon strong mass
     splitting is governed by the traced-volume functional without an overriding non-trace strong
     term, plus the particle-name Reading and single-component neutrino `σ₀^{±1}` assignment) in
     zero-instance `N5TraceOnlyNucleonMassPremise` (`selected = "none"`), with constructive
     non-vacuous `ℤ` satisfiability at `(11, 10)` and `(111, 100)`.

-- Ref: [cottingham1963] W. N. Cottingham, Ann. Physics 25 (1963), 424-432
-- Ref: [borsanyi-et-al-2015] S. Borsanyi et al., Science 347 (2015), 1452-1455
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335-388
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349-383
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutronProtonTraceToMassSignLockN5N26

open QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26

/-- Constructive strict-ordered-ring helper: deduce `0 < b` from `0 < a` and `0 < a * b`. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

/-- Constructive unit-interval power bound: if `0 ≤ v` and `v ≤ 1`, then `v ^ (k + 1) ≤ v`. -/
private lemma pow_succ_le_self_of_unit_interval
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {v : R} (hv0 : 0 ≤ v) (hv1 : v ≤ 1) : ∀ k : ℕ, v ^ (k + 1) ≤ v := by
  intro k
  induction k with
  | zero => simp
  | succ m ih =>
    rw [pow_succ]
    have hpm : 0 ≤ v ^ (m + 1) := pow_nonneg hv0 (m + 1)
    calc v ^ (m + 1) * v ≤ v ^ (m + 1) * 1 := mul_le_mul_of_nonneg_left hv1 hpm
      _ = v ^ (m + 1) := mul_one _
      _ ≤ v := ih

/-! ## Section 1: Division-Free Quark-Ordering Fidelities, Sum-of-Squares Factorization, & Galois Anti-Symmetry -/

/-- Common positive clearing denominator `D_vol(q) = 4 q³ (q² + 1)²` for the three-strand
quark-ordering channel fidelities `X_uud(q)` and `X_udd(q)` at `z = q³ / (q² + 1)`. -/
def clearedVolDenom {R : Type*} [CommRing R] (q : R) : R :=
  4 * q ^ 3 * (q ^ 2 + 1) ^ 2

/-- `4 q³ (q² + 1)²`-cleared proton (`uud = [1, 1, 0]`) all-pairs quark-ordering channel fidelity
numerator `N_uud(q) = q² (q⁴ + q² + 2)(q⁴ + 1)`. -/
def clearedXUUD {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1)

/-- `4 q³ (q² + 1)²`-cleared neutron (`udd = [1, 0, 0]`) all-pairs quark-ordering channel fidelity
numerator `N_udd(q) = (q² + 1)³` (`def:neutron-proton-mass-splitting`). -/
def clearedXUDD {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) ^ 3

/-- `4 q³ (q² + 1)²`-cleared neutron (`udd`) suffix-pairing comparison channel fidelity numerator
`N_udd^suf(q) = 2 (2 q⁴ + q² + 1)` (`rem:neutron-proton-mass-splitting-comparison`,
`selected = "none"`). -/
def clearedXUDDSuffix {R : Type*} [CommRing R] (q : R) : R :=
  2 * (2 * q ^ 4 + q ^ 2 + 1)

/-- Derivation of `clearedXUUD` and `clearedXUDD` directly from the defining rational Hecke
traced-volume expressions `(z q² + 2q - z)(q² - 2zq - 1) / (4q²)` and
`(q² + 1)² (q² - zq - 1) / (4q³)` under the cleared two-row Markov parameter `(q² + 1) z = q³`. -/
theorem markov_cleared_traced_volume_numerators
    {R : Type*} [CommRing R] {q z : R} (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q ^ 2 + 1) * (z * q ^ 2 + 2 * q - z) = q * (q ^ 4 + q ^ 2 + 2) ∧
    (q ^ 2 + 1) * (q ^ 2 - 2 * z * q - 1) = -(q ^ 4 + 1) ∧
    q * ((q ^ 2 + 1) * (z * q ^ 2 + 2 * q - z)) *
        (-((q ^ 2 + 1) * (q ^ 2 - 2 * z * q - 1))) = clearedXUUD q ∧
    (q ^ 2 + 1) * (q ^ 2 - z * q - 1) = -1 ∧
    -((q ^ 2 + 1) ^ 3 * ((q ^ 2 + 1) * (q ^ 2 - z * q - 1))) = clearedXUDD q := by
  have h1 : (q ^ 2 + 1) * (z * q ^ 2 + 2 * q - z) = q * (q ^ 4 + q ^ 2 + 2) := by
    linear_combination (q ^ 2 - 1) * hz
  have h2 : (q ^ 2 + 1) * (q ^ 2 - 2 * z * q - 1) = -(q ^ 4 + 1) := by
    linear_combination (-2 * q) * hz
  have h4 : (q ^ 2 + 1) * (q ^ 2 - z * q - 1) = -1 := by
    linear_combination (-q) * hz
  refine ⟨h1, h2, ?_, h4, ?_⟩
  · rw [h1, h2]
    unfold clearedXUUD
    ring
  · rw [h4]
    unfold clearedXUDD
    ring

/-- **Exact `[CommRing R]` Sum-of-Squares Factorization of `N_uud(q) - N_udd(q)`:**
Over every commutative ring `R`,
`N_uud(q) - N_udd(q) = (q² - 1) ((q⁴ + q² + 1)² + q⁴)`,
and for the suffix-pairing comparison variant,
`N_uud(q) - N_udd^suf(q) = (q² - 1) ((q⁴ + q² + 1)² + 2 q⁴ + 1)`. -/
theorem cleared_uud_sub_udd_sum_of_squares {R : Type*} [CommRing R] (q : R) :
    clearedXUUD q - clearedXUDD q = (q ^ 2 - 1) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4) ∧
    clearedXUUD q - clearedXUDDSuffix q =
      (q ^ 2 - 1) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + 2 * q ^ 4 + 1) := by
  unfold clearedXUUD clearedXUDD clearedXUDDSuffix
  exact ⟨by ring, by ring⟩

/-- Laurent `4 (q + q⁻¹)²`-cleared proton (`uud`) fidelity `(q³ + q + 2 q⁻¹)(q² + q⁻²)`
(equal to `q⁻⁵ · N_uud(q)` whenever `q * qᵢ = 1`). -/
def laurentClearedXUUD {R : Type*} [CommRing R] (q qi : R) : R :=
  (q ^ 3 + q + 2 * qi) * (q ^ 2 + qi ^ 2)

/-- Laurent `4 (q + q⁻¹)²`-cleared neutron (`udd`) fidelity `q⁻² (q + q⁻¹)³`
(equal to `q⁻⁵ · N_udd(q)` whenever `q * qᵢ = 1`). -/
def laurentClearedXUDD {R : Type*} [CommRing R] (q qi : R) : R :=
  qi ^ 2 * (q + qi) ^ 3

/-- **Exact Laurent Factorization & Galois Root-Swap Anti-Symmetry (`(q, q⁻¹) ↦ (q⁻¹, q)`):**
Over any `[CommRing R]` with `q * qᵢ = 1`:
1. `q⁵ · 4 (q + qᵢ)² = D_vol(q)`, `q⁵ · laurentClearedXUUD q qᵢ = N_uud(q)`, and
   `q⁵ · laurentClearedXUDD q qᵢ = N_udd(q)`;
2. `laurentClearedXUUD q qᵢ - laurentClearedXUDD q qᵢ = (q - qᵢ) ((q² + 1 + qᵢ²)² + 1)`;
3. Swapping `(q, qᵢ) ↦ (qᵢ, q)` leaves the denominator factor `4 (q + qᵢ)²` invariant and
   **negates** `laurentClearedXUUD - laurentClearedXUDD` identically. -/
theorem laurent_uud_sub_udd_factorization_and_bar_odd
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    q ^ 5 * (4 * (q + qi) ^ 2) = clearedVolDenom q ∧
    q ^ 5 * laurentClearedXUUD q qi = clearedXUUD q ∧
    q ^ 5 * laurentClearedXUDD q qi = clearedXUDD q ∧
    laurentClearedXUUD q qi - laurentClearedXUDD q qi =
      (q - qi) * ((q ^ 2 + 1 + qi ^ 2) ^ 2 + 1) ∧
    (laurentClearedXUUD qi q - laurentClearedXUDD qi q) =
      -(laurentClearedXUUD q qi - laurentClearedXUDD q qi) := by
  have h1 : q * (q + qi) = q ^ 2 + 1 := by
    calc q * (q + qi) = q ^ 2 + q * qi := by ring
      _ = q ^ 2 + 1 := by rw [hq]
  have h2 : q ^ 3 * (q ^ 3 + q + 2 * qi) = q ^ 2 * (q ^ 4 + q ^ 2 + 2) := by
    calc q ^ 3 * (q ^ 3 + q + 2 * qi) = q ^ 6 + q ^ 4 + 2 * q ^ 2 * (q * qi) := by ring
      _ = q ^ 2 * (q ^ 4 + q ^ 2 + 2) := by rw [hq]; ring
  have h3 : q ^ 2 * (q ^ 2 + qi ^ 2) = q ^ 4 + 1 := by
    calc q ^ 2 * (q ^ 2 + qi ^ 2) = q ^ 4 + (q * qi) ^ 2 := by ring
      _ = q ^ 4 + 1 := by rw [hq]; ring
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; norm_num
  have hdiff :
      laurentClearedXUUD q qi - laurentClearedXUDD q qi =
        (q - qi) * ((q ^ 2 + 1 + qi ^ 2) ^ 2 + 1) := by
    unfold laurentClearedXUUD laurentClearedXUDD
    linear_combination
      (q ^ 3 - 2 * q ^ 2 * qi - q * qi ^ 2 + 2 * q - 4 * qi ^ 3 - 2 * qi) * hq
  have hdiff_bar :
      laurentClearedXUUD qi q - laurentClearedXUDD qi q =
        (qi - q) * ((qi ^ 2 + 1 + q ^ 2) ^ 2 + 1) := by
    have hq_symm : qi * q = 1 := by rw [mul_comm]; exact hq
    unfold laurentClearedXUUD laurentClearedXUDD
    linear_combination
      (qi ^ 3 - 2 * qi ^ 2 * q - qi * q ^ 2 + 2 * qi - 4 * q ^ 3 - 2 * q) * hq_symm
  refine ⟨?_, ?_, ?_, hdiff, ?_⟩
  · unfold clearedVolDenom
    calc q ^ 5 * (4 * (q + qi) ^ 2) = 4 * q ^ 3 * (q * (q + qi)) ^ 2 := by ring
      _ = 4 * q ^ 3 * (q ^ 2 + 1) ^ 2 := by rw [h1]
  · unfold laurentClearedXUUD clearedXUUD
    calc q ^ 5 * ((q ^ 3 + q + 2 * qi) * (q ^ 2 + qi ^ 2))
        = (q ^ 3 * (q ^ 3 + q + 2 * qi)) * (q ^ 2 * (q ^ 2 + qi ^ 2)) := by ring
      _ = q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) := by rw [h2, h3]
  · unfold laurentClearedXUDD clearedXUDD
    calc q ^ 5 * (qi ^ 2 * (q + qi) ^ 3)
        = (q ^ 2 * qi ^ 2) * (q * (q + qi)) ^ 3 := by ring
      _ = (q ^ 2 + 1) ^ 3 := by rw [hq2, h1]; ring
  · rw [hdiff, hdiff_bar]
    ring

/-- **Universal Strict Ordering Equivalence `N_udd(q) < N_uud(q) ↔ 1 < q` (and `<` on `(0, 1)`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` and `q > 0`:
1. `clearedXUDD q < clearedXUUD q ↔ 1 < q` (and likewise for `clearedXUDDSuffix`);
2. `clearedXUUD q < clearedXUDD q ↔ q < 1`;
3. `clearedXUUD 1 = clearedXUDD 1` (`= 8`). -/
theorem cleared_fidelity_ordering_trichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq0 : 0 < q) :
    (clearedXUDD q < clearedXUUD q ↔ 1 < q) ∧
    (clearedXUDDSuffix q < clearedXUUD q ↔ 1 < q) ∧
    (clearedXUUD q < clearedXUDD q ↔ q < 1) ∧
    clearedXUUD (1 : R) = 8 ∧
    clearedXUDD (1 : R) = 8 := by
  obtain ⟨hfac, hfac_suf⟩ := cleared_uud_sub_udd_sum_of_squares q
  have hsos_pos : 0 < (q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4 := by
    have hq2 : 0 < q ^ 2 := pow_pos hq0 2
    have hq4 : 0 < q ^ 4 := pow_pos hq0 4
    have hbase : 0 < q ^ 4 + q ^ 2 + 1 := by linarith
    exact add_pos (pow_pos hbase 2) hq4
  have hsos_suf_pos : 0 < (q ^ 4 + q ^ 2 + 1) ^ 2 + 2 * q ^ 4 + 1 := by
    have hq4 : 0 < q ^ 4 := pow_pos hq0 4
    linarith
  have hsq_iff_gt : 1 < q ^ 2 ↔ 1 < q := by
    constructor
    · intro hsq
      rcases lt_or_ge 1 q with h1 | hle
      · exact h1
      · exfalso
        have h1 : q ^ 2 ≤ 1 := by
          calc q ^ 2 = q * q := sq q
            _ ≤ q * 1 := mul_le_mul_of_nonneg_left hle (le_of_lt hq0)
            _ = q := mul_one q
            _ ≤ 1 := hle
        exact not_lt_of_ge h1 hsq
    · intro h1
      calc (1 : R) < 1 * q := by simpa using h1
        _ < q * q := mul_lt_mul_of_pos_right h1 hq0
        _ = q ^ 2 := (sq q).symm
  have hsq_iff_lt : q ^ 2 < 1 ↔ q < 1 := by
    constructor
    · intro hsq
      rcases lt_or_ge q 1 with h1 | hge
      · exact h1
      · exfalso
        have h1 : 1 ≤ q ^ 2 := by
          calc (1 : R) ≤ 1 * q := by simpa using hge
            _ ≤ q * q := mul_le_mul_of_nonneg_right hge (le_of_lt hq0)
            _ = q ^ 2 := (sq q).symm
        exact not_lt_of_ge h1 hsq
    · intro h1
      calc q ^ 2 = q * q := sq q
        _ < q * 1 := mul_lt_mul_of_pos_left h1 hq0
        _ = q := mul_one q
        _ < 1 := h1
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · constructor
    · intro hlt
      have hsub : 0 < clearedXUUD q - clearedXUDD q := sub_pos.mpr hlt
      rw [hfac, mul_comm] at hsub
      have hqm1 : 0 < q ^ 2 - 1 := pos_of_pos_mul_pos hsos_pos hsub
      exact hsq_iff_gt.mp (by linarith)
    · intro h1
      have hqm1 : 0 < q ^ 2 - 1 := sub_pos.mpr (hsq_iff_gt.mpr h1)
      have hprod : 0 < (q ^ 2 - 1) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4) := mul_pos hqm1 hsos_pos
      rw [← hfac] at hprod
      linarith
  · constructor
    · intro hlt
      have hsub : 0 < clearedXUUD q - clearedXUDDSuffix q := sub_pos.mpr hlt
      rw [hfac_suf, mul_comm] at hsub
      have hqm1 : 0 < q ^ 2 - 1 := pos_of_pos_mul_pos hsos_suf_pos hsub
      exact hsq_iff_gt.mp (by linarith)
    · intro h1
      have hqm1 : 0 < q ^ 2 - 1 := sub_pos.mpr (hsq_iff_gt.mpr h1)
      have hprod : 0 < (q ^ 2 - 1) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + 2 * q ^ 4 + 1) :=
        mul_pos hqm1 hsos_suf_pos
      rw [← hfac_suf] at hprod
      linarith
  · constructor
    · intro hlt
      have hsub : 0 < clearedXUDD q - clearedXUUD q := sub_pos.mpr hlt
      have hneg : clearedXUDD q - clearedXUUD q =
          ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4) * (1 - q ^ 2) := by
        calc clearedXUDD q - clearedXUUD q = -(clearedXUUD q - clearedXUDD q) := by ring
          _ = -((q ^ 2 - 1) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4)) := by rw [hfac]
          _ = ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4) * (1 - q ^ 2) := by ring
      rw [hneg] at hsub
      have h1m : 0 < 1 - q ^ 2 := pos_of_pos_mul_pos hsos_pos hsub
      exact hsq_iff_lt.mp (by linarith)
    · intro h1
      have h1m : 0 < 1 - q ^ 2 := sub_pos.mpr (hsq_iff_lt.mpr h1)
      have hprod : 0 < (1 - q ^ 2) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4) := mul_pos h1m hsos_pos
      have hneg : (1 - q ^ 2) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4) =
          clearedXUDD q - clearedXUUD q := by
        calc (1 - q ^ 2) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4)
            = -((q ^ 2 - 1) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4)) := by ring
          _ = -(clearedXUUD q - clearedXUDD q) := by rw [← hfac]
          _ = clearedXUDD q - clearedXUUD q := by ring
      rw [hneg] at hprod
      linarith
  · unfold clearedXUUD; norm_num
  · unfold clearedXUDD; norm_num

/-- **Strict Sub-Vacuum Fidelity Bounds `0 < X_udd(q) < X_uud(q) < 1` Across `1 < q ≤ 3/2`:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q` and `2 * q ≤ 3`
(covering our local ambient patch benchmark `q₀ ≈ 1.10997858`),
`0 < clearedXUDD q ∧ clearedXUDD q < clearedXUUD q ∧ clearedXUUD q < clearedVolDenom q`. -/
theorem sub_vacuum_fidelity_ordering_on_cone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq1 : 1 < q) (hq_hi : 2 * q ≤ 3) :
    0 < clearedXUDD q ∧
    clearedXUDD q < clearedXUUD q ∧
    clearedXUUD q < clearedVolDenom q := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hq2_pos : 0 < q ^ 2 := pow_pos hq0 2
  have hudd_pos : 0 < clearedXUDD q := by
    unfold clearedXUDD
    exact pow_pos (by linarith) 3
  obtain ⟨hiff, _, _, _, _⟩ := cleared_fidelity_ordering_trichotomy hq0
  have hlt_uud : clearedXUDD q < clearedXUUD q := hiff.mpr hq1
  refine ⟨hudd_pos, hlt_uud, ?_⟩
  -- Prove `256 * (4 q (q² + 1)² - (q⁴ + q² + 2)(q⁴ + 1)) > 0` via `v = 2 (q - 1) ∈ (0, 1]`
  let v : R := 2 * (q - 1)
  have hv0 : 0 ≤ v := by dsimp [v]; linarith
  have hv1 : v ≤ 1 := by dsimp [v]; linarith
  have hv2 : 0 ≤ v ^ 2 := sq_nonneg v
  have hv3 : v ^ 3 ≤ v := pow_succ_le_self_of_unit_interval hv0 hv1 2
  have hv4 : v ^ 4 ≤ v := pow_succ_le_self_of_unit_interval hv0 hv1 3
  have hv5 : v ^ 5 ≤ v := pow_succ_le_self_of_unit_interval hv0 hv1 4
  have hv6 : v ^ 6 ≤ v := pow_succ_le_self_of_unit_interval hv0 hv1 5
  have hv7 : v ^ 7 ≤ v := pow_succ_le_self_of_unit_interval hv0 hv1 6
  have hv8 : v ^ 8 ≤ v := pow_succ_le_self_of_unit_interval hv0 hv1 7
  have hpoly :
      256 * (4 * q * (q ^ 2 + 1) ^ 2 - (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1)) =
        2048 + 2560 * v + 128 * v ^ 2 -
          (1280 * v ^ 3 + 1088 * v ^ 4 + 464 * v ^ 5 + 116 * v ^ 6 + 16 * v ^ 7 + v ^ 8) := by
    dsimp [v]
    ring
  have h256_pos : 0 < 256 * (4 * q * (q ^ 2 + 1) ^ 2 - (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1)) := by
    rw [hpoly]
    linarith
  have hfactor_pos : 0 < 4 * q * (q ^ 2 + 1) ^ 2 - (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) :=
    pos_of_pos_mul_pos (by norm_num : (0 : R) < 256) h256_pos
  have hmul : 0 < q ^ 2 * (4 * q * (q ^ 2 + 1) ^ 2 - (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1)) :=
    mul_pos hq2_pos hfactor_pos
  have hdiff_eq :
      clearedVolDenom q - clearedXUUD q =
        q ^ 2 * (4 * q * (q ^ 2 + 1) ^ 2 - (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1)) := by
    unfold clearedVolDenom clearedXUUD
    ring
  rw [← hdiff_eq] at hmul
  linarith

/-! ## Section 2: `N18` + `N24` Vacuum-Passivity Excitation Sign & Transcendental-Free `Δm_vol > m_e` Certificate -/

/-- `N18` + `N24` vacuum-passivity excitation law on cleared channel fidelities (`E_exc(D_vol) = 0`
at the unknot vacuum `X = 1`, strictly decreasing `0 < x < y → E_exc y < E_exc x` in fidelity),
eliminating the unsigned absolute-value bar `|Φ(udd) - Φ(uud)|` by assigning higher excitation
energy above the vacuum to states of lower channel fidelity (`E_exc(K) = -α · Φ(K)`). -/
theorem n24_passive_signed_volume_split_pos_iff_one_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq0 : 0 < q)
    (E_exc : R → R)
    (h_strict_anti : ∀ {x y : R}, 0 < x → x < y → E_exc y < E_exc x) :
    (0 < E_exc (clearedXUDD q) - E_exc (clearedXUUD q) ↔ 1 < q) ∧
    (E_exc (clearedXUDD q) - E_exc (clearedXUUD q) < 0 ↔ q < 1) ∧
    E_exc (clearedXUDD (1 : R)) - E_exc (clearedXUUD (1 : R)) = 0 := by
  have hudd_pos : 0 < clearedXUDD q := by
    unfold clearedXUDD
    have hq2 : 0 < q ^ 2 := pow_pos hq0 2
    exact pow_pos (by linarith) 3
  have huud_pos : 0 < clearedXUUD q := by
    unfold clearedXUUD
    have hq2 : 0 < q ^ 2 := pow_pos hq0 2
    have hq4 : 0 < q ^ 4 := pow_pos hq0 4
    exact mul_pos (mul_pos hq2 (by linarith)) (by linarith)
  obtain ⟨hiff_gt, _, hiff_lt, hu1, hd1⟩ := cleared_fidelity_ordering_trichotomy hq0
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hpos
      rcases lt_trichotomy 1 q with h1 | rfl | hlt1
      · exact h1
      · rw [hu1, hd1, sub_self] at hpos
        exact False.elim (lt_irrefl _ hpos)
      · have hrev := hiff_lt.mpr hlt1
        have hexc := h_strict_anti huud_pos hrev
        linarith
    · intro h1
      have hlt := hiff_gt.mpr h1
      have hexc := h_strict_anti hudd_pos hlt
      linarith
  · constructor
    · intro hneg
      rcases lt_trichotomy q 1 with hlt1 | rfl | h1
      · exact hlt1
      · rw [hu1, hd1, sub_self] at hneg
        exact False.elim (lt_irrefl _ hneg)
      · have hlt := hiff_gt.mpr h1
        have hexc := h_strict_anti hudd_pos hlt
        linarith
    · intro hlt1
      have hrev := hiff_lt.mpr hlt1
      have hexc := h_strict_anti huud_pos hrev
      linarith
  · rw [hu1, hd1, sub_self]

/-- Exact all-positive polynomial certificates in `d = 5 q² - 6` proving
`6 · N_uud(q) > 7 · N_udd(q)` and `6 · N_uud(q) > 7 · N_udd^suf(q)` whenever `5 q² ≥ 6`
(in particular for every `q` with `10 q ≥ 11`, covering `11/10`, `111/100`, and `q₀`). -/
theorem six_uud_gt_seven_udd_on_patch_cone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq_lo : 10 * q ≥ 11) :
    7 * clearedXUDD q < 6 * clearedXUUD q ∧
    7 * clearedXUDDSuffix q < 6 * clearedXUUD q := by
  let d : R := 5 * q ^ 2 - 6
  have hd_nonneg : 0 ≤ d := by
    have hq_pos : 0 < q := by linarith
    have h100 : 121 ≤ (10 * q) ^ 2 := by
      have h11 : (11 : R) ≤ 10 * q := hq_lo
      calc (121 : R) = 11 * 11 := by norm_num
        _ ≤ (10 * q) * 11 := mul_le_mul_of_nonneg_right h11 (by norm_num)
        _ ≤ (10 * q) * (10 * q) := mul_le_mul_of_nonneg_left h11 (by linarith)
        _ = (10 * q) ^ 2 := (sq _).symm
    dsimp [d]
    have hexp : (10 * q) ^ 2 = 100 * q ^ 2 := by ring
    rw [hexp] at h100
    linarith
  have hd2 : 0 ≤ d ^ 2 := pow_nonneg hd_nonneg 2
  have hd3 : 0 ≤ d ^ 3 := pow_nonneg hd_nonneg 3
  have hd4 : 0 ≤ d ^ 4 := pow_nonneg hd_nonneg 4
  have hd5 : 0 ≤ d ^ 5 := pow_nonneg hd_nonneg 5
  have hid_all :
      3125 * (6 * clearedXUUD q - 7 * clearedXUDD q) =
        6 * d ^ 5 + 210 * d ^ 4 + 3155 * d ^ 3 + 22515 * d ^ 2 + 66375 * d + 21811 := by
    dsimp [d]
    unfold clearedXUUD clearedXUDD
    ring
  have hid_suf :
      3125 * (6 * clearedXUUD q - 7 * clearedXUDDSuffix q) =
        6 * d ^ 5 + 210 * d ^ 4 + 3330 * d ^ 3 + 24790 * d ^ 2 + 79150 * d + 32486 := by
    dsimp [d]
    unfold clearedXUUD clearedXUDDSuffix
    ring
  have h3125 : (0 : R) < 3125 := by norm_num
  have hp_all : 0 < 6 * clearedXUUD q - 7 * clearedXUDD q :=
    pos_of_pos_mul_pos h3125 (by rw [hid_all]; linarith)
  have hp_suf : 0 < 6 * clearedXUUD q - 7 * clearedXUDDSuffix q :=
    pos_of_pos_mul_pos h3125 (by rw [hid_suf]; linarith)
  exact ⟨by linarith, by linarith⟩

/-- **Scale-Free Transcendental-Free Algebraic Certificate `Δm_vol > m_e` (`Q_{β⁻}^vol(n) > 0`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `10 * q ≥ 11` and `m_e > 0`,
given any binding scale `α ≥ 7 * m_e` (satisfied by `α = 8 G m_e` since the 2-term Leibniz lower
bound `G > 1 - 1/9 = 8/9` gives `8 G > 64/9 > 7`, cancelling `m_e` identically!) and any
first-order log-bounded splitting `clearedXUUD q * Δm_vol ≥ α * (clearedXUUD q - clearedXUDD q)`
(from `ln(y / x) ≥ (y - x) / y`), we have `m_e < Δm_vol` (`0 < Δm_vol - m_e`) with zero real
logarithms. -/
theorem algebraic_volume_split_exceeds_electron_mass
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q me alpha dmVol : R}
    (hq_lo : 10 * q ≥ 11)
    (hme : 0 < me)
    (halpha : 7 * me ≤ alpha)
    (hlog_lb : alpha * (clearedXUUD q - clearedXUDD q) ≤ clearedXUUD q * dmVol) :
    me < dmVol ∧ 0 < dmVol - me := by
  obtain ⟨h67, _⟩ := six_uud_gt_seven_udd_on_patch_cone hq_lo
  have hq0 : 0 < q := by linarith
  have huud_pos : 0 < clearedXUUD q := by
    unfold clearedXUUD
    have hq2 : 0 < q ^ 2 := pow_pos hq0 2
    have hq4 : 0 < q ^ 4 := pow_pos hq0 4
    exact mul_pos (mul_pos hq2 (by linarith)) (by linarith)
  have hdiff_pos : 0 ≤ clearedXUUD q - clearedXUDD q := by
    have hudd_pos : 0 < clearedXUDD q := by
      unfold clearedXUDD
      have hq2 : 0 < q ^ 2 := pow_pos hq0 2
      exact pow_pos (by linarith) 3
    linarith
  have h1 : 7 * me * (clearedXUUD q - clearedXUDD q) ≤ alpha * (clearedXUUD q - clearedXUDD q) :=
    mul_le_mul_of_nonneg_right halpha hdiff_pos
  have h2 : clearedXUUD q * me < 7 * me * (clearedXUUD q - clearedXUDD q) := by
    have hmul : 0 < me * (6 * clearedXUUD q - 7 * clearedXUDD q) :=
      mul_pos hme (by linarith)
    linarith
  have h3 : clearedXUUD q * me < clearedXUUD q * dmVol := lt_of_lt_of_le h2 (le_trans h1 hlog_lb)
  have h4 : 0 < clearedXUUD q * (dmVol - me) := by linarith
  have h5 : 0 < dmVol - me := pos_of_pos_mul_pos huud_pos h4
  exact ⟨by linarith, h5⟩

/-! ## Section 3: Intra-Nucleon Coulomb Split, Two-Channel Mirror Impossibility, & Zero-Instance `N5TraceOnlyNucleonMassPremise` -/

/-- `9`-cleared pairwise quark Coulomb product `(3 q₁)(3 q₂) + (3 q₁)(3 q₃) + (3 q₂)(3 q₃)`
for integer-cleared quark charges `(3 q_u = 2, 3 q_d = -1)`. -/
def clearedPairCoulomb (c1 c2 c3 : ℤ) : ℤ :=
  c1 * c2 + c1 * c3 + c2 * c3

/-- `9`-cleared constituent self-energy charge-square sum `(3 q₁)² + (3 q₂)² + (3 q₃)²`. -/
def clearedSelfCoulomb (c1 c2 c3 : ℤ) : ℤ :=
  c1 ^ 2 + c2 ^ 2 + c3 ^ 2

/-- `9`-cleared total nucleon charge squared `(3 q₁ + 3 q₂ + 3 q₃)²`. -/
def clearedTotalChargeSq (c1 c2 c3 : ℤ) : ℤ :=
  (c1 + c2 + c3) ^ 2

/-- **Universal Negative Sign of the Neutron-Minus-Proton Electromagnetic Charge Split:**
For `(3 q_u, 3 q_d) = (2, -1)`, all three electromagnetic charge functionals satisfy
`Q_EM(udd) - Q_EM(uud) < 0` (`-3, -3, -9` in `9`-cleared units, i.e. `-1/3, -1/3, -1`). -/
theorem neutron_minus_proton_coulomb_charge_splits_negative :
    clearedPairCoulomb 2 (-1) (-1) - clearedPairCoulomb 2 2 (-1) = -3 ∧
    clearedSelfCoulomb 2 (-1) (-1) - clearedSelfCoulomb 2 2 (-1) = -3 ∧
    clearedTotalChargeSq 2 (-1) (-1) - clearedTotalChargeSq 2 2 (-1) = -9 := by
  decide

/-- **Two-Channel Mirror-Branch Exclusion & Composition with `N26` (`#15372`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 < q`:
Given any `N18`/`N24`-passive strictly decreasing excitation map `E_exc : R → R`
(`∀ x y, 0 < x → x < y → E_exc y < E_exc x`), non-positive electromagnetic neutron-minus-proton
self-energy `dmEM ≤ 0` (derived from `neutron_minus_proton_coulomb_charge_splits_negative` for
any Coulomb coupling `κ_EM ≥ 0`), and two-channel splitting
`dmNP = (E_exc (clearedXUDD q) - E_exc (clearedXUUD q)) + dmEM`:
1. On the mirror branch `q < 1`, `dmNP < 0` (`m_n < m_p`, free-neutron `β⁻` decay impossible);
2. At the symmetric point `q = 1`, `dmNP ≤ 0` (`dmNP < 0` whenever `dmEM < 0`);
3. Observing `0 < dmNP` (a fortiori `m_e < dmNP`, i.e. `0 < Q_{β⁻}(n)`) **uniquely forces
   `1 < q`**, which simultaneously forces `0 < skeinDifferent q qᵢ`, positive `N5` charged-lepton
   writhe-skein pairing `0 < leptonWritheSkeinPairing true g q qᵢ`, and (on `5 q ≤ 6`) positive
   `N26` Borromean Galois weight-sector split `0 < nucleonGaloisSectorSplit true q qᵢ`! -/
theorem two_channel_beta_decay_uniquely_selects_q_gt_one_and_locks_n5_n26
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi dmEM : R} (hq : q * qi = 1) (hq0 : 0 < q)
    (E_exc : R → R)
    (h_strict_anti : ∀ {x y : R}, 0 < x → x < y → E_exc y < E_exc x)
    (hEM : dmEM ≤ 0) :
    let dmVol := E_exc (clearedXUDD q) - E_exc (clearedXUUD q)
    let dmNP := dmVol + dmEM
    (q < 1 → dmNP < 0) ∧
    (q = 1 → dmNP ≤ 0) ∧
    (0 < dmNP → 1 < q) ∧
    (0 < dmNP → 5 * q ≤ 6 → ∀ g : ℕ,
      0 < skeinDifferent q qi ∧
      0 < leptonWritheSkeinPairing true g q qi ∧
      0 < nucleonGaloisSectorSplit true q qi) := by
  dsimp only
  obtain ⟨hpos_iff, hneg_iff, heq1⟩ :=
    n24_passive_signed_volume_split_pos_iff_one_lt hq0 E_exc h_strict_anti
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hlt1
    have hv : E_exc (clearedXUDD q) - E_exc (clearedXUUD q) < 0 := hneg_iff.mpr hlt1
    linarith
  · rintro rfl
    rw [heq1]
    linarith
  · intro hpos
    rcases lt_trichotomy 1 q with h1 | rfl | hlt1
    · exact h1
    · rw [heq1] at hpos
      linarith
    · have hv : E_exc (clearedXUDD q) - E_exc (clearedXUUD q) < 0 := hneg_iff.mpr hlt1
      linarith
  · intro hpos hq_hi g
    have h1 : 1 < q := by
      rcases lt_trichotomy 1 q with h1 | rfl | hlt1
      · exact h1
      · rw [heq1] at hpos; linarith
      · have hv := hneg_iff.mpr hlt1; linarith
    have hskein : 0 < skeinDifferent q qi := (skeinDifferent_pos_iff_one_lt hq hq0).mpr h1
    obtain ⟨_, _, hlep⟩ := leptonWritheSkeinPairing_mirror_and_pos hq h1 g
    obtain ⟨hcore, _⟩ := borromeanCoreT_pos_and_polyP_neg_on_patch_cone hq h1 hq_hi
    have hgal : 0 < nucleonGaloisSectorSplit true q qi := by
      dsimp [nucleonGaloisSectorSplit]
      exact mul_pos hskein hcore
    exact ⟨hskein, hlep, hgal⟩

/-- Homogeneous `(a, b)`-cleared proton (`uud`) traced-volume fidelity numerator
`a² (a⁴ + a² b² + 2 b⁴)(a⁴ + b⁴)` at `q = a / b` (`0` fractions, valid over `ℤ`). -/
def homClearedXUUD {R : Type*} [CommRing R] (a b : R) : R :=
  a ^ 2 * (a ^ 4 + a ^ 2 * b ^ 2 + 2 * b ^ 4) * (a ^ 4 + b ^ 4)

/-- Homogeneous `(a, b)`-cleared neutron (`udd`) traced-volume fidelity numerator
`b⁴ (a² + b²)³` at `q = a / b` (`0` fractions, valid over `ℤ`). -/
def homClearedXUDD {R : Type*} [CommRing R] (a b : R) : R :=
  b ^ 4 * (a ^ 2 + b ^ 2) ^ 3

/-- Exact homogeneous `(a, b)` sum-of-squares factorization
`homClearedXUUD a b - homClearedXUDD a b = (a² - b²)((a⁴ + a² b² + b⁴)² + a⁴ b⁴)` over any
`[CommRing R]`. -/
theorem homCleared_uud_sub_udd_factorization {R : Type*} [CommRing R] (a b : R) :
    homClearedXUUD a b - homClearedXUDD a b =
      (a ^ 2 - b ^ 2) * ((a ^ 4 + a ^ 2 * b ^ 2 + b ^ 4) ^ 2 + a ^ 4 * b ^ 4) := by
  unfold homClearedXUUD homClearedXUDD
  ring

/-- Zero-instance falsifiable premise class isolating what genuinely remains open in `N5`
(`selected = "none"`):
1. Hypothesis `(H_α)` that the strong nucleon mass splitting is governed by the `N24`-passive
   traced-volume excitation functional plus intra-nucleon Cottingham EM without an overriding
   non-trace strong contribution;
2. `N5`'s particle-name Reading and single-component neutrino `σ₀^{±1}` carrier identification. -/
class N5TraceOnlyNucleonMassPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Assigned vacuum branch orientation (`true` selects `a > b`, i.e. `q > 1`). -/
  positiveVacuumBranch : Bool
  /-- Alignment of `positiveVacuumBranch` with positive free-neutron `β⁻` decay (`true`). -/
  beta_decay_branch_alignment : positiveVacuumBranch = true
  /-- Non-vacuous inhabited rational-pair witness `(a, b)` (`10 a ≥ 11 b > 0`, `5 a ≤ 6 b`) where
  both `6 · homClearedXUUD a b > 7 · homClearedXUDD a b` (`Δm_vol > m_e` at `8 G ≥ 7`) and
  `clearedNucleonGaloisSplit true a b > 0` (`N26` Galois weight-sector split) hold simultaneously,
  while the mirror pair `(b, a)` reverses both inequalities. -/
  trace_to_mass_and_galois_witness :
    ∃ a b : R,
      0 < b ∧ 11 * b ≤ 10 * a ∧ 5 * a ≤ 6 * b ∧
      7 * homClearedXUDD a b < 6 * homClearedXUUD a b ∧
      0 < clearedNucleonGaloisSplit positiveVacuumBranch a b ∧
      homClearedXUUD b a < homClearedXUDD b a ∧
      clearedNucleonGaloisSplit positiveVacuumBranch b a < 0

/-- Constructive non-vacuous `ℤ` satisfiability of `N5TraceOnlyNucleonMassPremise` at both
`(a, b) = (11, 10)` (`q = 1.1`) and `(a, b) = (111, 100)` (`q = 1.11`, enclosing our local
ambient patch benchmark `q₀ ≈ 1.10997858`), together with explicit mirror-pair `(100, 111)`
refutation. -/
theorem n5_trace_only_premise_satisfiable_at_11_10_and_111_100 :
    Nonempty (@N5TraceOnlyNucleonMassPremise ℤ _ _ _) ∧
    7 * homClearedXUDD (111 : ℤ) 100 < 6 * homClearedXUUD (111 : ℤ) 100 ∧
    homClearedXUUD (100 : ℤ) 111 < homClearedXUDD (100 : ℤ) 111 ∧
    clearedNucleonGaloisSplit true (111 : ℤ) 100 > 0 ∧
    clearedNucleonGaloisSplit true (100 : ℤ) 111 < 0 := by
  refine ⟨⟨{
    positiveVacuumBranch := true
    beta_decay_branch_alignment := rfl
    trace_to_mass_and_galois_witness := ⟨11, 10, by norm_num, by norm_num, by norm_num,
      by unfold homClearedXUDD homClearedXUUD; norm_num,
      by dsimp [clearedNucleonGaloisSplit, clearedBorromeanCoreT]; norm_num,
      by unfold homClearedXUDD homClearedXUUD; norm_num,
      by dsimp [clearedNucleonGaloisSplit, clearedBorromeanCoreT]; norm_num⟩
  }⟩, ?_, ?_, ?_, ?_⟩
  · unfold homClearedXUDD homClearedXUUD; norm_num
  · unfold homClearedXUDD homClearedXUUD; norm_num
  · dsimp [clearedNucleonGaloisSplit, clearedBorromeanCoreT]; norm_num
  · dsimp [clearedNucleonGaloisSplit, clearedBorromeanCoreT]; norm_num

end QOU.StandardModel.NeutronProtonTraceToMassSignLockN5N26
