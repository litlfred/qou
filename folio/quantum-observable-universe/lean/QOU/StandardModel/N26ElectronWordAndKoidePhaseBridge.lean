/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.StandardModel.N26ElectronWordAndKoidePhaseBridge`

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `Matrix`,
zero `[Field]`, zero `ℝ/ℂ/ℚ`, zero `Classical`, zero `sorry`, zero custom axioms) algebraic
bridge advancing three core structural targets with zero fitted parameters (`selected = "none"`,
`fake_retirements = 0`):

1. **Section 1 (`N26` Exhaustive Non-Pure Electron Word Classification in `B₃ / H₃(q)`):**
   - Constructs the explicit 2D Specht `(2,1)` representation of `H₃(q)` over any `[CommRing R]`
     with `q * qᵢ = 1` (`T₀ = [[-q⁻¹, 1], [0, q]]`, `T₁ = [[q, 0], [1, -q⁻¹]]`), proving the
     Hecke quadratic relations `Tᵢ² = (q - q⁻¹) Tᵢ + I`, invertibility `Tᵢ Tᵢ⁻¹ = I`, braid
     relation `T₀ T₁ T₀ = T₁ T₀ T₁ = [[0, -1], [-1, 0]]`, and conjugacy invariance of trace and
     determinant.
   - Exhaustively classifies ALL `4 + 36 = 40` freely-reduced odd-length (`L ∈ {1, 3}`) words in
     `B₃` (all 2-component closure words of length `≤ 3`) over every `[LinearOrder R] [IsStrictOrderedRing R]`
     with `1 < q`:
     * all `4` length-1 words & `8` conjugates of length-1 words have `tr = ±(q - q⁻¹) ≠ 0`;
     * all `4` single-generator cubes `σᵢ^{±3}` have `tr = ±(q³ - q⁻³) ≠ 0`;
     * all `12` opposite-sign stabilized Hopf words (`σ₀²σ₁⁻¹` class) have
       `tr = ±(q - q⁻¹)(q² + q⁻²) ≠ 0`;
     * **exact uniqueness:** `tr_{(2,1)}(w) = 0` holds **if and only if** `w` is one of the
       `6` positive half-twist words conjugate to `Δ₃ = σ₀σ₁σ₀` (writhe `+3`, `det = -1`) or
       their `6` `N32`-mirror words conjugate to `Δ₃⁻¹` (writhe `-3`, `det = -1`), strictly
       separated from the pure meson `σ₀²` (`tr = q² + q⁻² > 2`, `det = +1`).

2. **Section 2 (`N5` Koide Phase `θ_K` Cubic-Symmetric Law, Vandermonde Discriminant & `1/2 < cos²(3 θ_K) < 1` Bracket):**
   - Over every `[CommRing R]` on the Koide equipartition locus `c² + s² = 2 a²` (`d₁ = c`,
     `2 d₂ = -c + u`, `2 d₃ = -c - u`, `u² = 3 s²`, `x_k = a + d_k`), proves:
     * `4 (x₁ x₂ + x₂ x₃ + x₃ x₁) = 6 a²` (`e₂ = e₁² / 6`);
     * **exact cubic-symmetric phase identity:** `4 x₁ x₂ x₃ + 2 a³ = c (c² - 3 s²)`
       (cleared form of `√2 cos(3 θ_K) = 1 + 54 √(m_e m_μ m_τ) / (√m_e + √m_μ + √m_τ)³`);
     * **exact triple-angle Pythagorean lock:** `(c(c² - 3 s²))² + (s(3 c² - s²))² = 8 a⁶`;
     * **exact Vandermonde discriminant:** `64 ((x₁ - x₂)(x₂ - x₃)(x₃ - x₁))² = 108 (s(3 c² - s²))² = 108 (8 a⁶ - (4 x₁ x₂ x₃ + 2 a³)²)`.
   - Over every `[LinearOrder R] [IsStrictOrderedRing R]`, proves that distinct positive root-masses
     `0 < x₁ < x₂ < x₃` unconditionally force **`4 a⁶ < (4 x₁ x₂ x₃ + 2 a³)² < 8 a⁶`**
     (`1/2 < cos²(3 θ_K) < 1`, locking the principal Koide phase strictly into `(0, π/12)`!).

3. **Section 3 (Open Bean `qou-kle6` — Klein–Bring `ζ₅` Pentad Coordinate Bridge over `[CommRing R]`):**
   - Lifts Klein's icosahedral forms `f₁₂, H₂₀, T₃₀` and degree-60 syzygy
     `T(w)² + H(w)³ = 1728 f(w)⁵` to every `[CommRing R]`.
   - Proves exact `ζ₅`-pentad invariance (`ζ⁵ = 1 ⟹ f(ζ w) = ζ f(w)`, `f(ζ w)⁵ = f(w)⁵`,
     `H(ζ w) = H(w)`, `T(ζ w) = T(w)`) and exact antipodal inversion self-duality (`w · wᵢ = 1 ⟹`
     `w¹² f(-wᵢ) = f(w)`, `w²⁰ H(-wᵢ) = H(w)`, `w³⁰ T(-wᵢ) = T(w)`).
   - Isolates the sole remaining geometric identification (`w ↔ η`) of `qou-kle6` cleanly inside
     the zero-instance `§3b-cond` structure `KleinBringPentadSpectralBridge`, proving that
     `ζ₅`-equivariance automatically discharges pentad invariance of the Klein resolvent.

-- Ref: [koide1983prd] Y. Koide, Phys. Rev. D 28 (1983) 252–254
-- Ref: [brannen2006] C. A. Brannen, The Lepton Masses (2006)
-- Ref: [klein1884] F. Klein, Vorlesungen über das Ikosaeder (1884)
-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008)
-/

set_option autoImplicit false

namespace QOU.StandardModel.N26ElectronWordAndKoidePhaseBridge

/-! ## Constructive Ordered-Ring Helpers -/

private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb (le_of_lt ha)
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

private lemma sq_lt_sq_of_lt_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 ≤ a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have hb : 0 < b := lt_of_le_of_lt ha hab
  have h1 : a * a ≤ a * b := mul_le_mul_of_nonneg_left (le_of_lt hab) ha
  have h2 : a * b < b * b := mul_lt_mul_of_pos_right hab hb
  simpa [sq] using lt_of_le_of_lt h1 h2

/-! ## Section 1: `N26` Exhaustive Non-Pure Electron Word Classification in `B₃ / H₃(q)` -/

/-- Explicit matrix-free `2 × 2` ring carrier for the 2D Specht `(2,1)` representation of `H₃(q)`. -/
structure Mat2 (R : Type*) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R
  deriving DecidableEq

namespace Mat2

def one {R : Type*} [CommRing R] : Mat2 R := ⟨1, 0, 0, 1⟩

def mul {R : Type*} [CommRing R] (A B : Mat2 R) : Mat2 R :=
  ⟨A.a11 * B.a11 + A.a12 * B.a21,
   A.a11 * B.a12 + A.a12 * B.a22,
   A.a21 * B.a11 + A.a22 * B.a21,
   A.a21 * B.a12 + A.a22 * B.a22⟩

def add {R : Type*} [CommRing R] (A B : Mat2 R) : Mat2 R :=
  ⟨A.a11 + B.a11, A.a12 + B.a12, A.a21 + B.a21, A.a22 + B.a22⟩

def smul {R : Type*} [CommRing R] (c : R) (A : Mat2 R) : Mat2 R :=
  ⟨c * A.a11, c * A.a12, c * A.a21, c * A.a22⟩

def tr {R : Type*} [CommRing R] (A : Mat2 R) : R := A.a11 + A.a22

def det {R : Type*} [CommRing R] (A : Mat2 R) : R := A.a11 * A.a22 - A.a12 * A.a21

theorem mul_assoc {R : Type*} [CommRing R] (A B C : Mat2 R) :
    mul (mul A B) C = mul A (mul B C) := by
  cases A; cases B; cases C
  simp only [mul, Mat2.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring⟩

theorem tr_mul_comm {R : Type*} [CommRing R] (A B : Mat2 R) :
    tr (mul A B) = tr (mul B A) := by
  cases A; cases B
  simp only [tr, mul]; ring

theorem det_mul {R : Type*} [CommRing R] (A B : Mat2 R) :
    det (mul A B) = det A * det B := by
  cases A; cases B
  simp only [det, mul]; ring

theorem mul_one {R : Type*} [CommRing R] (A : Mat2 R) : mul A one = A := by
  cases A; simp only [mul, one, Mat2.mk.injEq]; exact ⟨by ring, by ring, by ring, by ring⟩

theorem one_mul {R : Type*} [CommRing R] (A : Mat2 R) : mul one A = A := by
  cases A; simp only [mul, one, Mat2.mk.injEq]; exact ⟨by ring, by ring, by ring, by ring⟩

end Mat2

/-- Specht `(2,1)` generators `T₀, T₀⁻¹, T₁, T₁⁻¹` of `H₃(q)` over `[CommRing R]` (`q * qᵢ = 1`). -/
def spechtT0 {R : Type*} [CommRing R] (q qi : R) : Mat2 R := ⟨-qi, 1, 0, q⟩
def spechtT1 {R : Type*} [CommRing R] (q qi : R) : Mat2 R := ⟨q, 0, 1, -qi⟩
def spechtT0Inv {R : Type*} [CommRing R] (q qi : R) : Mat2 R := ⟨-q, 1, 0, qi⟩
def spechtT1Inv {R : Type*} [CommRing R] (q qi : R) : Mat2 R := ⟨qi, 0, 1, -q⟩

/-- Positive half-twist matrix `Δ₃ = T₀ T₁ T₀ = [[0, -1], [-1, 0]]`. -/
def spechtDelta3 {R : Type*} [CommRing R] : Mat2 R := ⟨0, -1, -1, 0⟩

/-- **Exact `H₃(q)` Specht `(2,1)` Hecke, Inverse, Braid & Half-Twist Relations:**
Over every `[CommRing R]` with `q * qᵢ = 1`:
1. `T₀ T₀⁻¹ = T₀⁻¹ T₀ = I` and `T₁ T₁⁻¹ = T₁⁻¹ T₁ = I`;
2. Hecke quadratic laws `T₀² = (q - qᵢ) T₀ + I` and `T₁² = (q - qᵢ) T₁ + I`;
3. Braid relation `T₀ T₁ T₀ = T₁ T₀ T₁ = Δ₃ = [[0, -1], [-1, 0]]` (`tr = 0`, `det = -1`, `Δ₃² = I`),
   and mirror `T₀⁻¹ T₁⁻¹ T₀⁻¹ = T₁⁻¹ T₀⁻¹ T₁⁻¹ = Δ₃`. -/
theorem specht21_hecke_and_braid_relations
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    Mat2.mul (spechtT0 q qi) (spechtT0Inv q qi) = Mat2.one ∧
    Mat2.mul (spechtT0Inv q qi) (spechtT0 q qi) = Mat2.one ∧
    Mat2.mul (spechtT1 q qi) (spechtT1Inv q qi) = Mat2.one ∧
    Mat2.mul (spechtT1Inv q qi) (spechtT1 q qi) = Mat2.one ∧
    Mat2.mul (spechtT0 q qi) (spechtT0 q qi) =
      Mat2.add (Mat2.smul (q - qi) (spechtT0 q qi)) Mat2.one ∧
    Mat2.mul (spechtT1 q qi) (spechtT1 q qi) =
      Mat2.add (Mat2.smul (q - qi) (spechtT1 q qi)) Mat2.one ∧
    Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT1 q qi)) (spechtT0 q qi) = spechtDelta3 ∧
    Mat2.mul (Mat2.mul (spechtT1 q qi) (spechtT0 q qi)) (spechtT1 q qi) = spechtDelta3 ∧
    Mat2.mul (Mat2.mul (spechtT0Inv q qi) (spechtT1Inv q qi)) (spechtT0Inv q qi) = spechtDelta3 ∧
    Mat2.tr (spechtDelta3 (R := R)) = 0 ∧
    Mat2.det (spechtDelta3 (R := R)) = -1 ∧
    Mat2.mul (spechtDelta3 (R := R)) spechtDelta3 = Mat2.one := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [Mat2.mul, Mat2.one, spechtT0, spechtT0Inv, Mat2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [Mat2.mul, Mat2.one, spechtT0, spechtT0Inv, Mat2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [Mat2.mul, Mat2.one, spechtT1, spechtT1Inv, Mat2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [Mat2.mul, Mat2.one, spechtT1, spechtT1Inv, Mat2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [Mat2.mul, Mat2.add, Mat2.smul, Mat2.one, spechtT0, Mat2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [Mat2.mul, Mat2.add, Mat2.smul, Mat2.one, spechtT1, Mat2.mk.injEq]
    exact ⟨by linear_combination hq, by ring, by ring, by linear_combination hq⟩
  · simp only [Mat2.mul, spechtT0, spechtT1, spechtDelta3, Mat2.mk.injEq]
    exact ⟨by linear_combination qi * hq, by linear_combination -2 * hq,
           by linear_combination -hq, by linear_combination -q * hq⟩
  · simp only [Mat2.mul, spechtT0, spechtT1, spechtDelta3, Mat2.mk.injEq]
    exact ⟨by linear_combination -q * hq, by linear_combination -hq,
           by linear_combination -2 * hq, by linear_combination qi * hq⟩
  · simp only [Mat2.mul, spechtT0Inv, spechtT1Inv, spechtDelta3, Mat2.mk.injEq]
    exact ⟨by linear_combination q * hq, by linear_combination -2 * hq,
           by linear_combination -hq, by linear_combination -qi * hq⟩
  · simp [Mat2.tr, spechtDelta3]
  · simp [Mat2.det, spechtDelta3]
  · simp [Mat2.mul, Mat2.one, spechtDelta3]

/-- **Strict Meson–Electron Separation on Specht `(2,1)`:**
The pure meson `σ₀²` has `tr = q² + q⁻² = 2 + (q - q⁻¹)² > 2` and `det = +1`, whereas the
non-pure electron `σ₀σ₁σ₀` has `tr = 0` and `det = -1`. -/
theorem specht21_meson_vs_electron_separation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) :
    Mat2.tr (Mat2.mul (spechtT0 q qi) (spechtT0 q qi)) = q ^ 2 + qi ^ 2 ∧
    Mat2.tr (Mat2.mul (spechtT0 q qi) (spechtT0 q qi)) = 2 + (q - qi) ^ 2 ∧
    2 < Mat2.tr (Mat2.mul (spechtT0 q qi) (spechtT0 q qi)) ∧
    Mat2.det (Mat2.mul (spechtT0 q qi) (spechtT0 q qi)) = 1 ∧
    Mat2.tr (Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT1 q qi)) (spechtT0 q qi)) = 0 ∧
    Mat2.det (Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT1 q qi)) (spechtT0 q qi)) = -1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have htr : Mat2.tr (Mat2.mul (spechtT0 q qi) (spechtT0 q qi)) = q ^ 2 + qi ^ 2 := by
    simp [Mat2.tr, Mat2.mul, spechtT0]; ring
  have htr2 : q ^ 2 + qi ^ 2 = 2 + (q - qi) ^ 2 := by linear_combination 2 * hq
  have hh_pos : 0 < q - qi := by
    have hmul : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    have hq2 : (1 : R) ^ 2 < q ^ 2 := sq_lt_sq_of_lt_nonneg (by norm_num) h1
    exact pos_of_pos_mul_pos hq0 (by rw [hmul]; linarith)
  have hdet_m : Mat2.det (Mat2.mul (spechtT0 q qi) (spechtT0 q qi)) = 1 := by
    simp only [Mat2.det, Mat2.mul, spechtT0]
    linear_combination (q * qi + 1) * hq
  obtain ⟨_, _, _, _, _, _, hbraid, _, _, htrd, hdetd, _⟩ := specht21_hecke_and_braid_relations hq
  refine ⟨htr, by rw [htr, htr2], ?_, hdet_m, by rw [hbraid]; exact htrd, by rw [hbraid]; exact hdetd⟩
  have hsq : 0 < (q - qi) ^ 2 := pow_pos hh_pos 2
  linarith

/-- The four Artin generators `{σ₀, σ₀⁻¹, σ₁, σ₁⁻¹}` of `B₃`. -/
inductive Letter3
  | s0 | s0i | s1 | s1i
  deriving DecidableEq

/-- Inverse letter in `B₃`. -/
def Letter3.inv : Letter3 → Letter3
  | .s0 => .s0i
  | .s0i => .s0
  | .s1 => .s1i
  | .s1i => .s1

/-- Writhe sign `±1` of a generator. -/
def Letter3.writhe : Letter3 → ℤ
  | .s0 | .s1 => 1
  | .s0i | .s1i => -1

/-- Specht `(2,1)` evaluation of a `B₃` generator. -/
def evalLetter {R : Type*} [CommRing R] (q qi : R) : Letter3 → Mat2 R
  | .s0 => spechtT0 q qi
  | .s0i => spechtT0Inv q qi
  | .s1 => spechtT1 q qi
  | .s1i => spechtT1Inv q qi

/-- Specht `(2,1)` evaluation of a length-3 `B₃` word `a b c`. -/
def evalLen3 {R : Type*} [CommRing R] (q qi : R) (a b c : Letter3) : Mat2 R :=
  Mat2.mul (Mat2.mul (evalLetter q qi a) (evalLetter q qi b)) (evalLetter q qi c)

/-- Freely-reduced predicate for length-3 `B₃` words (`a ≠ b⁻¹` and `b ≠ c⁻¹`). -/
def isReducedLen3 (a b c : Letter3) : Bool :=
  (a != b.inv) && (b != c.inv)

/-- Positive half-twist conjugacy class (`6` words: `σ₀σ₁σ₀, σ₁σ₀σ₁, σ₀²σ₁, σ₁σ₀², σ₁²σ₀, σ₀σ₁²`). -/
def isPosHalfTwistLen3 (a b c : Letter3) : Bool :=
  match a, b, c with
  | .s0, .s1, .s0 | .s1, .s0, .s1
  | .s0, .s0, .s1 | .s1, .s0, .s0
  | .s1, .s1, .s0 | .s0, .s1, .s1 => true
  | _, _, _ => false

/-- Mirror (negative) half-twist conjugacy class (`6` words: mirrors of `isPosHalfTwistLen3`). -/
def isNegHalfTwistLen3 (a b c : Letter3) : Bool :=
  match a, b, c with
  | .s0i, .s1i, .s0i | .s1i, .s0i, .s1i
  | .s0i, .s0i, .s1i | .s1i, .s0i, .s0i
  | .s1i, .s1i, .s0i | .s0i, .s1i, .s1i => true
  | _, _, _ => false

/-- Combined half-twist class (`12` of the `36` freely-reduced length-3 words). -/
def isHalfTwistLen3 (a b c : Letter3) : Bool :=
  isPosHalfTwistLen3 a b c || isNegHalfTwistLen3 a b c

/-- Every `Letter3` has `det = -1` on the Specht `(2,1)` block; hence every length-1 and length-3
word has `det = -1`. -/
theorem evalLetter_det_neg_one
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (a : Letter3) :
    Mat2.det (evalLetter q qi a) = -1 := by
  cases a <;> simp only [evalLetter, Mat2.det, spechtT0, spechtT0Inv, spechtT1, spechtT1Inv] <;>
    linear_combination -hq

theorem evalLen3_det_neg_one
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (a b c : Letter3) :
    Mat2.det (evalLen3 q qi a b c) = -1 := by
  unfold evalLen3
  rw [Mat2.det_mul, Mat2.det_mul, evalLetter_det_neg_one hq a,
      evalLetter_det_neg_one hq b, evalLetter_det_neg_one hq c]
  ring

/-- **All `4` Length-1 Words in `B₃` Have Nonzero Specht `(2,1)` Trace (`±(q - q⁻¹) ≠ 0`):** -/
theorem evalLetter_trace_ne_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) (a : Letter3) :
    Mat2.tr (evalLetter q qi a) ≠ 0 := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hh_pos : 0 < q - qi := by
    have hmul : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    have hq2 : (1 : R) ^ 2 < q ^ 2 := sq_lt_sq_of_lt_nonneg (by norm_num) h1
    exact pos_of_pos_mul_pos hq0 (by rw [hmul]; linarith)
  cases a <;> simp only [evalLetter, Mat2.tr, spechtT0, spechtT0Inv, spechtT1, spechtT1Inv] <;>
    (intro h; linarith)

private lemma base_traces_len3
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    Mat2.tr (evalLen3 q qi .s0 .s0 .s0) = (q - qi) * (q ^ 2 + 1 + qi ^ 2) ∧
    Mat2.tr (evalLen3 q qi .s0i .s0i .s0i) = -((q - qi) * (q ^ 2 + 1 + qi ^ 2)) ∧
    Mat2.tr (evalLen3 q qi .s1 .s1 .s1) = (q - qi) * (q ^ 2 + 1 + qi ^ 2) ∧
    Mat2.tr (evalLen3 q qi .s1i .s1i .s1i) = -((q - qi) * (q ^ 2 + 1 + qi ^ 2)) ∧
    Mat2.tr (evalLen3 q qi .s0 .s0 .s1i) = -((q - qi) * (q ^ 2 + qi ^ 2)) ∧
    Mat2.tr (evalLen3 q qi .s0i .s0i .s1) = (q - qi) * (q ^ 2 + qi ^ 2) ∧
    Mat2.tr (evalLen3 q qi .s1 .s1 .s0i) = -((q - qi) * (q ^ 2 + qi ^ 2)) ∧
    Mat2.tr (evalLen3 q qi .s1i .s1i .s0) = (q - qi) * (q ^ 2 + qi ^ 2) ∧
    Mat2.tr (evalLen3 q qi .s0 .s1 .s0) = 0 ∧
    Mat2.tr (evalLen3 q qi .s1 .s0 .s1) = 0 ∧
    Mat2.tr (evalLen3 q qi .s0i .s1i .s0i) = 0 ∧
    Mat2.tr (evalLen3 q qi .s1i .s0i .s1i) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals
    simp only [evalLen3, evalLetter, Mat2.tr, Mat2.mul, spechtT0, spechtT0Inv, spechtT1, spechtT1Inv]
  · linear_combination (q - qi) * hq
  · linear_combination (qi - q) * hq
  · linear_combination (q - qi) * hq
  · linear_combination (qi - q) * hq
  · linear_combination (qi - q) * hq
  · linear_combination (q - qi) * hq
  · linear_combination (qi - q) * hq
  · linear_combination (q - qi) * hq
  · linear_combination (qi - q) * hq
  · linear_combination (qi - q) * hq
  · linear_combination (q - qi) * hq
  · linear_combination (q - qi) * hq

private lemma tr_len3_cyc {R : Type*} [CommRing R] (q qi : R) (a b c : Letter3) :
    Mat2.tr (evalLen3 q qi a b c) = Mat2.tr (evalLen3 q qi b c a) := by
  unfold evalLen3
  rw [Mat2.mul_assoc, Mat2.tr_mul_comm]

private lemma tr_len3_cancel_outer {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1)
    (a b : Letter3) :
    Mat2.tr (evalLen3 q qi a b a.inv) = Mat2.tr (evalLetter q qi b) := by
  obtain ⟨h0r, h0l, h1r, h1l, _, _, _, _, _, _, _, _⟩ := specht21_hecke_and_braid_relations hq
  unfold evalLen3
  rw [Mat2.tr_mul_comm, ← Mat2.mul_assoc]
  cases a
  · simp only [Letter3.inv, evalLetter]; rw [h0l, Mat2.one_mul]
  · simp only [Letter3.inv, evalLetter]; rw [h0r, Mat2.one_mul]
  · simp only [Letter3.inv, evalLetter]; rw [h1l, Mat2.one_mul]
  · simp only [Letter3.inv, evalLetter]; rw [h1r, Mat2.one_mul]

/-- Exact Specht `(2,1)` trace classification of all `36` freely-reduced length-3 words in `B₃`
over any `[CommRing R]` with `q * qᵢ = 1`. -/
theorem evalLen3_trace_exact_formula
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1)
    (a b c : Letter3) (hred : isReducedLen3 a b c = true) :
    (isHalfTwistLen3 a b c = true → Mat2.tr (evalLen3 q qi a b c) = 0) ∧
    (isHalfTwistLen3 a b c = false →
      Mat2.tr (evalLen3 q qi a b c) = (q - qi) ∨
      Mat2.tr (evalLen3 q qi a b c) = -(q - qi) ∨
      Mat2.tr (evalLen3 q qi a b c) = (q - qi) * (q ^ 2 + 1 + qi ^ 2) ∨
      Mat2.tr (evalLen3 q qi a b c) = -((q - qi) * (q ^ 2 + 1 + qi ^ 2)) ∨
      Mat2.tr (evalLen3 q qi a b c) = (q - qi) * (q ^ 2 + qi ^ 2) ∨
      Mat2.tr (evalLen3 q qi a b c) = -((q - qi) * (q ^ 2 + qi ^ 2))) := by
  obtain ⟨hc0, hc0i, hc1, hc1i, ho0, ho0i, ho1, ho1i, hd0, hd1, hd0i, hd1i⟩ := base_traces_len3 hq
  have ht0 : Mat2.tr (evalLetter q qi .s0) = q - qi := by simp [evalLetter, Mat2.tr, spechtT0]; ring
  have ht0i : Mat2.tr (evalLetter q qi .s0i) = -(q - qi) := by simp [evalLetter, Mat2.tr, spechtT0Inv]; ring
  have ht1 : Mat2.tr (evalLetter q qi .s1) = q - qi := by simp [evalLetter, Mat2.tr, spechtT1]; ring
  have ht1i : Mat2.tr (evalLetter q qi .s1i) = -(q - qi) := by simp [evalLetter, Mat2.tr, spechtT1Inv]; ring
  cases a <;> cases b <;> cases c <;>
    simp [isReducedLen3, Letter3.inv, isHalfTwistLen3, isPosHalfTwistLen3,
          isNegHalfTwistLen3] at hred ⊢
  -- 36 exact reduced cases in lexicographic order of (a, b, c) ∈ {s0, s0i, s1, s1i}³:
  -- (s0, s0, {s0, s1, s1i})
  · exact Or.inr (Or.inr (Or.inl hc0))
  · rw [tr_len3_cyc]; exact hd0
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ho0))))
  -- (s0, s1, {s0, s0i, s1})
  · exact hd0
  · exact Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s0 .s1).trans ht1)
  · rw [tr_len3_cyc, tr_len3_cyc]; exact hd1
  -- (s0, s1i, {s0, s0i, s1i})
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by rw [tr_len3_cyc, tr_len3_cyc]; exact ho0)))))
  · exact Or.inr (Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s0 .s1i).trans ht1i))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by rw [tr_len3_cyc]; exact ho1i)))))
  -- (s0i, s0i, {s0i, s1, s1i})
  · exact Or.inr (Or.inr (Or.inr (Or.inl hc0i)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ho0i))))
  · rw [tr_len3_cyc]; exact hd0i
  -- (s0i, s1, {s0, s0i, s1})
  · exact Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s0i .s1).trans ht1)
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by rw [tr_len3_cyc, tr_len3_cyc]; exact ho0i)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by rw [tr_len3_cyc]; exact ho1)))))
  -- (s0i, s1i, {s0, s0i, s1i})
  · exact Or.inr (Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s0i .s1i).trans ht1i))
  · exact hd0i
  · rw [tr_len3_cyc, tr_len3_cyc]; exact hd1i
  -- (s1, s0, {s0, s1, s1i})
  · rw [tr_len3_cyc, tr_len3_cyc]; exact hd0
  · exact hd1
  · exact Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s1 .s0).trans ht0)
  -- (s1, s0i, {s0i, s1, s1i})
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by rw [tr_len3_cyc]; exact ho0i)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by rw [tr_len3_cyc, tr_len3_cyc]; exact ho1)))))
  · exact Or.inr (Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s1 .s0i).trans ht0i))
  -- (s1, s1, {s0, s0i, s1})
  · rw [tr_len3_cyc]; exact hd1
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ho1))))
  · exact Or.inr (Or.inr (Or.inl hc1))
  -- (s1i, s0, {s0, s1, s1i})
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by rw [tr_len3_cyc]; exact ho0)))))
  · exact Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s1i .s0).trans ht0)
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by rw [tr_len3_cyc, tr_len3_cyc]; exact ho1i)))))
  -- (s1i, s0i, {s0i, s1, s1i})
  · rw [tr_len3_cyc, tr_len3_cyc]; exact hd0i
  · exact Or.inr (Or.inl (by simpa [Letter3.inv] using (tr_len3_cancel_outer hq .s1i .s0i).trans ht0i))
  · exact hd1i
  -- (s1i, s1i, {s0, s0i, s1i})
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ho1i))))
  · rw [tr_len3_cyc]; exact hd1i
  · exact Or.inr (Or.inr (Or.inr (Or.inl hc1i)))

/-- **Exhaustive `N26` Uniqueness Theorem for the Non-Pure Electron Half-Twist Class:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]` with `q * qᵢ = 1` and `1 < q`, across ALL
`36` freely-reduced length-3 words `w = [a, b, c]` in `B₃`:
`tr_{(2,1)}(w) = 0 ↔ isHalfTwistLen3 a b c = true` (the `6` positive conjugates of `σ₀σ₁σ₀`
with writhe `+3` and their `6` `N32`-mirrors conjugate to `σ₀⁻¹σ₁⁻¹σ₀⁻¹` with writhe `-3`). -/
theorem n26_electron_half_twist_unique_traceless_len3
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (h1 : 1 < q)
    (a b c : Letter3) (hred : isReducedLen3 a b c = true) :
    Mat2.tr (evalLen3 q qi a b c) = 0 ↔ isHalfTwistLen3 a b c = true := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := pos_of_pos_mul_pos hq0 (by rw [hq]; exact zero_lt_one)
  have hh_pos : 0 < q - qi := by
    have hmul : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    have hq2 : (1 : R) ^ 2 < q ^ 2 := sq_lt_sq_of_lt_nonneg (by norm_num) h1
    exact pos_of_pos_mul_pos hq0 (by rw [hmul]; linarith)
  have hq2_pos : 0 < q ^ 2 + qi ^ 2 := by
    have h1p : 0 < q ^ 2 := pow_pos hq0 2
    have h2p : 0 < qi ^ 2 := pow_pos hqi0 2
    linarith
  have hq2_1_pos : 0 < q ^ 2 + 1 + qi ^ 2 := by linarith
  obtain ⟨htrue, hfalse⟩ := evalLen3_trace_exact_formula hq a b c hred
  constructor
  · intro htr0
    cases hht : isHalfTwistLen3 a b c
    · exfalso
      rcases hfalse hht with h | h | h | h | h | h
      · linarith
      · linarith
      · have : 0 < (q - qi) * (q ^ 2 + 1 + qi ^ 2) := mul_pos hh_pos hq2_1_pos; linarith
      · have : 0 < (q - qi) * (q ^ 2 + 1 + qi ^ 2) := mul_pos hh_pos hq2_1_pos; linarith
      · have : 0 < (q - qi) * (q ^ 2 + qi ^ 2) := mul_pos hh_pos hq2_pos; linarith
      · have : 0 < (q - qi) * (q ^ 2 + qi ^ 2) := mul_pos hh_pos hq2_pos; linarith
    · rfl
  · exact htrue

