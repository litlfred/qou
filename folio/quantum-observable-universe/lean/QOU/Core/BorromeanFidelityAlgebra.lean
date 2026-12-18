import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Borromean 2D Hecke trace and colour-1 Markov numerator/energy polynomial algebra

Hoisted from `QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real`
(per-theorem strangler, bean `qou-tnz0`), keeping `namespace QOU.MTower.NamedChoiceAttack`
and all public declaration names. Represented via the coordinate-free 2D endomorphism record
`End2` over a commutative ring (`0` `Matrix`, `0` `[Field]` binders, `0` `field_simp`).
-/

set_option autoImplicit false

namespace QOU.MTower.NamedChoiceAttack

/-- `2 × 2` endomorphism entries over a commutative ring `R` (`0` `Matrix` dependency). -/
structure End2 (R : Type*) where
  a00 : R
  a01 : R
  a10 : R
  a11 : R

namespace End2

variable {R : Type*} [CommRing R]

def mul (A B : End2 R) : End2 R :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10, A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10, A.a10 * B.a01 + A.a11 * B.a11⟩

def cube (A : End2 R) : End2 R := A.mul (A.mul A)

def tr (A : End2 R) : R := A.a00 + A.a11

def det (A : End2 R) : R := A.a00 * A.a11 - A.a01 * A.a10

/-- Cayley–Hamilton trace identity for `A³`: `tr(A³) = tr(A)³ − 3 det(A) tr(A)`. -/
theorem tr_cube (A : End2 R) : A.cube.tr = A.tr ^ 3 - 3 * A.det * A.tr := by
  simp only [cube, mul, tr, det]
  ring

end End2

/-- `σ₁` in the two-dimensional Hecke representation (`[[q, 1], [0, -q⁻¹]]`). -/
noncomputable def hs1 (q : ℝ) : End2 ℝ := ⟨q, 1, 0, -q⁻¹⟩

/-- `σ₂⁻¹` in the same representation (`[[-q, 0], [1, q⁻¹]]`). -/
noncomputable def hs2inv (q : ℝ) : End2 ℝ := ⟨-q, 0, 1, q⁻¹⟩

/-- The factor `σ₀σ₁⁻¹` of the Borromean core `(σ₀σ₁⁻¹)³`. -/
noncomputable def borA (q : ℝ) : End2 ℝ := (hs1 q).mul (hs2inv q)

/-- The character of the two-dimensional block on the Borromean core. -/
noncomputable def borTrace (q : ℝ) : ℝ := (borA q).cube.tr

theorem borTrace_eq {q : ℝ} (hq : q ≠ 0) :
    borTrace q = (1 - q ^ 2 - (q ^ 2)⁻¹) ^ 3 - 3 * (1 - q ^ 2 - (q ^ 2)⁻¹) := by
  rw [borTrace, End2.tr_cube]
  have htr : (borA q).tr = 1 - q ^ 2 - (q ^ 2)⁻¹ := by
    simp only [borA, hs1, hs2inv, End2.mul, End2.tr, ← inv_pow]
    ring
  have hdet : (borA q).det = 1 := by
    simp only [borA, hs1, hs2inv, End2.mul, End2.det]
    have h1 : (q * -q + 1 * 1) * (0 * 0 + -q⁻¹ * q⁻¹) - (q * 0 + 1 * q⁻¹) * (0 * -q + -q⁻¹ * 1)
        = (q * q⁻¹) ^ 2 := by ring
    rw [h1, mul_inv_cancel₀ hq, one_pow]
  rw [htr, hdet, mul_one]

/-- `[2]_q` and `[4]_q`. -/
noncomputable def qi2 (q : ℝ) : ℝ := q + q⁻¹

noncomputable def qi4 (q : ℝ) : ℝ := q ^ 3 + q + q⁻¹ + (q ^ 3)⁻¹

/-- Numerator of the colour-1 Markov state on the Borromean core: `[4]·t₃ + [2]·t₁`. -/
noncomputable def omegaNum (q : ℝ) : ℝ := qi4 q + qi2 q * borTrace q

/-- Numerator of `ω̂(E_Z(W)†E_Z(W))`: `[4]·t₃² + [2]·t₁²/2`. -/
noncomputable def energyNum (q : ℝ) : ℝ := qi4 q + qi2 q * borTrace q ^ 2 / 2

/-- The palindromic degree-12 polynomial in `q` whose root in `(1, 2)` is the zero of `omegaNum`. -/
noncomputable def P12 (q : ℝ) : ℝ :=
  q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1

theorem omegaNum_eq {q : ℝ} (hq : q ≠ 0) :
    omegaNum q = -(P12 q) * (q ^ 2 + 1) / q ^ 7 := by
  rw [eq_div_iff (pow_ne_zero 7 hq), omegaNum, borTrace_eq hq, qi4, qi2, P12]
  simp only [← inv_pow]
  have e : q⁻¹ * q = 1 := inv_mul_cancel₀ hq
  have h1 : (1 - q ^ 2 - q⁻¹ ^ 2) * q ^ 2 = q ^ 2 - q ^ 4 - 1 := by
    calc (1 - q ^ 2 - q⁻¹ ^ 2) * q ^ 2
        = q ^ 2 - q ^ 4 - (q⁻¹ * q) ^ 2 := by ring
      _ = q ^ 2 - q ^ 4 - 1 := by rw [e]; ring
  have h2 : (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3) * q ^ 3 = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by
    calc (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3) * q ^ 3
        = q ^ 6 + q ^ 4 + (q⁻¹ * q) * q ^ 2 + (q⁻¹ * q) ^ 3 := by ring
      _ = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by rw [e]; ring
  have h3 : (q + q⁻¹) * q = q ^ 2 + 1 := by
    calc (q + q⁻¹) * q = q ^ 2 + q⁻¹ * q := by ring
      _ = q ^ 2 + 1 := by rw [e]
  calc (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3 +
          (q + q⁻¹) * ((1 - q ^ 2 - q⁻¹ ^ 2) ^ 3 - 3 * (1 - q ^ 2 - q⁻¹ ^ 2))) * q ^ 7
      = ((q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3) * q ^ 3) * q ^ 4 +
          ((q + q⁻¹) * q) * (((1 - q ^ 2 - q⁻¹ ^ 2) * q ^ 2) ^ 3 -
            3 * q ^ 4 * ((1 - q ^ 2 - q⁻¹ ^ 2) * q ^ 2)) := by ring
    _ = -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)
          * (q ^ 2 + 1) := by
        rw [h1, h2, h3]; ring

theorem energyNum_pos {q : ℝ} (hq : 0 < q) : 0 < energyNum q := by
  unfold energyNum qi4 qi2
  positivity

end QOU.MTower.NamedChoiceAttack
