/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.QuantumGroup.SuperTime
import QOU.QuantumGroup.Woronowicz3DKostantSpinor
import Mathlib.Data.Set.Insert
import Mathlib.Tactic.Module

/-!
# The square of the q-Kostant operator under a third relation

`q p : R` with `q * p = 1` (the parameter `q₂` of the paper and its inverse), a particle
`d, e, f` in an `R`-algebra (vertical, raising, lowering) and a spin strand `E, F, H`.

* `blocks_agree_iff`: the two spin blocks of the square, each with its weight removed, agree
  exactly when `e` and `f` obey `ThirdLaw`.
* `weight_mul_e`, `f_mul_weight`, `common_mul_e`, `f_mul_common`, `weight_comm_d`,
  `common_comm_d`: the common value moves past `d, e, f` as the weight operator does.
* `coupled`: a particle and a spin strand satisfy the hypotheses of `Woronowicz3DSpinorData`.
* `qKostant_sq`: the square is `1 + common * (total spin weight)`.
* `highest_weight`: the common value on a highest weight, for every label.
* `casimir_central`: the common value without its weight commutes with the particle.
* `label_two`: the third relation on label two.
* `q_kostant_square_casimir`: the statement of the paper.

LaTeX label: `prop:q-kostant-square-casimir`.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.QKostantSquare

open QOU.QuantumGroup.SuperTime QOU.QuantumGroup.Woronowicz3DKostantSpinor

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Block on the spin state `P`. -/
def upper (q : R) (d e f : A) : A := (1 - (2 * q) • d) ^ 2 + e * f
/-- Block on the other spin state. -/
def lower (p : R) (d e f : A) : A := (1 + (2 * p) • d) ^ 2 + f * e
/-- The weight operator `1 - (q - q⁻¹) d`. -/
def weight (q p : R) (d : A) : A := 1 - (q - p) • d
/-- The candidate third law between raising and lowering. -/
def ThirdLaw (q p : R) (d e f : A) : Prop :=
  p • (e * f) - q • (f * e) = (4 : R) • (d * (1 + weight q p d))

theorem corrected_diff {q p : R} (h : q * p = 1) (d e f : A) :
    p • (upper q d e f - 1) - q • (lower p d e f - 1) =
      p • (e * f) - q • (f * e) - (4 : R) • (d * (1 + weight q p d)) := by
  simp only [upper, lower, weight, pow_two, mul_add, add_mul, mul_sub, sub_mul, one_mul,
    mul_one, smul_mul_assoc, mul_smul_comm]
  match_scalars
  all_goals first
    | ring1
    | linear_combination (-8 : R) * h
    | linear_combination (4 * q - 4 * p) * h

/-- The two blocks agree after the weights `q`, `q⁻¹` are removed exactly under the third law. -/
theorem blocks_agree_iff {q p : R} (h : q * p = 1) (d e f : A) :
    p • (upper q d e f - 1) = q • (lower p d e f - 1) ↔ ThirdLaw q p d e f := by
  rw [← sub_eq_zero, corrected_diff h, sub_eq_zero, ThirdLaw]

/-- The common value moves past `e` exactly as the weight operator does. -/
theorem weight_mul_e {q p : R} (h : q * p = 1) {d e : A}
    (he : d * e = p • e + (p ^ 2) • (e * d)) :
    weight q p d * e = (p ^ 2) • (e * weight q p d) := by
  simp only [weight, sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, he, mul_smul_comm]
  match_scalars
  · linear_combination (-1 : R) * h
  · ring

theorem common_mul_e {q p : R} (h : q * p = 1) {d e f : A}
    (he : d * e = p • e + (p ^ 2) • (e * d)) (h3 : ThirdLaw q p d e f) :
    (p • (upper q d e f - 1)) * e = (p ^ 2) • (e * (p • (upper q d e f - 1))) := by
  have hd2 : d * d * e = (p ^ 2) • e + (2 * p ^ 3) • (e * d) + (p ^ 4) • (e * d * d) := by
    rw [mul_assoc, he, mul_add, mul_smul_comm, mul_smul_comm, ← mul_assoc, he, add_mul,
      smul_mul_assoc, smul_mul_assoc]
    match_scalars <;> ring
  conv_rhs => rw [(blocks_agree_iff h d e f).2 h3]
  have hu : (p • (upper q d e f - 1)) * e =
      p • (e * f * e) - (4 * (q * p)) • (d * e) + (4 * q ^ 2 * p) • (d * d * e) := by
    simp only [upper, pow_two, mul_sub, sub_mul, add_mul, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm]
    match_scalars <;> ring
  have hl : e * (q • (lower p d e f - 1)) =
      q • (e * f * e) + (4 * (q * p)) • (e * d) + (4 * q * p ^ 2) • (e * d * d) := by
    simp only [lower, pow_two, mul_sub, mul_add, add_mul, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm, mul_assoc]
    match_scalars <;> ring
  rw [hu, hl, he, hd2]
  match_scalars
  · linear_combination (-p) * h
  · linear_combination (4 * q * p ^ 2) * h
  · linear_combination (8 * q * p ^ 3) * h
  · linear_combination (4 * q * p ^ 4) * h

