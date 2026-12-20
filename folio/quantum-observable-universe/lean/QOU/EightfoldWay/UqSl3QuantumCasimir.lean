import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# `U_q(sl₃)` relations and the first-node `sl₂` Casimir (candidate, scope (a), nothing wired)

`UqSl3Rel` packages the defining relations of `U_q(sl₃)` on eight elements of an `R`-algebra `A`
(`q qi : R`, `q * qi = 1`; `K₁⁻¹ = K1i`). The first-node Casimir
`h² F₁E₁ + q K₁ + qi K₁⁻¹` (`h = q - qi`) is proved to commute with `E₁`, `F₁`, `K₁`, `K₁⁻¹`
from the relations, by explicit relator multipliers. No measured value enters; no real numbers.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3Casimir

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

structure UqSl3Rel (q qi : R) (E1 E2 F1 F2 K1 K2 K1i K2i : A) : Prop where
  hq : q * qi = 1
  K1K1i : K1 * K1i = 1
  K1iK1 : K1i * K1 = 1
  K2K2i : K2 * K2i = 1
  K2iK2 : K2i * K2 = 1
  K1K2 : K1 * K2 = K2 * K1
  K1E1 : K1 * E1 = (q ^ 2) • (E1 * K1)
  K1E2 : K1 * E2 = qi • (E2 * K1)
  K2E1 : K2 * E1 = qi • (E1 * K2)
  K2E2 : K2 * E2 = (q ^ 2) • (E2 * K2)
  K1F1 : K1 * F1 = (qi ^ 2) • (F1 * K1)
  K1F2 : K1 * F2 = q • (F2 * K1)
  K2F1 : K2 * F1 = q • (F1 * K2)
  K2F2 : K2 * F2 = (qi ^ 2) • (F2 * K2)
  EF11 : (q - qi) • (E1 * F1 - F1 * E1) = K1 - K1i
  EF22 : (q - qi) • (E2 * F2 - F2 * E2) = K2 - K2i
  EF12 : (q - qi) • (E1 * F2 - F2 * E1) = 0
  EF21 : (q - qi) • (E2 * F1 - F1 * E2) = 0
  serreE12 : E1 * E1 * E2 - (q + qi) • (E1 * E2 * E1) + E2 * E1 * E1 = 0
  serreE21 : E2 * E2 * E1 - (q + qi) • (E2 * E1 * E2) + E1 * E2 * E2 = 0
  serreF12 : F1 * F1 * F2 - (q + qi) • (F1 * F2 * F1) + F2 * F1 * F1 = 0
  serreF21 : F2 * F2 * F1 - (q + qi) • (F2 * F1 * F2) + F1 * F2 * F2 = 0

variable {q qi : R} {E1 E2 F1 F2 K1 K2 K1i K2i : A}

section sl2
variable (r : UqSl3Rel q qi E1 E2 F1 F2 K1 K2 K1i K2i)
include r

theorem hq2 : qi ^ 2 * q ^ 2 = 1 := by
  have := r.hq
  calc qi ^ 2 * q ^ 2 = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [this]; simp

/-- `E₁ K₁ = qi² K₁ E₁`. -/
theorem E1_K1 : E1 * K1 = (qi ^ 2) • (K1 * E1) := by
  rw [r.K1E1, smul_smul, hq2 r, one_smul]

/-- `F₁ K₁ = q² K₁ F₁`. -/
theorem F1_K1 : F1 * K1 = (q ^ 2) • (K1 * F1) := by
  rw [r.K1F1, smul_smul, mul_comm, hq2 r, one_smul]

/-- `K₁⁻¹ E₁ = qi² E₁ K₁⁻¹`. -/
theorem K1i_E1 : K1i * E1 = (qi ^ 2) • (E1 * K1i) := by
  calc K1i * E1 = K1i * E1 * (K1 * K1i) := by rw [r.K1K1i, mul_one]
    _ = K1i * (E1 * K1) * K1i := by simp only [mul_assoc]
    _ = K1i * ((qi ^ 2) • (K1 * E1)) * K1i := by rw [E1_K1 r]
    _ = (qi ^ 2) • ((K1i * K1) * E1 * K1i) := by
        simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = (qi ^ 2) • (E1 * K1i) := by rw [r.K1iK1, one_mul]

/-- `K₁⁻¹ F₁ = q² F₁ K₁⁻¹`. -/
theorem K1i_F1 : K1i * F1 = (q ^ 2) • (F1 * K1i) := by
  calc K1i * F1 = K1i * F1 * (K1 * K1i) := by rw [r.K1K1i, mul_one]
    _ = K1i * (F1 * K1) * K1i := by simp only [mul_assoc]
    _ = K1i * ((q ^ 2) • (K1 * F1)) * K1i := by rw [F1_K1 r]
    _ = (q ^ 2) • ((K1i * K1) * F1 * K1i) := by
        simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = (q ^ 2) • (F1 * K1i) := by rw [r.K1iK1, one_mul]

/-- The first-node Casimir, numerator form: `h² F₁E₁ + q K₁ + qi K₁⁻¹`, `h = q - qi`. -/
def casimir1 (q qi : R) (E1 F1 K1 K1i : A) : A :=
  ((q - qi) ^ 2) • (F1 * E1) + q • K1 + qi • K1i

theorem casimir1_comm_E1 :
    casimir1 q qi E1 F1 K1 K1i * E1 = E1 * casimir1 q qi E1 F1 K1 K1i := by
  have hX := r.EF11
  have e1 : ((q - qi) ^ 2) • (F1 * E1 * E1) - ((q - qi) ^ 2) • (E1 * F1 * E1)
      = -((q - qi) • ((K1 - K1i) * E1)) := by
    rw [← hX]
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_sub, smul_smul, mul_assoc]
    module
  have hK := r.K1E1
  have hKi := K1i_E1 r
  have key : casimir1 q qi E1 F1 K1 K1i * E1 - E1 * casimir1 q qi E1 F1 K1 K1i
      = (((q - qi) ^ 2) • (F1 * E1 * E1) - ((q - qi) ^ 2) • (E1 * F1 * E1))
        + q • (K1 * E1 - E1 * K1) + qi • (K1i * E1 - E1 * K1i) := by
    unfold casimir1
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_sub,
      smul_add, smul_smul, mul_assoc]
    module
  rw [e1] at key
  have hq := r.hq
  have : casimir1 q qi E1 F1 K1 K1i * E1 - E1 * casimir1 q qi E1 F1 K1 K1i = 0 := by
    rw [key]
    simp only [sub_mul, smul_sub, smul_mul_assoc]
    rw [hK, hKi]
    simp only [smul_sub, smul_smul]
    match_scalars
    · linear_combination q * hq
    · linear_combination qi * hq
  exact sub_eq_zero.mp this