/-- Explicit `B₃` / `H₃(q)` conjugacy showing that all `6` positive half-twist words share the exact
conjugacy class of `Δ₃ = σ₀σ₁σ₀`:
`T₀⁻¹ (T₀² T₁) T₀ = Δ₃`, `T₀ (T₁ T₀²) T₀⁻¹ = Δ₃`, `T₁⁻¹ (T₁² T₀) T₁ = Δ₃`, `T₁ (T₀ T₁²) T₁⁻¹ = Δ₃`. -/
theorem positive_half_twist_six_words_conjugate_to_delta3
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    evalLen3 q qi .s0 .s1 .s0 = spechtDelta3 ∧
    evalLen3 q qi .s1 .s0 .s1 = spechtDelta3 ∧
    Mat2.mul (Mat2.mul (spechtT0Inv q qi) (evalLen3 q qi .s0 .s0 .s1)) (spechtT0 q qi) = spechtDelta3 ∧
    Mat2.mul (Mat2.mul (spechtT0 q qi) (evalLen3 q qi .s1 .s0 .s0)) (spechtT0Inv q qi) = spechtDelta3 ∧
    Mat2.mul (Mat2.mul (spechtT1Inv q qi) (evalLen3 q qi .s1 .s1 .s0)) (spechtT1 q qi) = spechtDelta3 ∧
    Mat2.mul (Mat2.mul (spechtT1 q qi) (evalLen3 q qi .s0 .s1 .s1)) (spechtT1Inv q qi) = spechtDelta3 := by
  obtain ⟨h0r, h0l, h1r, h1l, _, _, hb0, hb1, _, _, _, _⟩ := specht21_hecke_and_braid_relations hq
  refine ⟨hb0, hb1, ?_, ?_, ?_, ?_⟩
  · unfold evalLen3 evalLetter
    calc Mat2.mul (Mat2.mul (spechtT0Inv q qi) (Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT0 q qi)) (spechtT1 q qi))) (spechtT0 q qi)
        = Mat2.mul (Mat2.mul (Mat2.mul (Mat2.mul (spechtT0Inv q qi) (spechtT0 q qi)) (spechtT0 q qi)) (spechtT1 q qi)) (spechtT0 q qi) := by
          simp only [Mat2.mul_assoc]
      _ = Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT1 q qi)) (spechtT0 q qi) := by
          rw [h0l, Mat2.one_mul]
      _ = spechtDelta3 := hb0
  · unfold evalLen3 evalLetter
    calc Mat2.mul (Mat2.mul (spechtT0 q qi) (Mat2.mul (Mat2.mul (spechtT1 q qi) (spechtT0 q qi)) (spechtT0 q qi))) (spechtT0Inv q qi)
        = Mat2.mul (Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT1 q qi)) (spechtT0 q qi)) (Mat2.mul (spechtT0 q qi) (spechtT0Inv q qi)) := by
          simp only [Mat2.mul_assoc]
      _ = Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT1 q qi)) (spechtT0 q qi) := by
          rw [h0r, Mat2.mul_one]
      _ = spechtDelta3 := hb0
  · unfold evalLen3 evalLetter
    calc Mat2.mul (Mat2.mul (spechtT1Inv q qi) (Mat2.mul (Mat2.mul (spechtT1 q qi) (spechtT1 q qi)) (spechtT0 q qi))) (spechtT1 q qi)
        = Mat2.mul (Mat2.mul (Mat2.mul (Mat2.mul (spechtT1Inv q qi) (spechtT1 q qi)) (spechtT1 q qi)) (spechtT0 q qi)) (spechtT1 q qi) := by
          simp only [Mat2.mul_assoc]
      _ = Mat2.mul (Mat2.mul (spechtT1 q qi) (spechtT0 q qi)) (spechtT1 q qi) := by
          rw [h1l, Mat2.one_mul]
      _ = spechtDelta3 := hb1
  · unfold evalLen3 evalLetter
    calc Mat2.mul (Mat2.mul (spechtT1 q qi) (Mat2.mul (Mat2.mul (spechtT0 q qi) (spechtT1 q qi)) (spechtT1 q qi))) (spechtT1Inv q qi)
        = Mat2.mul (Mat2.mul (Mat2.mul (spechtT1 q qi) (spechtT0 q qi)) (spechtT1 q qi)) (Mat2.mul (spechtT1 q qi) (spechtT1Inv q qi)) := by
          simp only [Mat2.mul_assoc]
      _ = Mat2.mul (Mat2.mul (spechtT1 q qi) (spechtT0 q qi)) (spechtT1 q qi) := by
          rw [h1r, Mat2.mul_one]
      _ = spechtDelta3 := hb1

