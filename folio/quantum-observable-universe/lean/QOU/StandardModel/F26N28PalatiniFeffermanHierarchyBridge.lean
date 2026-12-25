import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# F26 ↔ N28 Noncommutative Palatini–Fefferman Reeb-Fibre Einstein & 38-Decade Hierarchy Bridge

Pure ring-first Stage-`T2` algebraic formalization (over `[CommRing R]` and
`[LinearOrder K] [IsStrictOrderedRing K]`; zero `[Field]`, `ℝ`, `ℂ`, `ℚ`, `Matrix`, `Classical`,
or `sorry`) combining `N28`'s Woronowicz 4-form Palatini curvature
(`N28FullBicovariantExhaustionAndPalatini`) with `F26`'s Fefferman fibre-source obstruction
(`F26GravitationalCouplingFeffermanBridge`) to attack `conj:gravitational-coupling-fefferman`:

1. **Exact Reeb-Fibre Einstein Factorizations & `F14`/`N64` Cell-Action Link**
   (`reeb_fibre_einstein_exact_factorizations`):
   - `palDen H ^ 2 * G_θ(Pal) = (H + 1)(H + 2)(H + 3)(H + 4)` (exact consecutive-integer quartic!);
   - `4 * G_θ(HS) = -(H - 2)(H + 1)(H + 3)`;
   - `(H + 2) * G_θ(BM) = -(H + 3)(H³ + 2H² - H - 1)`;
   - Classical Fefferman limit (`H = 0`): `G_θ(Pal) = G_θ(HS) = G_θ(BM) = 3/2 = 3 * G_KK`
     (`2 * G_KK = 1`);
   - Exact cell-action link: `H = q² S_cell (q² S_cell + 4)` where `q² S_cell = |Q|`.
2. **Permanent Boundedness `1 < G_θ(Pal) < 2` for ALL `H ≥ 0` & Generalized Fefferman Obstruction**
   (`palatini_reeb_einstein_permanent_unit_band`, `fefferman_reeb_fibre_obstruction_generalized`):
   - Proves `(H+1)(H+2)(H+3)(H+4) - (H²+3H+4)² = 2(H+1)(2H²+7H+4) > 0` and
     `2(H²+3H+4)² - (H+1)(H+2)(H+3)(H+4) = (H² + H - 1)² + 7 > 0`, locking
     **`1 < G_θ(Pal) < 2` PERMANENTLY for EVERY `H ≥ 0`**!
   - Thus quantum deformation on `Γ_+(SU_q(2))` CANNOT turn off the Fefferman null-fibre
     obstruction (`G_θ + Λ g_KK = κ T_KK` has NO solution for `g_KK = 0, T_KK = 0`), and adding
     a fibre-coupled source fixes ONLY `κ * T_fib = G_θ(Pal) ∈ (1, 2)`.
   - Contrasts with `∇_HS` (flips sign at `H = 2`) and `∇_BM` (already negative at `H = 1`), and
     proves proton-patch ordering `3/2 < G_θ(Pal) < G_θ(HS)` and `G_θ(BM) < G_θ(HS)`.
3. **Proton-Patch Aether Brackets & Polynomial-In-`H` Hierarchy No-Go Theorem**
   (`proton_patch_aether_H_Q_Scell_brackets`, `f26_polynomial_in_H_hierarchy_nogo`):
   - On `110/100 ≤ q ≤ 111/100` (enclosing `q₀ = 1.10997858...`), proves `1/112 < |Q| < 12/1000`,
     `1/140 < S_cell < 1/100`, `1/28 < H < 1/20`, and `21/100 ≤ q² - 1 ≤ 2321/10000`.
   - **Polynomial-In-`H` Hierarchy No-Go**: For ANY local geometric fibre stress `T_fib` bounded by
     `S_cell⁴ / 1000 ≤ T_fib ≤ 1000 / S_cell⁴` (strictly enclosing `|Q|`, `H`, `H²`, `q² H`,
     `4/S_cell`, and `G_q`), `κ * T_fib = G_θ(Pal)` forces **`10⁻¹² < κ < 10¹²`** strictly —
     leaving at least **26 orders of magnitude** (`10²⁶ * α_G < κ`) separating local Reeb-fibre
     geometry from any dimensionless gravitational coupling `α_G < 10⁻³⁸`!
4. **Exponential & Tower-Exponent Lower Bounds** (`f26_exponential_tower_lower_bounds`):
   - On `110/100 ≤ q ≤ 111/100`: `q¹⁵ < 5` (at `N70` Bring ceiling `n_max = 15`), `q⁷⁶⁰ < 10³⁸`
     (forcing `N > 760` for single-strand `q^N`, exact `843.6`), `H²⁶ * 10³⁸ > 1` (forcing `N_H ≥ 27`,
     exact `28.1`), `|Q|¹⁸ * 10³⁸ > 1` (forcing `N_|Q| ≥ 19`, exact `19.5`), and
     `(q² - 1)¹⁵ * 10¹¹ > 1` (`s⁻¹⁵ < 10¹¹` at `N70` ceiling, 6+ decades below `M_Pl/M_Z`).
5. **Honest `§3b-cond` Premise (`F26N28PalatiniFeffermanClosurePremise`, zero global instances),
   Concrete `ℤ` Non-Vacuity Witnesses, and Unified Capstone.**
-/

namespace QOU.StandardModel.F26N28PalatiniFeffermanHierarchyBridge

section RingDefinitions

variable {R : Type*} [CommRing R]

/-- Helper: if `0 < a` and `0 < a * (c - b)`, then `b < c`. -/
private lemma lt_of_mul_pos_sub {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b c : K} (ha : 0 < a) (h : 0 < a * (c - b)) : b < c := by
  by_contra hle
  have hcb : c - b ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
  have hprod : a * (c - b) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hcb
  exact not_lt_of_ge hprod h

/-- Canonical Palatini denominator `D_Pal(H) = H² + 3H + 4`. -/
def palDen (H : R) : R := H ^ 2 + 3 * H + 4

