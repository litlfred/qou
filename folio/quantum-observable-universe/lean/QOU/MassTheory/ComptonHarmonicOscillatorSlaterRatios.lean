import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Spherical Harmonic-Oscillator Slater Coulomb Ratios & `Z = 8 → 9` Shell Break (`qou-otet`)

Formalizes the algebraic core of Gate 3 (`qou-otet` follow-up on PR `#9204`) over any commutative
ring `K` (`§7c`: zero `[Field]`, zero `ℝ`, zero empirical literals, zero `sorry`):

1. **Exact Fourier–Bessel Gaussian-Moment Derivation of `F⁰(1l, 1l') / E_C^{(1s)}`.**
2. **Antisymmetrized `jj`-Coupled Seniority & Particle–Hole Step Identities (`A = 3..17`).**
3. **Major-Shell `Z = 8 → 9` (`¹⁵O → ¹⁷F`) Slope Compression Theorem.**

-- Ref: [leitner2026] beans qou-otet, qou-qzvs
-/

namespace QOU.AtomicMass.ComptonHarmonicOscillatorSlaterRatios

variable {K : Type*} [CommRing K]

private theorem ri_pow (x : K) (n : ℕ) : Ring.inverse (x ^ n) = (Ring.inverse x) ^ n := by
  induction n with
  | zero => simp
  | succ k ih => rw [pow_succ, Ring.mul_inverse_rev, ih, pow_succ']

/-! ## Section 1: Compton Oscillator Scale Identity & Gaussian-Moment `F⁰` Derivation -/

/-- QOU Compton nuclear oscillator constant `E_osc(q) = m_e · (q - 1)⁻²` (`u : Kˣ` witnessing `q - 1`). -/
def comptonOscScale (me : K) (u : Kˣ) : K := me * (↑u⁻¹ : K) ^ 2

/-- Relation to the Planck-like substrate denominator `ℏ_q² = (1 - q⁻¹)²`:
`me · (1 - q⁻¹)⁻² = q² · comptonOscScale me u` when `(u : K) = q - 1` and `(w : K) = 1 - q⁻¹`. -/
theorem planckCarrier_eq_q_sq_mul_comptonOscScale (me : K) (q u w : Kˣ)
    (hu : (u : K) = (q : K) - 1) (hw : (w : K) = 1 - (↑q⁻¹ : K)) :
    me * (↑w⁻¹ : K) ^ 2 = (q : K) ^ 2 * comptonOscScale me u := by
  unfold comptonOscScale
  have hqw : (q : K) * (w : K) = (u : K) := by
    rw [hw, hu]
    calc (q : K) * (1 - (↑q⁻¹ : K)) = (q : K) - (q : K) * (↑q⁻¹ : K) := by ring
      _ = (q : K) - 1 := by rw [q.mul_inv]
  have hwinv : (↑w⁻¹ : K) = (q : K) * (↑u⁻¹ : K) := by
    calc (↑w⁻¹ : K) = (↑w⁻¹ : K) * ((u : K) * (↑u⁻¹ : K)) := by rw [u.mul_inv, mul_one]
      _ = ((w : K) * (↑w⁻¹ : K)) * ((q : K) * (↑u⁻¹ : K)) := by rw [← hqw]; ring
      _ = (q : K) * (↑u⁻¹ : K) := by rw [w.mul_inv, one_mul]
  rw [hwinv]
  ring

/-- Normalized Gaussian moment functional `𝔼[c₀ + c₁ t + c₂ t² + c₃ t³] = c₀ + c₁ + 3 c₂ + 15 c₃`. -/
def gaussianMoment3 (c₀ c₁ c₂ c₃ : K) : K :=
  c₀ + c₁ + 3 * c₂ + 15 * c₃

/-- Product of `f_{1s}(t) = 1` with `f_{1s}(t) = 1` gives `F⁰(1s, 1s) / E_C^{(1s)} = 1`. -/
def slaterF0_1s1s : K := gaussianMoment3 1 0 0 0

/-- Product of `f_{1s}(t) = 1` with `f_{1p}(t) = 1 - t/6` gives `F⁰(1s, 1p) / E_C^{(1s)}`. -/
noncomputable def slaterF0_1s1p : K := gaussianMoment3 1 ((-1) * Ring.inverse 6) 0 0

/-- Product of `f_{1p}(t) = 1 - t/6` with itself (`1 - t/3 + t²/36`) gives `F⁰(1p, 1p) / E_C^{(1s)}`. -/
noncomputable def slaterF0_1p1p : K :=
  gaussianMoment3 1 ((-1) * Ring.inverse 3) (1 * Ring.inverse 36) 0

/-- Product of `f_{1s}(t) = 1` with `f_{1d}(t) = 1 - t/3 + t²/60` gives `F⁰(1s, 1d) / E_C^{(1s)}`. -/
noncomputable def slaterF0_1s1d : K :=
  gaussianMoment3 1 ((-1) * Ring.inverse 3) (1 * Ring.inverse 60) 0

/-- Product of `f_{1p}(t) = 1 - t/6` with `f_{1d}(t) = 1 - t/3 + t²/60` gives `F⁰(1p, 1d) / E_C^{(1s)}`. -/
noncomputable def slaterF0_1p1d : K :=
  gaussianMoment3 1 ((-1) * Ring.inverse 2) (13 * Ring.inverse 180) ((-1) * Ring.inverse 360)

theorem formFactor_1p_sq (t : K) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    (1 - t * Ring.inverse 6) * (1 - t * Ring.inverse 6) =
      1 + ((-1) * Ring.inverse 3) * t + (1 * Ring.inverse 36) * t ^ 2 := by
  have h6 : (6 : K) = 2 * 3 := by ring
  have h36 : (36 : K) = (2 * 3) ^ 2 := by ring
  rw [h6, h36]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  simp only [ri_pow, Ring.mul_inverse_rev]
  linear_combination (-t*Ring.inverse 3) * e2

theorem formFactor_1p_mul_1d (t : K) (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K))
    (h5 : IsUnit (5 : K)) :
    (1 - t * Ring.inverse 6) * (1 - t * Ring.inverse 3 + t ^ 2 * Ring.inverse 60) =
      1 + ((-1) * Ring.inverse 2) * t + (13 * Ring.inverse 180) * t ^ 2 +
        ((-1) * Ring.inverse 360) * t ^ 3 := by
  have h6 : (6 : K) = 2 * 3 := by ring
  have h60 : (60 : K) = 2 ^ 2 * 3 * 5 := by ring
  have h180 : (180 : K) = 2 ^ 2 * 3 ^ 2 * 5 := by ring
  have h360 : (360 : K) = 2 ^ 3 * 3 ^ 2 * 5 := by ring
  rw [h6, h60, h180, h360]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination (t*(6*t*Ring.inverse 2^3*Ring.inverse 3^2*Ring.inverse 5
      - 2*t*Ring.inverse 2^3*Ring.inverse 3*Ring.inverse 5
      + 13*t*Ring.inverse 2^2*Ring.inverse 3^2*Ring.inverse 5
      - 2*t*Ring.inverse 2^2*Ring.inverse 3^2 - t*Ring.inverse 2^2*Ring.inverse 3*Ring.inverse 5
      - t*Ring.inverse 2*Ring.inverse 3^2 + 60*Ring.inverse 2^2*Ring.inverse 3^2*Ring.inverse 5
      + 2*Ring.inverse 2^2*Ring.inverse 3 - 2*Ring.inverse 2^2
      + 3*Ring.inverse 2*Ring.inverse 3 - Ring.inverse 2 + Ring.inverse 3)) * e2
      + (-4*t*Ring.inverse 2^2*(t*Ring.inverse 2^2*Ring.inverse 3*Ring.inverse 5
      - 15*t*Ring.inverse 2*Ring.inverse 3^3*Ring.inverse 5
      + 3*t*Ring.inverse 2*Ring.inverse 3^3 - 5*t*Ring.inverse 2*Ring.inverse 3^2*Ring.inverse 5
      + t*Ring.inverse 2*Ring.inverse 3^2
      + 15*Ring.inverse 2*Ring.inverse 3^2*Ring.inverse 5 - 3*Ring.inverse 2*Ring.inverse 3^2
      + 2*Ring.inverse 2*Ring.inverse 3 + Ring.inverse 2
      + 15*Ring.inverse 3^2*Ring.inverse 5 - 3*Ring.inverse 3^2 - Ring.inverse 3)) * e3
      + (-36*t*Ring.inverse 2^2*Ring.inverse 3^2*(t*Ring.inverse 2*Ring.inverse 3^2
      - Ring.inverse 2*Ring.inverse 3 + Ring.inverse 2 - Ring.inverse 3)) * e5