/-! ## Section 2: `N5` Koide Phase `θ_K` Exact Cubic-Symmetric Law & `1/2 < cos²(3 θ_K) < 1` Bracket -/

/-- **Exact Cleared Cubic-Symmetric Koide Phase Identity & Vandermonde Discriminant:**
Over every `[CommRing R]` on the Koide equipartition circle `c² + s² = 2 a²` with
`d₁ = c`, `2 d₂ = -c + u`, `2 d₃ = -c - u`, `u² = 3 s²`, and `x_k = a + d_k`:
1. `4 (x₁ x₂ + x₂ x₃ + x₃ x₁) = 6 a²` (exact `e₂ = e₁² / 6`);
2. **`4 x₁ x₂ x₃ + 2 a³ = c (c² - 3 s²)`** (exact cleared `√2 cos(3 θ_K) = 1 + 2 e₃ / a³`);
3. `(c(c² - 3 s²))² + (s(3 c² - s²))² = 8 a⁶` (exact `cos²(3 θ_K) + sin²(3 θ_K) = 1`);
4. **`64 ((x₁ - x₂)(x₂ - x₃)(x₃ - x₁))² = 108 (s(3 c² - s²))² = 108 (8 a⁶ - (4 x₁ x₂ x₃ + 2 a³)²)`**. -/
theorem koide_cubic_symmetric_phase_and_discriminant
    {R : Type*} [CommRing R] {a d₁ d₂ d₃ c s u : R}
    (hd₁ : d₁ = c) (hd₂ : 2 * d₂ = -c + u) (hd₃ : 2 * d₃ = -c - u)
    (hu : u ^ 2 = 3 * s ^ 2) (hkoide : c ^ 2 + s ^ 2 = 2 * a ^ 2) :
    let x₁ := a + d₁
    let x₂ := a + d₂
    let x₃ := a + d₃
    4 * (x₁ * x₂ + x₂ * x₃ + x₃ * x₁) = 6 * a ^ 2 ∧
    4 * x₁ * x₂ * x₃ + 2 * a ^ 3 = c * (c ^ 2 - 3 * s ^ 2) ∧
    (c * (c ^ 2 - 3 * s ^ 2)) ^ 2 + (s * (3 * c ^ 2 - s ^ 2)) ^ 2 = 8 * a ^ 6 ∧
    64 * ((x₁ - x₂) * (x₂ - x₃) * (x₃ - x₁)) ^ 2 = 108 * (s * (3 * c ^ 2 - s ^ 2)) ^ 2 ∧
    64 * ((x₁ - x₂) * (x₂ - x₃) * (x₃ - x₁)) ^ 2 =
      108 * (8 * a ^ 6 - (4 * x₁ * x₂ * x₃ + 2 * a ^ 3) ^ 2) := by
  dsimp only
  rw [hd₁]
  have hsum : 2 * (d₂ + d₃) = -2 * c := by linear_combination hd₂ + hd₃
  have hprod23 : 4 * (d₂ * d₃) = c ^ 2 - 3 * s ^ 2 := by
    have hmul : (2 * d₂) * (2 * d₃) = (-c + u) * (-c - u) := by rw [hd₂, hd₃]
    linear_combination hmul - hu
  have he2 : 4 * ((a + c) * (a + d₂) + (a + d₂) * (a + d₃) + (a + d₃) * (a + c)) = 6 * a ^ 2 := by
    linear_combination hprod23 + (4 * a + 2 * c) * hsum - 3 * hkoide
  have he3 : 4 * (a + c) * (a + d₂) * (a + d₃) + 2 * a ^ 3 = c * (c ^ 2 - 3 * s ^ 2) := by
    linear_combination (a + c) * hprod23 + (2 * a * (a + c)) * hsum - (3 * a) * hkoide
  have hpyth : (c * (c ^ 2 - 3 * s ^ 2)) ^ 2 + (s * (3 * c ^ 2 - s ^ 2)) ^ 2 = 8 * a ^ 6 := by
    have hcube : (c ^ 2 + s ^ 2) ^ 3 = (2 * a ^ 2) ^ 3 := by rw [hkoide]
    linear_combination hcube
  have hvand :
      64 * (((a + c) - (a + d₂)) * ((a + d₂) - (a + d₃)) * ((a + d₃) - (a + c))) ^ 2 =
        108 * (s * (3 * c ^ 2 - s ^ 2)) ^ 2 := by
    have h12 : 2 * (c - d₂) = 3 * c - u := by linear_combination -hd₂
    have h23 : 2 * (d₂ - d₃) = 2 * u := by linear_combination hd₂ - hd₃
    have h31 : 2 * (d₃ - c) = -3 * c - u := by linear_combination hd₃
    have hprod_d :
        (2 * (c - d₂)) * (2 * (d₂ - d₃)) * (2 * (d₃ - c)) = (3 * c - u) * (2 * u) * (-3 * c - u) := by
      rw [h12, h23, h31]
    have hsq :
        ((2 * (c - d₂)) * (2 * (d₂ - d₃)) * (2 * (d₃ - c))) ^ 2 =
          ((3 * c - u) * (2 * u) * (-3 * c - u)) ^ 2 := by rw [hprod_d]
    have hrew :
        64 * (((a + c) - (a + d₂)) * ((a + d₂) - (a + d₃)) * ((a + d₃) - (a + c))) ^ 2 =
          4 * u ^ 2 * (u ^ 2 - 9 * c ^ 2) ^ 2 := by
      linear_combination hsq
    rw [hrew, hu]
    ring
  have hvand2 :
      64 * (((a + c) - (a + d₂)) * ((a + d₂) - (a + d₃)) * ((a + d₃) - (a + c))) ^ 2 =
        108 * (8 * a ^ 6 - (4 * (a + c) * (a + d₂) * (a + d₃) + 2 * a ^ 3) ^ 2) := by
    rw [hvand, he3]
    linear_combination 108 * hpyth
  exact ⟨he2, he3, hpyth, hvand, hvand2⟩