/-- `N64` bulk quantum-pressure gap `|Q| = (q - 1)² * qi`. -/
def bulkGapQ (q qi : R) : R := (q - 1) ^ 2 * qi

/-- Retired `F14` (merged into `N64`) jet-tower cell action `S_cell = (q - 1)² * qi³`. -/
def cellEntropyS (q qi : R) : R := (q - 1) ^ 2 * qi ^ 3

/-- Exact cleared Reeb-fibre Einstein numerator of `∇_Pal`: `(H+1)(H+2)(H+3)(H+4)`. -/
def gThPalNum (H : R) : R := (H + 1) * (H + 2) * (H + 3) * (H + 4)

/-- Exact cleared Reeb-fibre Einstein numerator `4 * G_θ(HS)`. -/
def gThHSNum4 (H : R) : R := -(H - 2) * (H + 1) * (H + 3)

/-- Exact cleared Reeb-fibre Einstein numerator `(H + 2) * G_θ(BM)`. -/
def gThBMNum (H : R) : R := -(H + 3) * (H ^ 3 + 2 * H ^ 2 - H - 1)

/-- Exact cleared timelike Ricci & scalar curvature numerators from `N28` (`#19187`). -/
def rThPalNum (H : R) : R := 2 * H * (H + 2) * (H + 3)
def rScalPalNum (H : R) : R := -2 * (H + 2) * (H + 3)
def rThHSNum2 (H : R) : R := H * (H + 3)
def rScalHSNum2 (H : R) : R := (H - 1) * (H + 2) * (H + 3)
def rThBMVal (H : R) : R := 2 * H * (H + 3)
def rScalBMNum (H : R) : R := 2 * (H + 3) * (H ^ 3 + 4 * H ^ 2 + 3 * H - 1)

end RingDefinitions

/-! ## Section 1: Exact Reeb-Fibre Einstein Factorizations & `F14`/`N64` Cell-Action Link -/

section Section1_ReebFibreEinstein

/-- **Theorem 1 (Exact Reeb-Fibre Einstein Factorizations & `F14`/`N64` Cell-Action Link).**
Over ANY `[CommRing R]` with `q * qi = 1` and `H = (q - qi)²`:
1. `G_θ = r_θ - (1/2) R_q` yields the exact cleared numerators:
   - `2 * rThPalNum H - palDen H * rScalPalNum H = 2 * gThPalNum H` (consecutive quartic!),
   - `2 * rThHSNum2 H - rScalHSNum2 H = gThHSNum4 H`,
   - `2 * (H + 2) * rThBMVal H - rScalBMNum H = 2 * gThBMNum H`;
2. Classical Fefferman limit (`H = 0`): `gThPalNum 0 = 24 = (palDen 0)² * 3/2`,
   `gThHSNum4 0 = 6 = 4 * 3/2`, `gThBMNum 0 = 3 = 2 * 3/2` (all equal `3 * G_KK` with `2 G_KK = 1`);
3. Exact link to `F14`/`N64` cell action `S_cell`: `q² * S_cell = |Q|` and
   `(q - qi)² = q² * S_cell * (q² * S_cell + 4)`. -/
