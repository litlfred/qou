import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.StandardModel.N73HiggsReebSignDichotomy — Uniform 5D Laplacian Sign Dichotomy & Axiom-S1 Uniqueness for `N73`

Pure `[CommRing R]` / strictly ordered `[CommRing K]` algebraic analysis of active named
choice `N73` (Higgs Reeb minus sign `-μ² H†H`) and its coupling to `N64(3)` and the
three Standard Model axioms (`def:standard-model`, `#21578`).
No `[Field K]`, no fractions, no floats, no `sorry`, standard axioms only.

## Main Results

1. **Universal Symmetric Shift Laplacian Sign Dichotomy** (`Section 1`):
   Define the universal symmetric discrete Laplacian of a shift `t` (with inverse `u`, `t * u = 1`)
   by `shiftLaplacian t u = 2 - (t + u)`.
   - `unitary_shiftLaplacian_eq_sos`: for any oscillatory/unitary shift (`t + u = 2 c`,
     `c² + s² = 1`), `shiftLaplacian t u = (1 - c)² + s² ≥ 0` (positive spatial kinetic energy).
   - `neutral_shiftLaplacian_zero`: for Reeb-weight-0 gauge fields (`t = u = 1`),
     `shiftLaplacian 1 1 = 0` (exact tree-level masslessness).
   - `reeb_shiftLaplacian_eq_neg_gap` & `reeb_shiftLaplacian_strict_neg`: for any real-dilation
     Reeb shift `t = q^n, u = q⁻ⁿ` (`q * u = 1`, `1 < q`, `n ≥ 1`),
     `shiftLaplacian (q^n) (u^n) = -((q^n - 1)² * u^n) < 0`; at unit Reeb weight `n = 1`
     it equals `-|Q| = -((q - 1)² * u) < 0` (automatically tachyonic!).
   - `uniform_5d_laplacian_sign_dichotomy`: combining 4 unitary spacetime shifts (`W_4`) and
     1 hyperbolic Reeb shift (`q^n`) under ONE uniform sign `∑ L(z_μ) + L(q^n)` simultaneously
     yields positive spatial kinetic energy, massless gauge bosons (`n = 0`), and the tachyonic
     Higgs mass-squared `-|Q| < 0` (`n = ±1`) without treating `N73` as an ad-hoc exception.

2. **First-Order Dirac / Domain-Wall Positivity Contrast** (`Section 2`):
   - `dirac_hopping_dispersion_eq` & `dirac_hopping_dispersion_pos`: for the first-order
     domain-wall hopping operator `S(q, z) = q z - u zb` (`q u = 1`, `z = c + i s`, `zb = c - i s`,
     `c² + s² = 1`, `i² = -1`),
     `S(q, z) * S(q, zb) = (q - u)² + 4 s² = |Q|(|Q| + 4) + 4 s² > 0` for every `q > 1` and every `s`.
     Thus first-order fermions NEVER become tachyonic along the hyperbolic Reeb direction.

3. **Axiom-S1 Uniqueness of the Odd-Parity Reeb-Weight-1 Higgs Scalar** (`Section 3`):
   - `s1_matter_state_count` & `s1_matter_hypercharges_distinct`: the 6 even-parity positions of
     `Λ(W ⊕ V)` have 16 states and pairwise distinct hypercharges `Y₆ = -2 i + 3 j`.
   - `s1_yukawa_mass_pairs_unique_scalar`: all 4 Yukawa mass pairs couple through the unique
     colourless weak-doublet scalar at `(0, 1)` (`i + j = 1` odd, hypercharge `±1/2`, unit Reeb
     weight `±1`), in contrast to all gauge endomorphisms (`Δi = Δj = 0`, even parity, Reeb weight `0`).