theorem casimir1_comm_K1 :
    casimir1 q qi E1 F1 K1 K1i * K1 = K1 * casimir1 q qi E1 F1 K1 K1i := by
  have h1 : K1 * (F1 * E1) = F1 * E1 * K1 := by
    calc K1 * (F1 * E1) = (K1 * F1) * E1 := by rw [mul_assoc]
      _ = (qi ^ 2) • (F1 * (K1 * E1)) := by rw [r.K1F1, smul_mul_assoc, mul_assoc]
      _ = (qi ^ 2) • (F1 * ((q ^ 2) • (E1 * K1))) := by rw [r.K1E1]
      _ = F1 * E1 * K1 := by
          rw [mul_smul_comm, smul_smul, hq2 r, one_smul, mul_assoc]
  have h2 : K1i * K1 = K1 * K1i := by rw [r.K1iK1, r.K1K1i]
  unfold casimir1
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc]
  rw [← mul_assoc F1 E1 K1, ← h1, ← mul_assoc, h2]

end sl2


section twistedHelpers


theorem swap_rel {K Y : A} {s si : R} (h : K * Y = s • (Y * K)) (hs : si * s = 1) :
    Y * K = si • (K * Y) := by
  rw [h, smul_smul, hs, one_smul]

theorem inv_conj {K Ki Y : A} {s si : R} (h1 : K * Ki = 1) (h2 : Ki * K = 1)
    (h : K * Y = s • (Y * K)) (hs : si * s = 1) : Ki * Y = si • (Y * Ki) := by
  calc Ki * Y = Ki * Y * (K * Ki) := by rw [h1, mul_one]
    _ = Ki * (Y * K) * Ki := by simp only [mul_assoc]
    _ = Ki * (si • (K * Y)) * Ki := by rw [swap_rel h hs]
    _ = si • (Ki * K * Y * Ki) := by
        simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = si • (Y * Ki) := by rw [h2, one_mul]

theorem comm_inv_right {a b bi : A} (h : a * b = b * a) (h1 : b * bi = 1) (h2 : bi * b = 1) :
    a * bi = bi * a := by
  calc a * bi = bi * b * a * bi := by rw [h2, one_mul]
    _ = bi * (b * a) * bi := by simp only [mul_assoc]
    _ = bi * (a * b) * bi := by rw [h]
    _ = bi * a * (b * bi) := by simp only [mul_assoc]
    _ = bi * a := by rw [h1, mul_one]

/-- Candidate quadratic twisted-central element (root-lattice part). -/
def casE12 (q qi : R) (E1 E2 : A) : A := E1 * E2 - qi • (E2 * E1)
def casF12 (q qi : R) (F1 F2 : A) : A := F1 * F2 - q • (F2 * F1)

def casX (q qi : R) (E1 E2 F1 F2 K1 K2 K1i K2i : A) : A :=
  1 + (qi ^ 2) • (K1i * K1i) + (qi ^ 4) • (K1i * K1i * K2i * K2i)
    + ((q - qi) ^ 2 * qi) • (F1 * E1 * K1i)
    + ((q - qi) ^ 2 * qi ^ 3) • (F2 * E2 * K1i * K1i * K2i)
    - ((q - qi) ^ 2 * qi ^ 2) • (casF12 q qi F1 F2 * casE12 q qi E1 E2 * K1i * K2i)

end twistedHelpers

section twisted
variable (r : UqSl3Rel q qi E1 E2 F1 F2 K1 K2 K1i K2i)
include r

theorem K2_K1i : K2 * K1i = K1i * K2 := comm_inv_right r.K1K2.symm r.K1K1i r.K1iK1

theorem K2i_K1 : K2i * K1 = K1 * K2i :=
  (comm_inv_right r.K1K2 r.K2K2i r.K2iK2).symm

theorem K2i_K1i : K2i * K1i = K1i * K2i :=
  (comm_inv_right (K2_K1i r).symm r.K2K2i r.K2iK2).symm


theorem rel_EF_0_0 : (q - qi) • (E1 * F1 - F1 * E1) = (K1 - K1i) := by
  exact r.EF11

theorem z_EF_0_0 (L Rr : A) : L * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EF_0_0 r), mul_zero, zero_mul]

theorem rel_EF_0_1 : (q - qi) • (E1 * F2 - F2 * E1) = 0 := by
  exact r.EF12

theorem z_EF_0_1 (L Rr : A) : L * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EF_0_1 r), mul_zero, zero_mul]

theorem rel_EF_1_0 : (q - qi) • (E2 * F1 - F1 * E2) = 0 := by
  exact r.EF21

theorem z_EF_1_0 (L Rr : A) : L * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EF_1_0 r), mul_zero, zero_mul]

theorem rel_EF_1_1 : (q - qi) • (E2 * F2 - F2 * E2) = (K2 - K2i) := by
  exact r.EF22

theorem z_EF_1_1 (L Rr : A) : L * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EF_1_1 r), mul_zero, zero_mul]

theorem rel_EK_0_0 : E1 * K1 = ((qi ^ 2)) • (K1 * E1) := by
  exact swap_rel r.K1E1 (si := qi ^ 2) (by have := r.hq; grind)

theorem z_EK_0_0 (L Rr : A) : L * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EK_0_0 r), mul_zero, zero_mul]

theorem rel_EK_0_1 : E1 * K2 = ((q)) • (K2 * E1) := by
  exact swap_rel r.K2E1 (si := q) (by have := r.hq; grind)

theorem z_EK_0_1 (L Rr : A) : L * ((E1 * K2) - (((q)) • (K2 * E1))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EK_0_1 r), mul_zero, zero_mul]

theorem rel_EK_1_0 : E2 * K1 = ((q)) • (K1 * E2) := by
  exact swap_rel r.K1E2 (si := q) (by have := r.hq; grind)

theorem z_EK_1_0 (L Rr : A) : L * ((E2 * K1) - (((q)) • (K1 * E2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EK_1_0 r), mul_zero, zero_mul]

theorem rel_EK_1_1 : E2 * K2 = ((qi ^ 2)) • (K2 * E2) := by
  exact swap_rel r.K2E2 (si := qi ^ 2) (by have := r.hq; grind)

theorem z_EK_1_1 (L Rr : A) : L * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EK_1_1 r), mul_zero, zero_mul]

theorem rel_EL_0_0 : E1 * K1i = ((q ^ 2)) • (K1i * E1) := by
  exact swap_rel (inv_conj r.K1K1i r.K1iK1 r.K1E1 (si := qi ^ 2) (by have := r.hq; grind)) (si := q ^ 2) (by have := r.hq; grind)

theorem z_EL_0_0 (L Rr : A) : L * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EL_0_0 r), mul_zero, zero_mul]

theorem rel_EL_0_1 : E1 * K2i = ((qi)) • (K2i * E1) := by
  exact swap_rel (inv_conj r.K2K2i r.K2iK2 r.K2E1 (si := q) (by have := r.hq; grind)) (si := qi) (by have := r.hq; grind)

theorem z_EL_0_1 (L Rr : A) : L * ((E1 * K2i) - (((qi)) • (K2i * E1))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EL_0_1 r), mul_zero, zero_mul]

theorem rel_EL_1_0 : E2 * K1i = ((qi)) • (K1i * E2) := by
  exact swap_rel (inv_conj r.K1K1i r.K1iK1 r.K1E2 (si := q) (by have := r.hq; grind)) (si := qi) (by have := r.hq; grind)