/-- The same for `f`, on the other side. -/
theorem f_mul_common {q p : R} (h : q * p = 1) {d e f : A}
    (hf : f * d = p • f + (p ^ 2) • (d * f)) (h3 : ThirdLaw q p d e f) :
    f * (p • (upper q d e f - 1)) = (p ^ 2) • ((p • (upper q d e f - 1)) * f) := by
  have hd2 : f * d * d = (p ^ 2) • f + (2 * p ^ 3) • (d * f) + (p ^ 4) • (d * d * f) := by
    rw [hf, add_mul, smul_mul_assoc, smul_mul_assoc, mul_assoc d f d, hf, mul_add,
      mul_smul_comm, mul_smul_comm, ← mul_assoc]
    match_scalars <;> ring
  conv_rhs => rw [(blocks_agree_iff h d e f).2 h3]
  have hu : f * (p • (upper q d e f - 1)) =
      p • (f * e * f) - (4 * (q * p)) • (f * d) + (4 * q ^ 2 * p) • (f * d * d) := by
    simp only [upper, pow_two, mul_sub, sub_mul, mul_add, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm, ← mul_assoc]
    match_scalars <;> ring
  have hl : (q • (lower p d e f - 1)) * f =
      q • (f * e * f) + (4 * (q * p)) • (d * f) + (4 * q * p ^ 2) • (d * d * f) := by
    simp only [lower, pow_two, sub_mul, mul_add, add_mul, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm]
    match_scalars <;> ring
  rw [hu, hl, hd2, hf]
  match_scalars
  · linear_combination (-p) * h
  · linear_combination (4 * q * p ^ 2) * h
  · linear_combination (8 * q * p ^ 3) * h
  · linear_combination (4 * q * p ^ 4) * h

/-- The uncorrected blocks agree only where `(q - q⁻¹)` times the common value vanishes. -/
theorem blocks_diff {q p : R} (h : q * p = 1) {d e f : A} (h3 : ThirdLaw q p d e f) :
    upper q d e f - lower p d e f = (q - p) • (p • (upper q d e f - 1)) := by
  have hb := (blocks_agree_iff h d e f).2 h3
  have hu : upper q d e f - 1 = q • (p • (upper q d e f - 1)) := by rw [smul_smul, h, one_smul]
  have hl : lower p d e f - 1 = p • (p • (upper q d e f - 1)) := by
    rw [hb, smul_smul, mul_comm p q, h, one_smul]
  calc upper q d e f - lower p d e f = (upper q d e f - 1) - (lower p d e f - 1) := by abel
    _ = _ := by rw [hl]; nth_rw 1 [hu]; rw [← sub_smul]

/-- The weight operator past `f`. -/
theorem f_mul_weight {q p : R} (h : q * p = 1) {d f : A}
    (hf : f * d = p • f + (p ^ 2) • (d * f)) :
    f * weight q p d = (p ^ 2) • (weight q p d * f) := by
  simp only [weight, sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, hf, mul_smul_comm]
  match_scalars
  · linear_combination (-1 : R) * h
  · ring

/-- The common value commutes with the vertical operator. -/
theorem common_comm_d {q p : R} {d e f : A}
    (he : d * e = p • e + (p ^ 2) • (e * d)) (hf : f * d = p • f + (p ^ 2) • (d * f)) :
    d * (p • (upper q d e f - 1)) = (p • (upper q d e f - 1)) * d := by
  have hef : d * (e * f) = e * f * d := by
    rw [← mul_assoc, he, add_mul, smul_mul_assoc, smul_mul_assoc, mul_assoc e f d, hf, mul_add,
      mul_smul_comm, mul_smul_comm, mul_assoc e d f]
  simp only [upper, pow_two, mul_sub, sub_mul, mul_add, add_mul, one_mul, mul_one,
    smul_mul_assoc, mul_smul_comm, hef, mul_assoc]

