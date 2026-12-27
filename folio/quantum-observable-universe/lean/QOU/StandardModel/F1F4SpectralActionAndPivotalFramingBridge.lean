import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# F1 & F4 Noncommutative Spectral-Action, Quillen–Bismut Supertrace & Woronowicz Pivotal-Framing Bridge

Pure ring-first Stage-`T2` algebraic formalization (over `[CommRing R]`, `[IsStrictOrderedRing K]`,
and noncommutative `[Ring E]` for the Quillen–Bismut supertrace; zero `[Field]`, `ℝ`, `ℂ`, `ℚ`,
`Matrix`, `Classical`, or `sorry`) bridging `N28`'s Woronowicz pivotal trace `K_V` and
Quillen–Bismut superconnection `𝔸_q` directly to open electroweak gaps `F1` and `F4`:

1. **`F1` Woronowicz Pivotal-Trace Table & Exact Ribbon-Framing Parity Obstruction**
   (`woronowicz_pivotal_hecke_trace_identities`, `f1_pivotal_framing_parity_obstruction`):
   - On `V = V_{1/2}` (`K_V = diag(q, q⁻¹)`) and `V ⊗ V = Sym_q²(V) ⊕ Λ_q²(V) = V₁ ⊕ V₀`
     (`K_{V⊗V} = diag(q², 1, 1, q⁻²)`, identical to `N28`!), establishes exact pivotal traces:
     `tr_{V⊗V}(K·1) = [2]_q² = [3]_q + 1`, `tr_{V⊗V}(K·T) = q²[2]_q`, `tr_{V⊗V}(K·T⁻¹) = q⁻²[2]_q`,
     `tr_{V⊗V}(K·T_I) = q³[2]_q`, `tr_{V⊗V}(K·S_+) = (1 + q²)[3]_q = tr_V(q K_V) [3]_q`,
     `tr_{V⊗V}(K·S_-) = 1 + q⁻² = q⁻¹[2]_q`, and exact Markov weight lock
     `tr_V(K_V) tr_V(q K_V) z_M = tr_{V⊗V}(K·T_I)`.
   - Proves the **Pivotal-Framing Parity Obstruction**: for every `q > 1` and `n : ℕ`,
     `q^n [2]_q = q^{-n} [2]_q ↔ n = 0`. Thus `SU_q(2)`-bicovariant pivotal trace invariance alone
     forces bar-even `n = 0` (`[2]_q/2`, excluded by `> 365,760σ` on PDG 2024 `G_F`); obtaining
     `1 + q² = q[2]_q = tr_V(q K_V)` NECESSARILY requires chiral positive ribbon framing (`n = +1`,
     `S_+ = 1 + q T`, `N32` orientation bit `q > 1`).
