import QOU.Nuclear.WeightSpaceNucleon
import BraidKnotOctonion.FibreDimensionForcesTL
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# The weight-space trace of β_Bor and the convention-D Markov trace (owner "1y")

Proves the claims made alongside `WeightSpaceNucleon`, and relates the weight-space trace `T` to
the convention-D Markov trace.

* `chi3_bor`: on the trivial representation (`σ ↦ q`, `σ⁻¹ ↦ q⁻¹`) β_Bor = (σ₀σ₁⁻¹)³ acts as `1`.
  This is the trace on the weight spaces `m = ±3` (`uuu`, `ddd`).
* `hecke_r21a/b`, `braid_r21`: a 2-dimensional representation `ρ₍₂,₁₎` of `H₃(q)`.
* `T_eq_chi3_add_chi21`: `T = χ₍₃₎(β_Bor) + χ₍₂,₁₎(β_Bor)` with `χ₍₃₎(β_Bor) = 1`.
* `T_at_one`: `T = 3` at `q = 1`. `T_pos`: `T > 0` for `1 ≤ q`, `q² ≤ 2`.
* `qtrace_one`, `qtrace_sigma`: the K-weighted sum over all four weight spaces divided by `[2]³`
  is `1` on the identity and `z_D = q²/[2]` on `σ₁`.
* `qtrace_bor_weights`: on β_Bor that sum is `y₃·χ₍₃₎ + y₂₁·χ₍₂,₁₎` with
  `y₃ = 1 − 2/[2]²`, `y₂₁ = 1/[2]²`, `y₁₃ = 0`.
* `qtrace_weights_D_moments`: those weights solve the corpus's Markov moment equations with
  `z = z_D` (normalisation, `σ`, `σ²`).
* `D_moments_force_weights`: any weights solving those equations with `z = z_D` are exactly these
  (via `QOU.BraidsAndKnots.threeRow_eq_zero_of_jones_ocneanu`).

So the convention-D Markov trace of β_Bor is the normalised K-weighted sum of the weight-space traces,
`τ_D(β_Bor) = (q³ + q⁻³ + [2]·T)/[2]³`. No measured value appears here.
-/

namespace QOU.QBeta.WeightSpaceMarkov

open Matrix QOU.QBeta.WeightSpaceNucleon

section RingForm

/-! ### Ring forms

The same statements over any commutative ring: `q⁻¹ ↦ Ring.inverse q`, `x / y ↦ x · Ring.inverse y`,
`≠ 0 ↦ IsUnit`.  The field statements in `Generic` below are corollaries through the bridges
`r21a_eq_R`, …, `y21_eq_R`. -/

variable {R : Type*} [CommRing R]

/-- Trivial representation over a ring: β_Bor ↦ `1` when `h = q − q⁻¹`. -/
theorem chi3_borR (q : R) (hq : IsUnit q) : (q * (q - (q - Ring.inverse q))) ^ 3 = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have h1 : q * (q - (q - Ring.inverse q)) = 1 := by linear_combination e
  rw [h1, one_pow]

/-- `ρ₍₂,₁₎(σ₀)` with the inverse `qi` of `q` as a separate entry (shared by the field and ring
forms). -/
abbrev r21aQ (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, -qi]
/-- `ρ₍₂,₁₎(σ₁)` with the inverse `qi` of `q` as a separate entry. -/
abbrev r21bQ (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-qi, 0; 1, q]
/-- `σ₀σ₁⁻¹` in `ρ₍₂,₁₎`, multiplied out, with `qi` for `q⁻¹`. -/
abbrev r21stepQ (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![1 - q ^ 2, qi; -qi, -qi ^ 2]

/-- `ρ₍₂,₁₎(σ₀)` over a ring. -/
noncomputable def r21aR (q : R) := r21aQ q (Ring.inverse q)
/-- `ρ₍₂,₁₎(σ₁)` over a ring. -/
noncomputable def r21bR (q : R) := r21bQ q (Ring.inverse q)

theorem hecke_r21aR (q : R) (hq : IsUnit q) :
    r21aR q * r21aR q = (q - Ring.inverse q) • r21aR q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21aR, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

theorem hecke_r21bR (q : R) (hq : IsUnit q) :
    r21bR q * r21bR q = (q - Ring.inverse q) • r21bR q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21bR, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

theorem braid_r21R (q : R) (hq : IsUnit q) :
    r21aR q * r21bR q * r21aR q = r21bR q * r21aR q * r21bR q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21aR, r21bR, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-q - Ring.inverse q) * e
  · linear_combination (-1) * e
  · linear_combination (1) * e
  · linear_combination (q + Ring.inverse q) * e