/-- The common value, times the weights `q` and `p`, gives back the two blocks. -/
theorem blocks_eq {q p : R} (h : q * p = 1) {d e f : A} (h3 : ThirdLaw q p d e f) :
    upper q d e f = 1 + q • (p • (upper q d e f - 1)) ∧
      lower p d e f = 1 + p • (p • (upper q d e f - 1)) := by
  refine ⟨?_, ?_⟩
  · rw [smul_smul, h, one_smul]; abel
  · rw [(blocks_agree_iff h d e f).2 h3, smul_smul, mul_comm p q, h, one_smul]; abel

theorem spin_EFE {E F H : A} (S : SpinStrand E F H) : E * F * E = E := by
  have h1 := congrArg (E * ·) S.anti
  simp only [mul_add, ← mul_assoc, S.EE, zero_mul, zero_add, mul_one] at h1
  exact h1

theorem spin_FEF {E F H : A} (S : SpinStrand E F H) : F * E * F = F := by
  have h1 := congrArg (F * ·) S.anti
  simp only [mul_add, ← mul_assoc, S.FF, zero_mul, add_zero, mul_one] at h1
  exact h1

theorem spin_compl {E F H : A} (S : SpinStrand E F H) : 1 - E * F = F * E := by
  rw [← S.anti]; abel

/-- A particle `d, e, f` with the two laws of the calculus, coupled to a spin strand, satisfies
the hypotheses of the q-Kostant theorem, with projector `EF`. -/
def coupled {q p : R} (h : q * p = 1) {E F H d e f : A} (S : SpinStrand E F H)
    (cd : Apart E F H d) (ce : Apart E F H e) (cf : Apart E F H f)
    (he : d * e = p • e + (p ^ 2) • (e * d)) (hf : f * d = p • f + (p ^ 2) • (d * f)) :
    Woronowicz3DSpinorData R A where
  P := E * F
  idem_P := by rw [← mul_assoc, spin_EFE S]
  q2 := q
  qi2 := p
  q2_mul_qi2 := h
  d0 := d
  dPlus := e * E
  dMinus := f * F
  comm_P_d0 := by rw [mul_assoc, cd.F, ← mul_assoc, cd.E, mul_assoc]
  P_dPlus := by
    rw [← mul_assoc, mul_assoc E F e, ce.F, ← mul_assoc, ce.E, mul_assoc, mul_assoc,
      ← mul_assoc E F E, spin_EFE S]
  dPlus_Q := by rw [spin_compl S, mul_assoc, ← mul_assoc E F E, spin_EFE S]
  Q_dMinus := by
    rw [spin_compl S, ← mul_assoc, mul_assoc F E f, cf.E, ← mul_assoc, cf.F, mul_assoc, mul_assoc,
      ← mul_assoc F E F, spin_FEF S]
  dMinus_P := by rw [mul_assoc, ← mul_assoc F E F, spin_FEF S]
  qcomm_d0_dPlus := by
    rw [← mul_assoc, he, mul_assoc e E d, cd.E, add_mul, smul_mul_assoc, smul_mul_assoc,
      mul_assoc e d E]; abel
  qcomm_dMinus_d0 := by
    rw [mul_assoc f F d, cd.F, ← mul_assoc, ← mul_assoc, hf, add_mul, smul_mul_assoc,
      smul_mul_assoc]; abel

/-- **The square of the q-Kostant operator.** Under the third relation it is one plus the common
value times the spin weight `q EF + p FE`. -/
theorem qKostant_sq {q p : R} (h : q * p = 1) {E F H d e f : A} (S : SpinStrand E F H)
    (cd : Apart E F H d) (ce : Apart E F H e) (cf : Apart E F H f)
    (he : d * e = p • e + (p ^ 2) • (e * d)) (hf : f * d = p • f + (p ^ 2) • (d * f))
    (h3 : ThirdLaw q p d e f) :
    qKostantDirac3D (coupled h S cd ce cf he hf) ^ 2
      = 1 + p • (upper q d e f - 1) * (q • (E * F) + p • (F * E)) := by
  have hb := qKostantDirac3D_sq_blockDiag (coupled h S cd ce cf he hf)
  have h1 : e * E * (f * F) = e * f * (E * F) := shuffle cf.E
  have h2 : f * F * (e * E) = f * e * (F * E) := shuffle ce.F
  simp only [coupled, spin_compl S, h1, h2, ← add_mul] at hb
  have hu : (1 - (2 * q) • d) ^ 2 + e * f = upper q d e f := rfl
  have hl : (1 + (2 * p) • d) ^ 2 + f * e = lower p d e f := rfl
  rw [hu, hl] at hb
  have ha : (1 : A) = 1 * (E * F) + 1 * (F * E) := by rw [one_mul, one_mul, S.anti]
  refine hb.trans ?_
  obtain ⟨hU, hV⟩ := blocks_eq h h3
  generalize p • (upper q d e f - 1) = W at hU hV ⊢
  rw [hU, hV, add_mul, add_mul]
  nth_rw 3 [ha]
  simp only [mul_add, mul_smul_comm, smul_mul_assoc]
  abel