theorem z_EL_1_0 (L Rr : A) : L * ((E2 * K1i) - (((qi)) • (K1i * E2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EL_1_0 r), mul_zero, zero_mul]

theorem rel_EL_1_1 : E2 * K2i = ((q ^ 2)) • (K2i * E2) := by
  exact swap_rel (inv_conj r.K2K2i r.K2iK2 r.K2E2 (si := qi ^ 2) (by have := r.hq; grind)) (si := q ^ 2) (by have := r.hq; grind)

theorem z_EL_1_1 (L Rr : A) : L * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_EL_1_1 r), mul_zero, zero_mul]

theorem rel_KF_0_0 : K1 * F1 = ((qi ^ 2)) • (F1 * K1) := by
  exact r.K1F1

theorem z_KF_0_0 (L Rr : A) : L * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_KF_0_0 r), mul_zero, zero_mul]

theorem rel_KF_0_1 : K1 * F2 = ((q)) • (F2 * K1) := by
  exact r.K1F2

theorem z_KF_0_1 (L Rr : A) : L * ((K1 * F2) - (((q)) • (F2 * K1))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_KF_0_1 r), mul_zero, zero_mul]

theorem rel_KF_1_0 : K2 * F1 = ((q)) • (F1 * K2) := by
  exact r.K2F1

theorem z_KF_1_0 (L Rr : A) : L * ((K2 * F1) - (((q)) • (F1 * K2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_KF_1_0 r), mul_zero, zero_mul]

theorem rel_KF_1_1 : K2 * F2 = ((qi ^ 2)) • (F2 * K2) := by
  exact r.K2F2

theorem z_KF_1_1 (L Rr : A) : L * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_KF_1_1 r), mul_zero, zero_mul]

theorem rel_KL_0 : K1 * K1i = ((1 : A)) := by
  exact r.K1K1i

theorem z_KL_0 (L Rr : A) : L * ((K1 * K1i) - (((1 : A)))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_KL_0 r), mul_zero, zero_mul]

theorem rel_KL_1 : K2 * K2i = ((1 : A)) := by
  exact r.K2K2i

theorem z_KL_1 (L Rr : A) : L * ((K2 * K2i) - (((1 : A)))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_KL_1 r), mul_zero, zero_mul]

theorem rel_LF_0_0 : K1i * F1 = ((q ^ 2)) • (F1 * K1i) := by
  exact inv_conj r.K1K1i r.K1iK1 r.K1F1 (si := q ^ 2) (by have := r.hq; grind)

theorem z_LF_0_0 (L Rr : A) : L * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_LF_0_0 r), mul_zero, zero_mul]

theorem rel_LF_0_1 : K1i * F2 = ((qi)) • (F2 * K1i) := by
  exact inv_conj r.K1K1i r.K1iK1 r.K1F2 (si := qi) (by have := r.hq; grind)

theorem z_LF_0_1 (L Rr : A) : L * ((K1i * F2) - (((qi)) • (F2 * K1i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_LF_0_1 r), mul_zero, zero_mul]

theorem rel_LF_1_0 : K2i * F1 = ((qi)) • (F1 * K2i) := by
  exact inv_conj r.K2K2i r.K2iK2 r.K2F1 (si := qi) (by have := r.hq; grind)

theorem z_LF_1_0 (L Rr : A) : L * ((K2i * F1) - (((qi)) • (F1 * K2i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_LF_1_0 r), mul_zero, zero_mul]

theorem rel_LF_1_1 : K2i * F2 = ((q ^ 2)) • (F2 * K2i) := by
  exact inv_conj r.K2K2i r.K2iK2 r.K2F2 (si := q ^ 2) (by have := r.hq; grind)

theorem z_LF_1_1 (L Rr : A) : L * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_LF_1_1 r), mul_zero, zero_mul]

theorem rel_LK_0 : K1i * K1 = ((1 : A)) := by
  exact r.K1iK1

theorem z_LK_0 (L Rr : A) : L * ((K1i * K1) - (((1 : A)))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_LK_0 r), mul_zero, zero_mul]

theorem rel_LK_1 : K2i * K2 = ((1 : A)) := by
  exact r.K2iK2

theorem z_LK_1 (L Rr : A) : L * ((K2i * K2) - (((1 : A)))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_LK_1 r), mul_zero, zero_mul]

theorem rel_SE_1_2 : E2 * E2 * E1 = ((qi + q)) • (E2 * E1 * E2) + (((-1 : R))) • (E1 * E2 * E2) := by
  exact by linear_combination (norm := module) r.serreE21