/-- `σ₀σ₁⁻¹` in `ρ₍₂,₁₎` over a ring. -/
noncomputable def r21stepR (q : R) := r21stepQ q (Ring.inverse q)

theorem r21stepR_eq (q : R) (hq : IsUnit q) :
    r21aR q * (r21bR q - (q - Ring.inverse q) • 1) = r21stepR q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [r21aR, r21bR, r21stepR, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals first | ring1 | linear_combination e | linear_combination (-1 : R) * e

/-- Polynomial form of `T` over a ring. -/
noncomputable def TpolyR (q : R) : R :=
  -(q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * Ring.inverse (q ^ 6)

theorem T_at_oneR : TpolyR (1 : R) = 3 := by
  unfold TpolyR; simp; norm_num

/-- K-weighted sum over the weight spaces, divided by `[2]³`, over a ring. -/
noncomputable def qtraceR (q t3 t1 tm1 tm3 : R) : R :=
  (q ^ 3 * t3 + q * t1 + Ring.inverse q * tm1 + Ring.inverse q ^ 3 * tm3) *
    Ring.inverse ((q + Ring.inverse q) ^ 3)

/-- Identity over a ring: weight-space dimensions `1, 3, 3, 1`. -/
theorem qtrace_oneR (q : R) (hq : IsUnit q) (hs : IsUnit (q + Ring.inverse q)) :
    qtraceR q 1 3 3 1 = 1 := by
  unfold qtraceR
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ (hs.pow 3)
  have h : q ^ 3 * 1 + q * 3 + Ring.inverse q * 3 + Ring.inverse q ^ 3 * 1 =
      (q + Ring.inverse q) ^ 3 := by linear_combination (-3*(q + Ring.inverse q)) * e
  rw [h, es]

/-- `q + q⁻¹ = (q² + 1)·q⁻¹` is a unit when `q` and `q² + 1` are. -/
theorem isUnit_q_add_inverse (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    IsUnit (q + Ring.inverse q) := by
  have e := Ring.mul_inverse_cancel q hq
  have h : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by linear_combination (-q) * e
  rw [h]; exact hq2.mul (hq.ringInverse)

/-- Convention-D weights over a ring. -/
noncomputable def y3R (q : R) : R := 1 - 2 * Ring.inverse ((q + Ring.inverse q) ^ 2)
noncomputable def y21R (q : R) : R := Ring.inverse ((q + Ring.inverse q) ^ 2)

/-- On β_Bor over a ring: the K-weighted sum is `y₃·1 + y₂₁·(T − 1)`. -/
theorem qtrace_bor_weightsR (q T : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    qtraceR q 1 T T 1 = y3R q * 1 + y21R q * (T - 1) := by
  have hs := isUnit_q_add_inverse q hq hq2
  unfold qtraceR y3R y21R
  rw [← Ring.inverse_pow, ← Ring.inverse_pow]
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hs
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse q = i_q at e es ⊢
  have hS : S * (q ^ 2 + 1) = q := by linear_combination q * es - S * e
  linear_combination (-q^5*S^3*i_q^2 - q^4*S^3*i_q - q^3*S^3*T*i_q^2 - q^3*S^3 - q^2*S^3*T*i_q
    + q^2*S^2*T*i_q^2 - 3*q^2*S^2*i_q^2 + q^2*i_q^2 - q*S^3*T*i_q^2 - q*S^3*T
    + q*S^2*T*i_q - 3*q*S^2*i_q + q*i_q - S^3*T*i_q + S^2*T - 3*S^2 + 1) * e + (i_q^3*(q^4*S^2
    + q^3*S + q^2*S^2*T - q^2*S^2 + q^2 + q*S + S^2)) * hS

/-- The weights `(y₃, y₂₁, 0)` solve the Markov moment equations at `z = z_D`, over a ring. -/
theorem qtrace_weights_D_momentsR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y3R q + 2 * y21R q + 0 = 1 ∧
    q * y3R q + (q - Ring.inverse q) * y21R q + (-Ring.inverse q) * 0 =
      q ^ 2 * Ring.inverse (q + Ring.inverse q) ∧
    q ^ 2 * y3R q + (-1) * y21R q + Ring.inverse q ^ 2 * 0 =
      (q ^ 2 * Ring.inverse (q + Ring.inverse q)) ^ 2 := by
  have hs := isUnit_q_add_inverse q hq hq2
  unfold y3R y21R
  rw [← Ring.inverse_pow]
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hs
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse q = i_q at e es ⊢
  have hS : S * (q ^ 2 + 1) = q := by linear_combination q * es - S * e
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination (-1 : R) * hS - S * es
  · linear_combination (-(S * (q ^ 2 + 1) + q)) * hS

/-- Any weights solving the moment equations at `z = z_D` are `(y₃, y₂₁, 0)`, over a ring
(`[2]_q` a unit and `[2]_q² − 1` a non-zero-divisor). -/
theorem D_moments_force_weightsR (q a b c : R) (hq : IsUnit q) (hs : IsUnit (q + Ring.inverse q))
    (h3 : (q + Ring.inverse q) ^ 2 - 1 ∈ nonZeroDivisors R)
    (hnorm : a + 2 * b + c = 1)
    (hsigma : q * a + (q - Ring.inverse q) * b + (-Ring.inverse q) * c =
      q ^ 2 * Ring.inverse (q + Ring.inverse q))
    (hss : q ^ 2 * a + (-1) * b + Ring.inverse q ^ 2 * c =
      (q ^ 2 * Ring.inverse (q + Ring.inverse q)) ^ 2) :
    a = y3R q ∧ b = y21R q ∧ c = 0 := by
  have hqi := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hs
  have hzD : q ^ 2 * Ring.inverse (q + Ring.inverse q) * (q + Ring.inverse q) = q ^ 2 := by
    linear_combination q ^ 2 * es
  have hc : c = 0 := QOU.BraidsAndKnots.threeRow_eq_zero_of_regular q (Ring.inverse q)
    (q ^ 2 * Ring.inverse (q + Ring.inverse q)) a b c hqi hnorm hsigma hss hzD h3
  subst hc
  have hb : b = y21R q := by
    unfold y21R
    rw [← Ring.inverse_pow]
    generalize Ring.inverse (q + Ring.inverse q) = S at es hsigma ⊢
    generalize Ring.inverse q = i_q at hqi es hsigma ⊢
    linear_combination q * S * hnorm - S * hsigma - (b + q * S) * es + S ^ 2 * hqi
  refine ⟨?_, hb, rfl⟩
  unfold y3R
  rw [hb] at hnorm
  unfold y21R at hnorm
  linear_combination hnorm

end RingForm

section RingFormOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `T > 0` for a unit `q` with `1 ≤ q` and `q² ≤ 2`, over any strict ordered commutative ring. -/
theorem T_posR (q : R) (hq : IsUnit q) (h1 : 1 ≤ q) (h2 : q ^ 2 ≤ 2) : 0 < TpolyR q := by
  unfold TpolyR
  have hq6 : 0 < q ^ 6 := by positivity
  have hi : 0 < Ring.inverse (q ^ 6) := by
    have e := Ring.mul_inverse_cancel _ (hq.pow 6)
    by_contra hc
    push_neg at hc
    have : q ^ 6 * Ring.inverse (q ^ 6) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq6.le hc
    linarith
  refine mul_pos ?_ hi
  rw [neg_pos]
  set x := q ^ 2 with hx
  have hx1 : 1 ≤ x := by nlinarith
  have e : q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1
      = x ^ 6 - 3 * x ^ 5 + 3 * x ^ 4 - 5 * x ^ 3 + 3 * x ^ 2 - 3 * x + 1 := by rw [hx]; ring
  rw [e]
  nlinarith [mul_nonneg (sub_nonneg.2 hx1) (sub_nonneg.2 h2), pow_le_pow_left₀ (by linarith) h2 2,
    sq_nonneg (x - 1), sq_nonneg (x ^ 2 - 2), mul_nonneg (by linarith : (0 : R) ≤ x) (sub_nonneg.2 hx1)]

end RingFormOrdered

section Generic

variable {R : Type*} [Field R]


/-- Trivial representation: β_Bor ↦ (q·(q − h))³, which is `1` when `h = q − q⁻¹`. -/
theorem chi3_bor (q : R) (hq : q ≠ 0) : (q * (q - (q - q⁻¹))) ^ 3 = 1 := by
  simpa [Ring.inverse_eq_inv'] using chi3_borR q (isUnit_iff_ne_zero.mpr hq)

/-- `ρ₍₂,₁₎(σ₀)`. -/
def r21a (q : R) := r21aQ q q⁻¹
/-- `ρ₍₂,₁₎(σ₁)`. -/
def r21b (q : R) := r21bQ q q⁻¹

theorem r21a_eq_R (q : R) : r21a q = r21aR q := by simp [r21a, r21aR, Ring.inverse_eq_inv']
theorem r21b_eq_R (q : R) : r21b q = r21bR q := by simp [r21b, r21bR, Ring.inverse_eq_inv']

theorem hecke_r21a (q : R) (hq : q ≠ 0) :
    r21a q * r21a q = (q - q⁻¹) • r21a q + 1 := by
  have h := hecke_r21aR q (isUnit_iff_ne_zero.mpr hq)
  simp only [Ring.inverse_eq_inv'] at h
  rwa [r21a_eq_R]

theorem hecke_r21b (q : R) (hq : q ≠ 0) :
    r21b q * r21b q = (q - q⁻¹) • r21b q + 1 := by
  have h := hecke_r21bR q (isUnit_iff_ne_zero.mpr hq)
  simp only [Ring.inverse_eq_inv'] at h
  rwa [r21b_eq_R]

theorem braid_r21 (q : R) (hq : q ≠ 0) :
    r21a q * r21b q * r21a q = r21b q * r21a q * r21b q := by
  rw [r21a_eq_R, r21b_eq_R]; exact braid_r21R q (isUnit_iff_ne_zero.mpr hq)

/-- `σ₀σ₁⁻¹` in `ρ₍₂,₁₎`, multiplied out (`σ₁⁻¹ = σ₁ − h`). -/
def r21step (q : R) := r21stepQ q q⁻¹

theorem r21step_eq_R (q : R) : r21step q = r21stepR q := by
  simp [r21step, r21stepR, Ring.inverse_eq_inv']

theorem r21step_eq (q : R) (hq : q ≠ 0) :
    r21a q * (r21b q - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) R)) = r21step q := by
  have h := r21stepR_eq q (isUnit_iff_ne_zero.mpr hq)
  simp only [Ring.inverse_eq_inv'] at h
  rwa [r21a_eq_R, r21b_eq_R, r21step_eq_R]

/-- `T = χ₍₃₎(β_Bor) + χ₍₂,₁₎(β_Bor)`, with `χ₍₃₎(β_Bor) = 1`. -/
theorem T_eq_chi3_add_chi21 (q : R) (hq : q ≠ 0) :
    trace ((sPlus0 q (q - q⁻¹) * (sPlus1 q (q - q⁻¹)
        - (q - q⁻¹) • (1 : Matrix (Fin 3) (Fin 3) R))) ^ 3)
      = 1 + trace ((r21a q * (r21b q - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) R))) ^ 3) := by
  have hcl := trace_plus_closed q hq.isUnit
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hcl
  rw [hcl, r21step_eq q hq, pow_three]
  simp only [r21step, Matrix.mul_fin_two, Matrix.trace_fin_two, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val',
    Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.head_fin_const]
  have e := mul_inv_cancel₀ hq
  simp only [div_eq_mul_inv, ← inv_pow]
  · linear_combination (-(q*q⁻¹ + 1)*(q^10*q⁻¹^4 - 3*q^8*q⁻¹^4 + q^8*q⁻¹^2
      + 3*q^6*q⁻¹^4 - 3*q^6*q⁻¹^2 + q^6 - 5*q^4*q⁻¹^4 + 3*q^4*q⁻¹^2 - 3*q^4
      + 3*q^2*q⁻¹^4 - 5*q^2*q⁻¹^2 + 3*q^2 - 3*q⁻¹^4 + 3*q⁻¹^2 - 2)) * e

/-- Polynomial form of `T`. -/
def Tpoly (q : R) : R := -(q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) / q ^ 6

theorem Tpoly_eq_R (q : R) : Tpoly q = TpolyR q := by
  simp only [Tpoly, TpolyR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem T_at_one : Tpoly (1 : R) = 3 := by rw [Tpoly_eq_R]; exact T_at_oneR

/-- K-weighted sum over the weight spaces `m = 3, 1, −1, −3`, divided by `[2]³`. -/
def qtrace (q t3 t1 tm1 tm3 : R) : R :=
  (q ^ 3 * t3 + q * t1 + q⁻¹ * tm1 + q⁻¹ ^ 3 * tm3) / (q + q⁻¹) ^ 3

theorem qtrace_eq_R (q t3 t1 tm1 tm3 : R) : qtrace q t3 t1 tm1 tm3 = qtraceR q t3 t1 tm1 tm3 := by
  simp only [qtrace, qtraceR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Identity: weight-space dimensions `1, 3, 3, 1`. -/
theorem qtrace_one (q : R) (hq : q ≠ 0) (hs : q + q⁻¹ ≠ 0) : qtrace q 1 3 3 1 = 1 := by
  rw [qtrace_eq_R]
  exact qtrace_oneR q (isUnit_iff_ne_zero.mpr hq) (by simpa [Ring.inverse_eq_inv'] using isUnit_iff_ne_zero.mpr hs)

/-- `σ₁`: traces `q` on `uuu`, `tr sPlus1 = h + q`, `tr sMinus1 = h + q`, `q` on `ddd`. -/
theorem qtrace_sigma (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    qtrace q q (trace (sPlus1 q (q - q⁻¹))) (trace (sMinus1 q (q - q⁻¹))) q
      = q ^ 2 / (q + q⁻¹) := by
  have hs : q + q⁻¹ ≠ 0 := by
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by
      rw [eq_div_iff hq]; linear_combination mul_inv_cancel₀ hq
    rw [this]; exact div_ne_zero hq2 hq
  simp only [qtrace, sPlus1, sMinus1, Matrix.trace_fin_three, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons, Matrix.head_fin_const,
    Matrix.tail_cons]
  have e := mul_inv_cancel₀ hq
  have es := mul_inv_cancel₀ hs
  simp only [div_eq_mul_inv, ← inv_pow, one_mul] at es ⊢
  generalize (q + q⁻¹)⁻¹ = S at es ⊢
  have hS : S * (q ^ 2 + 1) = q := by linear_combination q * es - S * e
  · linear_combination (-S*(q^6*S^2*q⁻¹^2 + q^5*S^2*q⁻¹ + 2*q^4*S^2*q⁻¹^2 + q^4*S^2 - q^4*q⁻¹^2
      + 2*q^3*S^2*q⁻¹ - q^3*q⁻¹ + q^2*S^2*q⁻¹^2 + 2*q^2*S^2 - q^2 + q*S^2*q⁻¹ - S^2*q⁻¹^2)) * e
      + (q^3*S*q⁻¹^3*(q^2*S + q + S)) * hS

/-- Convention-D weights. -/
def y3 (q : R) : R := 1 - 2 / (q + q⁻¹) ^ 2
def y21 (q : R) : R := 1 / (q + q⁻¹) ^ 2

theorem y3_eq_R (q : R) : y3 q = y3R q := by
  simp only [y3, y3R, Ring.inverse_eq_inv', div_eq_mul_inv]
theorem y21_eq_R (q : R) : y21 q = y21R q := by
  simp only [y21, y21R, Ring.inverse_eq_inv', one_div]

/-- On β_Bor (traces `1, T, T, 1`): the K-weighted sum is `y₃·1 + y₂₁·(T − 1)`. -/
theorem qtrace_bor_weights (q T : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    qtrace q 1 T T 1 = y3 q * 1 + y21 q * (T - 1) := by
  rw [qtrace_eq_R, y3_eq_R, y21_eq_R]
  exact qtrace_bor_weightsR q T (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)

/-- The weights `(y₃, y₂₁, 0)` solve the Markov moment equations at `z = z_D`. -/
theorem qtrace_weights_D_moments (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    y3 q + 2 * y21 q + 0 = 1 ∧
    q * y3 q + (q - q⁻¹) * y21 q + (-q⁻¹) * 0 = q ^ 2 / (q + q⁻¹) ∧
    q ^ 2 * y3 q + (-1) * y21 q + q⁻¹ ^ 2 * 0 = (q ^ 2 / (q + q⁻¹)) ^ 2 := by
  have h := qtrace_weights_D_momentsR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)
  simp only [Ring.inverse_eq_inv'] at h
  rw [y3_eq_R, y21_eq_R]
  simpa only [div_eq_mul_inv] using h

/-- Any weights solving the moment equations at `z = z_D` are `(y₃, y₂₁, 0)`. -/
theorem D_moments_force_weights (q a b c : R) (hq : q ≠ 0) (hs : q + q⁻¹ ≠ 0)
    (h3 : (q + q⁻¹) ^ 2 - 1 ≠ 0)
    (hnorm : a + 2 * b + c = 1)
    (hsigma : q * a + (q - q⁻¹) * b + (-q⁻¹) * c = q ^ 2 / (q + q⁻¹))
    (hss : q ^ 2 * a + (-1) * b + q⁻¹ ^ 2 * c = (q ^ 2 / (q + q⁻¹)) ^ 2) :
    a = y3 q ∧ b = y21 q ∧ c = 0 := by
  rw [y3_eq_R, y21_eq_R]
  refine D_moments_force_weightsR q a b c (isUnit_iff_ne_zero.mpr hq) ?_ ?_ hnorm ?_ ?_
  · simpa [Ring.inverse_eq_inv'] using isUnit_iff_ne_zero.mpr hs
  · rw [Ring.inverse_eq_inv']; exact mem_nonZeroDivisors_of_ne_zero h3
  · simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using hsigma
  · simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using hss

/-- `T > 0` for `1 ≤ q` and `q² ≤ 2` over any strict linear ordered field (from `T_posR`). -/
theorem T_pos [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (h1 : 1 ≤ q) (h2 : q ^ 2 ≤ 2) : 0 < Tpoly q := by
  rw [Tpoly_eq_R]
  exact T_posR q (isUnit_iff_ne_zero.mpr (by linarith : (0:R) < q).ne') h1 h2

end Generic


end QOU.QBeta.WeightSpaceMarkov