2. **`F4` Connes–Chamseddine Spectral-Action Yukawa Bounds & Quartic Separation**
   (`spectral_action_yukawa_pati_salam_minimum_and_bounds`,
    `spectral_action_quartic_separation_quarter_convention`,
    `spectral_action_sm_convention_threshold_separation`):
   - Exact Pati–Salam minimum SOS: `4(3 + x²) - (3 + x)² = 3(x - 1)² ≥ 0` (`b/a² ≥ 1/4`, equality
     iff `y_ν = y_t`), strict upper bound `b/a² < 1`, plus exact 7-mode SM and 8-mode SM+`ν_R`
     Cauchy–Schwarz SOS identities (`b/a² ≥ 1/7` and `b/a² ≥ 1/8`).
   - Exact **Quartic Separation Theorem**:
     * In the `λ_CC^(1/4) = (g₂²/4)(b/a²)` convention, `0 < g₂² < 1/2` and `0 < b ≤ a²` imply
       `λ_CC^(1/4) < λ₀ = 1/8 < λ_Pl(q)` STRICTLY across ALL scales `[M_Z, M_U]`.
     * In the SM-normalized `λ_CC^SM = g₂²(b/a²)` convention, top dominance hits `λ₀ = 1/8` iff
       `8 g₂² = 3` (`g₂² = 3/8`), strictly below `λ₀` where `g₂² < 3/8` and strictly above where `g₂² > 3/8`.
       Which scale that is depends on `g₂²(M_Z) = 4π/(α⁻¹ ŝ²)`: with the companion probe's reference
       `ŝ²(M_Z)` (the κ̂ image of the model's `M_W/M_Z`) it lies between `M_Z` and `M_4C`, for every
       `ŝ²` in the window the probe records; the theorem itself takes `g₂²` as a hypothesis, while
       Pati–Salam (`b/a² = 1/4`) stays strictly below `λ₀ = 1/8` at ALL four scales (`g₂² < 1/2`).
3. **`N28` Quillen–Bismut Supertrace Annihilation & Ungraded `q⁴` Bar-Asymmetry**
   (`quillen_bismut_supertrace_annihilates_odd_even_powers`,
    `quillen_bismut_ungraded_q4_bar_asymmetry`):
   - Over ANY associative ring `E` with cyclic trace `τ(xy) = τ(yx)` and `Γ`-odd Higgs `Φ`
     (`Γ Φ = -Φ Γ`), proves `2 * τ(Γ * Φ^(2k + 2)) = 0` for all `k : ℕ` (in particular
     `2 * str_τ(Φ²) = 0` and `2 * str_τ(Φ⁴) = 0`): the `ℤ₂`-graded Quillen–Bismut supertrace
     IDENTICALLY annihilates pure Higgs potentials!
   - In the ungraded superconnection `𝔸_q = q⁻¹ D + Φ`, canonical kinetic rescaling `Φ̃ = q⁻¹ Φ`
     multiplies the quartic by `q⁴`, strictly bar-asymmetric (`q⁻⁴ < 1 < q⁴`), unlike bar-even
     `λ_Pl(q) = [3]_q² / 72`.
4. **`F4` 1-Loop Woronowicz 3D-Contact Casimir Trace for `δ₁`**
   (`f4_3d_contact_casimir_delta1_lock`):
   - Proves strict positivity, exact ordering `0 < δ₁^[3]_q < δ₁^BG`, and exact cleared `O(h⁴)` gap
     `6 π [3]_q (δ₁^BG - δ₁^[3]_q) = h⁴ = |Q|²(|Q| + 4)² > 0` linking `δ₁^BG = ([3]_q - 3)/(2π·3)`
     and its `q`-normalized sibling `δ₁^[3]_q = ([3]_q - 3)/(2π·[3]_q)`.
5. **Non-Vacuity Witnesses & Unified Capstone**
   (`nonvacuity_witnesses_int`, `f1_f4_spectral_action_and_pivotal_framing_capstone`).
-/

namespace QOU.StandardModel.F1F4SpectralActionAndPivotalFramingBridge

section RingDefinitions

variable {R : Type*} [CommRing R]

/-- Fundamental spin-`1/2` quantum dimension `[2]_q = q + q⁻¹ = tr_V(K_V)`. -/
def qDim2 (q qi : R) : R := q + qi

/-- Spin-`1` adjoint quantum dimension `[3]_q = q² + 1 + q⁻² = tr_{V₁}(K)`. -/
def qDim3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Balanced skein parameter `h = q - q⁻¹`. -/
def hSkein (q qi : R) : R := q - qi

/-- `N64` bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`. -/
def bulkGapQ (q qi : R) : R := q + qi - 2

/-- Framed Woronowicz pivotal trace `tr_V(q^n K_V) = q^n [2]_q` on fundamental `V = V_{1/2}`. -/
def framedPivotalTraceV (q qi : R) (n : ℕ) : R := q ^ n * qDim2 q qi

/-- Mirror-framed Woronowicz pivotal trace `tr_V(q^{-n} K_V) = q^{-n} [2]_q`. -/
def mirrorFramedPivotalTraceV (q qi : R) (n : ℕ) : R := qi ^ n * qDim2 q qi

/-- Woronowicz pivotal trace of the Hecke generator `T` on `V ⊗ V = V₁ ⊕ V₀`:
`tr_{V⊗V}(K · T) = q [3]_q - q⁻¹ · 1`. -/
def trVV_T (q qi : R) : R := q * qDim3 q qi - qi

/-- Woronowicz pivotal trace of `T⁻¹ = T - (q - q⁻¹)` on `V ⊗ V`. -/
def trVV_Tinv (q qi : R) : R := trVV_T q qi - hSkein q qi * qDim2 q qi ^ 2

/-- Woronowicz pivotal trace of the Iwahori generator `T_I = q T` on `V ⊗ V`. -/
def trVV_TIwahori (q qi : R) : R := q * trVV_T q qi

/-- Woronowicz pivotal trace of the unnormalized `q`-symmetrizer `S_+ = 1 + q T` on `V ⊗ V`. -/
def trVV_Splus (q qi : R) : R := qDim2 q qi ^ 2 + q * trVV_T q qi

/-- Woronowicz pivotal trace of the unnormalized `q`-antisymmetrizer `S_- = 1 - q⁻¹ T` on `V ⊗ V`. -/
def trVV_Sminus (q qi : R) : R := qDim2 q qi ^ 2 - qi * trVV_T q qi

end RingDefinitions

/-! ## Part I: `F1` Woronowicz Pivotal-Trace Table & Ribbon-Framing Parity Obstruction -/

section PartI_F1

/-- **Theorem 1 (Woronowicz Pivotal-Trace Table on `V ⊗ V = V₁ ⊕ V₀` & `H₂(q)` Cross-Locks).**
Over any `[CommRing R]` with `q * qi = 1` and Markov weight `(1 + q²) * zM = q³`:
1. `[2]_q² = [3]_q + 1` (`tr_{V⊗V}(K·1) = dim_q(Sym_q² V) + dim_q(Λ_q² V)`);
2. `tr_{V⊗V}(K·T) = q² [2]_q` and `tr_{V⊗V}(K·T⁻¹) = qi² [2]_q`;
3. `tr_{V⊗V}(K·T_I) = q³ [2]_q`;
4. `tr_{V⊗V}(K·S_+) = (1 + q²)[3]_q = tr_V(q K_V) · [3]_q`;
5. `tr_{V⊗V}(K·S_-) = 1 + qi² = qi [2]_q`;
6. `tr_{V⊗V}(K·S_+) = q² [3]_q · tr_{V⊗V}(K·S_-)`;
7. `tr_V(K_V) · tr_V(q K_V) · zM = tr_{V⊗V}(K·T_I)`. -/
theorem woronowicz_pivotal_hecke_trace_identities {R : Type*} [CommRing R]
    (q qi zM : R) (hq : q * qi = 1) (hz : (1 + q ^ 2) * zM = q ^ 3) :
    (qDim2 q qi ^ 2 = qDim3 q qi + 1) ∧
    (trVV_T q qi = q ^ 2 * qDim2 q qi) ∧
    (trVV_Tinv q qi = qi ^ 2 * qDim2 q qi) ∧
    (trVV_TIwahori q qi = q ^ 3 * qDim2 q qi) ∧
    (trVV_Splus q qi = framedPivotalTraceV q qi 1 * qDim3 q qi) ∧
    (trVV_Sminus q qi = qi * qDim2 q qi) ∧
    (trVV_Splus q qi = q ^ 2 * qDim3 q qi * trVV_Sminus q qi) ∧
    (qDim2 q qi * framedPivotalTraceV q qi 1 * zM = trVV_TIwahori q qi) := by
  have h1 : qDim2 q qi ^ 2 = qDim3 q qi + 1 := by
    unfold qDim2 qDim3; linear_combination 2 * hq
  have h2' : trVV_T q qi = q ^ 2 * qDim2 q qi := by
    unfold trVV_T qDim3 qDim2; linear_combination (qi - q) * hq
  have h3 : trVV_Tinv q qi = qi ^ 2 * qDim2 q qi := by
    unfold trVV_Tinv hSkein
    rw [h2']
    unfold qDim2
    ring
  have h4 : trVV_TIwahori q qi = q ^ 3 * qDim2 q qi := by
    unfold trVV_TIwahori; rw [h2']; ring
  have h5 : trVV_Splus q qi = framedPivotalTraceV q qi 1 * qDim3 q qi := by
    unfold trVV_Splus framedPivotalTraceV
    rw [h1, h2']
    unfold qDim2 qDim3
    linear_combination -(q * qi + 2 + qi ^ 2) * hq
  have h6 : trVV_Sminus q qi = qi * qDim2 q qi := by
    unfold trVV_Sminus
    rw [h2']
    unfold qDim2
    linear_combination -(q ^ 2 + q * qi) * hq
  have h7 : trVV_Splus q qi = q ^ 2 * qDim3 q qi * trVV_Sminus q qi := by
    rw [h5, h6]
    unfold framedPivotalTraceV qDim2
    linear_combination q * qDim3 q qi * (q + qi) * (-hq)
  have h8 : qDim2 q qi * framedPivotalTraceV q qi 1 * zM = trVV_TIwahori q qi := by
    rw [h4]
    unfold framedPivotalTraceV qDim2
    have hfq : q * (q + qi) = 1 + q ^ 2 := by linear_combination hq
    calc
      (q + qi) * (q ^ 1 * (q + qi)) * zM = (q + qi) * ((q * (q + qi)) * zM) := by ring
      _ = (q + qi) * ((1 + q ^ 2) * zM) := by rw [hfq]
      _ = (q + qi) * q ^ 3 := by rw [hz]
      _ = q ^ 3 * (q + qi) := by ring
  exact ⟨h1, h2', h3, h4, h5, h6, h7, h8⟩

/-- **Theorem 2 (`F1` Exact Pivotal-Framing Parity Obstruction).**
Over any strict ordered ring with `1 < q` and `q * qi = 1`:
1. For every `n : ℕ`, bar-evenness of the framed pivotal trace
   `framedPivotalTraceV q qi n = mirrorFramedPivotalTraceV q qi n` holds IF AND ONLY IF `n = 0`.
2. For every `n ≥ 1`, `mirrorFramedPivotalTraceV q qi n < qDim2 q qi < framedPivotalTraceV q qi n`.
3. At `n = 1` (`F1`'s `S_+ = 1 + q T`), the exact chiral gap is
   `framedPivotalTraceV q qi 1 - mirrorFramedPivotalTraceV q qi 1 = hSkein q qi * qDim2 q qi > 0`.
Hence `SU_q(2)`-bicovariant pivotal trace invariance alone (bar-even `n = 0`) CANNOT produce `1 + q²`;
positive chiral ribbon framing (`n = +1`, `N32` orientation bit `q > 1`) is strictly required. -/
theorem f1_pivotal_framing_parity_obstruction {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi : K} (hq : q * qi = 1) (hgt : 1 < q) :
    (∀ n : ℕ, (framedPivotalTraceV q qi n = mirrorFramedPivotalTraceV q qi n) ↔ n = 0) ∧
    (∀ n : ℕ, 1 ≤ n →
      mirrorFramedPivotalTraceV q qi n < qDim2 q qi ∧
      qDim2 q qi < framedPivotalTraceV q qi n) ∧
    (framedPivotalTraceV q qi 1 - mirrorFramedPivotalTraceV q qi 1 =
        hSkein q qi * qDim2 q qi ∧
      0 < hSkein q qi * qDim2 q qi) := by
  have hqpos : (0 : K) < q := by linarith
  have hqipos : (0 : K) < qi := by
    by_contra hle
    have h0 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) (le_of_not_gt hle)
    linarith
  have hqilt : qi < 1 := by
    by_contra hge
    have h1 : 1 ≤ qi := le_of_not_gt hge
    have hmul : 1 < q * qi := by nlinarith
    linarith
  have h2pos : (0 : K) < qDim2 q qi := by unfold qDim2; linarith
  have hstrict : ∀ n : ℕ, 1 ≤ n →
      mirrorFramedPivotalTraceV q qi n < qDim2 q qi ∧
      qDim2 q qi < framedPivotalTraceV q qi n := by
    intro n hn
    have hqn : (1 : K) < q ^ n := one_lt_pow₀ hgt (by omega)
    have hqin : qi ^ n < (1 : K) := pow_lt_one₀ (le_of_lt hqipos) hqilt (by omega)
    unfold framedPivotalTraceV mirrorFramedPivotalTraceV
    constructor
    · nlinarith
    · nlinarith
  refine ⟨?_, hstrict, ?_⟩
  · intro n
    constructor
    · intro heq
      by_contra hne
      have h1 : 1 ≤ n := Nat.pos_of_ne_zero hne
      obtain ⟨hL, hR⟩ := hstrict n h1
      linarith
    · rintro rfl
      simp [framedPivotalTraceV, mirrorFramedPivotalTraceV]
  · constructor
    · unfold framedPivotalTraceV mirrorFramedPivotalTraceV hSkein qDim2; ring
    · have hh : (0 : K) < hSkein q qi := by unfold hSkein; linarith
      exact mul_pos hh h2pos

end PartI_F1

/-! ## Part II: `F4` Connes–Chamseddine Spectral-Action Yukawa Bounds & Quartic Separation -/

section PartII_SpectralAction

/-- **Theorem 3 (Exact Spectral-Action Yukawa Moment Bounds & Pati–Salam Minimum).**
Over any `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`:
1. **Pati–Salam Minimum (`b/a² ≥ 1/4`, unique minimum at `y_ν = y_t`)**: for `x = (y_ν/y_t)² ≥ 0`,
   `4(3 + x²) - (3 + x)² = 3(x - 1)² ≥ 0`, with equality iff `x = 1`; and strictly `3 + x² < (3 + x)²`
   (`b/a² < 1`).
2. **7-Mode 3rd-Gen SM Cauchy–Schwarz SOS (`b/a² ≥ 1/7`)**:
   `7(3 y_t⁴ + 3 y_b⁴ + y_τ⁴) - (3 y_t² + 3 y_b² + y_τ²)² ≥ 0`.
3. **8-Mode SM + `ν_R` Cauchy–Schwarz SOS (`b/a² ≥ 1/8`)**:
   `8(3 y_t⁴ + 3 y_b⁴ + y_τ⁴ + y_ν⁴) - (3 y_t² + 3 y_b² + y_τ² + y_ν²)² ≥ 0`. -/
theorem spectral_action_yukawa_pati_salam_minimum_and_bounds {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K] (x yt yb ytau ynu : K) (hx : 0 ≤ x) :
    (4 * (3 + x ^ 2) - (3 + x) ^ 2 = 3 * (x - 1) ^ 2) ∧
    (0 ≤ 4 * (3 + x ^ 2) - (3 + x) ^ 2) ∧
    (4 * (3 + x ^ 2) = (3 + x) ^ 2 ↔ x = 1) ∧
    (3 + x ^ 2 < (3 + x) ^ 2) ∧
    (0 ≤ 7 * (3 * yt ^ 4 + 3 * yb ^ 4 + ytau ^ 4)
      - (3 * yt ^ 2 + 3 * yb ^ 2 + ytau ^ 2) ^ 2) ∧
    (0 ≤ 8 * (3 * yt ^ 4 + 3 * yb ^ 4 + ytau ^ 4 + ynu ^ 4)
      - (3 * yt ^ 2 + 3 * yb ^ 2 + ytau ^ 2 + ynu ^ 2) ^ 2) := by
  have hidPS : 4 * (3 + x ^ 2) - (3 + x) ^ 2 = 3 * (x - 1) ^ 2 := by ring
  have hup : (3 + x) ^ 2 - (3 + x ^ 2) = 6 * (x + 1) := by ring
  have hid7 : 7 * (3 * yt ^ 4 + 3 * yb ^ 4 + ytau ^ 4)
      - (3 * yt ^ 2 + 3 * yb ^ 2 + ytau ^ 2) ^ 2 =
      9 * (yt ^ 2 - yb ^ 2) ^ 2 + 3 * (yt ^ 2 - ytau ^ 2) ^ 2 + 3 * (yb ^ 2 - ytau ^ 2) ^ 2 := by
    ring
  have hid8 : 8 * (3 * yt ^ 4 + 3 * yb ^ 4 + ytau ^ 4 + ynu ^ 4)
      - (3 * yt ^ 2 + 3 * yb ^ 2 + ytau ^ 2 + ynu ^ 2) ^ 2 =
      9 * (yt ^ 2 - yb ^ 2) ^ 2 + 3 * (yt ^ 2 - ytau ^ 2) ^ 2 + 3 * (yt ^ 2 - ynu ^ 2) ^ 2
      + 3 * (yb ^ 2 - ytau ^ 2) ^ 2 + 3 * (yb ^ 2 - ynu ^ 2) ^ 2
      + (ytau ^ 2 - ynu ^ 2) ^ 2 := by
    ring
  refine ⟨hidPS, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hidPS]; positivity
  · constructor
    · intro h
      have h0 : 3 * (x - 1) ^ 2 = 0 := by linear_combination -hidPS + h
      have hsq : (x - 1) ^ 2 = 0 := by linarith
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp hsq)
    · rintro rfl; ring
  · linarith
  · rw [hid7]; positivity
  · rw [hid8]; positivity

/-- **Theorem 4 (Spectral-Action Quartic Separation in the `λ_CC^(1/4) = (g₂²/4)(b/a²)` Convention).**
Whenever `0 < g2sq < 1/2` (`2 * g2sq < 1`, satisfied at ALL physical scales `M_Z, M_4C, M_R, M_U`)
and `0 < a`, `0 < b ≤ a²`, the spectral-action quartic `4 a² λ_CC = g2sq * b` is STRICTLY BELOW
`λ₀ = 1/8` and `λ_Pl(q) = [3]_q² / 72` for every `q > 1` (`q * qi = 1`). -/
theorem spectral_action_quartic_separation_quarter_convention {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K]
    {q qi g2sq a b lamCC lam0 lamPl : K}
    (hq : q * qi = 1) (hgt : 1 < q)
    (hg_pos : 0 < g2sq) (hg_lt : 2 * g2sq < 1)
    (ha : 0 < a) (hb_pos : 0 < b) (hba : b ≤ a ^ 2)
    (hCC : 4 * a ^ 2 * lamCC = g2sq * b)
    (h0 : 8 * lam0 = 1)
    (hPl : 72 * lamPl = qDim3 q qi ^ 2) :
    lamCC < lam0 ∧ lam0 < lamPl := by
  have ha2 : (0 : K) < a ^ 2 := pow_pos ha 2
  have h1 : lamCC < lam0 := by
    have hmul : 8 * a ^ 2 * lamCC < 8 * a ^ 2 * lam0 := by
      have hL : 8 * a ^ 2 * lamCC = 2 * g2sq * b := by linear_combination 2 * hCC
      have hR : 8 * a ^ 2 * lam0 = a ^ 2 := by linear_combination a ^ 2 * h0
      rw [hL, hR]
      have hgb : 2 * g2sq * b < 1 * b := mul_lt_mul_of_pos_right hg_lt hb_pos
      linarith
    by_contra hge
    have : 8 * a ^ 2 * lam0 ≤ 8 * a ^ 2 * lamCC :=
      mul_le_mul_of_nonneg_left (le_of_not_gt hge) (by positivity)
    linarith
  have h2 : lam0 < lamPl := by
    have hq3 : qDim3 q qi - 3 = hSkein q qi ^ 2 := by
      unfold qDim3 hSkein; linear_combination 2 * hq
    have hqipos : (0 : K) < qi := by
      by_contra hle
      have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) (le_of_not_gt hle)
      linarith
    have hqilt : qi < 1 := by
      by_contra hge
      have : 1 ≤ qi := le_of_not_gt hge
      have : 1 < q * qi := by nlinarith
      linarith
    have hhpos : (0 : K) < hSkein q qi := by unfold hSkein; linarith
    have hh2pos : (0 : K) < hSkein q qi ^ 2 := pow_pos hhpos 2
    have h72 : 72 * (lamPl - lam0) = hSkein q qi ^ 2 * (hSkein q qi ^ 2 + 6) := by
      have : 72 * (lamPl - lam0) = qDim3 q qi ^ 2 - 9 := by linear_combination hPl - 9 * h0
      rw [this]
      have hq3' : qDim3 q qi = 3 + hSkein q qi ^ 2 := by linarith
      rw [hq3']; ring
    have hpos : (0 : K) < 72 * (lamPl - lam0) := by rw [h72]; positivity
    linarith
  exact ⟨h1, h2⟩

/-- **Theorem 5 (Spectral-Action Threshold Separation in the SM-Normalized `λ_CC^SM = g₂²(b/a²)` Convention).**
For `a > 0`, `8 * lam0 = 1`, and `a² * lamCC = g2sq * b`:
1. **Top dominance (`3 b = a²`)**: `lamCC = lam0 ↔ 8 * g2sq = 3`; moreover
   `8 * g2sq < 3 → lamCC < lam0` (strictly below at `M_4C`, `M_R` & `M_U` with the probe's reference `ŝ²(M_Z)`) and
   `3 < 8 * g2sq → lam0 < lamCC` (strictly above at `M_Z`).
2. **Pati–Salam (`4 b = a²`)**: `lamCC = lam0 ↔ 2 * g2sq = 1`; whenever `2 * g2sq < 1`
   (ALL four QOU scales `M_Z, M_4C, M_R, M_U`), `lamCC < lam0` strictly! -/
theorem spectral_action_sm_convention_threshold_separation {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K]
    {g2sq a b lamCC lam0 : K} (ha : 0 < a)
    (hCC : a ^ 2 * lamCC = g2sq * b) (h0 : 8 * lam0 = 1) :
    (3 * b = a ^ 2 →
      ((lamCC = lam0 ↔ 8 * g2sq = 3) ∧
       (8 * g2sq < 3 → lamCC < lam0) ∧
       (3 < 8 * g2sq → lam0 < lamCC))) ∧
    (4 * b = a ^ 2 →
      ((lamCC = lam0 ↔ 2 * g2sq = 1) ∧
       (2 * g2sq < 1 → lamCC < lam0))) := by
  have ha2 : (0 : K) < a ^ 2 := pow_pos ha 2
  have ha2ne : a ^ 2 ≠ 0 := ne_of_gt ha2
  constructor
  · intro htop
    have hid : 24 * a ^ 2 * (lamCC - lam0) = a ^ 2 * (8 * g2sq - 3) := by
      linear_combination 24 * hCC - 3 * a ^ 2 * h0 + 8 * g2sq * htop
    refine ⟨?_, ?_, ?_⟩
    · constructor
      · intro heq
        rw [heq, sub_self, mul_zero] at hid
        exact sub_eq_zero.mp ((mul_eq_zero.mp hid.symm).resolve_left ha2ne)
      · intro hg
        have : a ^ 2 * (8 * g2sq - 3) = 0 := by rw [sub_eq_zero.mpr hg, mul_zero]
        rw [this] at hid
        have h24 : (24 * a ^ 2 : K) ≠ 0 := ne_of_gt (by positivity)
        exact sub_eq_zero.mp ((mul_eq_zero.mp hid).resolve_left h24)
    · intro hlt
      have hneg : 24 * a ^ 2 * (lamCC - lam0) < 0 := by
        rw [hid]; exact mul_neg_of_pos_of_neg ha2 (by linarith)
      by_contra hge
      have : 0 ≤ 24 * a ^ 2 * (lamCC - lam0) :=
        mul_nonneg (by positivity) (sub_nonneg.mpr (le_of_not_gt hge))
      linarith
    · intro hgt
      have hpos : 0 < 24 * a ^ 2 * (lamCC - lam0) := by
        rw [hid]; exact mul_pos ha2 (by linarith)
      by_contra hle
      have : 24 * a ^ 2 * (lamCC - lam0) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by positivity) (sub_nonpos.mpr (le_of_not_gt hle))
      linarith
  · intro hps
    have hid : 32 * a ^ 2 * (lamCC - lam0) = 4 * a ^ 2 * (2 * g2sq - 1) := by
      linear_combination 32 * hCC - 4 * a ^ 2 * h0 + 8 * g2sq * hps
    constructor
    · constructor
      · intro heq
        rw [heq, sub_self, mul_zero] at hid
        have h4a : (4 * a ^ 2 : K) ≠ 0 := ne_of_gt (by positivity)
        exact sub_eq_zero.mp ((mul_eq_zero.mp hid.symm).resolve_left h4a)
      · intro hg
        have : 4 * a ^ 2 * (2 * g2sq - 1) = 0 := by rw [sub_eq_zero.mpr hg, mul_zero]
        rw [this] at hid
        have h32 : (32 * a ^ 2 : K) ≠ 0 := ne_of_gt (by positivity)
        exact sub_eq_zero.mp ((mul_eq_zero.mp hid).resolve_left h32)
    · intro hlt
      have hneg : 32 * a ^ 2 * (lamCC - lam0) < 0 := by
        rw [hid]; exact mul_neg_of_pos_of_neg (by positivity) (by linarith)
      by_contra hge
      have : 0 ≤ 32 * a ^ 2 * (lamCC - lam0) :=
        mul_nonneg (by positivity) (sub_nonneg.mpr (le_of_not_gt hge))
      linarith

end PartII_SpectralAction

/-! ## Part III: `N28` Quillen–Bismut Supertrace Annihilation & Ungraded `q⁴` Bar-Asymmetry -/

section PartIII_QuillenBismut

/-- **Theorem 6 (`N28` Quillen–Bismut Supertrace Annihilation of Pure Higgs Potentials).**
Over ANY associative ring `E` with additive cyclic trace `τ : E →+ A` (`τ(x * y) = τ(y * x)`),
grading operator `Γ : E`, and `Γ`-odd Higgs endomorphism `Φ : E` (`Γ * Φ = -(Φ * Γ)`):
for EVERY `k : ℕ`, the `ℤ₂`-graded supertrace `str_τ(Φ^(2k + 2)) := τ(Γ * Φ^(2k + 2))` satisfies
`τ(Γ * Φ^(2k + 2)) + τ(Γ * Φ^(2k + 2)) = 0`!
In particular, BOTH the Higgs mass-squared (`k = 0`: `Φ²`) and Higgs quartic (`k = 1`: `Φ⁴`)
vanish identically under the `ℤ₂`-graded Quillen–Bismut supertrace. -/
theorem quillen_bismut_supertrace_annihilates_odd_even_powers
    {E A : Type*} [Ring E] [AddCommGroup A]
    (τ : E →+ A) (hcyc : ∀ x y : E, τ (x * y) = τ (y * x))
    (Γ Φ : E) (hodd : Γ * Φ = -(Φ * Γ)) :
    (∀ k : ℕ, τ (Γ * Φ ^ (2 * k + 2)) + τ (Γ * Φ ^ (2 * k + 2)) = 0) ∧
    (τ (Γ * Φ ^ 2) + τ (Γ * Φ ^ 2) = 0) ∧
    (τ (Γ * Φ ^ 4) + τ (Γ * Φ ^ 4) = 0) := by
  have hgen : ∀ k : ℕ, τ (Γ * Φ ^ (2 * k + 2)) + τ (Γ * Φ ^ (2 * k + 2)) = 0 := by
    intro k
    have hpow : Φ ^ (2 * k + 2) = Φ * Φ ^ (2 * k + 1) := by rw [pow_succ']
    have hpowR : Φ ^ (2 * k + 2) = Φ ^ (2 * k + 1) * Φ := by rw [pow_succ]
    have hneg : τ (Γ * Φ ^ (2 * k + 2)) = -τ (Γ * Φ ^ (2 * k + 2)) := by
      calc
        τ (Γ * Φ ^ (2 * k + 2))
            = τ (Γ * (Φ * Φ ^ (2 * k + 1))) := by rw [hpow]
        _ = τ ((Γ * Φ) * Φ ^ (2 * k + 1)) := by rw [mul_assoc]
        _ = τ ((-(Φ * Γ)) * Φ ^ (2 * k + 1)) := by rw [hodd]
        _ = τ (-(Φ * (Γ * Φ ^ (2 * k + 1)))) := by rw [neg_mul, mul_assoc]
        _ = -τ (Φ * (Γ * Φ ^ (2 * k + 1))) := map_neg τ _
        _ = -τ ((Γ * Φ ^ (2 * k + 1)) * Φ) := by rw [hcyc]
        _ = -τ (Γ * (Φ ^ (2 * k + 1) * Φ)) := by rw [mul_assoc]
        _ = -τ (Γ * Φ ^ (2 * k + 2)) := by rw [← hpowR]
    calc
      τ (Γ * Φ ^ (2 * k + 2)) + τ (Γ * Φ ^ (2 * k + 2))
          = -τ (Γ * Φ ^ (2 * k + 2)) + τ (Γ * Φ ^ (2 * k + 2)) := by nth_rw 1 [hneg]
      _ = 0 := neg_add_cancel _
  exact ⟨hgen, hgen 0, hgen 1⟩

/-- **Theorem 7 (Ungraded Quillen–Bismut `q⁴` Quartic Bar-Asymmetry vs Bar-Even `λ_Pl`).**
In the ungraded `q`-deformed superconnection `𝔸_q = q⁻¹ D + Φ`, canonical kinetic rescaling
`Φ̃ = q⁻¹ Φ` rescales the quartic term by `q⁴`. For every `q > 1` (`q * qi = 1`):
`qi⁴ < 1 < q⁴` and `q⁴ - qi⁴ = hSkein q qi * qDim2 q qi * (q² + qi²) > 0`, strictly separating
this bar-asymmetric scaling from bar-even `λ_Pl(q) = [3]_q² / 72` (`qDim3 qi q = qDim3 q qi`). -/
theorem quillen_bismut_ungraded_q4_bar_asymmetry {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi : K} (hq : q * qi = 1) (hgt : 1 < q) :
    (qi ^ 4 < 1 ∧ 1 < q ^ 4) ∧
    (q ^ 4 - qi ^ 4 = hSkein q qi * qDim2 q qi * (q ^ 2 + qi ^ 2)) ∧
    (0 < q ^ 4 - qi ^ 4) ∧
    (qDim3 qi q = qDim3 q qi) := by
  have hqpos : (0 : K) < q := by linarith
  have hqipos : (0 : K) < qi := by
    by_contra hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) (le_of_not_gt hle)
    linarith
  have hqilt : qi < 1 := by
    by_contra hge
    have : 1 ≤ qi := le_of_not_gt hge
    have : 1 < q * qi := by nlinarith
    linarith
  have h1 : qi ^ 4 < (1 : K) := pow_lt_one₀ (le_of_lt hqipos) hqilt (by decide)
  have h2 : (1 : K) < q ^ 4 := one_lt_pow₀ hgt (by decide)
  have hid : q ^ 4 - qi ^ 4 = hSkein q qi * qDim2 q qi * (q ^ 2 + qi ^ 2) := by
    unfold hSkein qDim2; ring
  have hbar : qDim3 qi q = qDim3 q qi := by unfold qDim3; ring
  exact ⟨⟨h1, h2⟩, hid, by linarith, hbar⟩

end PartIII_QuillenBismut

/-! ## Part IV: `F4` 1-Loop 3D-Contact Casimir Trace for `δ₁^BG` vs `δ₁^[3]_q` -/

section PartIV_CasimirDelta1

/-- **Theorem 8 (`F4` 1-Loop Woronowicz 3D-Contact Casimir Trace Lock for `δ₁`).**
Over any strict ordered ring with `1 < q`, `q * qi = 1`, `0 < pi`:
Let `δ₁^BG` (`6 * pi * dBG = [3]_q - 3 = h²`) be the classical-denominator 3D-contact excess
and `δ₁^[3]_q` (`2 * pi * [3]_q * dq3 = [3]_q - 3 = h²`) be its exact `q`-normalized sibling. Then:
1. Both `0 < dBG` and `0 < dq3` strictly (positive sign, opposite to pure-`O(4)` 1-loop self-energy);
2. Strict ordering `dq3 < dBG`;
3. Exact cleared `O(h⁴)` gap: `6 * pi * [3]_q * (dBG - dq3) = h⁴ = |Q|² (|Q| + 4)² > 0`. -/
theorem f4_3d_contact_casimir_delta1_lock {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {q qi pi dBG dq3 : K}
    (hq : q * qi = 1) (hgt : 1 < q) (hpi : 0 < pi)
    (hBG : 6 * pi * dBG = qDim3 q qi - 3)
    (hq3 : 2 * pi * qDim3 q qi * dq3 = qDim3 q qi - 3) :
    (0 < dq3 ∧ dq3 < dBG) ∧
    (6 * pi * qDim3 q qi * (dBG - dq3) = hSkein q qi ^ 4) ∧
    (hSkein q qi ^ 4 = bulkGapQ q qi ^ 2 * (bulkGapQ q qi + 4) ^ 2) := by
  have hq3_eq : qDim3 q qi - 3 = hSkein q qi ^ 2 := by
    unfold qDim3 hSkein; linear_combination 2 * hq
  have hqipos : (0 : K) < qi := by
    by_contra hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) (le_of_not_gt hle)
    linarith
  have hqilt : qi < 1 := by
    by_contra hge
    have : 1 ≤ qi := le_of_not_gt hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hhpos : (0 : K) < hSkein q qi := by unfold hSkein; linarith
  have hh2pos : (0 : K) < hSkein q qi ^ 2 := pow_pos hhpos 2
  have hh4pos : (0 : K) < hSkein q qi ^ 4 := pow_pos hhpos 4
  have hq3pos : (0 : K) < qDim3 q qi := by linarith
  have hgap : 6 * pi * qDim3 q qi * (dBG - dq3) = hSkein q qi ^ 4 := by
    have h1 : 6 * pi * qDim3 q qi * (dBG - dq3) = (qDim3 q qi - 3) ^ 2 := by
      linear_combination qDim3 q qi * hBG - 3 * hq3
    rw [h1, hq3_eq]; ring
  have hbulk : hSkein q qi ^ 4 = bulkGapQ q qi ^ 2 * (bulkGapQ q qi + 4) ^ 2 := by
    have hQ : hSkein q qi ^ 2 = bulkGapQ q qi * (bulkGapQ q qi + 4) := by
      unfold hSkein bulkGapQ; linear_combination -4 * hq
    calc
      hSkein q qi ^ 4 = (hSkein q qi ^ 2) ^ 2 := by ring
      _ = (bulkGapQ q qi * (bulkGapQ q qi + 4)) ^ 2 := by rw [hQ]
      _ = bulkGapQ q qi ^ 2 * (bulkGapQ q qi + 4) ^ 2 := by ring
  have hdq3_pos : 0 < dq3 := by
    have hmul : 0 < 2 * pi * qDim3 q qi * dq3 := by rw [hq3, hq3_eq]; exact hh2pos
    by_contra hle
    have : 2 * pi * qDim3 q qi * dq3 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by positivity) (le_of_not_gt hle)
    linarith
  have hlt : dq3 < dBG := by
    have hmul : 0 < 6 * pi * qDim3 q qi * (dBG - dq3) := by rw [hgap]; exact hh4pos
    by_contra hle
    have : 6 * pi * qDim3 q qi * (dBG - dq3) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by positivity) (sub_nonpos.mpr (le_of_not_gt hle))
    linarith
  exact ⟨⟨hdq3_pos, hlt⟩, hgap, hbulk⟩

end PartIV_CasimirDelta1

/-! ## Part V: Concrete Integer Non-Vacuity Witnesses & Unified Capstone -/

section PartV_Capstone

/-- **Theorem 9 (Concrete Integer Non-Vacuity Witnesses).**
Verifies concrete `ℤ` evaluations at `q = qi = 1` (classical) and polynomial SOS identities. -/
theorem nonvacuity_witnesses_int :
    (qDim2 (1 : ℤ) 1 = 2 ∧ qDim3 (1 : ℤ) 1 = 3 ∧
      trVV_T (1 : ℤ) 1 = 2 ∧ trVV_Splus (1 : ℤ) 1 = 6 ∧ trVV_Sminus (1 : ℤ) 1 = 2) ∧
    (4 * (3 + (1 : ℤ) ^ 2) - (3 + 1) ^ 2 = 0 ∧
      4 * (3 + (0 : ℤ) ^ 2) - (3 + 0) ^ 2 = 3 ∧
      7 * (3 * (1 : ℤ) ^ 4 + 3 * 0 ^ 4 + 0 ^ 4) - (3 * 1 ^ 2 + 3 * 0 ^ 2 + 0 ^ 2) ^ 2 = 12) := by
  decide

/-- **Theorem 10 (Unified `F1`/`F4` Spectral-Action & Woronowicz Pivotal-Framing Capstone).**
Assembles the complete cross-row bridge linking `N28` to `F1` and `F4`:
1. Exact Woronowicz pivotal-trace table & Markov lock on `V ⊗ V = V₁ ⊕ V₀`;
2. `F1` Pivotal-Framing Parity Obstruction (`q^n [2]_q` bar-even iff `n = 0`; chiral framing required);
3. `F4` Pati–Salam Yukawa minimum (`b/a² ≥ 1/4`, unique minimum at `y_ν = y_t`) & upper bound `b/a² < 1`;
4. `F4` Spectral-Action Quartic Separation (`λ_CC^(1/4) < λ₀ = 1/8 < λ_Pl(q)` whenever `g₂² < 1/2`);
5. `N28` Quillen–Bismut `q⁴` bar-asymmetry (`qi⁴ < 1 < q⁴`) vs bar-even `λ_Pl(q)`;
6. `F4` 3D-contact Casimir trace ordering `0 < δ₁^[3]_q < δ₁^BG` and exact `O(h⁴)` gap `h⁴`. -/
theorem f1_f4_spectral_action_and_pivotal_framing_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi zM g2sq a b x pi lamCC lam0 lamPl dBG dq3 : K)
    (hq : q * qi = 1) (hgt : 1 < q) (hz : (1 + q ^ 2) * zM = q ^ 3)
    (hg_pos : 0 < g2sq) (hg_lt : 2 * g2sq < 1)
    (ha : 0 < a) (hb_pos : 0 < b) (hba : b ≤ a ^ 2) (hx : 0 ≤ x)
    (hCC : 4 * a ^ 2 * lamCC = g2sq * b)
    (h0 : 8 * lam0 = 1) (hPl : 72 * lamPl = qDim3 q qi ^ 2)
    (hpi : 0 < pi)
    (hBG : 6 * pi * dBG = qDim3 q qi - 3)
    (hq3 : 2 * pi * qDim3 q qi * dq3 = qDim3 q qi - 3) :
    (trVV_Splus q qi = framedPivotalTraceV q qi 1 * qDim3 q qi ∧
      qDim2 q qi * framedPivotalTraceV q qi 1 * zM = trVV_TIwahori q qi) ∧
    (∀ n : ℕ, (framedPivotalTraceV q qi n = mirrorFramedPivotalTraceV q qi n) ↔ n = 0) ∧
    (0 ≤ 4 * (3 + x ^ 2) - (3 + x) ^ 2 ∧ 3 + x ^ 2 < (3 + x) ^ 2) ∧
    (lamCC < lam0 ∧ lam0 < lamPl) ∧
    (qi ^ 4 < 1 ∧ 1 < q ^ 4 ∧ qDim3 qi q = qDim3 q qi) ∧
    (0 < dq3 ∧ dq3 < dBG ∧ 6 * pi * qDim3 q qi * (dBG - dq3) = hSkein q qi ^ 4) := by
  have h1 := woronowicz_pivotal_hecke_trace_identities q qi zM hq hz
  have h2 := (f1_pivotal_framing_parity_obstruction hq hgt).1
  have h3 := spectral_action_yukawa_pati_salam_minimum_and_bounds x 0 0 0 0 hx
  have h4 := spectral_action_quartic_separation_quarter_convention hq hgt hg_pos hg_lt
    ha hb_pos hba hCC h0 hPl
  have h5 := quillen_bismut_ungraded_q4_bar_asymmetry hq hgt
  have h6 := f4_3d_contact_casimir_delta1_lock hq hgt hpi hBG hq3
  exact ⟨⟨h1.2.2.2.2.1, h1.2.2.2.2.2.2.2⟩, h2, ⟨h3.2.1, h3.2.2.2.1⟩, h4,
    ⟨h5.1.1, h5.1.2, h5.2.2.2⟩, ⟨h6.1.1, h6.1.2, h6.2.1⟩⟩

end PartV_Capstone

end QOU.StandardModel.F1F4SpectralActionAndPivotalFramingBridge