theorem slaterF0_1s1s_eq : (slaterF0_1s1s : K) = 1 := by
  unfold slaterF0_1s1s gaussianMoment3; ring

theorem slaterF0_1s1p_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    (slaterF0_1s1p : K) = 5 * Ring.inverse 6 := by
  have h6 : (6 : K) = 2 * 3 := by ring
  unfold slaterF0_1s1p gaussianMoment3
  rw [h6]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  simp only [Ring.mul_inverse_rev]
  linear_combination (-1) * e2 + (-2*Ring.inverse 2) * e3

theorem slaterF0_1p1p_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    (slaterF0_1p1p : K) = 3 * Ring.inverse 4 := by
  have h4 : (4 : K) = 2 ^ 2 := by ring
  have h36 : (36 : K) = 2 ^ 2 * 3 ^ 2 := by ring
  unfold slaterF0_1p1p gaussianMoment3
  rw [h4, h36]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination (-(2*Ring.inverse 2
      + 1)*(27*Ring.inverse 2^2*Ring.inverse 3^2 - 3*Ring.inverse 2^2 - Ring.inverse 3 + 1)) * e2
      + (4*Ring.inverse 2^2*(9*Ring.inverse 2^2*Ring.inverse 3
      + 3*Ring.inverse 2^2 - 2*Ring.inverse 3 - 1)) * e3

