import QOU.StandardModel.OpenStrandTraceUniqueness
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The q-version of Koide's 2/3, KMS Haar purity, and algebraic `n = 2` exclusion (F3e / Ruling D)

Front F3e (epic `qou-mfx2`). Formalises over `[CommRing K]`, `[CommRing K] [CharZero K]` and
`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` transcendental imports, `0 [Coev]`).
Quotients `a / b` are written `a * Ring.inverse b` and the denominators carry `IsUnit`
hypotheses; over a field every statement is the field statement (`IsUnit` there is `≠ 0`, and
the unit hypotheses on `3`, `q⁴ + 1`, `n² − 2` hold automatically in the ordered or
characteristic-zero cases):

* `koide_from_weights`: for ANY weights the balance `‖3P_std u‖² w_s = ‖3P_1 u‖² w_m` gives
  `9‖u‖² w_s = 3 S² (w_s + w_m)`, `S = Σ u`, i.e. `Q = ‖u‖²/S² = (w_s + w_m)/(3 w_s)`.
* `X = 1` (untwisted post-`τ` module trace `tr_R`): `w_s = w_m`, so `Q = 2/3` (`koide_untwisted`).
* `X = K₈(q)` (pre-`τ` pivotal closed-link Markov trace): `Q_piv(q) = (q² + 1)²/(3(q⁴ + 1)) = [2]_q² / (3 [2]_{q²})`
  (`koide_pivotal`), equal to `1 / (3 Tr(ρ_K²))` (`koide_pivotal_eq_inv_three_kmsPurity`) where
  `ρ_K = [2]_q⁻¹ diag(q, q⁻¹)` has purity `Tr(ρ_K²) = (q² + q⁻²)/(q + q⁻¹)² = [2]_{q²}/[2]_q²` (`tr_rho_sq`).
* Ordered-field Cauchy–Schwarz & interval (`koide_quotient_ge_one_third`, `koide_quotient_eq_one_third_iff`,
  `koide_pivotal_in_interval`, `koide_pivotal_eq_two_thirds_iff`): `Q(u) ≥ 1/3` for `Σ u ≠ 0` with equality
  iff `u₀ = u₁ = u₂` (high-`q` crystal equal-mass degeneracy as `Tr(ρ_K²) → 1`), and `Q_piv(q) ∈ (1/3, 2/3]`
  for `q > 0` with `Q_piv(q) = 2/3 ⇔ q = 1`.
* Algebraic `q → 1` classical-flip exclusion (`classical_flip_exterior_rank_two`, `classical_flip_poly_rank_two`,
  `koide_classical_match_forces_two`, `e3_fibre`, `koide_bichon_higher_rank_excluded`, `estd_rational_suq2_duality`):
  `choose n 2 = 1 ⇔ n(n - 1) = 2 ⇔ n = 2` and `n²/(3(n² - 2)) = 2/3 ⇔ n = 2`, algebraically excluding all
  non-unitary `n ≥ 3` Bichon fibre functors (`e3_fibre`) without Hilbert unitarity or external BDV citations,
  while `Estd` verifies rational `n = 2` `SU_q(2)` skew-duality directly over `[CommRing K]`.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.StandardModel.KoideQVersion

open Matrix QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge

/-- **Koide from any sector weights.** The balance `‖3P_std u‖² w_s = ‖3P_1 u‖² w_m` gives
`9‖u‖² w_s = 3 S² (w_s + w_m)` (over any commutative ring). -/
theorem koide_from_weights {R : Type*} [CommRing R] (u : Fin 3 → R) (ws wm : R)
    (h : normSq3 (threeDoubletVec u) * ws = normSq3 (threeSingletVec u) * wm) :
    9 * normSq3 u * ws = 3 * (u 0 + u 1 + u 2) ^ 2 * (ws + wm) := by
  unfold normSq3 threeDoubletVec threeSingletVec at *
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.vecHead,
    Matrix.vecTail, Function.comp_apply, Fin.succ_zero_eq_one] at h ⊢
  linear_combination h

section GeneralRing

variable {K : Type*} [CommRing K]

private theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