/-- **The common value on a highest weight**, cleared of denominators: if `e v = 0` and the weight
operator acts on `v` by `pᵃ`, then `(q - p)²` times the common value acts by
`4 pᵃ (qᵃ⁺¹ + pᵃ⁺¹ - q - p)`. -/
theorem highest_weight {q p : R} (h : q * p = 1) {d e f v : A} (a : ℕ)
    (h3 : ThirdLaw q p d e f) (hv : e * v = 0) (hw : weight q p d * v = (p ^ a) • v) :
    ((q - p) ^ 2) • (p • (upper q d e f - 1) * v)
      = (4 * p ^ a * (q ^ (a + 1) + p ^ (a + 1) - q - p)) • v := by
  have hd : (q - p) • (d * v) = (1 - p ^ a) • v := by
    simp only [weight, sub_mul, one_mul, smul_mul_assoc] at hw
    rw [sub_smul (1 : R) (p ^ a) v, one_smul, ← hw]; abel
  have hdd : ((q - p) ^ 2) • (d * (d * v)) = ((1 - p ^ a) ^ 2) • v := by
    calc ((q - p) ^ 2) • (d * (d * v)) = (q - p) • (d * ((q - p) • (d * v))) := by
          rw [mul_smul_comm, smul_smul, pow_two]
      _ = _ := by rw [hd, mul_smul_comm, smul_comm, hd, smul_smul, pow_two]
  have hW : p • (upper q d e f - 1) * v = (4 : R) • (d * v) + (4 * p) • (d * (d * v)) := by
    rw [(blocks_agree_iff h d e f).2 h3]
    simp only [lower, pow_two, sub_mul, mul_add, add_mul, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm, mul_assoc, hv, mul_zero]
    match_scalars
    all_goals first
      | ring1
      | linear_combination (4 : R) * h
      | linear_combination (4 * p) * h
  have hqa : q ^ a * p ^ a = 1 := by rw [← mul_pow, h, one_pow]
  calc ((q - p) ^ 2) • (p • (upper q d e f - 1) * v)
      = (4 * (q - p)) • ((q - p) • (d * v)) + (4 * p) • (((q - p) ^ 2) • (d * (d * v))) := by
        rw [hW]; match_scalars <;> ring
    _ = (4 * (q - p) * (1 - p ^ a) + 4 * p * (1 - p ^ a) ^ 2) • v := by
        rw [hd, hdd, smul_smul, smul_smul, ← add_smul]
    _ = _ := by congr 1; linear_combination (-4 * q) * hqa