/-- **Strict Ordered-Ring Koide Phase Bracket `1/2 < cos²(3 θ_K) < 1` (`θ_K ∈ (0, π/12)`):**
Over every `[LinearOrder R] [IsStrictOrderedRing R]`, for ANY three distinct positive root-masses
`0 < x₁, 0 < x₂, 0 < x₃` (`x₁ ≠ x₂`, `x₂ ≠ x₃`, `x₃ ≠ x₁`) on the Koide locus:
`4 a⁶ < (4 x₁ x₂ x₃ + 2 a³)² < 8 a⁶`!
In trigonometric form (`4 x₁ x₂ x₃ + 2 a³ = 2 √2 a³ cos(3 θ_K)`), this unconditionally locks
`1/√2 < cos(3 θ_K) < 1`, i.e., principal phase `0 < θ_K < π/12 ≈ 0.2618 rad`. -/
theorem koide_phase_strict_cos3_bracket
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a d₁ d₂ d₃ c s u : R}
    (hd₁ : d₁ = c) (hd₂ : 2 * d₂ = -c + u) (hd₃ : 2 * d₃ = -c - u)
    (hu : u ^ 2 = 3 * s ^ 2) (hkoide : c ^ 2 + s ^ 2 = 2 * a ^ 2)
    (ha : 0 < a) (hx₁ : 0 < a + d₁) (hx₂ : 0 < a + d₂) (hx₃ : 0 < a + d₃)
    (h12 : a + d₁ ≠ a + d₂) (h23 : a + d₂ ≠ a + d₃) (h31 : a + d₃ ≠ a + d₁) :
    4 * a ^ 6 < (4 * (a + d₁) * (a + d₂) * (a + d₃) + 2 * a ^ 3) ^ 2 ∧
    (4 * (a + d₁) * (a + d₂) * (a + d₃) + 2 * a ^ 3) ^ 2 < 8 * a ^ 6 := by
  obtain ⟨_, _, _, _, hvand2⟩ := koide_cubic_symmetric_phase_and_discriminant hd₁ hd₂ hd₃ hu hkoide
  have hprod_pos : 0 < (a + d₁) * (a + d₂) * (a + d₃) := mul_pos (mul_pos hx₁ hx₂) hx₃
  have ha3_pos : 0 < a ^ 3 := pow_pos ha 3
  have hlow : 4 * a ^ 6 < (4 * (a + d₁) * (a + d₂) * (a + d₃) + 2 * a ^ 3) ^ 2 := by
    have hlt : 2 * a ^ 3 < 4 * (a + d₁) * (a + d₂) * (a + d₃) + 2 * a ^ 3 := by linarith
    have hs := sq_lt_sq_of_lt_nonneg (by linarith : (0 : R) ≤ 2 * a ^ 3) hlt
    calc 4 * a ^ 6 = (2 * a ^ 3) ^ 2 := by ring
      _ < (4 * (a + d₁) * (a + d₂) * (a + d₃) + 2 * a ^ 3) ^ 2 := hs
  have hne12 : (a + d₁) - (a + d₂) ≠ 0 := sub_ne_zero.mpr h12
  have hne23 : (a + d₂) - (a + d₃) ≠ 0 := sub_ne_zero.mpr h23
  have hne31 : (a + d₃) - (a + d₁) ≠ 0 := sub_ne_zero.mpr h31
  have hv_ne : ((a + d₁) - (a + d₂)) * ((a + d₂) - (a + d₃)) * ((a + d₃) - (a + d₁)) ≠ 0 :=
    mul_ne_zero (mul_ne_zero hne12 hne23) hne31
  have hv_sq_pos :
      0 < (((a + d₁) - (a + d₂)) * ((a + d₂) - (a + d₃)) * ((a + d₃) - (a + d₁))) ^ 2 :=
    sq_pos_of_ne_zero hv_ne
  have hhigh : (4 * (a + d₁) * (a + d₂) * (a + d₃) + 2 * a ^ 3) ^ 2 < 8 * a ^ 6 := by
    linarith
  exact ⟨hlow, hhigh⟩