theorem slaterF0_1s1d_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K)) :
    (slaterF0_1s1d : K) = 43 * Ring.inverse 60 := by
  have h60 : (60 : K) = 2 ^ 2 * 3 * 5 := by ring
  unfold slaterF0_1s1d gaussianMoment3
  rw [h60]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination ((2*Ring.inverse 2 + 1)*(Ring.inverse 3 - 1)) * e2
      + (-4*Ring.inverse 2^2*(5*Ring.inverse 3*Ring.inverse 5 - Ring.inverse 3 + 1)) * e3
      + (12*Ring.inverse 2^2*Ring.inverse 3*(Ring.inverse 3 - 1)) * e5

theorem slaterF0_1p1d_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K)) :
    (slaterF0_1p1d : K) = 27 * Ring.inverse 40 := by
  have h40 : (40 : K) = 2 ^ 3 * 5 := by ring
  have h180 : (180 : K) = 2 ^ 2 * 3 ^ 2 * 5 := by ring
  have h360 : (360 : K) = 2 ^ 3 * 3 ^ 2 * 5 := by ring
  unfold slaterF0_1p1d gaussianMoment3
  rw [h40, h180, h360]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination (-972*Ring.inverse 2^5*Ring.inverse 3^2*Ring.inverse 5
      + 108*Ring.inverse 2^5*Ring.inverse 5
      - 486*Ring.inverse 2^4*Ring.inverse 3^2*Ring.inverse 5
      + 54*Ring.inverse 2^4*Ring.inverse 5 - 423*Ring.inverse 2^3*Ring.inverse 3^2*Ring.inverse 5
      + 27*Ring.inverse 2^3*Ring.inverse 5
      + 4*Ring.inverse 2^3 - 39*Ring.inverse 2^2*Ring.inverse 3^2*Ring.inverse 5
      - 2*Ring.inverse 2^2 - Ring.inverse 2 - 1) * e2 + (8*Ring.inverse 2^3*(3*Ring.inverse 3
      + 1)*(27*Ring.inverse 2^3*Ring.inverse 5 + Ring.inverse 2 - 1)) * e3
      + (72*Ring.inverse 2^3*Ring.inverse 3^2*(Ring.inverse 2 - 1)) * e5

/-! ## Section 2: Multipole Exchange Integrals, Seniority Pairing, and `A = 3..17` Step Ladder -/

/-- Higher multipole spherical HO Slater ratios in units of `E_C^{(1s)}`. -/
noncomputable def slaterG1_1s1p : K := 1 * Ring.inverse 2
noncomputable def slaterF2_1p1p : K := 5 * Ring.inverse 12
noncomputable def slaterG2_1s1d : K := 1 * Ring.inverse 4
noncomputable def slaterG1_1p1d : K := 11 * Ring.inverse 24
noncomputable def slaterG3_1p1d : K := 7 * Ring.inverse 24