/-- With the weight operator invertible, the common value without its weight commutes with the
particle. -/
theorem casimir_central {q p : R} (h : q * p = 1) {d e f ki : A}
    (he : d * e = p • e + (p ^ 2) • (e * d)) (hf : f * d = p • f + (p ^ 2) • (d * f))
    (h3 : ThirdLaw q p d e f) (hk : weight q p d * ki = 1) (hk' : ki * weight q p d = 1) :
    p • (upper q d e f - 1) * ki * d = d * (p • (upper q d e f - 1) * ki) ∧
    p • (upper q d e f - 1) * ki * e = e * (p • (upper q d e f - 1) * ki) ∧
    p • (upper q d e f - 1) * ki * f = f * (p • (upper q d e f - 1) * ki) := by
  have hqp : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, h, one_pow]
  have hW1 := common_mul_e h he h3
  have hW2 := f_mul_common h hf h3
  have hW3 := common_comm_d (q := q) he hf
  have hk1 := weight_mul_e h he
  have hk2 := f_mul_weight h hf
  have hk3 : weight q p d * d = d * weight q p d := by
    simp only [weight, sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm]
  generalize p • (upper q d e f - 1) = W at hW1 hW2 hW3 ⊢
  generalize weight q p d = k at hk hk' hk1 hk2 hk3
  have kd : ki * d = d * ki := by
    calc ki * d = ki * (d * (k * ki)) := by rw [hk, mul_one]
      _ = ki * k * d * ki := by rw [← mul_assoc d, ← hk3]; simp only [mul_assoc]
      _ = d * ki := by rw [hk', one_mul]
  have ke : e * ki = (p ^ 2) • (ki * e) := by
    calc e * ki = ki * (k * e) * ki := by rw [← mul_assoc, hk', one_mul]
      _ = (p ^ 2) • (ki * e * (k * ki)) := by
          rw [hk1, mul_smul_comm, smul_mul_assoc]; simp only [mul_assoc]
      _ = _ := by rw [hk, mul_one]
  have kf : ki * f = (p ^ 2) • (f * ki) := by
    calc ki * f = ki * (f * k) * ki := by rw [mul_assoc, mul_assoc f, hk, mul_one]
      _ = (p ^ 2) • (ki * k * f * ki) := by
          rw [hk2, mul_smul_comm, smul_mul_assoc]; simp only [mul_assoc]
      _ = _ := by rw [hk', one_mul]
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_assoc, kd, ← mul_assoc, ← hW3, mul_assoc]
  · have : ki * e = (q ^ 2) • (e * ki) := by rw [ke, smul_smul, hqp, one_smul]
    rw [mul_assoc, this, mul_smul_comm, ← mul_assoc, hW1, smul_mul_assoc, smul_smul, hqp,
      one_smul, mul_assoc]
  · rw [mul_assoc, kf, mul_smul_comm, ← mul_assoc, ← mul_assoc, hW2, smul_mul_assoc]

/-- Label two, weights `2, 0, -2`: the vertical operator is `q⁻¹, 0, -q`, and `e f` is
`4(1 + q⁻²), 4(1 + q²), 0`. The first two equations are the laws of the calculus between
neighbouring weights, the last three are the third relation on each weight. -/
theorem label_two {q p : R} (h : q * p = 1) :
    p = p + p ^ 2 * 0 ∧ 0 = p + p ^ 2 * (-q) ∧
    p * (4 * (1 + p ^ 2)) - q * 0 = 4 * (p * (1 + (1 - (q - p) * p))) ∧
    p * (4 * (1 + q ^ 2)) - q * (4 * (1 + p ^ 2)) = 4 * (0 * (1 + (1 - (q - p) * 0))) ∧
    p * 0 - q * (4 * (1 + q ^ 2)) = 4 * (-q * (1 + (1 - (q - p) * (-q)))) := by
  refine ⟨by ring, by linear_combination p * h, by linear_combination (4 * p) * h,
    by linear_combination (4 * q - 4 * p) * h, by linear_combination (-4 * q) * h⟩

/-- `prop:q-kostant-square-casimir`. -/
theorem q_kostant_square_casimir {q p : R} (h : q * p = 1) {E F H d e f : A}
    (S : SpinStrand E F H) (cd : Apart E F H d) (ce : Apart E F H e) (cf : Apart E F H f)
    (he : d * e = p • e + (p ^ 2) • (e * d)) (hf : f * d = p • f + (p ^ 2) • (d * f)) :
    (p • (upper q d e f - 1) = q • (lower p d e f - 1) ↔ ThirdLaw q p d e f) ∧
    (ThirdLaw q p d e f →
      qKostantDirac3D (coupled h S cd ce cf he hf) ^ 2
          = 1 + p • (upper q d e f - 1) * (q • (E * F) + p • (F * E)) ∧
      (∀ ki, weight q p d * ki = 1 → ki * weight q p d = 1 → ∀ x ∈ ({d, e, f} : Set A),
        p • (upper q d e f - 1) * ki * x = x * (p • (upper q d e f - 1) * ki)) ∧
      ∀ (a : ℕ) (v : A), e * v = 0 → weight q p d * v = (p ^ a) • v →
        ((q - p) ^ 2) • (p • (upper q d e f - 1) * v)
          = (4 * p ^ a * (q ^ (a + 1) + p ^ (a + 1) - q - p)) • v) := by
  refine ⟨blocks_agree_iff h d e f, fun h3 => ⟨qKostant_sq h S cd ce cf he hf h3, ?_,
    fun a v hv hw => highest_weight h a h3 hv hw⟩⟩
  intro ki hk hk' x hx
  obtain ⟨h1, h2, h4⟩ := casimir_central h he hf h3 hk hk'
  rcases hx with rfl | rfl | rfl
  exacts [h1, h2, h4]

end QOU.QuantumGroup.QKostantSquare