/-! ## Section 3: Open Bean `qou-kle6` — Klein–Bring `ζ₅` Pentad Coordinate Bridge over `[CommRing R]` -/

/-- Klein's icosahedral vertex form `f₁₂(w) = w¹¹ + 11 w⁶ - w` over any `[CommRing R]`. -/
def kleinF {R : Type*} [CommRing R] (w : R) : R :=
  w ^ 11 + 11 * w ^ 6 - w

/-- Klein's icosahedral face form (Hessian) `H₂₀(w)` over any `[CommRing R]`. -/
def kleinH {R : Type*} [CommRing R] (w : R) : R :=
  -w ^ 20 + 228 * w ^ 15 - 494 * w ^ 10 - 228 * w ^ 5 - 1

/-- Klein's icosahedral edge form `T₃₀(w)` over any `[CommRing R]`. -/
def kleinT {R : Type*} [CommRing R] (w : R) : R :=
  w ^ 30 + 522 * w ^ 25 - 10005 * w ^ 20 - 10005 * w ^ 10 - 522 * w ^ 5 + 1

/-- **Universal `[CommRing R]` Klein Icosahedral Syzygy (`T² + H³ = 1728 f⁵`):**
Lifts the degree-60 icosahedral syzygy of `qou-kle6` from `ℤ` to EVERY commutative ring `R`. -/
theorem klein_syzygy_commRing {R : Type*} [CommRing R] (w : R) :
    (kleinT w) ^ 2 + (kleinH w) ^ 3 = 1728 * (kleinF w) ^ 5 := by
  unfold kleinT kleinH kleinF
  ring