/-- Closed `(1p_{3/2})⁴` pair sum: `1 · (F⁰ + (1/5) F²) + 5 · (F⁰ - (3/25) F²) = 6 F⁰ - (2/5) F²`. -/
theorem p32_closed_shell_pair_sum (F0 F2 : K) (h5 : IsUnit (5 : K)) :
    1 * (F0 + (1 * Ring.inverse 5) * F2) + 5 * (F0 - (3 * Ring.inverse 25) * F2) =
      6 * F0 - (2 * Ring.inverse 5) * F2 := by
  have h25 : (25 : K) = 5 ^ 2 := by ring
  rw [h25]
  have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
  simp only [ri_pow]
  linear_combination (-3*F2*Ring.inverse 5) * e5

/-- Direct `F⁰` mirror-pair step coefficients across `A = 3, 7, 11, 13, 15, 17`. -/
def stepDirect3 : K := slaterF0_1s1s
noncomputable def stepDirect7 : K := 2 * slaterF0_1s1p + slaterF0_1p1p
noncomputable def stepDirect11 : K := 2 * slaterF0_1s1p + 3 * slaterF0_1p1p
noncomputable def stepDirect13 : K := 2 * slaterF0_1s1p + 4 * slaterF0_1p1p
noncomputable def stepDirect15 : K := 2 * slaterF0_1s1p + 5 * slaterF0_1p1p
noncomputable def stepDirect17 : K := 2 * slaterF0_1s1d + 6 * slaterF0_1p1d

/-- Antisymmetrized `jj`-coupled seniority step coefficients across `A = 3, 7, 11, 13, 15, 17`. -/
def stepAntisym3 : K := slaterF0_1s1s
noncomputable def stepAntisym7 : K :=
  (2 * slaterF0_1s1p - (1 * Ring.inverse 3) * slaterG1_1s1p) +
    (slaterF0_1p1p + (1 * Ring.inverse 5) * slaterF2_1p1p)
noncomputable def stepAntisym11 : K :=
  (2 * slaterF0_1s1p - (1 * Ring.inverse 3) * slaterG1_1s1p) +
    (3 * slaterF0_1p1p - (1 * Ring.inverse 5) * slaterF2_1p1p)
noncomputable def stepAntisym13 : K :=
  (2 * slaterF0_1s1p - (1 * Ring.inverse 3) * slaterG1_1s1p) +
    (4 * slaterF0_1p1p - (2 * Ring.inverse 5) * slaterF2_1p1p)
noncomputable def stepAntisym15 : K :=
  (2 * slaterF0_1s1p - (1 * Ring.inverse 3) * slaterG1_1s1p) +
    (4 * slaterF0_1p1p - (2 * Ring.inverse 5) * slaterF2_1p1p) + slaterF0_1p1p
noncomputable def stepAntisym17 : K :=
  (2 * slaterF0_1s1d - (1 * Ring.inverse 5) * slaterG2_1s1d) +
    (6 * slaterF0_1p1d - (2 * Ring.inverse 5) * slaterG1_1p1d - (9 * Ring.inverse 35) * slaterG3_1p1d)

theorem stepDirect15_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    (stepDirect15 : K) = 65 * Ring.inverse 12 := by
  have h6 : (6 : K) = 2 * 3 := by ring
  have h4 : (4 : K) = 2 ^ 2 := by ring
  have h12 : (12 : K) = 2 ^ 2 * 3 := by ring
  unfold stepDirect15
  rw [slaterF0_1s1p_eq h2 h3, slaterF0_1p1p_eq h2 h3, h6, h4, h12]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination (5*Ring.inverse 2*(18*Ring.inverse 2^2*Ring.inverse 3 - 6*Ring.inverse 2^2
      + 9*Ring.inverse 2*Ring.inverse 3 - 3*Ring.inverse 2 - 2*Ring.inverse 3)) * e2
      + (-60*Ring.inverse 2^4) * e3

theorem stepDirect17_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K)) :
    (stepDirect17 : K) = 329 * Ring.inverse 60 := by
  have h60 : (60 : K) = 2 ^ 2 * 3 * 5 := by ring
  have h40 : (40 : K) = 2 ^ 3 * 5 := by ring
  unfold stepDirect17
  rw [slaterF0_1s1d_eq h2 h3 h5, slaterF0_1p1d_eq h2 h3 h5, h60, h40]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination (81*Ring.inverse 2^2*Ring.inverse 5*(24*Ring.inverse 2^3*Ring.inverse 3
      - 8*Ring.inverse 2^3 + 12*Ring.inverse 2^2*Ring.inverse 3 - 4*Ring.inverse 2^2
      + 6*Ring.inverse 2*Ring.inverse 3 - 2*Ring.inverse 2 + 3*Ring.inverse 3)) * e2
      + (-1296*Ring.inverse 2^6*Ring.inverse 5) * e3