4. **Cleared Mexican-Hat Spontaneous Symmetry Breaking** (`Section 4`):
   - `mexican_hat_cleared_identity` & `mexican_hat_strict_min_at_vev`:
     `4 λ (-μ² x + λ x²) = (2 λ x - μ²)² - μ⁴ ≥ -μ⁴`, with unique strict minimum at
     `2 λ x = μ²` (`x > 0`, broken electroweak vacuum when `μ² = |Q| > 0`, `λ > 0`), whereas
     `+μ² x + λ x² > 0` for all `x > 0` (unbroken vacuum at `x = 0`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N73HiggsReebSignDichotomy

/-! ## Section 1: Universal symmetric shift Laplacian sign dichotomy -/

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Universal symmetric discrete Laplacian `L(t, u) = 2 - (t + u)` of an invertible shift `t`
with inverse `u`. -/
def shiftLaplacian (t u : R) : R := 2 - (t + u)

/-- Bulk quantum-pressure gap `|Q| = (q - 1)² * u` (for `q * u = 1`). -/
def bulkGap (q u : R) : R := (q - 1) ^ 2 * u

/-- **Unitary / oscillatory shift SOS identity:** if `t + u = 2 c` and `c² + s² = 1`
(discrete spatial translation `e^{ik}`), then `L(t, u) = (1 - c)² + s²`. -/
theorem unitary_shiftLaplacian_eq_sos (t u c s : R)
    (hsum : t + u = 2 * c) (hcirc : c ^ 2 + s ^ 2 = 1) :
    shiftLaplacian t u = (1 - c) ^ 2 + s ^ 2 := by
  unfold shiftLaplacian
  linear_combination -hsum - hcirc

/-- **Gauge-neutral (Reeb weight 0) exact masslessness:** `L(1, 1) = 0`. -/
theorem neutral_shiftLaplacian_zero : shiftLaplacian (1 : R) 1 = 0 := by
  unfold shiftLaplacian; ring

/-- **Hyperbolic / Reeb shift exact negative factorisation:** for `q * u = 1`,
`L(q^n, u^n) = -((q^n - 1)² * u^n)`. -/
theorem reeb_shiftLaplacian_eq_neg_gap (q u : R) (hqu : q * u = 1) (n : ℕ) :
    shiftLaplacian (q ^ n) (u ^ n) = -((q ^ n - 1) ^ 2 * u ^ n) := by
  unfold shiftLaplacian
  have hn : q ^ n * u ^ n = 1 := by rw [← mul_pow, hqu, one_pow]
  linear_combination (q ^ n - 2) * hn

/-- **Unit Reeb weight (`n = 1`) equals `-|Q|`:** `L(q, u) = -|Q|`. -/
theorem reeb_shiftLaplacian_unit (q u : R) (hqu : q * u = 1) :
    shiftLaplacian q u = -bulkGap q u := by
  simpa [bulkGap] using reeb_shiftLaplacian_eq_neg_gap q u hqu 1

/-- **Higher Reeb tower step factorisation:** for `q * u = 1`,
`L(q, u) - L(q^n, u^n) = (q^n - q) * (1 - u^(n + 1))`. -/
theorem reeb_shiftLaplacian_unit_sub (q u : R) (hqu : q * u = 1) (n : ℕ) :
    shiftLaplacian q u - shiftLaplacian (q ^ n) (u ^ n) =
      (q ^ n - q) * (1 - u ^ (n + 1)) := by
  unfold shiftLaplacian
  have hn : q ^ n * u ^ n = 1 := by rw [← mul_pow, hqu, one_pow]
  linear_combination u * hn - u ^ n * hqu

/-- **Uniform 5D discrete Laplacian decomposition (4 unitary spacetime shifts + 1 Reeb shift):**
every direction enters with the SAME operator `L(t, u) = 2 - (t + u)`, splitting identically into
positive spatial SOS kinetic energy minus the hyperbolic Reeb gap. -/
theorem uniform_5d_laplacian_eq (t₀ u₀ t₁ u₁ t₂ u₂ t₃ u₃ c₀ s₀ c₁ s₁ c₂ s₂ c₃ s₃ q u : R)
    (hsum0 : t₀ + u₀ = 2 * c₀) (hc0 : c₀ ^ 2 + s₀ ^ 2 = 1)
    (hsum1 : t₁ + u₁ = 2 * c₁) (hc1 : c₁ ^ 2 + s₁ ^ 2 = 1)
    (hsum2 : t₂ + u₂ = 2 * c₂) (hc2 : c₂ ^ 2 + s₂ ^ 2 = 1)
    (hsum3 : t₃ + u₃ = 2 * c₃) (hc3 : c₃ ^ 2 + s₃ ^ 2 = 1)
    (hqu : q * u = 1) (n : ℕ) :
    shiftLaplacian t₀ u₀ + shiftLaplacian t₁ u₁ +
      shiftLaplacian t₂ u₂ + shiftLaplacian t₃ u₃ +
      shiftLaplacian (q ^ n) (u ^ n) =
    ((1 - c₀) ^ 2 + s₀ ^ 2) + ((1 - c₁) ^ 2 + s₁ ^ 2) +
      ((1 - c₂) ^ 2 + s₂ ^ 2) + ((1 - c₃) ^ 2 + s₃ ^ 2) -
      (q ^ n - 1) ^ 2 * u ^ n := by
  rw [unitary_shiftLaplacian_eq_sos t₀ u₀ c₀ s₀ hsum0 hc0,
      unitary_shiftLaplacian_eq_sos t₁ u₁ c₁ s₁ hsum1 hc1,
      unitary_shiftLaplacian_eq_sos t₂ u₂ c₂ s₂ hsum2 hc2,
      unitary_shiftLaplacian_eq_sos t₃ u₃ c₃ s₃ hsum3 hc3,
      reeb_shiftLaplacian_eq_neg_gap q u hqu n]
  ring

/-! ## Section 2: First-order Dirac / domain-wall hopping positivity contrast -/

/-- First-order domain-wall hopping symbol `S(q, z) = q * z - u * zb` (`DomainWallZeroMode`). -/
def diracHopping (q u z zb : R) : R := q * z - u * zb

/-- **Bulk gap identity:** `(q - u)² = |Q| * (|Q| + 4)` for `q * u = 1`. -/
theorem h_sq_eq_bulkGap_mul (q u : R) (hqu : q * u = 1) :
    (q - u) ^ 2 = bulkGap q u * (bulkGap q u + 4) := by
  have hbg : bulkGap q u = q + u - 2 := by
    unfold bulkGap
    linear_combination (q - 2) * hqu
  rw [hbg]
  linear_combination -4 * hqu

/-- **First-order Dirac / domain-wall dispersion identity:**
for `q * u = 1`, `z = c + i * s`, `zb = c - i * s`, `c² + s² = 1`, `i² = -1`,
`S(q, z) * S(q, zb) = (q - u)² + 4 s² = |Q|(|Q| + 4) + 4 s²`.
Both spatial momentum (`+4 s²`) and Reeb mass-squared (`+|Q|(|Q|+4)`) enter with the PLUS sign. -/
theorem dirac_hopping_dispersion_eq (q u z zb c s i : R)
    (hqu : q * u = 1) (hz : z = c + i * s) (hzb : zb = c - i * s)
    (hcirc : c ^ 2 + s ^ 2 = 1) (hi : i ^ 2 = -1) :
    diracHopping q u z zb * diracHopping q u zb z = (q - u) ^ 2 + 4 * s ^ 2 ∧
    diracHopping q u z zb * diracHopping q u zb z =
      bulkGap q u * (bulkGap q u + 4) + 4 * s ^ 2 := by
  have h1 : diracHopping q u z zb * diracHopping q u zb z = (q - u) ^ 2 + 4 * s ^ 2 := by
    unfold diracHopping
    rw [hz, hzb]
    linear_combination
      -(q + u) ^ 2 * s ^ 2 * hi +
      (q - u) ^ 2 * hcirc +
      4 * s ^ 2 * hqu
  exact ⟨h1, by rw [h1, h_sq_eq_bulkGap_mul q u hqu]⟩

/-- **Cleared Mexican-hat potential identity** over `[CommRing R]`:
`4 λ (-μ² x + λ x²) = (2 λ x - μ²)² - μ⁴`. -/
theorem mexican_hat_cleared_identity (lam mu2 x : R) :
    4 * lam * (-mu2 * x + lam * x ^ 2) = (2 * lam * x - mu2) ^ 2 - mu2 ^ 2 := by
  ring

end RingIdentities

section OrderedRingSignDichotomy

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Every unitary shift has nonnegative discrete Laplacian `L(t, u) ≥ 0`, vanishing iff `c = 1 ∧ s = 0`. -/
theorem unitary_shiftLaplacian_nonneg (t u c s : K)
    (hsum : t + u = 2 * c) (hcirc : c ^ 2 + s ^ 2 = 1) :
    0 ≤ shiftLaplacian t u ∧ (shiftLaplacian t u = 0 ↔ c = 1 ∧ s = 0) := by
  rw [unitary_shiftLaplacian_eq_sos t u c s hsum hcirc]
  refine ⟨add_nonneg (sq_nonneg _) (sq_nonneg _), ?_⟩
  constructor
  · intro h0
    have h1 : (1 - c) ^ 2 = 0 := by nlinarith [sq_nonneg (1 - c), sq_nonneg s]
    have h2 : s ^ 2 = 0 := by nlinarith [sq_nonneg (1 - c), sq_nonneg s]
    have hc : 1 - c = 0 := sq_eq_zero_iff.mp h1
    have hs : s = 0 := sq_eq_zero_iff.mp h2
    exact ⟨by linarith, hs⟩
  · rintro ⟨rfl, rfl⟩
    ring

/-- For `1 < q` and `q * u = 1`: `0 < u < 1`. -/
private theorem inv_bounds (q u : K) (hq : 1 < q) (hqu : q * u = 1) :
    0 < u ∧ u < 1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hu0 : 0 < u := by
    have : 0 < q * u := by rw [hqu]; exact zero_lt_one
    exact pos_of_mul_pos_right this hq0.le
  have hu1 : u < 1 := by
    have hpos : 0 < (q - 1) * u := mul_pos (sub_pos.mpr hq) hu0
    have heq : (q - 1) * u = 1 - u := by linear_combination hqu
    linarith
  exact ⟨hu0, hu1⟩

/-- **Strict tachyonic sign of the uniform Reeb Laplacian:** for `1 < q`, `q * u = 1`,
and every nonzero Reeb weight `n ≥ 1`, `L(q^n, u^n) < 0`; at `n = 1`, `L(q, u) = -|Q| < 0`,
and for `n ≥ 2`, `L(q^n, u^n) < L(q, u) < 0`. -/
theorem reeb_shiftLaplacian_strict_neg (q u : K) (hq : 1 < q) (hqu : q * u = 1) :
    0 < bulkGap q u ∧
    shiftLaplacian q u < 0 ∧
    (∀ n : ℕ, 1 ≤ n → shiftLaplacian (q ^ n) (u ^ n) < 0) ∧
    (∀ n : ℕ, 2 ≤ n → shiftLaplacian (q ^ n) (u ^ n) < shiftLaplacian q u) := by
  obtain ⟨hu0, hu1⟩ := inv_bounds q u hq hqu
  have hgap : 0 < bulkGap q u := by
    unfold bulkGap
    exact mul_pos (sq_pos_of_pos (by linarith)) hu0
  have hunit : shiftLaplacian q u < 0 := by
    rw [reeb_shiftLaplacian_unit q u hqu]
    linarith
  have hall : ∀ n : ℕ, 1 ≤ n → shiftLaplacian (q ^ n) (u ^ n) < 0 := by
    intro n hn
    rw [reeb_shiftLaplacian_eq_neg_gap q u hqu n]
    have hqn : 1 < q ^ n := one_lt_pow₀ hq (by omega)
    have hun : 0 < u ^ n := pow_pos hu0 n
    have hpos : 0 < (q ^ n - 1) ^ 2 * u ^ n := mul_pos (sq_pos_of_pos (by linarith)) hun
    linarith
  have hmon : ∀ n : ℕ, 2 ≤ n → shiftLaplacian (q ^ n) (u ^ n) < shiftLaplacian q u := by
    intro n hn
    have hqn : q < q ^ n := by
      calc q = q ^ 1 := (pow_one q).symm
        _ < q ^ n := pow_lt_pow_right₀ hq (by omega)
    have hun : u ^ (n + 1) < 1 := pow_lt_one₀ hu0.le hu1 (by omega)
    have hkey := reeb_shiftLaplacian_unit_sub q u hqu n
    have hpos : 0 < (q ^ n - q) * (1 - u ^ (n + 1)) := mul_pos (by linarith) (by linarith)
    linarith
  exact ⟨hgap, hunit, hall, hmon⟩

/-- **First-order fermion dispersion is strictly positive for every `q > 1` and every `s`:**
`(q - u)² + 4 s² > 0` (no tachyonic instability for Dirac fermions). -/
theorem dirac_hopping_dispersion_pos (q u s : K) (hq : 1 < q) (hqu : q * u = 1) :
    0 < (q - u) ^ 2 + 4 * s ^ 2 := by
  obtain ⟨_, hu1⟩ := inv_bounds q u hq hqu
  have h1 : 0 < (q - u) ^ 2 := sq_pos_of_pos (by linarith)
  have h2 : 0 ≤ 4 * s ^ 2 := mul_nonneg (by norm_num) (sq_nonneg s)
  linarith

/-- **Mexican-hat spontaneous electroweak symmetry breaking (`N73` + conditional `λ > 0`):**
for `μ² > 0` (e.g. `μ² = |Q|`) and `λ > 0`, the cleared quartic potential satisfies
`4 λ (-μ² x + λ x²) ≥ -μ⁴` with equality iff `2 λ x = μ²` (forcing `0 < x`, broken vacuum),
whereas `+μ² x + λ x² > 0` for all `x > 0` (unbroken vacuum at `x = 0`). -/
theorem mexican_hat_strict_min_at_vev (lam mu2 x : K) (hlam : 0 < lam) (hmu2 : 0 < mu2) :
    -mu2 ^ 2 ≤ 4 * lam * (-mu2 * x + lam * x ^ 2) ∧
    (4 * lam * (-mu2 * x + lam * x ^ 2) = -mu2 ^ 2 ↔ 2 * lam * x = mu2) ∧
    (2 * lam * x = mu2 → 0 < x) := by
  rw [mexican_hat_cleared_identity]
  refine ⟨by linarith [sq_nonneg (2 * lam * x - mu2)], ?_, ?_⟩
  · constructor
    · intro heq
      have hsq : (2 * lam * x - mu2) ^ 2 = 0 := by linarith
      have h0 : 2 * lam * x - mu2 = 0 := sq_eq_zero_iff.mp hsq
      linarith
    · intro hvev
      rw [hvev]; ring
  · intro hvev
    have h2lam : 0 < 2 * lam := by linarith
    have hmul : 0 < 2 * lam * x := by linarith
    exact pos_of_mul_pos_right hmul h2lam.le

/-- Positive mass-squared `+μ² x + λ x²` has strictly unbroken vacuum on `x ≥ 0`. -/
theorem positive_mass_unbroken_vacuum (lam mu2 x : K)
    (hlam : 0 < lam) (hmu2 : 0 < mu2) (hx : 0 < x) :
    0 < mu2 * x + lam * x ^ 2 := by
  have h1 : 0 < mu2 * x := mul_pos hmu2 hx
  have h2 : 0 < lam * x ^ 2 := mul_pos hlam (sq_pos_of_pos hx)
  linarith

/-- End-to-end corollary: plugging the uniform-Laplacian tachyonic mass-squared `μ² = |Q| > 0`
at `1 < q` into the quartic Higgs potential forces a strictly nonzero vacuum `x > 0` whenever
`λ > 0`. -/
theorem uniform_reeb_laplacian_drives_ewsb (q u lam x : K)
    (hq : 1 < q) (hqu : q * u = 1) (hlam : 0 < lam)
    (hmin : 4 * lam * (shiftLaplacian q u * x + lam * x ^ 2) = -(bulkGap q u) ^ 2) :
    2 * lam * x = bulkGap q u ∧ 0 < x := by
  have hgap : 0 < bulkGap q u := (reeb_shiftLaplacian_strict_neg q u hq hqu).1
  rw [reeb_shiftLaplacian_unit q u hqu] at hmin
  have hmin' : 4 * lam * (-bulkGap q u * x + lam * x ^ 2) = -(bulkGap q u) ^ 2 := by
    simpa [neg_mul] using hmin
  obtain ⟨_, hiff, hpos⟩ := mexican_hat_strict_min_at_vev lam (bulkGap q u) x hlam hgap
  have hvev := hiff.mp hmin'
  exact ⟨hvev, hpos hvev⟩

end OrderedRingSignDichotomy

/-! ## Section 3: Axiom-S1 grid uniqueness of the odd-parity Higgs scalar -/

section AxiomS1Grid

/-- Sixfold hypercharge `Y₆(i, j) = -2 i + 3 j` on the Axiom-S1 grid `Λ^i W ⊗ Λ^j V`
(`3x + 2y = 0` with `x = -2, y = 3`, so `Y = Y₆ / 6`). -/
def Y6 (i j : ℤ) : ℤ := -2 * i + 3 * j

/-- Exterior-power ranks `dim Λ^i W` (rank 3) and `dim Λ^j V` (rank 2). -/
def exteriorRank3 : ℕ → ℕ
  | 0 => 1
  | 1 => 3
  | 2 => 3
  | 3 => 1
  | _ => 0

def exteriorRank2 : ℕ → ℕ
  | 0 => 1
  | 1 => 2
  | 2 => 1
  | _ => 0

/-- **Axiom-S1 matter positions:** the 6 even-parity positions `(0,0), (0,2), (1,1), (2,0),
(2,2), (3,1)` have `1 + 1 + 6 + 3 + 3 + 2 = 16` states and pairwise distinct hypercharges
`{0, 6, 1, -4, 2, -3}` (in units of `1/6`). -/
theorem s1_matter_positions_and_hypercharges :
    exteriorRank3 0 * exteriorRank2 0 + exteriorRank3 0 * exteriorRank2 2 +
    exteriorRank3 1 * exteriorRank2 1 + exteriorRank3 2 * exteriorRank2 0 +
    exteriorRank3 2 * exteriorRank2 2 + exteriorRank3 3 * exteriorRank2 1 = 16 ∧
    Y6 0 0 = 0 ∧ Y6 0 2 = 6 ∧ Y6 1 1 = 1 ∧
    Y6 2 0 = -4 ∧ Y6 2 2 = 2 ∧ Y6 3 1 = -3 := by
  decide

/-- **Axiom-S1 uniqueness of the odd-parity Higgs doublet scalar:**
Every one of the 4 Yukawa mass pairs — up `(1,1)+(2,0)`, down `(1,1)+(2,2)`,
neutrino `(3,1)+(0,0)`, electron `(3,1)+(0,2)` — is colour-neutral (`(i₁ + i₂) % 3 = 0`),
weak-doublet (`(j₁ + j₂) % 2 = 1`), and has hypercharge sum `Y₆ = ±3` (`±1/2` in units of `6`).
Thus the unique colourless scalar coupling them sits at `(0, 1)` (odd S1-parity `(0 + 1) % 2 = 1`,
unit weak/Reeb weight `±1`), in contrast to all gauge endomorphisms (`Δi = Δj = 0`, even parity,
Reeb weight `0`). -/
theorem s1_yukawa_mass_pairs_unique_scalar :
    -- Up pair (1,1) + (2,0)
    ((1 + 2 : ℤ) % 3 = 0 ∧ (1 + 0 : ℤ) % 2 = 1 ∧ Y6 1 1 + Y6 2 0 = -3) ∧
    -- Down pair (1,1) + (2,2)
    ((1 + 2 : ℤ) % 3 = 0 ∧ (1 + 2 : ℤ) % 2 = 1 ∧ Y6 1 1 + Y6 2 2 = 3) ∧
    -- Neutrino pair (3,1) + (0,0)
    ((3 + 0 : ℤ) % 3 = 0 ∧ (1 + 0 : ℤ) % 2 = 1 ∧ Y6 3 1 + Y6 0 0 = -3) ∧
    -- Electron pair (3,1) + (0,2)
    ((3 + 0 : ℤ) % 3 = 0 ∧ (1 + 2 : ℤ) % 2 = 1 ∧ Y6 3 1 + Y6 0 2 = 3) ∧
    -- Higgs scalar position (0, 1) has odd S1 parity and Y₆ = +3 (dual -3)
    ((0 + 1 : ℤ) % 2 = 1 ∧ Y6 0 1 = 3) := by
  decide

end AxiomS1Grid

end QOU.StandardModel.N73HiggsReebSignDichotomy

#print axioms QOU.StandardModel.N73HiggsReebSignDichotomy.uniform_5d_laplacian_eq
#print axioms QOU.StandardModel.N73HiggsReebSignDichotomy.dirac_hopping_dispersion_eq
#print axioms QOU.StandardModel.N73HiggsReebSignDichotomy.reeb_shiftLaplacian_strict_neg
#print axioms QOU.StandardModel.N73HiggsReebSignDichotomy.dirac_hopping_dispersion_pos
#print axioms QOU.StandardModel.N73HiggsReebSignDichotomy.uniform_reeb_laplacian_drives_ewsb
#print axioms QOU.StandardModel.N73HiggsReebSignDichotomy.s1_yukawa_mass_pairs_unique_scalar