/-- **Exact `ζ₅`-Pentad Invariance of Klein's Forms over Every `[CommRing R]` (`ζ⁵ = 1`):**
Under the order-5 pentad rotation `w ↦ ζ w` (`ζ⁵ = 1`):
1. `f(ζ w) = ζ f(w)` (weight-1 relative invariant);
2. `f(ζ w)⁵ = f(w)⁵`, `H(ζ w) = H(w)`, `T(ζ w) = T(w)` (exact absolute invariants!). -/
theorem klein_zeta5_pentad_invariance
    {R : Type*} [CommRing R] {ζ : R} (hζ : ζ ^ 5 = 1) (w : R) :
    kleinF (ζ * w) = ζ * kleinF w ∧
    (kleinF (ζ * w)) ^ 5 = (kleinF w) ^ 5 ∧
    kleinH (ζ * w) = kleinH w ∧
    kleinT (ζ * w) = kleinT w := by
  have hζ10 : ζ ^ 10 = 1 := by calc ζ ^ 10 = (ζ ^ 5) ^ 2 := by ring
                                _ = 1 := by rw [hζ]; ring
  have hζ15 : ζ ^ 15 = 1 := by calc ζ ^ 15 = (ζ ^ 5) ^ 3 := by ring
                                _ = 1 := by rw [hζ]; ring
  have hζ20 : ζ ^ 20 = 1 := by calc ζ ^ 20 = (ζ ^ 5) ^ 4 := by ring
                                _ = 1 := by rw [hζ]; ring
  have hζ25 : ζ ^ 25 = 1 := by calc ζ ^ 25 = (ζ ^ 5) ^ 5 := by ring
                                _ = 1 := by rw [hζ]; ring
  have hζ30 : ζ ^ 30 = 1 := by calc ζ ^ 30 = (ζ ^ 5) ^ 6 := by ring
                                _ = 1 := by rw [hζ]; ring
  have hf : kleinF (ζ * w) = ζ * kleinF w := by
    unfold kleinF
    have h6 : (ζ * w) ^ 6 = ζ * (ζ ^ 5) * w ^ 6 := by ring
    have h11 : (ζ * w) ^ 11 = ζ * (ζ ^ 10) * w ^ 11 := by ring
    rw [h11, h6, hζ10, hζ]
    ring
  refine ⟨hf, ?_, ?_, ?_⟩
  · rw [hf]
    calc (ζ * kleinF w) ^ 5 = ζ ^ 5 * (kleinF w) ^ 5 := by ring
      _ = (kleinF w) ^ 5 := by rw [hζ]; ring
  · unfold kleinH
    have h5 : (ζ * w) ^ 5 = ζ ^ 5 * w ^ 5 := by ring
    have h10 : (ζ * w) ^ 10 = ζ ^ 10 * w ^ 10 := by ring
    have h15 : (ζ * w) ^ 15 = ζ ^ 15 * w ^ 15 := by ring
    have h20 : (ζ * w) ^ 20 = ζ ^ 20 * w ^ 20 := by ring
    rw [h20, h15, h10, h5, hζ20, hζ15, hζ10, hζ]
    ring
  · unfold kleinT
    have h5 : (ζ * w) ^ 5 = ζ ^ 5 * w ^ 5 := by ring
    have h10 : (ζ * w) ^ 10 = ζ ^ 10 * w ^ 10 := by ring
    have h20 : (ζ * w) ^ 20 = ζ ^ 20 * w ^ 20 := by ring
    have h25 : (ζ * w) ^ 25 = ζ ^ 25 * w ^ 25 := by ring
    have h30 : (ζ * w) ^ 30 = ζ ^ 30 * w ^ 30 := by ring
    rw [h30, h25, h20, h10, h5, hζ30, hζ25, hζ20, hζ10, hζ]
    ring