/-- Koide quotient `Q = (w_s + w_m)/(3 w_s)` (ring form; `/` is `* Ring.inverse`, units in
place of nonzero). -/
theorem koide_Q {u : Fin 3 → K} {ws wm : K} (hws : IsUnit ws) (hS : IsUnit (u 0 + u 1 + u 2))
    (h3 : IsUnit (3 : K))
    (h : normSq3 (threeDoubletVec u) * ws = normSq3 (threeSingletVec u) * wm) :
    normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) = (ws + wm) * Ring.inverse (3 * ws) := by
  have k := koide_from_weights u ws wm h
  have eS := Ring.mul_inverse_cancel _ hS
  have e3 := Ring.mul_inverse_cancel _ h3
  have ew := Ring.mul_inverse_cancel _ hws
  rw [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  generalize Ring.inverse (u 0 + u 1 + u 2) = iS at eS ⊢
  generalize u 0 + u 1 + u 2 = ss at eS k
  generalize normSq3 u = nn at k ⊢
  generalize Ring.inverse (3 : K) = i3 at e3 ⊢
  generalize Ring.inverse ws = iw at ew ⊢
  linear_combination (iS ^ 2 * iw * i3 ^ 2) * k - nn * iS ^ 2 * ((3 * i3 + 1) * (ws * iw)) * e3 -
    nn * iS ^ 2 * ew + (ws + wm) * iw * i3 * (ss * iS + 1) * (3 * i3) * eS + (ws + wm) * iw * i3 * e3

/-- **Untwisted (X = 1): Q = 2/3.** -/
theorem koide_untwisted {u : Fin 3 → K} {w : K} (hw : IsUnit w) (hS : IsUnit (u 0 + u 1 + u 2))
    (h3 : IsUnit (3 : K))
    (h : normSq3 (threeDoubletVec u) * w = normSq3 (threeSingletVec u) * w) :
    normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) = 2 * Ring.inverse 3 := by
  rw [koide_Q hw hS h3 h, Ring.mul_inverse_rev]
  linear_combination (2 * Ring.inverse (3 : K)) * Ring.mul_inverse_cancel _ hw

/-- **Pivotal (X = K₈(q)): the q-version of 2/3.** With the corpus weights
`w_s = (q⁶ + q⁴ + q² + 1) D`, `w_m = 2q²(q² + 1) D`: `Q = (q² + 1)²/(3(q⁴ + 1))`. -/
theorem koide_pivotal {u : Fin 3 → K} (q D : K) (hD : IsUnit D) (hq : IsUnit (q ^ 2 + 1))
    (hq4 : IsUnit (q ^ 4 + 1)) (hS : IsUnit (u 0 + u 1 + u 2)) (h3 : IsUnit (3 : K))
    (h : normSq3 (threeDoubletVec u) * ((q ^ 6 + q ^ 4 + q ^ 2 + 1) * D) =
      normSq3 (threeSingletVec u) * (2 * q ^ 2 * (q ^ 2 + 1) * D)) :
    normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) =
      (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) := by
  have hws : IsUnit ((q ^ 6 + q ^ 4 + q ^ 2 + 1) * D) := by
    have : q ^ 6 + q ^ 4 + q ^ 2 + 1 = (q ^ 2 + 1) * (q ^ 4 + 1) := by ring
    rw [this]; exact (hq.mul hq4).mul hD
  have e := Ring.mul_inverse_cancel _ (hq.mul hD)
  rw [koide_Q hws hS h3 h,
    show 3 * ((q ^ 6 + q ^ 4 + q ^ 2 + 1) * D) = 3 * (q ^ 4 + 1) * ((q ^ 2 + 1) * D) by ring,
    Ring.mul_inverse_rev]
  linear_combination ((q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1))) * e

/-- The pivotal Q in balanced q-integers: `(q² + 1)²/(q⁴ + 1) = [2]_q² / [2]_{q²}`. -/
theorem koide_pivotal_qint (q : K) (hq : IsUnit q) (hq4 : IsUnit (q ^ 4 + 1)) :
    (q ^ 2 + 1) ^ 2 * Ring.inverse (q ^ 4 + 1) =
      (q + Ring.inverse q) ^ 2 * Ring.inverse (q ^ 2 + Ring.inverse (q ^ 2)) := by
  have e := Ring.mul_inverse_cancel _ hq
  have eb := Ring.mul_inverse_cancel _ hq4
  rw [← Ring.inverse_pow q 2]
  have hi : Ring.inverse (q ^ 2 + Ring.inverse q ^ 2) = q ^ 2 * Ring.inverse (q ^ 4 + 1) :=
    inverse_eq_of_mul_eq_one (by
      linear_combination eb + (q * Ring.inverse q + 1) * Ring.inverse (q ^ 4 + 1) * e)
  rw [hi]
  generalize Ring.inverse (q ^ 4 + 1) = ib at eb ⊢
  generalize Ring.inverse q = iq at e ⊢
  linear_combination (-ib*iq*q - 2*ib*q^2 - ib) * e

/-- **The split from 2/3:** `Q(q) − 2/3 = −(q² − 1)²/(3(q⁴ + 1))`. -/
theorem koide_pivotal_split (q : K) (hq4 : IsUnit (q ^ 4 + 1)) :
    (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) - 2 * Ring.inverse 3 =
      -(q ^ 2 - 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) := by
  rw [Ring.mul_inverse_rev]
  linear_combination 2 * Ring.inverse (3 : K) * Ring.mul_inverse_cancel _ hq4