theorem z_SE_1_2 (L Rr : A) : L * ((E2 * E2 * E1) - (((qi + q)) • (E2 * E1 * E2) + (((-1 : R))) • (E1 * E2 * E2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_SE_1_2 r), mul_zero, zero_mul]

theorem rel_SE_2_1 : E2 * E1 * E1 = ((qi + q)) • (E1 * E2 * E1) + (((-1 : R))) • (E1 * E1 * E2) := by
  exact by linear_combination (norm := module) r.serreE12

theorem z_SE_2_1 (L Rr : A) : L * ((E2 * E1 * E1) - (((qi + q)) • (E1 * E2 * E1) + (((-1 : R))) • (E1 * E1 * E2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_SE_2_1 r), mul_zero, zero_mul]

theorem rel_SF_1_2 : F2 * F2 * F1 = ((qi + q)) • (F2 * F1 * F2) + (((-1 : R))) • (F1 * F2 * F2) := by
  exact by linear_combination (norm := module) r.serreF21

theorem z_SF_1_2 (L Rr : A) : L * ((F2 * F2 * F1) - (((qi + q)) • (F2 * F1 * F2) + (((-1 : R))) • (F1 * F2 * F2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_SF_1_2 r), mul_zero, zero_mul]

theorem rel_SF_2_1 : F2 * F1 * F1 = ((qi + q)) • (F1 * F2 * F1) + (((-1 : R))) • (F1 * F1 * F2) := by
  exact by linear_combination (norm := module) r.serreF12

theorem z_SF_2_1 (L Rr : A) : L * ((F2 * F1 * F1) - (((qi + q)) • (F1 * F2 * F1) + (((-1 : R))) • (F1 * F1 * F2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_SF_2_1 r), mul_zero, zero_mul]

theorem rel_comm_4_3 : K2 * K1i = (K1i * K2) := by
  exact K2_K1i r

theorem z_comm_4_3 (L Rr : A) : L * ((K2 * K1i) - ((K1i * K2))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_comm_4_3 r), mul_zero, zero_mul]

theorem rel_comm_5_2 : K2i * K1 = (K1 * K2i) := by
  exact K2i_K1 r

theorem z_comm_5_2 (L Rr : A) : L * ((K2i * K1) - ((K1 * K2i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_comm_5_2 r), mul_zero, zero_mul]

theorem rel_comm_5_3 : K2i * K1i = (K1i * K2i) := by
  exact K2i_K1i r

theorem z_comm_5_3 (L Rr : A) : L * ((K2i * K1i) - ((K1i * K2i))) * Rr = 0 := by
  rw [sub_eq_zero.2 (rel_comm_5_3 r), mul_zero, zero_mul]

set_option maxHeartbeats 8000000 in
theorem casX_E1 : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * E1 = (qi ^ 2) • (E1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i) := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * E1 - (qi ^ 2) • (E1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i)
      = ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E1) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1i) +
      (((-1 : R) * qi ^ 6)) • ((1 : A) * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1i * K2i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E1 * K1i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • ((1 : A) * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2 * K1i * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * F2 * E1 * E2 * K1i * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • ((1 : A) * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * F2 * E2 * E1 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * F1 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E1) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * E1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • (F1 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • (F1 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2 * E1 * K1i * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 6 + qi ^ 4)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • (F2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1) +
      (((-1 : R) * qi ^ 2)) • (K1i * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * ((K1 * K1i) - (((1 : A)))) * E1) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * E1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F1 * F2 * E1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * E1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * F1 * E1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E1) +
      (((-1 : R) * qi ^ 3)) • (K1i * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F1 * F2 * E1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * F1 * E1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * ((E2 * E1 * E1) - (((qi + q)) • (E1 * E2 * E1) + (((-1 : R))) • (E1 * E1 * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * ((E2 * E1 * E1) - (((qi + q)) • (E1 * E2 * E1) + (((-1 : R))) • (E1 * E1 * E2))) * (1 : A)) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * K1i * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1 * E2 * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E1 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * E1 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * E1 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * E1 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * E1 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * K1i * E1 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * K1i * E1 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1 * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E1) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1i) +
      (((-1 : R) * qi ^ 6)) • ((1 : A) * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1i * K2i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E1 * K1i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • ((1 : A) * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2 * K1i * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * F2 * E1 * E2 * K1i * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • ((1 : A) * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * F2 * E2 * E1 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * F1 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E1) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * E1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • (F1 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • (F1 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2 * E1 * K1i * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 6 + qi ^ 4)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • (F2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1) +
      (((-1 : R) * qi ^ 2)) • (K1i * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * ((K1 * K1i) - (((1 : A)))) * E1) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * E1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F1 * F2 * E1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * E1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * F1 * E1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E1) +
      (((-1 : R) * qi ^ 3)) • (K1i * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F1 * F2 * E1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * F1 * E1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * ((E2 * E1 * E1) - (((qi + q)) • (E1 * E2 * E1) + (((-1 : R))) • (E1 * E1 * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * ((E2 * E1 * E1) - (((qi + q)) • (E1 * E2 * E1) + (((-1 : R))) • (E1 * E1 * E2))) * (1 : A)) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * K1i * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E1 * E2 * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E1 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * E1 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * E1 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * E1 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * E1 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * K1i * E1 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * K1i * E1 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E1 * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E1) = 0 := by
    simp only [z_EF_0_0 r, z_EF_0_1 r, z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_KF_0_1 r, z_KL_0 r, z_LF_0_1 r, z_SE_2_1 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

set_option maxHeartbeats 8000000 in
theorem casX_E2 : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * E2 = E2 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * E2 - E2 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      = ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E2) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K2i) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1 * K1i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E2 * K1i * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • ((1 : A) * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * F2 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * F2 * E2 * E1 * K1i * K2i) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * F1 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • ((1 : A) * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E2) +
      (((-1 : R) * qi ^ 3)) • (K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5)) • (K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • (F1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 2 + (-1 : R))) • (F2 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1 * E2 * K1i * K2i) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • (F2 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6)) • (K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K1i * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3)) • ((1 : A) * ((K2 * K1i) - ((K1i * K2))) * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * ((K2i * K1i) - ((K1i * K2i))) * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * K2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E2 * E2 * E1) - (((qi + q)) • (E2 * E1 * E2) + (((-1 : R))) • (E1 * E2 * E2))) * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * K2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E2 * E2 * E1) - (((qi + q)) • (E2 * E1 * E2) + (((-1 : R))) • (E1 * E2 * E2))) * K1i * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((-1 : R) * qi ^ 4)) • (K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3)) • (K1i * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • (K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + qi ^ 4 + qi ^ 2 + (-1 : R))) • (F1 * F2 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E1 * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E1 * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • (K1i * ((K2 * K1i) - ((K1i * K2))) * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + qi ^ 4)) • (K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * ((K2 * K1i) - ((K1i * K2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 7 + qi ^ 5 + qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((K2 * K1i) - ((K1i * K2))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4 + (-1 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K2i) +
      (((-1 : R) * qi ^ 9 + (2 : R) * qi ^ 7 + (-1 : R) * qi ^ 5)) • (F2 * K1i * K1i * E2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • (K1i * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 6 + qi ^ 4)) • (K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * K1i * K2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + qi ^ 3 + qi + (-1 : R) * q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * K1i * K2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2 + (-1 : R) + q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E2 * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (K1i * K1i * ((K2 * K2i) - (((1 : A)))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * K1i * K2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6 + qi ^ 4 + qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * E1 * E2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * E1 * E2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E1 * E2) +
      (((-1 : R) * qi ^ 4 + qi ^ 2 + (1 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E2 * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      ((qi ^ 3 + (-1 : R) * qi + (-1 : R) * q + q ^ 3)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      (((-1 : R) * qi ^ 5 + qi ^ 3 + qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2 + (-1 : R) + q ^ 2)) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * E2) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K2i) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1 * K1i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E2 * K1i * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • ((1 : A) * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * F2 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • ((1 : A) * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * F2 * E2 * E1 * K1i * K2i) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * F1 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • ((1 : A) * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * E2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * E2) +
      (((-1 : R) * qi ^ 3)) • (K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5)) • (K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • (F1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 2 + (-1 : R))) • (F2 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1 * E2 * K1i * K2i) +
      ((qi ^ 2 + (-1 : R))) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • (F2 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + qi)) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6)) • (K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K1i * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3)) • ((1 : A) * ((K2 * K1i) - ((K1i * K2))) * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • ((1 : A) * ((K2i * K1i) - ((K1i * K2i))) * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * K2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E2 * E2 * E1) - (((qi + q)) • (E2 * E1 * E2) + (((-1 : R))) • (E1 * E2 * E2))) * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * K2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E2 * E2 * E1) - (((qi + q)) • (E2 * E1 * E2) + (((-1 : R))) • (E1 * E2 * E2))) * K1i * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((-1 : R) * qi ^ 4)) • (K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3)) • (K1i * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 5 + qi ^ 3)) • (K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + qi ^ 4 + qi ^ 2 + (-1 : R))) • (F1 * F2 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E1 * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * E2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E1 * E2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • (K1i * ((K2 * K1i) - ((K1i * K2))) * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + qi ^ 4)) • (K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * ((K2 * K1i) - ((K1i * K2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 7 + qi ^ 5 + qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((K2 * K1i) - ((K1i * K2))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4 + (-1 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E2 * K2i) +
      (((-1 : R) * qi ^ 9 + (2 : R) * qi ^ 7 + (-1 : R) * qi ^ 5)) • (F2 * K1i * K1i * E2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 6 + (-1 : R) * qi ^ 4)) • (K1i * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 6 + qi ^ 4)) • (K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * K1i * K2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + qi ^ 3 + qi + (-1 : R) * q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * K1i * K2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2 + (-1 : R) + q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * E2 * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2)) • (K1i * K1i * ((K2 * K2i) - (((1 : A)))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * K1i * K2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6 + qi ^ 4 + qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * E1 * E2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * K1i * E2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * E1 * E2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E1 * E2) +
      (((-1 : R) * qi ^ 4 + qi ^ 2 + (1 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E2 * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      ((qi ^ 3 + (-1 : R) * qi + (-1 : R) * q + q ^ 3)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E2) +
      (((-1 : R) * qi ^ 5 + qi ^ 3 + qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2 + (-1 : R) + q ^ 2)) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * E2) = 0 := by
    simp only [z_EF_1_0 r, z_EF_1_1 r, z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_KF_1_0 r, z_KL_1 r, z_LF_1_0 r, z_SE_1_2 r, z_comm_4_3 r, z_comm_5_3 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

set_option maxHeartbeats 8000000 in
theorem casX_F1 : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * F1 = (q ^ 2) • (F1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i) := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * F1 - (q ^ 2) • (F1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i)
      = ((qi ^ 2)) • (K1i * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * (1 : A)) +
      ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * F1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((1 : R))) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K1i) +
      ((qi ^ 5)) • (K1i * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * K2i) +
      (((-1 : R) + q ^ 2)) • (F1 * K1i * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 6)) • (K1i * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E1) +
      (((-1 : R) + q ^ 2)) • (F1 * ((K1i * K1) - (((1 : A)))) * (1 : A)) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 4)) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * K2i * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F1) +
      ((q + (-2 : R) * q ^ 3 + q ^ 5)) • (F1 * F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * q ^ 2 + (2 : R) * q ^ 4 + (-1 : R) * q ^ 6)) • (F1 * F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * E1 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * E2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * (1 : A)) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * E1 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * E2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E2) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      ((qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E2) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      (((-1 : R) * qi + q)) • (F2 * F1 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K1i * K2i * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E2 * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • ((1 : A) * ((F2 * F1 * F1) - (((qi + q)) • (F1 * F2 * F1) + (((-1 : R))) • (F1 * F1 * F2))) * K1i * K2i * E1 * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • ((1 : A) * ((F2 * F1 * F1) - (((qi + q)) • (F1 * F2 * F1) + (((-1 : R))) • (F1 * F1 * F2))) * K1i * K2i * E2 * E1) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 2)) • (K1i * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * (1 : A)) +
      ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * F1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((1 : R))) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K1i) +
      ((qi ^ 5)) • (K1i * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * K2i) +
      (((-1 : R) + q ^ 2)) • (F1 * K1i * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 6)) • (K1i * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E1) +
      (((-1 : R) + q ^ 2)) • (F1 * ((K1i * K1) - (((1 : A)))) * (1 : A)) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 4)) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * K2i * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F1) +
      ((q + (-2 : R) * q ^ 3 + q ^ 5)) • (F1 * F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * q ^ 2 + (2 : R) * q ^ 4 + (-1 : R) * q ^ 6)) • (F1 * F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * E1 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * E2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * (1 : A)) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * E1 * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * E2 * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E2) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      ((qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E1 * F1 - F1 * E1)) - ((K1 - K1i))) * E2) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E2 * F1 - F1 * E2)) - (0)) * E1) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      (((-1 : R) * qi + q)) • (F2 * F1 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K1i * K2i * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * K2i * E2 * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • ((1 : A) * ((F2 * F1 * F1) - (((qi + q)) • (F1 * F2 * F1) + (((-1 : R))) • (F1 * F1 * F2))) * K1i * K2i * E1 * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • ((1 : A) * ((F2 * F1 * F1) - (((qi + q)) • (F1 * F2 * F1) + (((-1 : R))) • (F1 * F1 * F2))) * K1i * K2i * E2 * E1) = 0 := by
    simp only [z_EF_0_0 r, z_EF_1_0 r, z_EK_1_0 r, z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_LF_0_0 r, z_LF_1_0 r, z_LK_0 r, z_SF_2_1 r, z_comm_5_3 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

set_option maxHeartbeats 8000000 in
theorem casX_F2 : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * F2 = F2 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * F2 - F2 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      = ((qi ^ 2)) • (K1i * ((K1i * F2) - (((qi)) • (F2 * K1i))) * (1 : A)) +
      ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * F2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * F2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((F2 * F2 * F1) - (((qi + q)) • (F2 * F1 * F2) + (((-1 : R))) • (F1 * F2 * F2))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((F2 * F2 * F1) - (((qi + q)) • (F2 * F1 * F2) + (((-1 : R))) • (F1 * F2 * F2))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 3)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K1i) +
      ((qi ^ 2)) • (K1i * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * K2i) +
      (((-1 : R) + q ^ 2)) • (F1 * K1i * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F2) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2 + (1 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((1 : R))) • (K1i * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E1) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F2) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + qi ^ 3 + qi + (-1 : R) * q)) • (F2 * F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 3 + (-1 : R) * qi + (-1 : R) * q + q ^ 3)) • (F2 * F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * K2i * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + qi + q + (-1 : R) * q ^ 3)) • (F2 * F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2 + (-1 : R) + q ^ 2)) • (F2 * F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * ((K2i * K2) - (((1 : A)))) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * E1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * E2 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * (1 : A)) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * E1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * E2 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * (1 : A)) +
      (((-1 : R) * qi + q + q ^ 3 + (-1 : R) * q ^ 5)) • (F2 * F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * K1i * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      (((-1 : R) * qi + q)) • (F1 * F2 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E1) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      (((1 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K1i * K2i * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E1 * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((K2i * K2) - (((1 : A)))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * E1) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E1 * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((K2i * K2) - (((1 : A)))) * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * E1) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * F2 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E1 * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E2 * E1) +
      ((q + (-2 : R) * q ^ 3 + q ^ 5)) • (F2 * F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E1 * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E2 * E1) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 2)) • (K1i * ((K1i * F2) - (((qi)) • (F2 * K1i))) * (1 : A)) +
      ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * F2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * F2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * F2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((F2 * F2 * F1) - (((qi + q)) • (F2 * F1 * F2) + (((-1 : R))) • (F1 * F2 * F2))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((F2 * F2 * F1) - (((qi + q)) • (F2 * F1 * F2) + (((-1 : R))) • (F1 * F2 * F2))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 3)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K1i) +
      ((qi ^ 2)) • (K1i * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * K2i) +
      (((-1 : R) + q ^ 2)) • (F1 * K1i * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * F2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * F2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * F2) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2 + (1 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((1 : R))) • (K1i * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E1) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * F2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * F2) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + qi ^ 3 + qi + (-1 : R) * q)) • (F2 * F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 3 + (-1 : R) * qi + (-1 : R) * q + q ^ 3)) • (F2 * F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * K2i * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * F2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * F2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + qi + q + (-1 : R) * q ^ 3)) • (F2 * F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-1 : R) * qi ^ 2 + (-1 : R) + q ^ 2)) • (F2 * F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2) +
      (((-1 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * ((K2i * K2) - (((1 : A)))) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * E1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * E2 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * (1 : A)) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * E1 * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * E2 * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * (1 : A)) +
      (((-1 : R) * qi + q + q ^ 3 + (-1 : R) * q ^ 5)) • (F2 * F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-1 : R) * qi ^ 3 + (-1 : R) * qi + q)) • (F2 * F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * K1i * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2) +
      ((qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      (((-1 : R) * qi + q)) • (F1 * F2 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E1) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E1 * F2 - F2 * E1)) - (0)) * E2) +
      (((-1 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      (((1 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * (((q - qi) • (E2 * F2 - F2 * E2)) - ((K2 - K2i))) * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K1i * K2i * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E1 * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((K2i * K2) - (((1 : A)))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * E1) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E1 * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((K2i * K2) - (((1 : A)))) * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * E1) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * F2 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E1 * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E2 * E1) +
      ((q + (-2 : R) * q ^ 3 + q ^ 5)) • (F2 * F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E1 * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * K2i * E2 * E1) = 0 := by
    simp only [z_EF_0_1 r, z_EF_1_1 r, z_EK_0_1 r, z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_LF_0_1 r, z_LF_1_1 r, z_LK_1 r, z_SF_1_2 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

set_option maxHeartbeats 8000000 in
theorem casX_K1 : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K1 = K1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K1 - K1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      = ((qi ^ 2)) • (K1i * ((K1i * K1) - (((1 : A)))) * (1 : A)) +
      ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * K1) - ((K1 * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((K1 * K1i) - (((1 : A)))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((K1 * K1i) - (((1 : A)))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 4)) • (K1i * K1i * ((K2i * K1) - ((K1 * K2i))) * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * K1i * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * K1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * ((K1 * F2) - (((q)) • (F2 * K1))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F1 * ((K1 * F2) - (((q)) • (F2 * K1))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 4)) • (K1i * ((K1i * K1) - (((1 : A)))) * K2i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((K1i * K1) - (((1 : A)))) * E1) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * ((K1 * K1i) - (((1 : A)))) * E1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * ((K1 * K1i) - (((1 : A)))) * E2 * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * K1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * K1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * K1i * K1i * ((K2i * K1) - ((K1 * K2i))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K1 * K1i) - (((1 : A)))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((K1 * K1i) - (((1 : A)))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K1 * K1i) - (((1 : A)))) * E1 * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((K1 * K1i) - (((1 : A)))) * E2 * E1 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * K1i * ((K1i * K1) - (((1 : A)))) * K2i * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * K2i * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * K2i * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((K2i * K1) - ((K1 * K2i))) * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * ((K2i * K1) - ((K1 * K2i))) * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * ((K2i * K1) - ((K1 * K2i))) * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * ((K2i * K1) - ((K1 * K2i))) * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((K1i * K1) - (((1 : A)))) * K2i * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K1i * K1) - (((1 : A)))) * K2i * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * ((K1i * K1) - (((1 : A)))) * K2i * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K1i * K1) - (((1 : A)))) * K2i * E2 * E1) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 2)) • (K1i * ((K1i * K1) - (((1 : A)))) * (1 : A)) +
      ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * K1) - ((K1 * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((K1 * K1i) - (((1 : A)))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((K1 * K1i) - (((1 : A)))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1 * F2) - (((q)) • (F2 * K1))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 4)) • (K1i * K1i * ((K2i * K1) - ((K1 * K2i))) * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * K1i * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * K1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * ((K1 * F2) - (((q)) • (F2 * K1))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F1 * ((K1 * F2) - (((q)) • (F2 * K1))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * ((K1 * F1) - (((qi ^ 2)) • (F1 * K1))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 4)) • (K1i * ((K1i * K1) - (((1 : A)))) * K2i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((K1i * K1) - (((1 : A)))) * E1) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * ((K1 * K1i) - (((1 : A)))) * E1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * ((K1 * K1i) - (((1 : A)))) * E2 * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * K1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * K1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * K1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * K1i * K1i * ((K2i * K1) - ((K1 * K2i))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K1) - (((q)) • (K1 * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K1 * K1i) - (((1 : A)))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((K1 * K1i) - (((1 : A)))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K1 * K1i) - (((1 : A)))) * E1 * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((K1 * K1i) - (((1 : A)))) * E2 * E1 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * K1i * ((K1i * K1) - (((1 : A)))) * K2i * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * K2i * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * K2i * ((E1 * K1) - (((qi ^ 2)) • (K1 * E1))) * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * K2i * ((E2 * K1) - (((q)) • (K1 * E2))) * E1) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((K2i * K1) - ((K1 * K2i))) * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * ((K2i * K1) - ((K1 * K2i))) * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * ((K2i * K1) - ((K1 * K2i))) * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * ((K2i * K1) - ((K1 * K2i))) * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((K1i * K1) - (((1 : A)))) * K2i * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K1i * K1) - (((1 : A)))) * K2i * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * ((K1i * K1) - (((1 : A)))) * K2i * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K1i * K1) - (((1 : A)))) * K2i * E2 * E1) = 0 := by
    simp only [z_EK_0_0 r, z_EK_1_0 r, z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_KF_0_0 r, z_KF_0_1 r, z_KL_0 r, z_LK_0 r, z_comm_5_2 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

set_option maxHeartbeats 8000000 in
theorem casX_K2 : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K2 = K2 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K2 - K2 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      = ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * K2) - (((1 : A)))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((K2 * K1i) - ((K1i * K2))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((K2 * K1i) - ((K1i * K2))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * K1i * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2) +
      (((-1 : R) * qi ^ 2)) • (K1i * ((K2 * K1i) - ((K1i * K2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((K2 * K1i) - ((K1i * K2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * ((K2 * F1) - (((q)) • (F1 * K2))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * ((K2 * F1) - (((q)) • (F1 * K2))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2) +
      (((-1 : R) * qi ^ 4)) • (K1i * K1i * ((K2 * K2i) - (((1 : A)))) * K2i) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * ((K2 * K1i) - ((K1i * K2))) * E1) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * ((K2 * K1i) - ((K1i * K2))) * E2 * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * K2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * K2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * K1i * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((K2i * K2) - (((1 : A)))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 9 + (2 : R) * qi ^ 7 + (-1 : R) * qi ^ 5)) • (F2 * K1i * ((K2 * K1i) - ((K1i * K2))) * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K2 * K1i) - ((K1i * K2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((K2 * K1i) - ((K1i * K2))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K2 * K1i) - ((K1i * K2))) * E1 * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((K2 * K1i) - ((K1i * K2))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K2i * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K2i * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * E1) +
      (((-1 : R) * qi ^ 9 + (2 : R) * qi ^ 7 + (-1 : R) * qi ^ 5)) • (F2 * K1i * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * K1i * K2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * K1i * K2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((K2i * K2) - (((1 : A)))) * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * ((K2i * K2) - (((1 : A)))) * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * ((K2i * K2) - (((1 : A)))) * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * ((K2i * K2) - (((1 : A)))) * E2 * E1) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((K2 * K2i) - (((1 : A)))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2 * K2i) - (((1 : A)))) * E1 * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * ((K2 * K2i) - (((1 : A)))) * E2 * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E1 * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E2 * E1) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * K2) - (((1 : A)))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((K2 * K1i) - ((K1i * K2))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((K2 * K1i) - ((K1i * K2))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2 * F1) - (((q)) • (F1 * K2))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * K1i * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2) +
      (((-1 : R) * qi ^ 2)) • (K1i * ((K2 * K1i) - ((K1i * K2))) * (1 : A)) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((K2 * K1i) - ((K1i * K2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * ((K2 * F2) - (((qi ^ 2)) • (F2 * K2))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * ((K2 * F1) - (((q)) • (F1 * K2))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * ((K2 * F1) - (((q)) • (F1 * K2))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2) +
      (((-1 : R) * qi ^ 4)) • (K1i * K1i * ((K2 * K2i) - (((1 : A)))) * K2i) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * ((K2 * K1i) - ((K1i * K2))) * E1) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * ((K2 * K1i) - ((K1i * K2))) * E2 * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * K2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * K2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * K1i * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F1 * F2 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * F1 * K2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((K2i * K2) - (((1 : A)))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K2) - (((q)) • (K2 * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 9 + (2 : R) * qi ^ 7 + (-1 : R) * qi ^ 5)) • (F2 * K1i * ((K2 * K1i) - ((K1i * K2))) * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * ((K2 * K1i) - ((K1i * K2))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((K2 * K1i) - ((K1i * K2))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * ((K2 * K1i) - ((K1i * K2))) * E1 * E2 * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((K2 * K1i) - ((K1i * K2))) * E2 * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K2i * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * K2i * ((E1 * K2) - (((q)) • (K2 * E1))) * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K2i * ((E2 * K2) - (((qi ^ 2)) • (K2 * E2))) * E1) +
      (((-1 : R) * qi ^ 9 + (2 : R) * qi ^ 7 + (-1 : R) * qi ^ 5)) • (F2 * K1i * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * K1i * K2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2 * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * K1i * K2 * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * ((K2i * K2) - (((1 : A)))) * E1 * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * ((K2i * K2) - (((1 : A)))) * E2 * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * ((K2i * K2) - (((1 : A)))) * E1 * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * ((K2i * K2) - (((1 : A)))) * E2 * E1) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((K2 * K2i) - (((1 : A)))) * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * F2 * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * F1 * K1i * K2 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * ((K2 * K2i) - (((1 : A)))) * E1 * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * ((K2 * K2i) - (((1 : A)))) * E2 * E1) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E1 * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * ((K2 * K2i) - (((1 : A)))) * E2 * E1) = 0 := by
    simp only [z_EK_0_1 r, z_EK_1_1 r, z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_KF_1_0 r, z_KF_1_1 r, z_KL_1 r, z_LK_1 r, z_comm_4_3 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

set_option maxHeartbeats 8000000 in
theorem casX_K1i : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K1i = K1i * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K1i - K1i * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      = ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * K1i) - ((K1i * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K1i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 4)) • (K1i * K1i * ((K2i * K1i) - ((K1i * K2i))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1i) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1i) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * K1i * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * K1i * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * q + (2 : R) * q ^ 3 + (-1 : R) * q ^ 5)) • (F2 * F1 * K1i * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 4)) • (K1i * K1i * K2i * ((K2i * K1i) - ((K1i * K2i))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K1i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K1i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K1i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K1i * F2) - (((qi)) • (F2 * K1i))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi ^ 4)) • (K1i * K1i * ((K2i * K1i) - ((K1i * K2i))) * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K1i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K1i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * ((K1i * F2) - (((qi)) • (F2 * K1i))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((K1i * F1) - (((q ^ 2)) • (F1 * K1i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K1i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K1i) +
      (((-1 : R) * qi ^ 7 + (2 : R) * qi ^ 5 + (-1 : R) * qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1i) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K1i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K1i) +
      (((-1 : R) * qi ^ 8 + (2 : R) * qi ^ 6 + (-1 : R) * qi ^ 4)) • (F2 * K1i * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * F2 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F2 * F1 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * K1i * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * q + (2 : R) * q ^ 3 + (-1 : R) * q ^ 5)) • (F2 * F1 * K1i * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1) = 0 := by
    simp only [z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_LF_0_0 r, z_LF_0_1 r, z_comm_5_3 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

set_option maxHeartbeats 8000000 in
theorem casX_K2i : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K2i = K2i * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i := by
  have hq := r.hq
  have key : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * K2i - K2i * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      = ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2i) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((K2i * K1i) - ((K1i * K2i))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((K2i * K1i) - ((K1i * K2i))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2i) +
      (((-1 : R) * qi ^ 2)) • (K1i * ((K2i * K1i) - ((K1i * K2i))) * (1 : A)) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((K2i * K1i) - ((K1i * K2i))) * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * ((K2i * K1i) - ((K1i * K2i))) * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * ((K2i * K1i) - ((K1i * K2i))) * E2 * K1i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2i) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1 * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2 * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1 * K2i) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * F2 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((q + (-2 : R) * q ^ 3 + q ^ 5)) • (F2 * F1 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * q + (2 : R) * q ^ 3 + (-1 : R) * q ^ 5)) • (F2 * F1 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) := by
    unfold casX casE12 casF12
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_add, smul_sub, mul_smul_comm,
      smul_mul_assoc, smul_smul, mul_assoc, mul_one, one_mul, mul_zero, zero_mul, sub_zero]
    match_scalars <;> grind
  have h0 : ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i * K2i) +
      (((-1 : R) * qi ^ 2)) • ((1 : A) * ((K2i * K1i) - ((K1i * K2i))) * K1i) +
      (((-1 : R) * qi ^ 4)) • ((1 : A) * ((K2i * K1i) - ((K1i * K2i))) * K1i * K2i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * K1i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * K1i * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * F2 * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • ((1 : A) * ((K2i * F1) - (((qi)) • (F1 * K2i))) * F2 * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • ((1 : A) * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * F1 * E1 * E2 * K1i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • ((1 : A) * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * F1 * E2 * E1 * K1i * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi ^ 6 + (-2 : R) * qi ^ 4 + qi ^ 2)) • (F2 * K1i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i * K2i) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F1 * F2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F2 * F1 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i * K2i) +
      (((-1 : R) * qi ^ 2)) • (K1i * ((K2i * K1i) - ((K1i * K2i))) * (1 : A)) +
      (((-1 : R) * qi ^ 4)) • (K1i * ((K2i * K1i) - ((K1i * K2i))) * K2i * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K1i * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E1 * E2 * K1i * K2i) +
      (((-1 : R) * qi ^ 6 + (2 : R) * qi ^ 4 + (-1 : R) * qi ^ 2)) • (F1 * ((K2i * F2) - (((q ^ 2)) • (F2 * K2i))) * E2 * E1 * K1i * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E1 * E2 * K1i * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * ((K2i * F1) - (((qi)) • (F1 * K2i))) * E2 * E1 * K1i * K2i) +
      ((qi ^ 7 + (-2 : R) * qi ^ 5 + qi ^ 3)) • (F2 * K1i * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * ((K2i * K1i) - ((K1i * K2i))) * E1) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * ((K2i * K1i) - ((K1i * K2i))) * E2 * K1i * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K2i * E1 * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K2i * E2 * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F2 * K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F1 * F2 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2i) +
      ((qi ^ 5 + (-2 : R) * qi ^ 3 + qi)) • (F1 * F2 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2i) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F2 * F1 * K1i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * F1 * K1i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F2 * K1i * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * K2i) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K2i * ((E1 * K1i) - (((q ^ 2)) • (K1i * E1))) * E2 * K2i) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K2i * ((E2 * K1i) - (((qi)) • (K1i * E2))) * E1 * K2i) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      ((qi + (-2 : R) * q + q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 2 + (2 : R) + (-1 : R) * q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * K1i * ((K2i * K1i) - ((K1i * K2i))) * E2 * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2 * K2i) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1 * K2i) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * ((K2i * K1i) - ((K1i * K2i))) * E1 * E2 * K2i) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * ((K2i * K1i) - ((K1i * K2i))) * E2 * E1 * K2i) +
      (((-1 : R) + (2 : R) * q ^ 2 + (-1 : R) * q ^ 4)) • (F1 * F2 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 4 + (-2 : R) * qi ^ 2 + (1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      ((q + (-2 : R) * q ^ 3 + q ^ 5)) • (F2 * F1 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F2 * F1 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * qi ^ 5 + (2 : R) * qi ^ 3 + (-1 : R) * qi)) • (F2 * K1i * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F1 * F2 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      (((-1 : R) * qi ^ 3 + (2 : R) * qi + (-1 : R) * q)) • (F1 * F2 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((-1 : R) * qi + (2 : R) * q + (-1 : R) * q ^ 3)) • (F2 * F1 * K1i * K2i * E1 * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * (1 : A)) +
      ((qi ^ 2 + (-2 : R) + q ^ 2)) • (F2 * F1 * K1i * K2i * E2 * ((E1 * K2i) - (((qi)) • (K2i * E1))) * (1 : A)) +
      (((1 : R) + (-2 : R) * q ^ 2 + q ^ 4)) • (F1 * F2 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      (((-1 : R) * qi ^ 4 + (2 : R) * qi ^ 2 + (-1 : R))) • (F1 * F2 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) +
      (((-1 : R) * q + (2 : R) * q ^ 3 + (-1 : R) * q ^ 5)) • (F2 * F1 * K1i * K2i * ((E1 * K2i) - (((qi)) • (K2i * E1))) * E2) +
      ((qi ^ 3 + (-2 : R) * qi + q)) • (F2 * F1 * K1i * K2i * ((E2 * K2i) - (((q ^ 2)) • (K2i * E2))) * E1) = 0 := by
    simp only [z_EL_0_0 r, z_EL_0_1 r, z_EL_1_0 r, z_EL_1_1 r, z_LF_1_0 r, z_LF_1_1 r, z_comm_5_3 r, smul_zero, add_zero, zero_add, mul_zero, zero_mul]
  exact sub_eq_zero.mp (key.trans h0)

/-- The twisted-central element becomes central after multiplying by any element `M` of the
algebra that normalises the generators with the matching weights (`M` plays `K_{2ε₁}`; it need
not lie in the root-lattice subalgebra, and no cube root of `q` is assumed here). -/
structure TwistCompanion (q qi : R) (E1 E2 F1 F2 K1 K2 K1i K2i M : A) : Prop where
  ME1 : M * E1 = (q ^ 2) • (E1 * M)
  ME2 : M * E2 = E2 * M
  MF1 : M * F1 = (qi ^ 2) • (F1 * M)
  MF2 : M * F2 = F2 * M
  MK1 : M * K1 = K1 * M
  MK2 : M * K2 = K2 * M
  MK1i : M * K1i = K1i * M
  MK2i : M * K2i = K2i * M

theorem casC_comm_E1 {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * E1
      = E1 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) := by
  have h1 := casX_E1 r
  have hq := r.hq
  calc _ = casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * (M * E1) := by rw [mul_assoc]
    _ = (q ^ 2) • (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * (E1 * M)) := by
        rw [hM.ME1, mul_smul_comm]
    _ = (q ^ 2) • (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * E1 * M) := by rw [mul_assoc]
    _ = (q ^ 2) • (((qi ^ 2) • (E1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i)) * M) := by rw [h1]
    _ = ((q ^ 2 * qi ^ 2) • (E1 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M))) := by
        rw [smul_mul_assoc, smul_smul, mul_assoc]
    _ = _ := by
        have : q ^ 2 * qi ^ 2 = 1 := by grind
        rw [this, one_smul]

theorem casC_comm_F1 {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * F1
      = F1 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) := by
  have h1 := casX_F1 r
  have hq := r.hq
  calc _ = casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * (M * F1) := by rw [mul_assoc]
    _ = (qi ^ 2) • (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * (F1 * M)) := by
        rw [hM.MF1, mul_smul_comm]
    _ = (qi ^ 2) • (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * F1 * M) := by rw [mul_assoc]
    _ = (qi ^ 2) • (((q ^ 2) • (F1 * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i)) * M) := by rw [h1]
    _ = ((qi ^ 2 * q ^ 2) • (F1 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M))) := by
        rw [smul_mul_assoc, smul_smul, mul_assoc]
    _ = _ := by
        have : qi ^ 2 * q ^ 2 = 1 := by grind
        rw [this, one_smul]

/-- Untwisted generator case: `X` commutes with `g`, `M` commutes with `g`. -/
theorem casC_comm_plain {g M : A}
    (hX : casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * g = g * casX q qi E1 E2 F1 F2 K1 K2 K1i K2i)
    (hMg : M * g = g * M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * g
      = g * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) := by
  rw [mul_assoc, hMg, ← mul_assoc, hX, mul_assoc]

theorem casC_comm_E2 {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * E2
      = E2 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) :=
  casC_comm_plain r (casX_E2 r) hM.ME2
theorem casC_comm_F2 {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * F2
      = F2 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) :=
  casC_comm_plain r (casX_F2 r) hM.MF2
theorem casC_comm_K1 {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * K1
      = K1 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) :=
  casC_comm_plain r (casX_K1 r) hM.MK1
theorem casC_comm_K2 {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * K2
      = K2 * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) :=
  casC_comm_plain r (casX_K2 r) hM.MK2
theorem casC_comm_K1i {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * K1i
      = K1i * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) :=
  casC_comm_plain r (casX_K1i r) hM.MK1i
theorem casC_comm_K2i {M : A} (hM : TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M) :
    casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M * K2i
      = K2i * (casX q qi E1 E2 F1 F2 K1 K2 K1i K2i * M) :=
  casC_comm_plain r (casX_K2i r) hM.MK2i

end twisted

end QOU.EightfoldWay.UqSl3Casimir