/-- **Exact Antipodal Inversion Self-Duality (`w ↦ -w⁻¹`) over Every `[CommRing R]` (`w * wᵢ = 1`):**
All three Klein icosahedral forms are strictly self-dual under the icosahedral order-2 antipodal
involution `w ↦ -w⁻¹`:
`w¹² f(-wᵢ) = f(w)`, `w²⁰ H(-wᵢ) = H(w)`, `w³⁰ T(-wᵢ) = T(w)`, hence `w⁶⁰ T(-wᵢ)² = T(w)²`. -/
theorem klein_antipodal_involution_duality
    {R : Type*} [CommRing R] {w wi : R} (hw : w * wi = 1) :
    w ^ 12 * kleinF (-wi) = kleinF w ∧
    w ^ 20 * kleinH (-wi) = kleinH w ∧
    w ^ 30 * kleinT (-wi) = kleinT w ∧
    w ^ 60 * (kleinT (-wi)) ^ 2 = (kleinT w) ^ 2 := by
  have h1 : w ^ 12 * kleinF (-wi) = kleinF w := by
    unfold kleinF
    have : w ^ 12 * ((-wi) ^ 11 + 11 * (-wi) ^ 6 - (-wi)) =
        -w * (w * wi) ^ 11 + 11 * w ^ 6 * (w * wi) ^ 6 + w ^ 11 * (w * wi) := by ring
    rw [this, hw]; ring
  have h2 : w ^ 20 * kleinH (-wi) = kleinH w := by
    unfold kleinH
    have : w ^ 20 * (-(-wi) ^ 20 + 228 * (-wi) ^ 15 - 494 * (-wi) ^ 10 - 228 * (-wi) ^ 5 - 1) =
        -(w * wi) ^ 20 - 228 * w ^ 5 * (w * wi) ^ 15 - 494 * w ^ 10 * (w * wi) ^ 10 +
          228 * w ^ 15 * (w * wi) ^ 5 - w ^ 20 := by ring
    rw [this, hw]; ring
  have h3 : w ^ 30 * kleinT (-wi) = kleinT w := by
    unfold kleinT
    have : w ^ 30 * ((-wi) ^ 30 + 522 * (-wi) ^ 25 - 10005 * (-wi) ^ 20 - 10005 * (-wi) ^ 10 -
          522 * (-wi) ^ 5 + 1) =
        (w * wi) ^ 30 - 522 * w ^ 5 * (w * wi) ^ 25 - 10005 * w ^ 10 * (w * wi) ^ 20 -
          10005 * w ^ 20 * (w * wi) ^ 10 + 522 * w ^ 25 * (w * wi) ^ 5 + w ^ 30 := by ring
    rw [this, hw]; ring
  refine ⟨h1, h2, h3, ?_⟩
  calc w ^ 60 * (kleinT (-wi)) ^ 2 = (w ^ 30 * kleinT (-wi)) ^ 2 := by ring
    _ = (kleinT w) ^ 2 := by rw [h3]

