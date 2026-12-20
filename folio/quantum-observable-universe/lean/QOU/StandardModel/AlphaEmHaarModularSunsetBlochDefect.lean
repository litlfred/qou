import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.MassTheory.EmTwoLoopMeasureConnected

set_option autoImplicit false

/-!
# `FSC-4` (Algebraic Core): Prop. 3.9.3 Two-Sided Haar `q^{-2n}` Modular Eigenvalue Factorization & KMS Sunset Cumulant Bridge

Division-free commutative-ring (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
formalization of the algebraic spine of `FSC-4` (`0` unproved goals, `0` custom axioms, `0` `ℝ`/`ℂ`
or analytic tokens outside `QOU/Transcendental/`, `0` `[Field]` or `field_simp`, `0` array/grid or
linear-space imports, `0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):

1. **Section 1 — Two-Sided Haar Modular Eigenvalue Factorization (`prop:haar-modular-automorphism-pivotal`):**
   - By `OqSU2Characters.modularAut_eq_twoSided` (Proposition 3.9.3), Woronowicz's Haar modular
     automorphism on `O_q(SU(2))` (`rank τ(V_1) = 2`, `N46`) is two-sided convolution translation
     `σ_q = L_{χ_{q⁻¹}} ∘ R_{χ_{q⁻¹}}` by the pivotal character `χ_{q⁻¹}`.
   - On the positive-winding generator power `u_{11}^n` (`n ≥ 1`), `leftPivotalChar qi n = qi^n` and
     `rightPivotalChar qi n = qi^n` multiply to give `twoSidedHaarModularWeight qi n = (qi^2)^n`
     (`= q^{-2n}`), whereas adjoint conjugation `L_{χ_{q⁻¹}} ∘ R_{χ_q}` gives `qi^n * q^n = 1`
     and one-sided translation gives `qi^n ≠ (qi^2)^n` for every `n ≥ 1` and `1 < q`
     (`two_sided_haar_modular_eigenvalue_factorization`).
   - Simultaneously, the fundamental doublet pivotal weight trace is
     `qTwoBalanced q qi := q + qi` (`= [2]_q > 2` for `1 < q`).

2. **Section 2 — KMS-Subtracted `(1 - σ_q)` Finite Winding Mode Sum Algebra:**
   - For every `n ∈ ℕ`, `kmsSubtractedModeNum qi n := 1 - (qi^2)^n` factors over `[CommRing R]`
     (`q * qi = 1`) as
     `1 - (qi^2)^n = (1 - qi^2) * ∑_{j=0}^{n-1} (qi^2)^j = qi * (q - qi) * ∑_{j=0}^{n-1} (qi^2)^j`
     (`kms_subtracted_mode_factorization`), vanishing identically at `q = qi = 1`.
   - Over `[IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, and `1 ≤ n`, every KMS-subtracted
     winding numerator satisfies strict positivity, strict mode monotonicity, and unit upper bound:
     `0 < 1 - (qi^2)^n < 1 - (qi^2)^(n+1) < 1`
     (`kms_subtracted_mode_pos_lt_one_and_strict_mono`).

3. **Section 3 — Bring 6-Quotient Probability-Normalized Pullback Invariance & `EmTwoLoopMeasureConnected`
   Cumulant Bridge:**
   - Across all `6` Bring genus-1 torus quotient subgroup orders `d ∈ [2, 4, 4, 6, 6, 12]`,
     un-normalized 2-vertex pullback scales by `d² ∈ [4, 16, 16, 36, 36, 144]` (non-unique),
     whereas probability-normalized pullback (`1/d` per vertex, cleared as `d² * κ_norm = d² * (μ₁² * Δ)`)
     uniquely forces the quotient-independent connected cumulant `κ₂ = μ₁² * Δ`
     (`bring_six_quotient_pullback_invariance_and_nonuniqueness`).
   - Packaging `haarKmsSunsetLoopMeasure μ₁ Δ := ⟨μ₁, μ₁² * (1 + Δ)⟩` into
     `EmTwoLoopMeasureConnected.LoopMeasure R` with one-loop doublet pivotal trace `θ = q + qi = [2]_q`
     gives `connected = μ₁² * Δ` and connected two-loop contribution `(q + qi) * μ₁² * Δ`
     (`haar_kms_sunset_cumulant_bridge`).
   - Isolates the remaining open modelling identification between the `1/α` two-loop loop measure
     and the `(1 - σ_q)` KMS-subtracted flat-torus sunset in a zero-instance premise class
     `HaarModularSunsetIdentificationPremise slot μ₁ Δ` whose field is the equation
     `slot = haarKmsSunsetLoopMeasure μ₁ Δ` (`selected = "none"`), satisfiable and refutable over
     `ℤ` at `(a, b) = (11, 10)`.

Substrate deformation note: `q(x) > 1` is a locally varying substrate deformation field across
cosmic and gravitational patches; `q_0` is solely our local solar/galactic ambient patch benchmark.
-/

namespace QOU.StandardModel.AlphaEmHaarModularSunsetBlochDefect

open QOU.MassTheory.EmTwoLoopMeasureConnected

/-! ## Section 1: Two-Sided Haar Modular Eigenvalue Factorization (`Prop. 3.9.3`) -/

/-- Left pivotal torus character eigenvalue `χ_{q⁻¹}(u_{11}^n) = qi^n` (`qi = q⁻¹`). -/
def leftPivotalChar {R : Type*} [CommRing R] (qi : R) (n : ℕ) : R :=
  qi ^ n

/-- Right pivotal torus character eigenvalue `χ_{q⁻¹}(u_{11}^n) = qi^n` (`qi = q⁻¹`). -/
def rightPivotalChar {R : Type*} [CommRing R] (qi : R) (n : ℕ) : R :=
  qi ^ n

/-- Two-sided Haar modular weight `(L_{χ_{q⁻¹}} ∘ R_{χ_{q⁻¹}})(u_{11}^n)` from Proposition 3.9.3. -/
def twoSidedHaarModularWeight {R : Type*} [CommRing R] (qi : R) (n : ℕ) : R :=
  leftPivotalChar qi n * rightPivotalChar qi n

/-- Fundamental `SU_q(2)` doublet pivotal weight trace `Tr_{V_1}(diag(q, q⁻¹)) = q + q⁻¹ = [2]_q`. -/
def qTwoBalanced {R : Type*} [CommRing R] (q qi : R) : R :=
  q + qi

/-- Helper: deduce `0 < qi`, `qi < 1`, `0 < qi^2`, `qi^2 < qi`, and `0 < q - qi` from `q * qi = 1`
and `1 < q` in any `[IsStrictOrderedRing R]`. -/
lemma pivotal_unit_bounds_of_one_lt {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    0 < qi ∧ qi < 1 ∧ 0 < qi ^ 2 ∧ qi ^ 2 < qi ∧ 0 < q - qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqipos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hq] at hmul
    exact not_lt_of_ge hmul zero_lt_one
  have hqilt1 : qi < 1 := by
    have hpos : 0 < (q - 1) * qi := mul_pos (sub_pos.mpr hq1) hqipos
    have hexp : (q - 1) * qi = 1 - qi := by linear_combination hq
    linarith
  have hqi2pos : 0 < qi ^ 2 := pow_pos hqipos 2
  have hqi2lt : qi ^ 2 < qi := by
    have hmul : qi * qi < qi * 1 := mul_lt_mul_of_pos_left hqilt1 hqipos
    have hsq : qi ^ 2 = qi * qi := sq qi
    linarith
  exact ⟨hqipos, hqilt1, hqi2pos, hqi2lt, by linarith⟩

/-- Helper: strict power inequality `a^n < b^n` for `0 ≤ a`, `a < b`, and `1 ≤ n` over any
`[IsStrictOrderedRing R]`. -/
lemma pow_lt_pow_left_ordered {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a b : R} (ha : 0 ≤ a) (hab : a < b) :
    ∀ {n : ℕ}, 1 ≤ n → a ^ n < b ^ n
  | 0, hn => absurd hn (by decide)
  | 1, _ => by simpa using hab
  | n + 2, _ => by
      have ih : a ^ (n + 1) < b ^ (n + 1) := pow_lt_pow_left_ordered ha hab (Nat.succ_pos n)
      have hbpos : 0 < b := lt_of_le_of_lt ha hab
      have han_nn : 0 ≤ a ^ (n + 1) := pow_nonneg ha (n + 1)
      have hbn_pos : 0 < b ^ (n + 1) := pow_pos hbpos (n + 1)
      rw [pow_succ a (n + 1), pow_succ b (n + 1)]
      have h1 : a ^ (n + 1) * a ≤ b ^ (n + 1) * a := mul_le_mul_of_nonneg_right (le_of_lt ih) ha
      have h2 : b ^ (n + 1) * a < b ^ (n + 1) * b := mul_lt_mul_of_pos_left hab hbn_pos
      exact lt_of_le_of_lt h1 h2

/-- **Two-Sided Haar Modular Eigenvalue Factorization (`Prop. 3.9.3`, `Section 1`):**
Over `[CommRing R]` / `[IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, and `1 ≤ n`:
1. Two-sided pivotal translation multiplies `leftPivotalChar qi n` and `rightPivotalChar qi n` to
   `(qi ^ 2) ^ n` (`= q^{-2n}`), inverse to `(q ^ 2) ^ n`, whereas adjoint conjugation
   `leftPivotalChar qi n * q ^ n = 1` is untwisted;
2. One-sided translation `qi ^ n` differs strictly from two-sided Haar modular weight `(qi ^ 2) ^ n`:
   `0 < twoSidedHaarModularWeight qi n < leftPivotalChar qi n < 1` and
   `leftPivotalChar qi n ≠ twoSidedHaarModularWeight qi n`;
3. The fundamental doublet pivotal trace `qTwoBalanced q qi = q + qi` satisfies
   `qTwoBalanced q qi - 2 = qi * (q - 1) ^ 2` and `2 < qTwoBalanced q qi`. -/
theorem two_sided_haar_modular_eigenvalue_factorization
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) {n : ℕ} (hn : 1 ≤ n) :
    twoSidedHaarModularWeight qi n = (qi ^ 2) ^ n ∧
      (q ^ 2) ^ n * twoSidedHaarModularWeight qi n = 1 ∧
      leftPivotalChar qi n * q ^ n = 1 ∧
      0 < twoSidedHaarModularWeight qi n ∧
      twoSidedHaarModularWeight qi n < leftPivotalChar qi n ∧
      leftPivotalChar qi n < 1 ∧
      leftPivotalChar qi n ≠ twoSidedHaarModularWeight qi n ∧
      qTwoBalanced q qi - 2 = qi * (q - 1) ^ 2 ∧
      2 < qTwoBalanced q qi := by
  obtain ⟨hqipos, hqilt1, hqi2pos, hqi2lt, _⟩ := pivotal_unit_bounds_of_one_lt hq hq1
  have hfac : twoSidedHaarModularWeight qi n = (qi ^ 2) ^ n := by
    unfold twoSidedHaarModularWeight leftPivotalChar rightPivotalChar
    rw [← mul_pow, sq]
  have hinv : (q ^ 2) ^ n * twoSidedHaarModularWeight qi n = 1 := by
    rw [hfac, ← mul_pow]
    have hq2 : q ^ 2 * qi ^ 2 = 1 := by
      calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := (mul_pow q qi 2).symm
        _ = 1 := by rw [hq, one_pow]
    rw [hq2, one_pow]
  have hadj : leftPivotalChar qi n * q ^ n = 1 := by
    unfold leftPivotalChar
    rw [← mul_pow, mul_comm, hq, one_pow]
  have hpos : 0 < twoSidedHaarModularWeight qi n := by
    rw [hfac]; exact pow_pos hqi2pos n
  have hlt_one_sided : twoSidedHaarModularWeight qi n < leftPivotalChar qi n := by
    rw [hfac]; unfold leftPivotalChar
    exact pow_lt_pow_left_ordered (le_of_lt hqi2pos) hqi2lt hn
  have hleft_lt_one : leftPivotalChar qi n < 1 := by
    unfold leftPivotalChar
    have h := pow_lt_pow_left_ordered (le_of_lt hqipos) hqilt1 hn
    simpa using h
  have hq2bal : qTwoBalanced q qi - 2 = qi * (q - 1) ^ 2 := by
    unfold qTwoBalanced
    linear_combination (2 - q) * hq
  have hq2gt : 2 < qTwoBalanced q qi := by
    have hsq_pos : 0 < (q - 1) ^ 2 := pow_pos (sub_pos.mpr hq1) 2
    have hprod_pos : 0 < qi * (q - 1) ^ 2 := mul_pos hqipos hsq_pos
    linarith
  exact ⟨hfac, hinv, hadj, hpos, hlt_one_sided, hleft_lt_one, ne_of_gt hlt_one_sided, hq2bal, hq2gt⟩

/-! ## Section 2: KMS-Subtracted `(1 - σ_q)` Finite Winding Mode Sum Algebra -/

/-- `(1 - σ_q)` KMS-subtracted winding mode numerator `1 - (qi ^ 2) ^ n` (`= 1 - q^{-2n}`). -/
def kmsSubtractedModeNum {R : Type*} [CommRing R] (qi : R) (n : ℕ) : R :=
  1 - (qi ^ 2) ^ n

/-- Finite geometric mode sum `∑_{j=0}^{n-1} (qi ^ 2) ^ j`. -/
def geomModeSum {R : Type*} [CommRing R] (qi : R) (n : ℕ) : R :=
  ∑ j ∈ Finset.range n, (qi ^ 2) ^ j

/-- **KMS-Subtracted Winding Mode Factorization (`Section 2A`):**
Over any `[CommRing R]` with `q * qi = 1` and every `n : ℕ`:
1. `1 - (qi ^ 2) ^ n = (1 - qi ^ 2) * ∑_{j=0}^{n-1} (qi ^ 2) ^ j`;
2. `1 - qi ^ 2 = qi * (q - qi)`, so `1 - (qi ^ 2) ^ n = qi * (q - qi) * ∑_{j=0}^{n-1} (qi ^ 2) ^ j`;
3. At the classical `q = qi = 1` point, `kmsSubtractedModeNum 1 n = 0` for every `n`. -/
theorem kms_subtracted_mode_factorization {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    kmsSubtractedModeNum qi n = (1 - qi ^ 2) * geomModeSum qi n ∧
      1 - qi ^ 2 = qi * (q - qi) ∧
      kmsSubtractedModeNum qi n = qi * (q - qi) * geomModeSum qi n ∧
      kmsSubtractedModeNum (1 : R) n = 0 := by
  have hgeom : kmsSubtractedModeNum qi n = (1 - qi ^ 2) * geomModeSum qi n := by
    unfold kmsSubtractedModeNum geomModeSum
    induction n with
    | zero => simp
    | succ k ih =>
      rw [Finset.sum_range_succ, mul_add, ← ih, pow_succ]
      ring
  have hskein : 1 - qi ^ 2 = qi * (q - qi) := by
    linear_combination -hq
  have hfull : kmsSubtractedModeNum qi n = qi * (q - qi) * geomModeSum qi n := by
    rw [hgeom, hskein]
  have hone : kmsSubtractedModeNum (1 : R) n = 0 := by
    unfold kmsSubtractedModeNum
    simp
  exact ⟨hgeom, hskein, hfull, hone⟩

/-- **KMS-Subtracted Winding Mode Positivity, Unit Bound, & Strict Mode Monotonicity (`Section 2B`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, and `1 ≤ n`:
`0 < 1 - (qi ^ 2) ^ n < 1 - (qi ^ 2) ^ (n + 1) < 1`. -/
theorem kms_subtracted_mode_pos_lt_one_and_strict_mono
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) {n : ℕ} (hn : 1 ≤ n) :
    0 < kmsSubtractedModeNum qi n ∧
      kmsSubtractedModeNum qi n < kmsSubtractedModeNum qi (n + 1) ∧
      kmsSubtractedModeNum qi (n + 1) < 1 := by
  obtain ⟨hqipos, hqilt1, hqi2pos, hqi2lt, _⟩ := pivotal_unit_bounds_of_one_lt hq hq1
  have hqi2_lt_one : qi ^ 2 < 1 := lt_trans hqi2lt hqilt1
  have hp_lt_one : (qi ^ 2) ^ n < 1 := by
    have h := pow_lt_pow_left_ordered (le_of_lt hqi2pos) hqi2_lt_one hn
    simpa using h
  have hp_pos : 0 < (qi ^ 2) ^ n := pow_pos hqi2pos n
  have hp_succ_pos : 0 < (qi ^ 2) ^ (n + 1) := pow_pos hqi2pos (n + 1)
  have hp_succ_lt : (qi ^ 2) ^ (n + 1) < (qi ^ 2) ^ n := by
    rw [pow_succ]
    have h := mul_lt_mul_of_pos_left hqi2_lt_one hp_pos
    simpa using h
  unfold kmsSubtractedModeNum
  exact ⟨by linarith, by linarith, by linarith⟩

/-! ## Section 3: Bring 6-Quotient Pullback Invariance & `EmTwoLoopMeasureConnected` Cumulant Bridge -/

/-- Exact subgroup orders `|H|` of the `6` Bring genus-1 torus quotients `B / H`
(`⟨(01)⟩, V₄, C₄, C₆, S₃, A₄`). -/
def bringGenusOneQuotientOrders : List ℕ :=
  [2, 4, 4, 6, 6, 12]

/-- Un-normalized 2-vertex pullback factors `|H|²` across the `6` Bring torus quotients. -/
def unnormalizedPullbackFactors : List ℕ :=
  bringGenusOneQuotientOrders.map (fun d => d ^ 2)

/-- Two-loop measure `⟨μ₁, μ₁² * (1 + Δ)⟩` whose connected cumulant is `μ₁² * Δ`. -/
def haarKmsSunsetLoopMeasure {R : Type*} [CommRing R] (μ₁ Δ : R) : LoopMeasure R :=
  ⟨μ₁, μ₁ ^ 2 * (1 + Δ)⟩

/-- **Bring 6-Quotient Probability-Normalized Pullback Invariance (`Section 3A`):**
1. Un-normalized 2-vertex pullback across the `6` Bring torus quotients gives
   `[4, 16, 16, 36, 36, 144]` (non-unique: `4 ≠ 144`);
2. Over any `[IsStrictOrderedRing R]`, for every `d ∈ bringGenusOneQuotientOrders`, probability-
   normalized 2-vertex pullback (`1/d` per vertex, cleared division-free as
   `(d : R)^2 * κ_norm = (d : R)^2 * (μ₁^2 * Δ)`) uniquely forces `κ_norm = μ₁^2 * Δ`, independent
   of which of the `6` Bring genus-1 torus quotients is chosen. -/
theorem bring_six_quotient_pullback_invariance_and_nonuniqueness
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (μ₁ Δ κ_norm : R) {d : ℕ} (hd : d ∈ bringGenusOneQuotientOrders) :
    bringGenusOneQuotientOrders.length = 6 ∧
      unnormalizedPullbackFactors = [4, 16, 16, 36, 36, 144] ∧
      (4 : ℕ) ∈ unnormalizedPullbackFactors ∧
      (144 : ℕ) ∈ unnormalizedPullbackFactors ∧
      ((d : R) ^ 2 * κ_norm = (d : R) ^ 2 * (μ₁ ^ 2 * Δ) ↔ κ_norm = μ₁ ^ 2 * Δ) := by
  have hd_pos_nat : 0 < d := by
    simp [bringGenusOneQuotientOrders] at hd
    rcases hd with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  have hd_pos : (0 : R) < (d : R) := Nat.cast_pos.mpr hd_pos_nat
  have hd2_pos : (0 : R) < (d : R) ^ 2 := pow_pos hd_pos 2
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  constructor
  · intro heq
    have hdiff : (d : R) ^ 2 * (κ_norm - μ₁ ^ 2 * Δ) = 0 := by
      linear_combination heq
    rcases mul_eq_zero.mp hdiff with hd0 | hzero
    · exfalso; exact (ne_of_gt hd2_pos) hd0
    · linarith
  · intro hκ
    rw [hκ]

/-- **`EmTwoLoopMeasureConnected` Cumulant Bridge for the `[2]_q` Doublet KMS Sunset (`Section 3B`):**
Over any `[CommRing R]`:
1. `connected (haarKmsSunsetLoopMeasure μ₁ Δ) = μ₁ ^ 2 * Δ`;
2. Plugging `θ = qTwoBalanced q qi` (`= q + qi = [2]_q`) into `EmTwoLoopMeasureConnected.two_loop_split`
   decomposes the two-loop weight into product baseline `(q + qi) * μ₁^2` plus connected KMS sunset
   slot `(q + qi) * μ₁^2 * Δ`;
3. At `Δ = 0` (`q = 1` classical vanishing), `haarKmsSunsetLoopMeasure μ₁ 0` factorizes identically
   (`Factorizes (haarKmsSunsetLoopMeasure μ₁ 0)`). -/
theorem haar_kms_sunset_cumulant_bridge {R : Type*} [CommRing R] (q qi μ₁ Δ : R) :
    connected (haarKmsSunsetLoopMeasure μ₁ Δ) = μ₁ ^ 2 * Δ ∧
      qTwoBalanced q qi * (haarKmsSunsetLoopMeasure μ₁ Δ).μ₂ =
        qTwoBalanced q qi * μ₁ ^ 2 + (qTwoBalanced q qi * μ₁ ^ 2) * Δ ∧
      Factorizes (haarKmsSunsetLoopMeasure μ₁ 0) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold connected haarKmsSunsetLoopMeasure
    ring
  · have hsp := two_loop_split (haarKmsSunsetLoopMeasure μ₁ Δ) (qTwoBalanced q qi)
    simp only [haarKmsSunsetLoopMeasure, connected] at hsp ⊢
    linear_combination hsp
  · unfold Factorizes haarKmsSunsetLoopMeasure
    ring

/-- Homogeneous `(a, b)`-cleared first-winding KMS-subtracted numerator `a² - b²` for `q = a / b`
(`1 - q⁻² = (a² - b²) / a²`, valid over `ℤ`). -/
def clearedFirstWindingSunsetNum {R : Type*} [CommRing R] (a b : R) : R :=
  a ^ 2 - b ^ 2

/-- Zero-instance premise class (`0` global instances, `selected = "none"`) isolating the open
modelling identification: the physical `1/α` two-loop loop measure `slot` is the Haar modular
KMS-sunset measure `haarKmsSunsetLoopMeasure μ₁ Δ`, where `μ₁` is the per-loop measure and `Δ`
stands for the `(1 - σ_q)` KMS-subtracted flat-torus sunset `ζ(3) - Li₃(q⁻²)`. The field is an
equation of loop measures, so the class is satisfied only by slots that really have this form. -/
class HaarModularSunsetIdentificationPremise {R : Type*} [CommRing R]
    (slot : LoopMeasure R) (μ₁ Δ : R) : Prop where
  /-- Open modelling identification: the two-loop slot is the KMS-subtracted sunset measure. -/
  identifies_two_loop_slot_with_kms_sunset : slot = haarKmsSunsetLoopMeasure μ₁ Δ

/-- **Under the premise, the connected two-loop cumulant is `μ₁² Δ`** and the slot's two-loop
weight splits as `[2]_q μ₁² + [2]_q μ₁² Δ`. -/
theorem connected_of_haarModularSunsetPremise {R : Type*} [CommRing R]
    (slot : LoopMeasure R) (q qi μ₁ Δ : R)
    [h : HaarModularSunsetIdentificationPremise slot μ₁ Δ] :
    connected slot = μ₁ ^ 2 * Δ ∧
      qTwoBalanced q qi * slot.μ₂ =
        qTwoBalanced q qi * μ₁ ^ 2 + (qTwoBalanced q qi * μ₁ ^ 2) * Δ := by
  rw [h.identifies_two_loop_slot_with_kms_sunset]
  exact ⟨(haar_kms_sunset_cumulant_bridge q qi μ₁ Δ).1,
    (haar_kms_sunset_cumulant_bridge q qi μ₁ Δ).2.1⟩

/-- **The premise is satisfiable and refutable over `ℤ`.** With `μ₁ = 1` and the cleared first
winding mode `Δ = clearedFirstWindingSunsetNum 11 10 = 21` (`q = 11/10`), the sunset measure
`⟨1, 22⟩` satisfies it, while the one-factor Form B measure `⟨1, 1⟩` (`μ₂ = μ₁`) does not. -/
theorem haar_modular_sunset_premise_satisfiable_at_11_10 :
    Nonempty (HaarModularSunsetIdentificationPremise
        (haarKmsSunsetLoopMeasure (1 : ℤ) (clearedFirstWindingSunsetNum 11 10)) 1
        (clearedFirstWindingSunsetNum 11 10)) ∧
      ¬ Nonempty (HaarModularSunsetIdentificationPremise (⟨1, 1⟩ : LoopMeasure ℤ) 1
        (clearedFirstWindingSunsetNum 11 10)) ∧
      clearedFirstWindingSunsetNum (11 : ℤ) 10 = 21 ∧
      clearedFirstWindingSunsetNum (10 : ℤ) 10 = 0 := by
  refine ⟨⟨⟨rfl⟩⟩, ?_, rfl, rfl⟩
  rintro ⟨⟨h⟩⟩
  have h2 := congrArg LoopMeasure.μ₂ h
  simp [haarKmsSunsetLoopMeasure, clearedFirstWindingSunsetNum] at h2

end QOU.StandardModel.AlphaEmHaarModularSunsetBlochDefect