/-- **Direct `F⁰` slope compression across `Z = 8 → 9` (`A = 15 → 17` vs `A = 13 → 15`):** -/
theorem direct_jump_13_15_and_15_17 (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K))
    (h5 : IsUnit (5 : K)) :
    (stepDirect15 : K) - stepDirect13 = 3 * Ring.inverse 4 ∧
      (stepDirect17 : K) - stepDirect15 = 1 * Ring.inverse 15 := by
  refine ⟨?_, ?_⟩
  · unfold stepDirect15 stepDirect13
    have hsub : 2 * (slaterF0_1s1p : K) + 5 * slaterF0_1p1p -
        (2 * slaterF0_1s1p + 4 * slaterF0_1p1p) = slaterF0_1p1p := by ring
    rw [hsub, slaterF0_1p1p_eq h2 h3]
  · have h12 : (12 : K) = 2 ^ 2 * 3 := by ring
    have h15 : (15 : K) = 3 * 5 := by ring
    have h60 : (60 : K) = 2 ^ 2 * 3 * 5 := by ring
    rw [stepDirect17_eq h2 h3 h5, stepDirect15_eq h2 h3, h60, h12, h15]
    have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
    have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
    have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
    simp only [Ring.mul_inverse_rev, ri_pow]
    linear_combination (-Ring.inverse 3*(2*Ring.inverse 2
        + 1)*(325*Ring.inverse 2^2*Ring.inverse 5 - 65*Ring.inverse 2^2 - Ring.inverse 5)) * e2
        + (-260*Ring.inverse 2^4*Ring.inverse 3*(5*Ring.inverse 5 - 1)) * e3
        + (780*Ring.inverse 2^4*Ring.inverse 3^2) * e5

theorem stepAntisym15_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K)) :
    (stepAntisym15 : K) = 61 * Ring.inverse 12 := by
  have h4 : (4 : K) = 2 ^ 2 := by ring
  have h6 : (6 : K) = 2 * 3 := by ring
  have h12 : (12 : K) = 2 ^ 2 * 3 := by ring
  unfold stepAntisym15 slaterG1_1s1p slaterF2_1p1p
  rw [slaterF0_1s1p_eq h2 h3, slaterF0_1p1p_eq h2 h3, h4, h6, h12]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination (-Ring.inverse 2*(160*Ring.inverse 2^2*Ring.inverse 3*Ring.inverse 5
      - 122*Ring.inverse 2^2*Ring.inverse 3
      + 30*Ring.inverse 2^2 - 10*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5
      - 43*Ring.inverse 2*Ring.inverse 3 + 15*Ring.inverse 2 + 9*Ring.inverse 3)) * e2
      + (-4*Ring.inverse 2^3*(305*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5
      - 61*Ring.inverse 2*Ring.inverse 3 + 15*Ring.inverse 2 - 45*Ring.inverse 3*Ring.inverse 5
      + 9*Ring.inverse 3)) * e3
      + (12*Ring.inverse 2^3*Ring.inverse 3*(61*Ring.inverse 2*Ring.inverse 3 - 15*Ring.inverse 2
      - 9*Ring.inverse 3)) * e5

