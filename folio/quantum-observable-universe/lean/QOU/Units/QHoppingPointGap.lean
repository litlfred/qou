import QOU.Units.NaiveLatticeContinuum
import Mathlib.Analysis.Complex.Basic

/-!
# The chiral root of the loop and the q-weighted lattice hopping

`NaiveLatticeContinuum` shows the naive symbol `z - z⁻¹` vanishes at both corners
`z = ±1`, so species come in pairs (the counting half of Nielsen-Ninomiya). This file
tests whether the choice of root `q` of `t² - d t + 1` (`T2ChiralLoopRoot`, loop value `d = q + q⁻¹`) can stand
in for the chirality premise P-chiral.

* `qSymbol q qi z zi = q z - q⁻¹ z⁻¹`, the hopping weighted by the two roots. At `q = 1`
  it is the naive symbol (`qSymbol_one`).
* `qSymbol_eq_zero_iff`: its zeros are the `z` with `(q z)² = 1`, i.e. `z = ±q⁻¹`.
  `qSymbol_mirror_eq_zero_iff`: for the mirror root the zeros are `z = ±q`. The mirror
  moves the zeros from one side of the unit circle to the other.
* `qSymbol_ne_zero_on_circle`: over `ℂ`, for real `q > 1` and `‖z‖ = 1`, the symbol has
  no zero on the Brillouin circle. So it is gapped there (a point gap) and has no
  massless species at all on the circle.

What is not in Lean: the winding number of `qSymbol` around `0` on `‖z‖ = 1`. By the
argument principle it is `+1` for `q > 1` (two zeros inside, one pole at `0`) and `-1`
for the mirror root. Bessho and Sato (PRL 127 (2021) 196404) prove that in non-Hermitian
lattice systems the net chirality of unpaired fermions equals such a point-gap winding.

Ring-first where possible; the circle lemma is over `ℂ`. No `sorry`.
-/

set_option autoImplicit false

namespace QOU.Units.QHoppingPointGap

open QOU.Units.NaiveLatticeContinuum

section Ring
variable {R : Type*} [CommRing R]

/-- The hopping weighted by the two roots: `q z - q⁻¹ z⁻¹`. -/
def qSymbol (q qi z zi : R) : R := q * z - qi * zi

/-- At `q = 1` the weighted symbol is the naive one. -/
theorem qSymbol_one (z zi : R) : qSymbol 1 1 z zi = naiveSymbol z zi := by
  simp [qSymbol, naiveSymbol]

/-- Zeros of the weighted symbol: `(q z)² = 1`. -/
theorem qSymbol_eq_zero_iff {q qi z zi : R} (hq : q * qi = 1) (hz : z * zi = 1) :
    qSymbol q qi z zi = 0 ↔ (q * z) ^ 2 = 1 := by
  unfold qSymbol
  constructor
  · intro h
    linear_combination (q * z) * h + (z * zi) * hq + hz
  · intro h
    linear_combination (qi * zi) * h - (q * z * z * zi) * hq - (q * z) * hz

/-- For the mirror root the zeros are `(q⁻¹ z)² = 1`. -/
theorem qSymbol_mirror_eq_zero_iff {q qi z zi : R} (hq : q * qi = 1) (hz : z * zi = 1) :
    qSymbol qi q z zi = 0 ↔ (qi * z) ^ 2 = 1 :=
  qSymbol_eq_zero_iff (by rw [mul_comm]; exact hq) hz

end Ring

/-- Over `ℂ`, for real `q > 1`, the weighted symbol has no zero on `‖z‖ = 1`. -/
theorem qSymbol_ne_zero_on_circle {q : ℝ} (hq : 1 < q) {z : ℂ} (hz : ‖z‖ = 1) :
    qSymbol (q : ℂ) (q⁻¹ : ℝ) z z⁻¹ ≠ 0 := by
  have hz0 : z ≠ 0 := by
    intro h; rw [h, norm_zero] at hz; exact zero_ne_one hz
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast (by linarith : q ≠ 0)
  intro h
  have h2 := (qSymbol_eq_zero_iff (R := ℂ) (q := (q : ℂ)) (qi := ((q⁻¹ : ℝ) : ℂ))
    (by push_cast; exact mul_inv_cancel₀ hq0) (mul_inv_cancel₀ hz0)).1 h
  have hn : ‖(q : ℂ) * z‖ ^ 2 = 1 := by rw [← norm_pow, h2, norm_one]
  rw [norm_mul, hz, mul_one, Complex.norm_real, Real.norm_eq_abs,
    abs_of_pos (by linarith)] at hn
  nlinarith

/-- On the circle `z = c + i s`, `z⁻¹ = c - i s`, the weighted symbol times `-i` is
    `(q + q⁻¹) s - i (q - q⁻¹) c`. Up to the factor `2` this is the Bessho-Sato model
    `sin k + i γ cos k` with `γ = -(q - q⁻¹)/(q + q⁻¹)`: real part `(q + q⁻¹) sin k`,
    imaginary part `-(q - q⁻¹) cos k`. At `q = q⁻¹` it is Hermitian. -/
theorem qSymbol_trig (q qi c s : ℂ) :
    -Complex.I * qSymbol q qi (c + s * Complex.I) (c - s * Complex.I) =
      (q + qi) * s - Complex.I * ((q - qi) * c) := by
  unfold qSymbol
  linear_combination (-(q + qi) * s) * Complex.I_sq

/-- The mirror root is the particle-hole map `H(k) ↦ -H(-k)` of the hopping:
    swapping the roots equals swapping `z ↔ z⁻¹` (`k ↦ -k`) and negating. -/
theorem qSymbol_mirror_eq_neg_swap {R : Type*} [CommRing R] (q qi z zi : R) :
    qSymbol qi q z zi = -qSymbol q qi zi z := by
  unfold qSymbol; ring

/-- On the circle: `E_{q⁻¹}(k) = -E_q(-k)`, with `k ↦ -k` written as `s ↦ -s`. -/
theorem qSymbol_trig_mirror (q qi c s : ℂ) :
    -Complex.I * qSymbol qi q (c + s * Complex.I) (c - s * Complex.I) =
      -(-Complex.I * qSymbol q qi (c + (-s) * Complex.I) (c - (-s) * Complex.I)) := by
  rw [qSymbol_mirror_eq_neg_swap]
  unfold qSymbol; ring

end QOU.Units.QHoppingPointGap