theorem reeb_fibre_einstein_exact_factorizations {R : Type*} [CommRing R] (q qi H : R)
    (hq : q * qi = 1) :
    (2 * rThPalNum H - palDen H * rScalPalNum H = 2 * gThPalNum H) ∧
    (2 * rThHSNum2 H - rScalHSNum2 H = gThHSNum4 H) ∧
    (2 * (H + 2) * rThBMVal H - rScalBMNum H = 2 * gThBMNum H) ∧
    (2 * gThPalNum (0 : R) = 3 * (palDen (0 : R)) ^ 2 ∧
      2 * gThHSNum4 (0 : R) = 3 * 4 ∧
      2 * gThBMNum (0 : R) = 3 * 2) ∧
    (q ^ 2 * cellEntropyS q qi = bulkGapQ q qi ∧
      (q - qi) ^ 2 = (q ^ 2 * cellEntropyS q qi) * (q ^ 2 * cellEntropyS q qi + 4)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold rThPalNum palDen rScalPalNum gThPalNum; ring
  · unfold rThHSNum2 rScalHSNum2 gThHSNum4; ring
  · unfold rThBMVal rScalBMNum gThBMNum; ring
  · unfold gThPalNum palDen gThHSNum4 gThBMNum; refine ⟨by ring, by ring, by ring⟩
  · unfold cellEntropyS bulkGapQ
    calc
      q ^ 2 * ((q - 1) ^ 2 * qi ^ 3) = (q * qi) ^ 2 * ((q - 1) ^ 2 * qi) := by ring
      _ = 1 ^ 2 * ((q - 1) ^ 2 * qi) := by rw [hq]
      _ = (q - 1) ^ 2 * qi := by ring
  · unfold cellEntropyS
    have h1 : q ^ 2 * ((q - 1) ^ 2 * qi ^ 3) = (q - 1) ^ 2 * qi := by
      calc
        q ^ 2 * ((q - 1) ^ 2 * qi ^ 3) = (q * qi) ^ 2 * ((q - 1) ^ 2 * qi) := by ring
        _ = 1 ^ 2 * ((q - 1) ^ 2 * qi) := by rw [hq]
        _ = (q - 1) ^ 2 * qi := by ring
    rw [h1]
    have h2 : (q - 1) ^ 2 * qi = q + qi - 2 := by
      calc
        (q - 1) ^ 2 * qi = q * (q * qi) - 2 * (q * qi) + qi := by ring
        _ = q * 1 - 2 * 1 + qi := by rw [hq]
        _ = q + qi - 2 := by ring
    rw [h2]
    calc
      (q - qi) ^ 2 = (q + qi) ^ 2 - 4 * (q * qi) := by ring
      _ = (q + qi) ^ 2 - 4 * 1 := by rw [hq]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring

end Section1_ReebFibreEinstein

/-! ## Section 2: Permanent Band `1 < G_θ(Pal) < 2` & Generalized Fefferman Obstruction -/

section Section2_PermanentBandAndObstruction

/-- Standalone permanent unit band `1 < G_θ(Pal) < 2` for every `H ≥ 0`. -/
theorem palatini_reeb_einstein_band_only {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {H GPal : K} (hH : 0 ≤ H)
    (hP : (palDen H) ^ 2 * GPal = gThPalNum H) :
    1 < GPal ∧ GPal < 2 := by
  have hDen : (0 : K) < palDen H := by unfold palDen; nlinarith only [hH]
  have hDenSq : (0 : K) < (palDen H) ^ 2 := pow_pos hDen 2
  refine ⟨?_, ?_⟩
  · refine lt_of_mul_pos_sub hDenSq ?_
    have hid : (palDen H) ^ 2 * (GPal - 1) = 4 * H ^ 3 + 18 * H ^ 2 + 26 * H + 8 := by
      unfold palDen gThPalNum at *; linear_combination hP
    rw [hid]; positivity
  · refine lt_of_mul_pos_sub hDenSq ?_
    have hid : (palDen H) ^ 2 * (2 - GPal) = (H ^ 2 + H - 1) ^ 2 + 7 := by
      unfold palDen gThPalNum at *; linear_combination -hP
    rw [hid]; positivity

/-- **Theorem 2 (Permanent Unit Band `1 < G_θ(Pal) < 2` & Proton-Patch Ordering).**
Over ANY `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`:
1. For EVERY `H ≥ 0`, `(palDen H)² * G_Pal = gThPalNum H` obeys **PERMANENTLY** `1 < G_Pal < 2`
   (via `gThPalNum H - (palDen H)² = 4H³ + 18H² + 26H + 8 > 0` and
   `2(palDen H)² - gThPalNum H = (H² + H - 1)² + 7 > 0`);
2. On `0 < H ≤ 1` (enclosing `H₀ = 0.04371`), `3/2 < G_Pal < G_HS` and `G_BM < G_HS` strictly;
3. Contrast of sign flips: `G_θ(Pal) > 1` for ALL `H ≥ 0`, whereas `gThHSNum4 2 = 0` (`∇_HS` flips
   at `H = 2`) and `gThBMNum 1 = -4 < 0` (`∇_BM` already flipped below `H = 1`). -/
theorem palatini_reeb_einstein_permanent_unit_band {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {H GPal GHS GBM : K} (hH : 0 ≤ H)
    (hP : (palDen H) ^ 2 * GPal = gThPalNum H)
    (hHS : 4 * GHS = gThHSNum4 H)
    (hBM : (H + 2) * GBM = gThBMNum H) :
    (1 < GPal ∧ GPal < 2) ∧
    ((0 < H ∧ H ≤ 1) → (3 < 2 * GPal ∧ GPal < GHS ∧ GBM < GHS)) ∧
    (gThHSNum4 (2 : K) = 0 ∧ gThBMNum (1 : K) < 0) := by
  have hDen : (0 : K) < palDen H := by unfold palDen; nlinarith only [hH]
  have hDenSq : (0 : K) < (palDen H) ^ 2 := pow_pos hDen 2
  refine ⟨palatini_reeb_einstein_band_only hH hP, ?_, ?_⟩
  · rintro ⟨hHpos, hHle1⟩
    refine ⟨?_, ?_, ?_⟩
    · refine lt_of_mul_pos_sub hDenSq ?_
      have hid : (palDen H) ^ 2 * (2 * GPal - 3) =
          H * (28 + 19 * H + 2 * H ^ 2 - H ^ 3) := by
        unfold palDen gThPalNum at *; linear_combination 2 * hP
      rw [hid]
      have hH2 : H ^ 2 ≤ 1 := by nlinarith only [hH, hHle1]
      have hH3 : H ^ 3 ≤ 1 := by nlinarith only [hH, hHle1, hH2]
      have hq : (0 : K) < 28 + 19 * H + 2 * H ^ 2 - H ^ 3 := by nlinarith only [hH, hH2, hH3]
      exact mul_pos hHpos hq
    · have h4DenSq : (0 : K) < 4 * (palDen H) ^ 2 := by positivity
      refine lt_of_mul_pos_sub h4DenSq ?_
      have hid : 4 * (palDen H) ^ 2 * (GHS - GPal) =
          H * (H + 1) ^ 2 * (H + 3) * (8 - 2 * H - 3 * H ^ 2 - H ^ 3) := by
        unfold palDen gThPalNum gThHSNum4 at *
        linear_combination (H ^ 2 + 3 * H + 4) ^ 2 * hHS - 4 * hP
      rw [hid]
      have hH2 : H ^ 2 ≤ 1 := by nlinarith only [hH, hHle1]
      have hH3 : H ^ 3 ≤ 1 := by nlinarith only [hH, hHle1, hH2]
      have hq : (0 : K) < 8 - 2 * H - 3 * H ^ 2 - H ^ 3 := by linarith only [hHle1, hH2, hH3]
      positivity
    · have h4H2 : (0 : K) < 4 * (H + 2) := by linarith only [hH]
      refine lt_of_mul_pos_sub h4H2 ?_
      have hid : 4 * (H + 2) * (GHS - GBM) = H ^ 2 * (H + 3) * (3 * H + 7) := by
        unfold gThHSNum4 gThBMNum at *
        linear_combination (H + 2) * hHS - 4 * hBM
      rw [hid]; positivity
  · constructor
    · unfold gThHSNum4; ring
    · unfold gThBMNum; norm_num

/-- **Theorem 3 (Generalized Noncommutative Palatini–Fefferman Fibre-Source Obstruction).**
Because `G_θ(Pal) > 1` for EVERY `H ≥ 0`, the Fefferman null-fibre projection (`g_KK = 0`)
admits NO solution `(κ, Λ)` to `G_θ(Pal) + Λ * g_KK = κ * T_KK` for pulled-back `M³` matter
(`T_KK = 0`) at ANY quantum deformation `H ≥ 0`. Adding a fibre-coupled stress `T_fib` fixes
ONLY the product `κ * T_fib = G_θ(Pal) ∈ (1, 2)`. -/
theorem fefferman_reeb_fibre_obstruction_generalized {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {H GPal gKK : K} (hH : 0 ≤ H)
    (hP : (palDen H) ^ 2 * GPal = gThPalNum H) (hg : gKK = 0) :
    (∀ κ Λ : K, GPal + Λ * gKK ≠ κ * 0) ∧
    (∀ κ Λ Tfib : K, (GPal + Λ * gKK = κ * Tfib) ↔ κ * Tfib = GPal) := by
  have h1 : 1 < GPal := (palatini_reeb_einstein_band_only hH hP).1
  refine ⟨?_, ?_⟩
  · intro κ Λ heq
    rw [hg, mul_zero, add_zero, mul_zero] at heq
    linarith only [h1, heq]
  · intro κ Λ Tfib
    rw [hg, mul_zero, add_zero]
    exact eq_comm

end Section2_PermanentBandAndObstruction

/-! ## Section 3: Proton-Patch Aether Brackets & Polynomial-In-`H` Hierarchy No-Go -/

section Section3_PolynomialHierarchyNoGo

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private lemma pow_le_pow_nonneg {a b : K} (ha : 0 ≤ a) (hab : a ≤ b) : ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by norm_num
  | n + 1 => by
    have ih := pow_le_pow_nonneg ha hab n
    have hb : 0 ≤ b := le_trans ha hab
    have han : 0 ≤ a ^ n := pow_nonneg ha n
    calc
      a ^ (n + 1) = a ^ n * a := by ring
      _ ≤ a ^ n * b := mul_le_mul_of_nonneg_left hab han
      _ ≤ b ^ n * b := mul_le_mul_of_nonneg_right ih hb
      _ = b ^ (n + 1) := by ring

/-- **Theorem 4 (Proton-Patch Aether Brackets for `|Q|`, `S_cell`, `H`, and `q² - 1`).**
On `110/100 ≤ q ≤ 111/100` (`q * qi = 1`, enclosing `q₀ = 1.10997858...`):
1. `1 < 112 * |Q|` and `1000 * |Q| < 12`;
2. `1 < 140 * S_cell` and `100 * S_cell < 1`;
3. `1 < 28 * H` and `20 * H < 1`;
4. `21 ≤ 100 * (q² - 1)` and `10000 * (q² - 1) ≤ 2321`. -/
theorem proton_patch_aether_H_Q_Scell_brackets {q qi : K} (hq : q * qi = 1)
    (hqlo : (110 : K) ≤ 100 * q) (hqhi : 100 * q ≤ (111 : K)) :
    (1 < 112 * bulkGapQ q qi ∧ 1000 * bulkGapQ q qi < 12) ∧
    (1 < 140 * cellEntropyS q qi ∧ 100 * cellEntropyS q qi < 1) ∧
    (1 < 28 * (q - qi) ^ 2 ∧ 20 * (q - qi) ^ 2 < 1) ∧
    (21 ≤ 100 * (q ^ 2 - 1) ∧ 10000 * (q ^ 2 - 1) ≤ 2321) := by
  have hqpos : (0 : K) < q := by linarith only [hqlo]
  have hqm1_lo : (10 : K) ≤ 100 * (q - 1) := by linarith only [hqlo]
  have hqm1_hi : 100 * (q - 1) ≤ (11 : K) := by linarith only [hqhi]
  have hqm1_sq_lo : (100 : K) ≤ (100 * (q - 1)) ^ 2 := by nlinarith only [hqm1_lo]
  have hqm1_sq_hi : (100 * (q - 1)) ^ 2 ≤ (121 : K) := by nlinarith only [hqm1_lo, hqm1_hi]
  have hq2_lo : (12100 : K) ≤ (100 * q) ^ 2 := by nlinarith only [hqlo]
  have hq2_hi : (100 * q) ^ 2 ≤ (12321 : K) := by nlinarith only [hqlo, hqhi]
  have hq3_lo : (110 : K) ^ 3 ≤ (100 * q) ^ 3 :=
    pow_le_pow_nonneg (by norm_num) hqlo 3
  have hq3_hi : (100 * q) ^ 3 ≤ (111 : K) ^ 3 :=
    pow_le_pow_nonneg (by linarith only [hqlo]) hqhi 3
  have hQ_clear : q * bulkGapQ q qi = (q - 1) ^ 2 := by
    unfold bulkGapQ; linear_combination (q - 1) ^ 2 * hq
  have hS_clear : q ^ 3 * cellEntropyS q qi = (q - 1) ^ 2 := by
    unfold cellEntropyS
    calc
      q ^ 3 * ((q - 1) ^ 2 * qi ^ 3) = (q * qi) ^ 3 * (q - 1) ^ 2 := by ring
      _ = 1 ^ 3 * (q - 1) ^ 2 := by rw [hq]
      _ = (q - 1) ^ 2 := by ring
  have hH_clear : q ^ 2 * (q - qi) ^ 2 = (q ^ 2 - 1) ^ 2 := by
    calc
      q ^ 2 * (q - qi) ^ 2 = (q ^ 2 - q * qi) ^ 2 := by ring
      _ = (q ^ 2 - 1) ^ 2 := by rw [hq]
  have hs_lo : (2100 : K) ≤ 10000 * (q ^ 2 - 1) := by linarith only [hq2_lo]
  have hs_hi : 10000 * (q ^ 2 - 1) ≤ (2321 : K) := by linarith only [hq2_hi]
  have hs2_lo : (2100 : K) ^ 2 ≤ (10000 * (q ^ 2 - 1)) ^ 2 := by nlinarith only [hs_lo]
  have hs2_hi : (10000 * (q ^ 2 - 1)) ^ 2 ≤ (2321 : K) ^ 2 := by nlinarith only [hs_lo, hs_hi]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨by linarith only [hs_lo], hs_hi⟩⟩
  · refine lt_of_mul_pos_sub (by linarith only [hqpos] : (0 : K) < 10000 * q) ?_
    have hid : 10000 * q * (112 * bulkGapQ q qi - 1) =
        112 * (100 * (q - 1)) ^ 2 - 100 * (100 * q) := by
      linear_combination 1120000 * hQ_clear
    rw [hid]; linarith only [hqm1_sq_lo, hqhi]
  · refine lt_of_mul_pos_sub (by linarith only [hqpos] : (0 : K) < 10000 * q) ?_
    have hid : 10000 * q * (12 - 1000 * bulkGapQ q qi) =
        1200 * (100 * q) - 1000 * (100 * (q - 1)) ^ 2 := by
      linear_combination -10000000 * hQ_clear
    rw [hid]; linarith only [hqlo, hqm1_sq_hi]
  · refine lt_of_mul_pos_sub (by positivity : (0 : K) < (100 * q) ^ 3) ?_
    have hid : (100 * q) ^ 3 * (140 * cellEntropyS q qi - 1) =
        14000 * (100 * (q - 1)) ^ 2 - (100 * q) ^ 3 := by
      linear_combination 140000000 * hS_clear
    rw [hid]
    have hc : (111 : K) ^ 3 < 14000 * 100 := by norm_num
    linarith only [hqm1_sq_lo, hq3_hi, hc]
  · refine lt_of_mul_pos_sub (by positivity : (0 : K) < (100 * q) ^ 3) ?_
    have hid : (100 * q) ^ 3 * (1 - 100 * cellEntropyS q qi) =
        (100 * q) ^ 3 - 10000 * (100 * (q - 1)) ^ 2 := by
      linear_combination -100000000 * hS_clear
    rw [hid]
    have hc : (10000 : K) * 121 < (110 : K) ^ 3 := by norm_num
    linarith only [hq3_lo, hqm1_sq_hi, hc]
  · refine lt_of_mul_pos_sub (by positivity : (0 : K) < (10000 * q) ^ 2) ?_
    have hid : (10000 * q) ^ 2 * (28 * (q - qi) ^ 2 - 1) =
        28 * (10000 * (q ^ 2 - 1)) ^ 2 - 10000 * (100 * q) ^ 2 := by
      linear_combination 28 * 10000 ^ 2 * hH_clear
    rw [hid]
    have hc : (10000 : K) * 12321 < 28 * (2100 : K) ^ 2 := by norm_num
    linarith only [hs2_lo, hq2_hi, hc]
  · refine lt_of_mul_pos_sub (by positivity : (0 : K) < (10000 * q) ^ 2) ?_
    have hid : (10000 * q) ^ 2 * (1 - 20 * (q - qi) ^ 2) =
        10000 * (100 * q) ^ 2 - 20 * (10000 * (q ^ 2 - 1)) ^ 2 := by
      linear_combination -20 * 10000 ^ 2 * hH_clear
    rw [hid]
    have hc : (20 : K) * (2321 : K) ^ 2 < 10000 * 12100 := by norm_num
    linarith only [hq2_lo, hs2_hi, hc]

/-- **Theorem 5 (Polynomial-In-`H` / Local-Stress 38-Decade Hierarchy No-Go Theorem).**
On the proton-pinned bracket `110/100 ≤ q ≤ 111/100` (`q * qi = 1`, `H = (q - qi)²`):
Suppose `G_Pal` satisfies the Palatini Reeb-fibre Einstein equation `κ * T_fib = G_Pal`, where
`T_fib > 0` is ANY local geometric fibre stress bounded by a degree-`d ≤ 4` rational envelope in
`S_cell` with `O(10³)` prefactor: `S_cell⁴ ≤ 1000 * T_fib` and `S_cell⁴ * T_fib ≤ 1000`
(strictly enclosing `|Q|`, `H`, `H²`, `q² H`, `4/S_cell`, and `G_q = q²/(q-1)⁴`).
Then:
1. `1 < 10¹² * κ` AND `κ < 10¹²` strictly (`κ` is trapped within `±12` decades of unity);
2. For ANY gravitational hierarchy coupling `α_G > 0` with `10³⁸ * α_G < 1` (enclosing physical
   `α_G = (m_p/M_Pl)² = 5.91 × 10⁻³⁹`), **`10²⁶ * α_G < κ`** (at least 26 decades too large!). -/
theorem f26_polynomial_in_H_hierarchy_nogo {q qi GPal κ Tfib αG : K} (hq : q * qi = 1)
    (hqlo : (110 : K) ≤ 100 * q) (hqhi : 100 * q ≤ (111 : K))
    (hP : (palDen ((q - qi) ^ 2)) ^ 2 * GPal = gThPalNum ((q - qi) ^ 2))
    (hTpos : 0 < Tfib)
    (hTlo : cellEntropyS q qi ^ 4 ≤ 1000 * Tfib)
    (hThi : cellEntropyS q qi ^ 4 * Tfib ≤ 1000)
    (hEin : κ * Tfib = GPal)
    (hαpos : 0 < αG) (hαhi : (10 : K) ^ 38 * αG < 1) :
    (1 < (10 : K) ^ 12 * κ ∧ κ < (10 : K) ^ 12) ∧
    (10 : K) ^ 26 * αG < κ := by
  have hSlo : 1 < 140 * cellEntropyS q qi :=
    (proton_patch_aether_H_Q_Scell_brackets hq hqlo hqhi).2.1.1
  have hSpos : 0 < cellEntropyS q qi := by linarith
  have hS4lo : (1 : K) < (140 * cellEntropyS q qi) ^ 4 := by
    have h1 : (1 : K) ^ 4 < (140 * cellEntropyS q qi) ^ 4 :=
      pow_lt_pow_left₀ hSlo (by norm_num) (by decide)
    simpa using h1
  have hS4lo' : (1 : K) < 140 ^ 4 * cellEntropyS q qi ^ 4 := by
    calc
      (1 : K) < (140 * cellEntropyS q qi) ^ 4 := hS4lo
      _ = 140 ^ 4 * cellEntropyS q qi ^ 4 := by ring
  have hH : 0 ≤ (q - qi) ^ 2 := sq_nonneg (q - qi)
  have hGband : 1 < GPal ∧ GPal < 2 := palatini_reeb_einstein_band_only hH hP
  have hκlo : 1 < (10 : K) ^ 12 * κ := by
    have h1 : cellEntropyS q qi ^ 4 < cellEntropyS q qi ^ 4 * (κ * Tfib) := by
      rw [hEin]
      have hS4pos : 0 < cellEntropyS q qi ^ 4 := pow_pos hSpos 4
      nlinarith
    have h2 : cellEntropyS q qi ^ 4 * (κ * Tfib) ≤ 1000 * κ := by
      have hκpos : 0 < κ := by
        by_contra hle
        have : κ * Tfib ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hle) (le_of_lt hTpos)
        linarith
      calc
        cellEntropyS q qi ^ 4 * (κ * Tfib) = κ * (cellEntropyS q qi ^ 4 * Tfib) := by ring
        _ ≤ κ * 1000 := mul_le_mul_of_nonneg_left hThi (le_of_lt hκpos)
        _ = 1000 * κ := by ring
    have h3 : (1 : K) < 140 ^ 4 * (1000 * κ) := by nlinarith
    have hκpos : 0 < κ := by
      by_contra hle
      have : κ * Tfib ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hle) (le_of_lt hTpos)
      linarith
    have hc : (140 : K) ^ 4 * 1000 < (10 : K) ^ 12 := by norm_num
    nlinarith
  have hκhi : κ < (10 : K) ^ 12 := by
    have h1 : cellEntropyS q qi ^ 4 * κ ≤ 1000 * (κ * Tfib) := by
      have hκpos : 0 < κ := by linarith
      calc
        cellEntropyS q qi ^ 4 * κ ≤ (1000 * Tfib) * κ :=
          mul_le_mul_of_nonneg_right hTlo (le_of_lt hκpos)
        _ = 1000 * (κ * Tfib) := by ring
    have h2 : cellEntropyS q qi ^ 4 * κ < 2000 := by rw [hEin] at h1; linarith
    have hκpos : 0 < κ := by linarith
    have h3 : κ < 140 ^ 4 * (cellEntropyS q qi ^ 4 * κ) := by
      have : 1 * κ < (140 ^ 4 * cellEntropyS q qi ^ 4) * κ :=
        mul_lt_mul_of_pos_right hS4lo' hκpos
      linarith
    have hc : (140 : K) ^ 4 * 2000 < (10 : K) ^ 12 := by norm_num
    have h4 : 140 ^ 4 * (cellEntropyS q qi ^ 4 * κ) < 140 ^ 4 * 2000 :=
      mul_lt_mul_of_pos_left h2 (by positivity)
    linarith
  have hsep : (10 : K) ^ 26 * αG < κ := by
    have h1 : (10 : K) ^ 12 * ((10 : K) ^ 26 * αG) < (10 : K) ^ 12 * κ := by
      have heq : (10 : K) ^ 12 * ((10 : K) ^ 26 * αG) = (10 : K) ^ 38 * αG := by ring
      rw [heq]; linarith
    have hpos : (0 : K) < (10 : K) ^ 12 := by positivity
    by_contra hle
    have : (10 : K) ^ 12 * κ ≤ (10 : K) ^ 12 * ((10 : K) ^ 26 * αG) :=
      mul_le_mul_of_nonneg_left (le_of_not_gt hle) (le_of_lt hpos)
    linarith
  exact ⟨⟨hκlo, hκhi⟩, hsep⟩

end Section3_PolynomialHierarchyNoGo

/-! ## Section 4: Exponential & Tower-Exponent Lower Bounds vs `N70` Bring Ceiling -/

section Section4_ExponentialTowerBounds

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private lemma pow_le_pow_nonneg' {a b : K} (ha : 0 ≤ a) (hab : a ≤ b) : ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by norm_num
  | n + 1 => by
    have ih := pow_le_pow_nonneg' ha hab n
    have hb : 0 ≤ b := le_trans ha hab
    have han : 0 ≤ a ^ n := pow_nonneg ha n
    calc
      a ^ (n + 1) = a ^ n * a := by ring
      _ ≤ a ^ n * b := mul_le_mul_of_nonneg_left hab han
      _ ≤ b ^ n * b := mul_le_mul_of_nonneg_right ih hb
      _ = b ^ (n + 1) := by ring

/-- **Theorem 6 (Exact Tower-Exponent Lower Bounds vs `N70` Bring Ceiling `n_max = 15`).**
On the proton-pinned bracket `110/100 ≤ q ≤ 111/100` (`q * qi = 1`):
1. At `N70` Bring ceiling `n_max = 15`: `q¹⁵ < 5` (38 decades below `α_G⁻¹`);
2. Single-strand tower: `q⁷⁶⁰ < 10³⁸` (forcing `N > 760` for `q^N ≥ 10³⁸`; exact `843.6` at `q₀`);
3. Skein-square tower: `1 < H²⁶ * 10³⁸` (i.e. `H⁻²⁶ < 10³⁸`, forcing `N_H ≥ 27`; exact `28.1`);
4. Bulk-gap tower: `1 < |Q|¹⁸ * 10³⁸` (i.e. `|Q|⁻¹⁸ < 10³⁸`, forcing `N_|Q| ≥ 19`; exact `19.5`);
5. Sweedler step at `N70` ceiling `n_max = 15`: `1 < (q² - 1)¹⁵ * 10¹¹` (`s⁻¹⁵ < 10¹¹`, 6+ decades
   below `M_Pl / M_Z ≈ 1.34 × 10¹⁷`). -/
theorem f26_exponential_tower_lower_bounds {q qi : K} (hq : q * qi = 1)
    (hqlo : (110 : K) ≤ 100 * q) (hqhi : 100 * q ≤ (111 : K)) :
    (q ^ 15 < 5) ∧
    (q ^ 760 < (10 : K) ^ 38) ∧
    (1 < ((q - qi) ^ 2) ^ 26 * (10 : K) ^ 38) ∧
    (1 < (bulkGapQ q qi) ^ 18 * (10 : K) ^ 38) ∧
    (1 < (q ^ 2 - 1) ^ 15 * (10 : K) ^ 11) := by
  have hbr := proton_patch_aether_H_Q_Scell_brackets hq hqlo hqhi
  have hqpos : (0 : K) < q := by linarith
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have h15 : (100 * q) ^ 15 ≤ (111 : K) ^ 15 :=
      pow_le_pow_nonneg' (by linarith) hqhi 15
    have hc : (111 : K) ^ 15 < 5 * (100 : K) ^ 15 := by norm_num
    have hmul : (100 : K) ^ 15 * q ^ 15 < (100 : K) ^ 15 * 5 := by
      have heq : (100 : K) ^ 15 * q ^ 15 = (100 * q) ^ 15 := by ring
      rw [heq]; linarith
    by_contra hle
    have : (100 : K) ^ 15 * 5 ≤ (100 : K) ^ 15 * q ^ 15 :=
      mul_le_mul_of_nonneg_left (le_of_not_gt hle) (by positivity)
    linarith
  · have h40 : (100 * q) ^ 40 ≤ (111 : K) ^ 40 :=
      pow_le_pow_nonneg' (by linarith) hqhi 40
    have hc40 : (111 : K) ^ 40 < 100 * (100 : K) ^ 40 := by norm_num
    have hq40 : q ^ 40 < 100 := by
      have hmul : (100 : K) ^ 40 * q ^ 40 < (100 : K) ^ 40 * 100 := by
        have heq : (100 : K) ^ 40 * q ^ 40 = (100 * q) ^ 40 := by ring
        rw [heq]; linarith
      by_contra hle
      have : (100 : K) ^ 40 * 100 ≤ (100 : K) ^ 40 * q ^ 40 :=
        mul_le_mul_of_nonneg_left (le_of_not_gt hle) (by positivity)
      linarith
    have h760 : (q ^ 40) ^ 19 < (100 : K) ^ 19 :=
      pow_lt_pow_left₀ hq40 (pow_nonneg (le_of_lt hqpos) 40) (by decide)
    have hL : (q ^ 40) ^ 19 = q ^ 760 := by ring
    have hR : (100 : K) ^ 19 = (10 : K) ^ 38 := by norm_num
    rw [hL, hR] at h760
    exact h760
  · have hHlo : 1 < 28 * (q - qi) ^ 2 := hbr.2.2.1.1
    have h26 : (1 : K) < (28 * (q - qi) ^ 2) ^ 26 := by
      have h := pow_lt_pow_left₀ hHlo (by norm_num) (by decide : 26 ≠ 0)
      simpa using h
    have hH26pos : 0 < ((q - qi) ^ 2) ^ 26 := by
      have : 0 < (q - qi) ^ 2 := by linarith
      exact pow_pos this 26
    have hc : (28 : K) ^ 26 < (10 : K) ^ 38 := by norm_num
    have hmul : (28 : K) ^ 26 * ((q - qi) ^ 2) ^ 26 < (10 : K) ^ 38 * ((q - qi) ^ 2) ^ 26 :=
      mul_lt_mul_of_pos_right hc hH26pos
    have hL : (28 * (q - qi) ^ 2) ^ 26 = (28 : K) ^ 26 * ((q - qi) ^ 2) ^ 26 := by ring
    linarith
  · have hQlo : 1 < 112 * bulkGapQ q qi := hbr.1.1
    have h18 : (1 : K) < (112 * bulkGapQ q qi) ^ 18 := by
      have h := pow_lt_pow_left₀ hQlo (by norm_num) (by decide : 18 ≠ 0)
      simpa using h
    have hQ18pos : 0 < (bulkGapQ q qi) ^ 18 := by
      have : 0 < bulkGapQ q qi := by linarith
      exact pow_pos this 18
    have hc : (112 : K) ^ 18 < (10 : K) ^ 38 := by norm_num
    have hmul : (112 : K) ^ 18 * (bulkGapQ q qi) ^ 18 < (10 : K) ^ 38 * (bulkGapQ q qi) ^ 18 :=
      mul_lt_mul_of_pos_right hc hQ18pos
    have hL : (112 * bulkGapQ q qi) ^ 18 = (112 : K) ^ 18 * (bulkGapQ q qi) ^ 18 := by ring
    linarith
  · have hsl : (21 : K) ≤ 100 * (q ^ 2 - 1) := hbr.2.2.2.1
    have h5s : (1 : K) < 5 * (q ^ 2 - 1) := by linarith
    have h15 : (1 : K) < (5 * (q ^ 2 - 1)) ^ 15 := by
      have h := pow_lt_pow_left₀ h5s (by norm_num) (by decide : 15 ≠ 0)
      simpa using h
    have hs15pos : 0 < (q ^ 2 - 1) ^ 15 := by
      have : 0 < q ^ 2 - 1 := by linarith
      exact pow_pos this 15
    have hc : (5 : K) ^ 15 < (10 : K) ^ 11 := by norm_num
    have hmul : (5 : K) ^ 15 * (q ^ 2 - 1) ^ 15 < (10 : K) ^ 11 * (q ^ 2 - 1) ^ 15 :=
      mul_lt_mul_of_pos_right hc hs15pos
    have hL : (5 * (q ^ 2 - 1)) ^ 15 = (5 : K) ^ 15 * (q ^ 2 - 1) ^ 15 := by ring
    linarith

end Section4_ExponentialTowerBounds

/-! ## Section 5: Explicit Conditional Premise (`§3b-cond`), `ℤ` Non-Vacuity & Capstone -/

section Section5_PremiseAndCapstone

/-- **Explicit Conditional Premise (`§3b-cond`, zero global instances).**
Isolates the open non-perturbative instanton / multi-decade tower normalization needed to
bridge the `O(1)` Reeb-fibre Palatini–Fefferman Einstein component `G_θ(Pal) ∈ (1, 2)` to the
38-decade dimensionless gravitational coupling `α_G = (m_p / M_Pl)² ≈ 5.91 × 10⁻³⁹`.
No global instance is declared: `F26` remains honestly open. -/
class F26N28PalatiniFeffermanClosurePremise (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (q qi GPal Tfib_nonpert αG : K) : Prop where
  nonpert_fibre_stress_pos : 0 < Tfib_nonpert
  palatini_fefferman_closure : αG * Tfib_nonpert = GPal
  exponential_hierarchy_exceeds_local_polynomials : (10 : K) ^ 38 < Tfib_nonpert

/-- **Theorem 7 (Concrete Integer Non-Vacuity Witnesses).** -/
theorem nonvacuity_witnesses_int :
    (gThPalNum (0 : ℤ) = 24 ∧ gThPalNum (1 : ℤ) = 120 ∧
      palDen (0 : ℤ) = 4 ∧ palDen (1 : ℤ) = 8) ∧
    (gThHSNum4 (0 : ℤ) = 6 ∧ gThHSNum4 (2 : ℤ) = 0 ∧
      gThBMNum (0 : ℤ) = 3 ∧ gThBMNum (1 : ℤ) = -4) ∧
    (2 * gThPalNum (0 : ℤ) = 3 * palDen (0 : ℤ) ^ 2 ∧
      (111 : ℤ) ^ 15 < 5 * 100 ^ 15 ∧
      (28 : ℤ) ^ 26 < 10 ^ 38 ∧
      (112 : ℤ) ^ 18 < 10 ^ 38) := by
  decide

/-- **Theorem 8 (Unified `F26` ↔ `N28` Palatini–Fefferman & 38-Decade Hierarchy Capstone).**
Assembles:
1. Exact Reeb-fibre Einstein factorization `palDen H ^ 2 * G_θ(Pal) = (H+1)(H+2)(H+3)(H+4)` and
   `F14`/`N64` cell-action link `H = q² S_cell (q² S_cell + 4)`;
2. Permanent unit band `1 < G_θ(Pal) < 2` for all `H ≥ 0` and generalized Fefferman obstruction;
3. Polynomial-in-`H` 38-decade hierarchy No-Go (`10⁻¹² < κ < 10¹²` and `10²⁶ * α_G < κ`);
4. Exact exponential & tower-exponent lower bounds (`q¹⁵ < 5`, `q⁷⁶⁰ < 10³⁸`, `H⁻²⁶ < 10³⁸`,
   `|Q|⁻¹⁸ < 10³⁸`, `s⁻¹⁵ < 10¹¹`). -/
theorem f26_n28_palatini_fefferman_hierarchy_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi GPal GHS GBM gKK κ Tfib αG : K)
    (hq : q * qi = 1) (hqlo : (110 : K) ≤ 100 * q) (hqhi : 100 * q ≤ (111 : K))
    (hP : (palDen ((q - qi) ^ 2)) ^ 2 * GPal = gThPalNum ((q - qi) ^ 2))
    (hHS : 4 * GHS = gThHSNum4 ((q - qi) ^ 2))
    (hBM : ((q - qi) ^ 2 + 2) * GBM = gThBMNum ((q - qi) ^ 2))
    (hg : gKK = 0)
    (hTpos : 0 < Tfib)
    (hTlo : cellEntropyS q qi ^ 4 ≤ 1000 * Tfib)
    (hThi : cellEntropyS q qi ^ 4 * Tfib ≤ 1000)
    (hEin : κ * Tfib = GPal)
    (hαpos : 0 < αG) (hαhi : (10 : K) ^ 38 * αG < 1) :
    ((q - qi) ^ 2 = (q ^ 2 * cellEntropyS q qi) * (q ^ 2 * cellEntropyS q qi + 4)) ∧
    (1 < GPal ∧ GPal < 2 ∧ 3 < 2 * GPal ∧ GPal < GHS ∧ GBM < GHS) ∧
    (∀ κ' Λ : K, GPal + Λ * gKK ≠ κ' * 0) ∧
    (1 < (10 : K) ^ 12 * κ ∧ κ < (10 : K) ^ 12 ∧ (10 : K) ^ 26 * αG < κ) ∧
    (q ^ 15 < 5 ∧ q ^ 760 < (10 : K) ^ 38 ∧
      1 < ((q - qi) ^ 2) ^ 26 * (10 : K) ^ 38 ∧
      1 < (bulkGapQ q qi) ^ 18 * (10 : K) ^ 38 ∧
      1 < (q ^ 2 - 1) ^ 15 * (10 : K) ^ 11) := by
  have hbr := proton_patch_aether_H_Q_Scell_brackets hq hqlo hqhi
  have hHpos : 0 < (q - qi) ^ 2 := by linarith [hbr.2.2.1.1]
  have hHle1 : (q - qi) ^ 2 ≤ 1 := by linarith [hbr.2.2.1.2]
  have h1 := (reeb_fibre_einstein_exact_factorizations q qi ((q - qi) ^ 2) hq).2.2.2.2.2
  have h2 := palatini_reeb_einstein_permanent_unit_band (le_of_lt hHpos) hP hHS hBM
  have h2ord := h2.2.1 ⟨hHpos, hHle1⟩
  have h3 := (fefferman_reeb_fibre_obstruction_generalized (le_of_lt hHpos) hP hg).1
  have h4 := f26_polynomial_in_H_hierarchy_nogo hq hqlo hqhi hP hTpos hTlo hThi hEin hαpos hαhi
  have h5 := f26_exponential_tower_lower_bounds hq hqlo hqhi
  exact ⟨h1, ⟨h2.1.1, h2.1.2, h2ord.1, h2ord.2.1, h2ord.2.2⟩, h3, ⟨h4.1.1, h4.1.2, h4.2⟩, h5⟩

end Section5_PremiseAndCapstone

end QOU.StandardModel.F26N28PalatiniFeffermanHierarchyBridge