/-- Exact orbifold branch evaluations at the pentad pole `w = 0` (`f = 0, H = -1, T = 1`, vertex
cone order `5`) and at `w = 1` (`f = 11, H = -496, T = -20008`). -/
theorem klein_pole_and_unit_values {R : Type*} [CommRing R] :
    kleinF (0 : R) = 0 ∧ kleinH (0 : R) = -1 ∧ kleinT (0 : R) = 1 ∧
    kleinF (1 : R) = 11 ∧ kleinH (1 : R) = -496 ∧ kleinT (1 : R) = -20008 := by
  unfold kleinF kleinH kleinT
  refine ⟨by ring, by ring, by ring, by norm_num, by norm_num, by norm_num⟩

/-- **`§3b-cond` Zero-Instance Residual Bridge for Open Bean `qou-kle6`:**
Isolates the sole remaining geometric identification of `conj:klein-bring-icosahedral-bridge`:
a coordinate map `coord : P → R` identifying the `ζ₅`-pentad coordinate `w` with the spectral
ratio `η` under both the `ζ₅`-pentad `S` and the non-diagonal 3-fold/2-fold icosahedral
generators of `A₅`. (NEVER instantiated as a global `instance`; `fake_retirements = 0`.) -/
structure KleinBringPentadSpectralBridge (R : Type*) [CommRing R] (P : Type*) where
  ζ : R
  hζ : ζ ^ 5 = 1
  pentad : P → P
  trefoil : P → P
  coord : P → R
  pentad_equivariant : ∀ p : P, coord (pentad p) = ζ * coord p
  trefoil_resolvent_equivariant :
    ∀ p : P, (kleinH (coord (trefoil p))) ^ 3 * (kleinF (coord p)) ^ 5 =
      (kleinH (coord p)) ^ 3 * (kleinF (coord (trefoil p))) ^ 5

/-- **Automatic Pentad Discharge Theorem for `qou-kle6`:**
Any `ζ₅`-equivariant coordinate map `coord (pentad p) = ζ * coord p` AUTOMATICALLY preserves
`kleinH`, `kleinT`, `1728 * kleinF⁵`, and the cleared Klein resolvent ratio under `pentad` —
showing that ONLY the non-diagonal trefoil compatibility (`trefoil_resolvent_equivariant`) and
orbit separation remain open in `qou-kle6`. -/
theorem klein_pentad_equivariance_discharges_resolvent_invariance
    {R : Type*} [CommRing R] {P : Type*}
    (B : KleinBringPentadSpectralBridge R P) (p : P) :
    kleinH (B.coord (B.pentad p)) = kleinH (B.coord p) ∧
    kleinT (B.coord (B.pentad p)) = kleinT (B.coord p) ∧
    (kleinF (B.coord (B.pentad p))) ^ 5 = (kleinF (B.coord p)) ^ 5 ∧
    (kleinT (B.coord (B.pentad p))) ^ 2 + (kleinH (B.coord (B.pentad p))) ^ 3 =
      1728 * (kleinF (B.coord p)) ^ 5 := by
  rw [B.pentad_equivariant p]
  obtain ⟨_, hf5, hH, hT⟩ := klein_zeta5_pentad_invariance B.hζ (B.coord p)
  refine ⟨hH, hT, hf5, ?_⟩
  rw [hT, hH]
  exact klein_syzygy_commRing (B.coord p)

end QOU.StandardModel.N26ElectronWordAndKoidePhaseBridge