/-- **Collapse at q = 1:** the pivotal element is the identity, so the twisted and untwisted functionals
coincide. -/
theorem pivotalK_8_at_one {R : Type*} [CommRing R] : pivotalK_8 (1 : R) = 1 := by
  rw [OpenStrandTraceUniqueness.pivotalK_8_eq_diagonal]
  ext i j
  rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;>
    simp [Matrix.diagonal, Matrix.one_apply]

/-- **Molien / τ₀ weights (F12i):** `w_s = 1`, `w_m = 2Q(1 + Q)` with `Q = q²` give
`Q_Koide = (1 + 2Q + 2Q²)/3`. -/
theorem koide_molien {u : Fin 3 → K} (Q : K) (hS : IsUnit (u 0 + u 1 + u 2))
    (h3 : IsUnit (3 : K))
    (h : normSq3 (threeDoubletVec u) * 1 = normSq3 (threeSingletVec u) * (2 * Q * (1 + Q))) :
    normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) = (1 + 2 * Q + 2 * Q ^ 2) * Ring.inverse 3 := by
  rw [koide_Q isUnit_one hS h3 h, mul_one]
  ring

/-- At the classical point the Molien weights give `Q = 5/3`, not `2/3`: no collapse onto the trace weights. -/
theorem koide_molien_at_one : ((1 : ℚ) + 2 * 1 + 2 * 1 ^ 2) / 3 = 5 / 3 := by norm_num

/-! ### U_q(sl₂) covariance selects the pivotal (twisted) weight, on V₁ -/

/-- `E` generator on `V₁ = K²`. -/
def Eq2 : Matrix (Fin 2) (Fin 2) K := !![0, 1; 0, 0]

/-- `F` generator on `V₁ = K²`. -/
def Fq2 : Matrix (Fin 2) (Fin 2) K := !![0, 0; 1, 0]

/-- Pivotal Cartan element `K = diag(q, q⁻¹)` on `V₁ = K²`. -/
noncomputable def Kq2 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, Ring.inverse q]

/-- A matrix commuting with `E` and `F` on `V₁` is scalar. -/
theorem commutes_EF_scalar (Y : Matrix (Fin 2) (Fin 2) K) (hE : Y * Eq2 = Eq2 * Y)
    (hF : Y * Fq2 = Fq2 * Y) : Y = Y 0 0 • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have e01 := congrFun (congrFun hE 0) 1
  have e00 := congrFun (congrFun hE 0) 0
  have f10 := congrFun (congrFun hF 1) 0
  have f00 := congrFun (congrFun hF 0) 0
  simp [Eq2, Fq2, Matrix.mul_apply, Fin.sum_univ_two] at e01 e00 f10 f00
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;>
    first | exact f00 | exact e00.symm | exact f10

/-- **U_q-covariant weights are pivotal.** If `K⁻¹X` commutes with `E` and `F`, then `X = c K`. -/
theorem uq_covariant_weight_is_pivotal (q : K) (hq : IsUnit q) (X : Matrix (Fin 2) (Fin 2) K)
    (hE : (Kq2 (Ring.inverse q) * X) * Eq2 = Eq2 * (Kq2 (Ring.inverse q) * X))
    (hF : (Kq2 (Ring.inverse q) * X) * Fq2 = Fq2 * (Kq2 (Ring.inverse q) * X)) :
    ∃ c : K, X = c • Kq2 q := by
  refine ⟨(Kq2 (Ring.inverse q) * X) 0 0, ?_⟩
  have hY := commutes_EF_scalar _ hE hF
  have hii : Ring.inverse (Ring.inverse q) = q :=
    inverse_eq_of_mul_eq_one (Ring.inverse_mul_cancel _ hq)
  have hinv : Kq2 q * Kq2 (Ring.inverse q) = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Kq2, Matrix.mul_apply, Fin.sum_univ_two, hii, Ring.mul_inverse_cancel _ hq,
        Ring.inverse_mul_cancel _ hq]
  calc X = Kq2 q * (Kq2 (Ring.inverse q) * X) := by rw [← Matrix.mul_assoc, hinv, Matrix.one_mul]
    _ = Kq2 q * ((Kq2 (Ring.inverse q) * X) 0 0 • 1) := by rw [← hY]
    _ = (Kq2 (Ring.inverse q) * X) 0 0 • Kq2 q := by rw [Matrix.mul_smul, Matrix.mul_one]