theorem stepAntisym17_eq (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K))
    (h5 : IsUnit (5 : K)) (h7 : IsUnit (7 : K)) :
    (stepAntisym17 : K) = 207 * Ring.inverse 40 := by
  have h4 : (4 : K) = 2 ^ 2 := by ring
  have h24 : (24 : K) = 2 ^ 3 * 3 := by ring
  have h35 : (35 : K) = 5 * 7 := by ring
  have h40 : (40 : K) = 2 ^ 3 * 5 := by ring
  have h60 : (60 : K) = 2 ^ 2 * 3 * 5 := by ring
  unfold stepAntisym17 slaterG2_1s1d slaterG1_1p1d slaterG3_1p1d
  rw [slaterF0_1s1d_eq h2 h3 h5, slaterF0_1p1d_eq h2 h3 h5, h4, h24, h35, h40, h60]
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
  have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
  have e7 : (7 : K) * Ring.inverse 7 = 1 := Ring.mul_inverse_cancel 7 h7
  simp only [Ring.mul_inverse_rev, ri_pow]
  linear_combination (-Ring.inverse 2^2*Ring.inverse 5*(4396*Ring.inverse 2^3*Ring.inverse 3*
      Ring.inverse 7 - 88*Ring.inverse 2^3*Ring.inverse 3 - 180*Ring.inverse 2^3
      - 126*Ring.inverse 2^2*Ring.inverse 3*Ring.inverse 7
      + 300*Ring.inverse 2^2*Ring.inverse 3 - 94*Ring.inverse 2^2
      - 63*Ring.inverse 2*Ring.inverse 3*Ring.inverse 7
      + 150*Ring.inverse 2*Ring.inverse 3 - 47*Ring.inverse 2 + 86*Ring.inverse 3 - 1)) * e2
      + (-8*Ring.inverse 2^5*Ring.inverse 5*(154*Ring.inverse 2*Ring.inverse 3*Ring.inverse 7
      - 22*Ring.inverse 2*Ring.inverse 3 - 45*Ring.inverse 2 - 602*Ring.inverse 3*Ring.inverse 7
      + 86*Ring.inverse 3 - 1)) * e3
      + (-24*Ring.inverse 2^5*Ring.inverse 3*Ring.inverse 5*(7*Ring.inverse 7
      - 1)*(22*Ring.inverse 2*Ring.inverse 3 + 45*Ring.inverse 2 - 86*Ring.inverse 3 + 1)) * e5
      + (120*Ring.inverse 2^5*Ring.inverse 3*Ring.inverse 5^2*(22*Ring.inverse 2*Ring.inverse 3
      + 45*Ring.inverse 2 - 86*Ring.inverse 3 + 1)) * e7

/-- **Antisymmetrized `jj`-seniority slope compression across `Z = 8 → 9`:** -/
theorem antisym_jump_15_17_vs_13_15 (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K))
    (h5 : IsUnit (5 : K)) (h7 : IsUnit (7 : K)) :
    (stepAntisym15 : K) - stepAntisym13 = 3 * Ring.inverse 4 ∧
      (stepAntisym17 : K) - stepAntisym15 = 11 * Ring.inverse 120 := by
  refine ⟨?_, ?_⟩
  · unfold stepAntisym15 stepAntisym13
    have hsub :
        (2 * (slaterF0_1s1p : K) - (1 * Ring.inverse 3) * slaterG1_1s1p +
            (4 * slaterF0_1p1p - (2 * Ring.inverse 5) * slaterF2_1p1p) + slaterF0_1p1p) -
          (2 * (slaterF0_1s1p : K) - (1 * Ring.inverse 3) * slaterG1_1s1p +
            (4 * slaterF0_1p1p - (2 * Ring.inverse 5) * slaterF2_1p1p)) = slaterF0_1p1p := by ring
    rw [hsub, slaterF0_1p1p_eq h2 h3]
  · have h12 : (12 : K) = 2 ^ 2 * 3 := by ring
    have h40 : (40 : K) = 2 ^ 3 * 5 := by ring
    have h120 : (120 : K) = 2 ^ 3 * 3 * 5 := by ring
    rw [stepAntisym17_eq h2 h3 h5 h7, stepAntisym15_eq h2 h3 h5, h40, h12, h120]
    have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel 2 h2
    have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel 3 h3
    have e5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel 5 h5
    simp only [Ring.mul_inverse_rev, ri_pow]
    linear_combination (Ring.inverse 2^2*(2484*Ring.inverse 2^3*Ring.inverse 3*Ring.inverse 5
        - 828*Ring.inverse 2^3*Ring.inverse 5 + 22*Ring.inverse 2^2*Ring.inverse 3*Ring.inverse 5
        + 244*Ring.inverse 2^2*Ring.inverse 3 - 414*Ring.inverse 2^2*Ring.inverse 5
        + 11*Ring.inverse 2*Ring.inverse 3*Ring.inverse 5
        + 122*Ring.inverse 2*Ring.inverse 3 - 207*Ring.inverse 2*Ring.inverse 5
        + 61*Ring.inverse 3)) * e2 + (-8*Ring.inverse 2^5*(207*Ring.inverse 2*Ring.inverse 5
        + 305*Ring.inverse 3*Ring.inverse 5 - 61*Ring.inverse 3)) * e3
        + (1464*Ring.inverse 2^5*Ring.inverse 3^2) * e5

end QOU.AtomicMass.ComptonHarmonicOscillatorSlaterRatios