/-- **The untwisted weight is U_q-covariant only at q² = 1:** `c K = c' 1` with `c` a unit forces
`q² = 1`. -/
theorem pivotal_eq_scalar_forces (q c c' : K) (hq : IsUnit q) (hc : IsUnit c)
    (h : c • Kq2 q = c' • (1 : Matrix (Fin 2) (Fin 2) K)) : q ^ 2 = 1 := by
  have h00 := congrFun (congrFun h 0) 0
  have h11 := congrFun (congrFun h 1) 1
  simp [Kq2] at h00 h11
  have : c * q = c * Ring.inverse q := by rw [h00, h11]
  have hq' : q = Ring.inverse q := hc.mul_left_cancel this
  linear_combination q * hq' + Ring.mul_inverse_cancel _ hq

/-! ### KMS Haar density matrix `ρ_K = [2]_q⁻¹ diag(q, q⁻¹)` and purity identity -/

/-- Single-strand KMS / Haar density matrix `ρ_K(q) = [2]_q⁻¹ · diag(q, q⁻¹)` on `V₁ = K²`. -/
noncomputable def kmsDensity (q : K) : Matrix (Fin 2) (Fin 2) K :=
  Ring.inverse (q + Ring.inverse q) • Kq2 q

/-- KMS Haar purity `Tr(ρ_K(q)²)` on `V₁ = K²`. -/
noncomputable def kmsPurity (q : K) : K :=
  (kmsDensity q * kmsDensity q).trace

/-- `ρ_K(q)` has unit trace whenever `[2]_q = q + q⁻¹` is a unit. -/
theorem kmsDensity_trace_eq_one (q : K) (hq2 : IsUnit (q + Ring.inverse q)) :
    (kmsDensity q).trace = 1 := by
  simp [kmsDensity, Kq2, Matrix.trace, Matrix.diag, Fin.sum_univ_two]
  rw [← mul_add, Ring.inverse_mul_cancel _ hq2]

/-- **KMS Haar purity in balanced `q`-integers:**
`Tr(ρ_K²) = (q² + (q²)⁻¹) / (q + q⁻¹)² = [2]_{q²} / [2]_q²`. -/
theorem tr_rho_sq (q : K) :
    kmsPurity q = (q ^ 2 + Ring.inverse (q ^ 2)) * Ring.inverse ((q + Ring.inverse q) ^ 2) := by
  simp [kmsPurity, kmsDensity, Kq2, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two]
  rw [← Ring.inverse_pow, ← Ring.inverse_pow]
  ring

/-- KMS Haar purity as a rational function of `q²`: `Tr(ρ_K²) = (q⁴ + 1) / (q² + 1)²`. -/
theorem kmsPurity_eq_rat (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    kmsPurity q = (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have e := Ring.mul_inverse_cancel _ hq
  have ea := Ring.mul_inverse_cancel _ hq2
  have hi : Ring.inverse (q + Ring.inverse q) = q * Ring.inverse (q ^ 2 + 1) :=
    inverse_eq_of_mul_eq_one (by
      linear_combination ea + Ring.inverse (q ^ 2 + 1) * e)
  rw [tr_rho_sq, ← Ring.inverse_pow (q + Ring.inverse q), hi, ← Ring.inverse_pow q,
    ← Ring.inverse_pow (q ^ 2 + 1)]
  generalize Ring.inverse (q ^ 2 + 1) = ia at ea ⊢
  generalize Ring.inverse q = iq at e ⊢
  linear_combination (ia^2*iq*q + ia^2) * e

/-- **KMS Haar-purity identity (rational form):**
`Q_piv(q) = (q² + 1)² / (3(q⁴ + 1)) = 1 / (3 Tr(ρ_K²))`. -/
theorem koide_pivotal_eq_inv_three_kmsPurity (q : K) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) :
    (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) = Ring.inverse (3 * kmsPurity q) := by
  have hii : Ring.inverse (Ring.inverse ((q ^ 2 + 1) ^ 2)) = (q ^ 2 + 1) ^ 2 :=
    inverse_eq_of_mul_eq_one (Ring.inverse_mul_cancel _ (hq2.pow 2))
  rw [kmsPurity_eq_rat q hq hq2, ← mul_assoc, Ring.mul_inverse_rev (3 * (q ^ 4 + 1)), hii]

/-- **KMS Haar-purity identity (balanced `q`-integer form):**
`[2]_q² / (3 [2]_{q²}) = 1 / (3 Tr(ρ_K²))`. The hypothesis `hs` holds in every field. -/
theorem koide_pivotal_qint_eq_inv_three_kmsPurity (q : K)
    (hs : IsUnit (q + Ring.inverse q) ∨ q + Ring.inverse q = 0) :
    (q + Ring.inverse q) ^ 2 * Ring.inverse (3 * (q ^ 2 + Ring.inverse (q ^ 2))) =
      Ring.inverse (3 * kmsPurity q) := by
  rw [tr_rho_sq]
  rcases hs with hs | hs
  · have hii : Ring.inverse (Ring.inverse ((q + Ring.inverse q) ^ 2)) = (q + Ring.inverse q) ^ 2 :=
      inverse_eq_of_mul_eq_one (Ring.inverse_mul_cancel _ (hs.pow 2))
    rw [← mul_assoc, Ring.mul_inverse_rev (3 * (q ^ 2 + Ring.inverse (q ^ 2))), hii]
  · rw [hs]
    simp

/-- Crystal-limit purity deficit: `1 - Tr(ρ_K²) = 2 q² / (q² + 1)²`, which approaches `0`
(`Tr(ρ_K²) → 1`, `Q_piv(q) → 1/3`) in the high-`q` crystal limit. -/
theorem one_sub_kmsPurity (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    1 - kmsPurity q = 2 * q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  rw [kmsPurity_eq_rat q hq hq2]
  linear_combination -(Ring.mul_inverse_cancel _ (hq2.pow 2))

end GeneralRing

/-! ### Ordered-field Cauchy–Schwarz lower bound `Q(u) ≥ 1/3` and `Q_piv(q) ∈ (1/3, 2/3]` -/

section OrderedField

/-- Pairwise-difference sum-of-squares identity `3‖u‖² - (u₀ + u₁ + u₂)² = ∑_{i<j} (uᵢ - uⱼ)²`
over any commutative ring. -/
theorem three_mul_normSq3_sub_sq {R : Type*} [CommRing R] (u : Fin 3 → R) :
    3 * normSq3 u - (u 0 + u 1 + u 2) ^ 2 =
      (u 0 - u 1) ^ 2 + (u 1 - u 2) ^ 2 + (u 2 - u 0) ^ 2 := by
  unfold normSq3
  ring

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem inverse_pos_of_pos {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x :=
  (pos_iff_pos_of_mul_pos (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos)).mp hx

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `Q(u) − 1/3 = (Σ_{i<j} (uᵢ − uⱼ)²) / (3 S²)`, ring form. -/
private theorem koide_quotient_sub_third (u : Fin 3 → K) (h3 : IsUnit (3 : K))
    (hS : IsUnit (u 0 + u 1 + u 2)) :
    normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) - Ring.inverse 3 =
      Ring.inverse 3 * Ring.inverse (u 0 + u 1 + u 2) ^ 2 *
        ((u 0 - u 1) ^ 2 + (u 1 - u 2) ^ 2 + (u 2 - u 0) ^ 2) := by
  have hid := three_mul_normSq3_sub_sq u
  have eS := Ring.mul_inverse_cancel _ hS
  have e3 := Ring.mul_inverse_cancel _ h3
  rw [← Ring.inverse_pow, ← hid]
  generalize Ring.inverse (u 0 + u 1 + u 2) = iS at eS ⊢
  generalize u 0 + u 1 + u 2 = ss at eS ⊢
  generalize normSq3 u = nn
  generalize Ring.inverse (3 : K) = i3 at e3 ⊢
  linear_combination (-nn * iS ^ 2) * e3 + i3 * (ss * iS + 1) * eS

/-- **Cauchy–Schwarz lower bound for the Koide quotient:** for `u₀ + u₁ + u₂` a unit,
`Q(u) = (u₀² + u₁² + u₂²) / (u₀ + u₁ + u₂)² ≥ 1/3`. -/
theorem koide_quotient_ge_one_third (u : Fin 3 → K) (h3 : IsUnit (3 : K))
    (hS : IsUnit (u 0 + u 1 + u 2)) :
    Ring.inverse (3 : K) ≤ normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) := by
  have key := koide_quotient_sub_third u h3 hS
  have i3 : 0 < Ring.inverse (3 : K) := inverse_pos_of_pos (by norm_num) h3
  have hnn : 0 ≤ Ring.inverse 3 * Ring.inverse (u 0 + u 1 + u 2) ^ 2 *
      ((u 0 - u 1) ^ 2 + (u 1 - u 2) ^ 2 + (u 2 - u 0) ^ 2) := by positivity
  linarith

/-- **Equal-mass crystal-degeneracy equality characterization:** for `u₀ + u₁ + u₂` a unit,
`Q(u) = 1/3 ⇔ u₀ = u₁ ∧ u₁ = u₂`. -/
theorem koide_quotient_eq_one_third_iff (u : Fin 3 → K) (h3 : IsUnit (3 : K))
    (hS : IsUnit (u 0 + u 1 + u 2)) :
    normSq3 u * Ring.inverse ((u 0 + u 1 + u 2) ^ 2) = Ring.inverse 3 ↔
      u 0 = u 1 ∧ u 1 = u 2 := by
  have key := koide_quotient_sub_third u h3 hS
  constructor
  · intro h
    rw [h, sub_self] at key
    have hu : IsUnit (Ring.inverse 3 * Ring.inverse (u 0 + u 1 + u 2) ^ 2) :=
      ((isUnit_ringInverse.mpr h3).mul ((isUnit_ringInverse.mpr hS).pow 2))
    have hsum0 : (u 0 - u 1) ^ 2 + (u 1 - u 2) ^ 2 + (u 2 - u 0) ^ 2 = 0 :=
      hu.mul_right_eq_zero.mp key.symm
    have hs01 : 0 ≤ (u 0 - u 1) ^ 2 := sq_nonneg _
    have hs12 : 0 ≤ (u 1 - u 2) ^ 2 := sq_nonneg _
    have hs20 : 0 ≤ (u 2 - u 0) ^ 2 := sq_nonneg _
    have hz01 : (u 0 - u 1) ^ 2 = 0 := by linarith
    have hz12 : (u 1 - u 2) ^ 2 = 0 := by linarith
    have he01 : u 0 - u 1 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp hz01
    have he12 : u 1 - u 2 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp hz12
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨h01, h12⟩
    simp only [h01, h12, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      add_zero, mul_zero] at key
    rw [h01, h12]
    linear_combination key

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `Q_piv(q) − 1/3 = 2q² / (3(q⁴ + 1))`, ring form. -/
private theorem koide_pivotal_sub_third (q : K) (hq4 : IsUnit (q ^ 4 + 1)) :
    (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) - Ring.inverse 3 =
      2 * q ^ 2 * (Ring.inverse (q ^ 4 + 1) * Ring.inverse 3) := by
  rw [Ring.mul_inverse_rev]
  linear_combination Ring.inverse (3 : K) * Ring.mul_inverse_cancel _ hq4

/-- Strict lower bound `1/3 < Q_piv(q)` for `q > 0`. -/
theorem koide_pivotal_gt_one_third (q : K) (hq : 0 < q) (h3 : IsUnit (3 : K))
    (hq4 : IsUnit (q ^ 4 + 1)) :
    Ring.inverse (3 : K) < (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) := by
  have key := koide_pivotal_sub_third q hq4
  have i3 : 0 < Ring.inverse (3 : K) := inverse_pos_of_pos (by norm_num) h3
  have ib : 0 < Ring.inverse (q ^ 4 + 1) := inverse_pos_of_pos (by positivity) hq4
  have hpos : 0 < 2 * q ^ 2 * (Ring.inverse (q ^ 4 + 1) * Ring.inverse 3) := by positivity
  linarith

/-- Upper bound `Q_piv(q) ≤ 2/3` over any strictly ordered commutative ring with `3`, `q⁴ + 1`
units. -/
theorem koide_pivotal_le_two_thirds (q : K) (h3 : IsUnit (3 : K)) (hq4 : IsUnit (q ^ 4 + 1)) :
    (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) ≤ 2 * Ring.inverse 3 := by
  have hs := koide_pivotal_split q hq4
  have i3 : 0 < Ring.inverse (3 : K) := inverse_pos_of_pos (by norm_num) h3
  have ib : 0 < Ring.inverse (q ^ 4 + 1) := inverse_pos_of_pos (by positivity) hq4
  have hnn : 0 ≤ (q ^ 2 - 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) := by
    rw [Ring.mul_inverse_rev]; positivity
  linarith

/-- **Range of the pre-`τ` KMS Koide curve:** for `q > 0`, `Q_piv(q) ∈ (1/3, 2/3]`. -/
theorem koide_pivotal_in_interval (q : K) (hq : 0 < q) (h3 : IsUnit (3 : K))
    (hq4 : IsUnit (q ^ 4 + 1)) :
    Ring.inverse (3 : K) < (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) ∧
      (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) ≤ 2 * Ring.inverse 3 :=
  ⟨koide_pivotal_gt_one_third q hq h3 hq4, koide_pivotal_le_two_thirds q h3 hq4⟩

/-- **Uniqueness of the `2/3` maximum on `q > 0`:** `Q_piv(q) = 2/3 ⇔ q = 1`. -/
theorem koide_pivotal_eq_two_thirds_iff (q : K) (hq : 0 < q) (h3 : IsUnit (3 : K))
    (hq4 : IsUnit (q ^ 4 + 1)) :
    (q ^ 2 + 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) = 2 * Ring.inverse 3 ↔ q = 1 := by
  constructor
  · intro h
    have hs := koide_pivotal_split q hq4
    rw [h, sub_self] at hs
    have hu : IsUnit (Ring.inverse (3 * (q ^ 4 + 1))) := isUnit_ringInverse.mpr (h3.mul hq4)
    have hsq0 : (q ^ 2 - 1) ^ 2 = 0 := by
      have : (q ^ 2 - 1) ^ 2 * Ring.inverse (3 * (q ^ 4 + 1)) = 0 := by linear_combination hs
      exact hu.mul_left_eq_zero.mp this
    have hq21 : q ^ 2 - 1 = 0 := pow_eq_zero_iff two_ne_zero |>.mp hsq0
    have hfac : (q - 1) * (q + 1) = 0 := by linear_combination hq21
    rcases mul_eq_zero.mp hfac with hm | hp
    · linarith
    · linarith
  · rintro rfl
    have h2 : IsUnit (2 : K) := by norm_num at hq4; exact hq4
    rw [Ring.mul_inverse_rev]
    norm_num
    linear_combination (2 * Ring.inverse (3 : K)) * Ring.inverse_mul_cancel _ h2

end OrderedField

/-! ### Algebraic `q → 1` classical-flip exclusion of `n ≥ 3` Bichon fibre functors & `n = 2` duality -/

section ClassicalFlipExclusion

/-- **Classical `q → 1` exterior-rank pin (`choose n 2 = 1 ⇔ n = 2`):** at the symmetric point
where the flip is involutive, `rank Λ²(Rⁿ) = choose n 2` equals the rank-`1` volume object `𝟙`
if and only if `n = 2`. -/
theorem classical_flip_exterior_rank_two (n : ℕ) :
    Nat.choose n 2 = 1 ↔ n = 2 := by
  constructor
  · intro h
    rcases n with _ | _ | _ | m
    · simp at h
    · simp at h
    · rfl
    · exfalso
      have hc : (m + 3).choose 2 = (m + 3) * (m + 2) / 2 := Nat.choose_two_right (m + 3)
      have hexp : (m + 3) * (m + 2) = m * m + 5 * m + 6 := by ring
      rw [hc, hexp] at h
      omega
  · rintro rfl; decide

/-- Polynomial form of the classical exterior-rank condition: `n * (n - 1) = 2 ⇔ n = 2`. -/
theorem classical_flip_poly_rank_two (n : ℕ) :
    n * (n - 1) = 2 ↔ n = 2 := by
  constructor
  · intro h
    rcases n with _ | _ | _ | m
    · simp at h
    · simp at h
    · rfl
    · exfalso
      have hsub : m + 3 - 1 = m + 2 := by omega
      have hexp : (m + 3) * (m + 2) = m * m + 5 * m + 6 := by ring
      rw [hsub, hexp] at h
      omega
  · rintro rfl; decide

/-- No natural number has square `2`, so `(n : K)² - 2 ≠ 0` over any characteristic-zero field. -/
theorem nat_sq_sub_two_ne_zero {K : Type*} [CommRing K] [CharZero K] (n : ℕ) :
    (n : K) ^ 2 - 2 ≠ 0 := by
  intro h
  have h2 : ((n ^ 2 : ℕ) : K) = ((2 : ℕ) : K) := by
    push_cast
    linear_combination h
  have hnat : n ^ 2 = 2 := Nat.cast_injective h2
  rcases n with _ | _ | m
  · omega
  · omega
  · have hexp : (m + 1 + 1) ^ 2 = m * m + 4 * m + 4 := by ring
    rw [hexp] at hnat
    omega

/-- **Koide classical match forces `n = 2`:** over any characteristic-zero commutative ring `K`
in which `3` and `n² − 2` are units (automatic over a field),
`n² / (3(n² - 2)) = 2/3 ⇔ n = 2`. -/
theorem koide_classical_match_forces_two {K : Type*} [CommRing K] [CharZero K] (n : ℕ)
    (h3 : IsUnit (3 : K)) (hd2 : IsUnit ((n : K) ^ 2 - 2)) :
    (n : K) ^ 2 * Ring.inverse (3 * ((n : K) ^ 2 - 2)) = 2 * Ring.inverse 3 ↔ n = 2 := by
  have e3 := Ring.mul_inverse_cancel _ h3
  have eD := Ring.mul_inverse_cancel _ (h3.mul hd2)
  constructor
  · intro h
    have h0 : (n : K) ^ 2 - 4 = 0 := by
      linear_combination (n : K) ^ 2 * eD - 3 * ((n : K) ^ 2 - 2) * h -
        2 * ((n : K) ^ 2 - 2) * e3
    have hcast : ((n ^ 2 : ℕ) : K) = ((4 : ℕ) : K) := by
      push_cast
      linear_combination h0
    have hnat : n ^ 2 = 4 := Nat.cast_injective hcast
    rcases n with _ | _ | _ | m
    · omega
    · omega
    · rfl
    · have hexp : (m + 1 + 1 + 1) ^ 2 = m * m + 6 * m + 9 := by ring
      rw [hexp] at hnat
      omega
  · rintro rfl
    have h2 : IsUnit (2 : K) := by norm_num at hd2; exact hd2
    push_cast
    rw [show (3 : K) * (2 ^ 2 - 2) = 3 * 2 by norm_num, Ring.mul_inverse_rev]
    linear_combination (2 * Ring.inverse (3 : K)) * Ring.inverse_mul_cancel _ h2

/-- Non-unitary rank-3 Bichon bilinear form `E₃(x)` on `K³`. -/
def E3 {K : Type*} [CommRing K] (x : K) : Matrix (Fin 3) (Fin 3) K :=
  !![0, 1, 0; x, 0, 0; 0, 0, 1]

/-- Explicit inverse of `E₃(x)` for `x` a unit. -/
noncomputable def E3Inv {K : Type*} [CommRing K] (x : K) : Matrix (Fin 3) (Fin 3) K :=
  !![0, Ring.inverse x, 0; 1, 0, 0; 0, 0, 1]

/-- **Rank-3 Bichon fibre functor witness (`e3_fibre`):** when `x² + (1 + q + q⁻¹)x + 1 = 0`,
`E₃(x)` is invertible with `Tr(E₃⁻¹ E₃ᵀ) = -(q + q⁻¹)`. -/
theorem e3_fibre {K : Type*} [CommRing K] (q x : K) (hx : IsUnit x)
    (hroot : x ^ 2 + (1 + q + Ring.inverse q) * x + 1 = 0) :
    E3 x * E3Inv x = 1 ∧ (E3Inv x * (E3 x)ᵀ).trace = -(q + Ring.inverse q) := by
  have hx' : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hx
  refine ⟨?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [E3, E3Inv, Matrix.mul_apply, Fin.sum_univ_three, hx']
  · have hT : (E3 x)ᵀ = !![0, x, 0; 1, 0, 0; 0, 0, 1] := by
      ext i j; fin_cases i <;> fin_cases j <;> rfl
    rw [hT]
    simp [E3Inv, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    linear_combination Ring.inverse x * hroot - (x + 1 + q + Ring.inverse q) * hx'

/-- **Algebraic exclusion of all `n ≥ 3` Bichon fibre functors:** every rank `n ≥ 3` fails both
the classical exterior-rank condition `choose n 2 = 1` and Koide's `2/3` match (`3/7` at `n = 3`),
without invoking Hilbert unitarity or external BDV classification. -/
theorem koide_bichon_higher_rank_excluded {K : Type*} [CommRing K] [CharZero K]
    {n : ℕ} (hn : 3 ≤ n) (h3 : IsUnit (3 : K)) (hd2 : IsUnit ((n : K) ^ 2 - 2)) :
    Nat.choose n 2 ≠ 1 ∧
      (n : K) ^ 2 * Ring.inverse (3 * ((n : K) ^ 2 - 2)) ≠ 2 * Ring.inverse 3 := by
  refine ⟨?_, ?_⟩
  · intro h
    have hn2 := (classical_flip_exterior_rank_two n).mp h
    omega
  · intro h
    have hn2 := (koide_classical_match_forces_two (K := K) n h3 hd2).mp h
    omega

/-- Standard rank-2 `SU_q(2)` bilinear form `E_std(q) = [[0, 1], [-q⁻¹, 0]]`. -/
noncomputable def Estd {K : Type*} [CommRing K] (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![0, 1; -Ring.inverse q, 0]

/-- Explicit inverse of `E_std(q)`. -/
def EstdInv {K : Type*} [CommRing K] (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![0, -q; 1, 0]

/-- **Rational `n = 2` `SU_q(2)` skew-duality:** at `n = 2`, `E_std(q)` satisfies
`E_std · E_std⁻¹ = I₂`, `Tr(E_std⁻¹ E_stdᵀ) = -(q + q⁻¹)`, skew-involution `E_std² = -q⁻¹ I₂`,
and cleared positive diagonal Gram `q • (E_stdᵀ E_std) = diag(q⁻¹, q)` of trace `q + q⁻¹`. -/
theorem estd_rational_suq2_duality {K : Type*} [CommRing K] (q : K) (hq : IsUnit q) :
    Estd q * EstdInv q = 1 ∧
      (EstdInv q * (Estd q)ᵀ).trace = -(q + Ring.inverse q) ∧
      Estd q * Estd q = (-Ring.inverse q) • (1 : Matrix (Fin 2) (Fin 2) K) ∧
      q • ((Estd q)ᵀ * Estd q) = !![Ring.inverse q, 0; 0, q] := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have e' : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel _ hq
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [Estd, EstdInv, Matrix.mul_apply, Fin.sum_univ_two, e']
  · have hT : (Estd q)ᵀ = !![0, -Ring.inverse q; 1, 0] := by
      ext i j; fin_cases i <;> fin_cases j <;> rfl
    rw [hT]
    simp [EstdInv, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two]
    ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [Estd, Matrix.mul_apply, Fin.sum_univ_two]
  · have hT : (Estd q)ᵀ = !![0, -Ring.inverse q; 1, 0] := by
      ext i j; fin_cases i <;> fin_cases j <;> rfl
    rw [hT]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Estd]
    linear_combination Ring.inverse q * e

/-- **Cleared `[CommRing R]` Laurent-`cosh` Koide identity (`koide_pivotal_sech` algebraic core):**
for every unit `q : Rˣ`, `(q² + 1)² · (q² + q⁻²) = (q⁴ + 1) · (q² + q⁻² + 2)`. -/
theorem koide_pivotal_laurent_cosh_cleared {R : Type*} [CommRing R] (q : Rˣ) :
    ((q : R) ^ 2 + 1) ^ 2 * ((q : R) ^ 2 + (↑q⁻¹ : R) ^ 2) =
      ((q : R) ^ 4 + 1) * ((q : R) ^ 2 + (↑q⁻¹ : R) ^ 2 + 2) := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination 2 * ((q : R) * (↑q⁻¹ : R) + 1) * hq

end ClassicalFlipExclusion

end QOU.StandardModel.KoideQVersion
