import CompactQuantumMetrics.OqMatGroupLike

/-!
# `O_q(SL₃)` as a bialgebra, and the inverse of its generator matrix

`OqSL3 R q` is `O_q(M₃)` modulo `qdet3 = 1` (bean `qou-7l5v`, step 8), over any commutative ring `R`
and any unit `q`.

* `mul_cof`, `cof_mul`: in `O_q(M₃)` the generator matrix `x` and the matrix `cof` of signed
  `2 × 2` quantum minors satisfy `x · cof = cof · x = qdet3`. The first identity is the row expansion
  of `minor3`, which is `q`-alternating.
* `u_mul_v`, `v_mul_u`: in `O_q(SL₃)` the matrices `u` (images of the generators) and `v` (images of
  the minors) are inverse to each other, so `v` is the matrix of values `S(u_ij)` that an antipode
  must take.
* `OqSL3.lift`: algebra maps out of `O_q(SL₃)` are FRT matrices with quantum determinant `1`.
* `OqSL3.comul`, `OqSL3.counit`: the coproduct and counit descend, since `qdet3` is group-like and has
  counit `1`; `comul_u`, `counit_u` give them on generators.

Not here: that `v` satisfies the opposite FRT relations, so that `u ↦ v` extends to an
anti-homomorphism (the antipode).

-- Ref: [klimyk-schmudgen1997] A. Klimyk, K. Schmüdgen, Quantum Groups and Their Representations,
--   §9.2.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- The two indices other than `l`, in increasing order. -/
def compl3 : Fin 3 → Fin 3 × Fin 3 := ![(1, 2), (0, 2), (0, 1)]

/-- The signed quantum minor `(-q)^{a-l} · minor2` with row `l` and column `a` removed. -/
noncomputable def cof (R : Type*) [CommRing R] (q : Rˣ) (a l : Fin 3) : OqMat R q 3 :=
  ((-(q : R)) ^ (a : ℕ) * (-((q⁻¹ : Rˣ) : R)) ^ (l : ℕ)) •
    minor2 R q (compl3 l).1 (compl3 l).2 (compl3 a).1 (compl3 a).2

theorem sum_mul_cof (i l : Fin 3) :
    ∑ a, x R q 3 i a * cof R q a l =
      (-((q⁻¹ : Rˣ) : R)) ^ (l : ℕ) • minor3 R q i (compl3 l).1 (compl3 l).2 := by
  rw [minor3_right, Fin.sum_univ_three]
  simp only [cof, mul_smul_comm]
  simp only [compl3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons, Fin.val_zero, Fin.val_one, Fin.val_two]
  module

theorem minor3_zeros : minor3 R q 1 0 1 = 0 ∧ minor3 R q 2 0 2 = 0 := by
  have h01 : (0 : Fin 3) < 1 := by decide
  have h02 : (0 : Fin 3) < 2 := by decide
  exact ⟨by rw [minor3_swap_left h01, minor3_self_right, smul_zero],
    by rw [minor3_swap_left h02, minor3_self_right, smul_zero]⟩

/-- `x · cof = qdet3`. -/
theorem mul_cof (i l : Fin 3) :
    ∑ a, x R q 3 i a * cof R q a l = if i = l then qdet3 q else 0 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h01 : (0 : Fin 3) < 1 := by decide
  have h02 : (0 : Fin 3) < 2 := by decide
  have h12 : (1 : Fin 3) < 2 := by decide
  have p102 : minor3 R q 1 0 2 = (-(q : R)) • qdet3 q := minor3_swap_left h01 2
  have p201 : minor3 R q 2 0 1 = (q : R) ^ 2 • qdet3 q := by
    rw [minor3_swap_left h02, minor3_swap_right 0 h12, minor3_eq_qdet3]; module
  have h1 : (-((q⁻¹ : Rˣ) : R)) ^ 1 * (-(q : R)) = 1 := by linear_combination hq
  have h2 : (-((q⁻¹ : Rˣ) : R)) ^ 2 * (q : R) ^ 2 = 1 := by
    linear_combination ((q : R) * ((q⁻¹ : Rˣ) : R) + 1) * hq
  rw [sum_mul_cof]
  fin_cases i <;> fin_cases l
  · change (-((q⁻¹ : Rˣ) : R)) ^ 0 • minor3 R q 0 1 2 = qdet3 q
    rw [pow_zero, one_smul, minor3_eq_qdet3]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 1 • minor3 R q 0 0 2 = 0
    rw [minor3_self_left, smul_zero]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 2 • minor3 R q 0 0 1 = 0
    rw [minor3_self_left, smul_zero]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 0 • minor3 R q 1 1 2 = 0
    rw [minor3_self_left, smul_zero]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 1 • minor3 R q 1 0 2 = qdet3 q
    rw [p102, smul_smul, h1, one_smul]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 2 • minor3 R q 1 0 1 = 0
    rw [minor3_zeros.1, smul_zero]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 0 • minor3 R q 2 1 2 = 0
    rw [minor3_swap_left h12, minor3_self_right, smul_zero, smul_zero]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 1 • minor3 R q 2 0 2 = 0
    rw [minor3_zeros.2, smul_zero]
  · change (-((q⁻¹ : Rˣ) : R)) ^ 2 • minor3 R q 2 0 1 = qdet3 q
    rw [p201, smul_smul, h2, one_smul]

/-- `cof · x = qdet3`: the column expansion, by reordering the generators. -/
theorem cof_mul (a b : Fin 3) :
    ∑ l, cof R q a l * x R q 3 l b = if a = b then qdet3 q else 0 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [Fin.sum_univ_three]
  fin_cases a <;> fin_cases b <;>
    simp only [cof, compl3, minor2, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.reduceEq,
      if_true, if_false, qdet3, sub_mul, smul_mul_assoc, mul_assoc] <;>
    simp (disch := decide) only [x_col_rev, x_anti_rev, x_diag_rev, x_col_revT,
      x_anti_revT, x_diag_revT, mul_sub, mul_smul_comm, mul_assoc, smul_sub,
      smul_smul] <;>
    match_scalars <;> first | ring1 | grind

/-- The counit `x_ij ↦ δ_ij` of `O_q(M₃)`. -/
noncomputable def counit3 : OqMat R q 3 →ₐ[R] R :=
  lift (fun i j => if i = j then 1 else 0)
    { row := fun {i j l} h => by
        have : ¬ (i = j ∧ i = l) := fun ⟨e1, e2⟩ => absurd h (by rw [← e1, ← e2]; exact lt_irrefl _)
        by_cases e1 : i = j <;> by_cases e2 : i = l <;> simp_all
      col := fun {i k j} h => by
        have : ¬ (i = j ∧ k = j) := fun ⟨e1, e2⟩ => absurd h (by rw [e1, e2]; exact lt_irrefl _)
        by_cases e1 : i = j <;> by_cases e2 : k = j <;> simp_all
      anti := fun _ _ => mul_comm _ _
      diag := fun {i k j l} h1 h2 => by
        have : ¬ (i = l ∧ k = j) := fun ⟨e1, e2⟩ => by
          subst e1; subst e2; exact absurd (h1.trans h2) (lt_irrefl _)
        by_cases e1 : i = l <;> by_cases e2 : k = j <;> simp_all [mul_comm] }

theorem counit3_x (i j : Fin 3) : counit3 (x R q 3 i j) = if i = j then 1 else 0 := lift_x _ _ i j

theorem counit3_qdet3 : counit3 (R := R) (q := q) (qdet3 q) = 1 := by
  simp [qdet3, counit3_x]

/-- The relation `qdet3 = 1`. -/
inductive DetRel (R : Type*) [CommRing R] (q : Rˣ) : OqMat R q 3 → OqMat R q 3 → Prop
  | det : DetRel R q (qdet3 q) 1

end QOU.AlgebraicSubstrate.OqMat

namespace QOU.AlgebraicSubstrate

open OqMat

/-- The quantum group algebra `O_q(SL₃)`. -/
abbrev OqSL3 (R : Type*) [CommRing R] (q : Rˣ) : Type _ := RingQuot (DetRel R q)

namespace OqSL3

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- The projection `O_q(M₃) → O_q(SL₃)`. -/
noncomputable def proj : OqMat R q 3 →ₐ[R] OqSL3 R q := RingQuot.mkAlgHom R (DetRel R q)

theorem proj_qdet3 : proj (R := R) (q := q) (qdet3 q) = 1 := by
  have := RingQuot.mkAlgHom_rel R (DetRel.det (R := R) (q := q))
  simpa [proj] using this

/-- The generators. -/
noncomputable def u (i j : Fin 3) : OqSL3 R q := proj (x R q 3 i j)

/-- The signed minors. -/
noncomputable def v (i j : Fin 3) : OqSL3 R q := proj (cof R q i j)

theorem u_mul_v (i l : Fin 3) :
    ∑ a, u (R := R) (q := q) i a * v a l = if i = l then 1 else 0 := by
  have := congrArg (proj (R := R) (q := q)) (mul_cof i l)
  rw [map_sum, apply_ite proj, proj_qdet3, map_zero] at this
  simpa only [map_mul] using this

theorem v_mul_u (a b : Fin 3) :
    ∑ l, v (R := R) (q := q) a l * u l b = if a = b then 1 else 0 := by
  have := congrArg (proj (R := R) (q := q)) (cof_mul a b)
  rw [map_sum, apply_ite proj, proj_qdet3, map_zero] at this
  simpa only [map_mul] using this

/-- An algebra map out of `O_q(M₃)` that sends `qdet3` to `1` factors through `O_q(SL₃)`. -/
noncomputable def desc {B : Type*} [Semiring B] [Algebra R B] (f : OqMat R q 3 →ₐ[R] B)
    (hf : f (qdet3 q) = 1) : OqSL3 R q →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨f, by rintro _ _ ⟨⟩; rw [hf, map_one]⟩

theorem desc_proj {B : Type*} [Semiring B] [Algebra R B] (f : OqMat R q 3 →ₐ[R] B)
    (hf : f (qdet3 q) = 1) (a : OqMat R q 3) : desc f hf (proj a) = f a :=
  RingQuot.liftAlgHom_mkAlgHom_apply R f _ a

/-- FRT matrices with quantum determinant `1` give algebra maps out of `O_q(SL₃)`. -/
noncomputable def lift {B : Type*} [Ring B] [Algebra R B] (y : Fin 3 → Fin 3 → B)
    (hy : IsFRT (R := R) (q := q) y) (hd : OqMat.lift y hy (qdet3 q) = 1) : OqSL3 R q →ₐ[R] B :=
  desc (OqMat.lift y hy) hd

theorem lift_u {B : Type*} [Ring B] [Algebra R B] (y : Fin 3 → Fin 3 → B)
    (hy : IsFRT (R := R) (q := q) y) (hd : OqMat.lift y hy (qdet3 q) = 1) (i j : Fin 3) :
    lift y hy hd (u i j) = y i j := by
  rw [lift, u, desc_proj, lift_x]

theorem proj_Delta3_qdet3 :
    ((Algebra.TensorProduct.map (proj (R := R) (q := q)) (proj (R := R) (q := q))).comp Delta3)
      (qdet3 q) = 1 := by
  rw [AlgHom.comp_apply, Delta3_qdet3, Algebra.TensorProduct.map_tmul, proj_qdet3]
  rfl

open TensorProduct in
/-- The coproduct. -/
noncomputable def comul : OqSL3 R q →ₐ[R] OqSL3 R q ⊗[R] OqSL3 R q :=
  desc ((Algebra.TensorProduct.map (proj (R := R) (q := q)) (proj (R := R) (q := q))).comp Delta3)
    proj_Delta3_qdet3

open TensorProduct in
theorem comul_u (i j : Fin 3) :
    comul (R := R) (q := q) (u i j) = ∑ k, u i k ⊗ₜ[R] u k j := by
  rw [comul, u, desc_proj, AlgHom.comp_apply, Delta3_x, map_sum]
  rfl

/-- The counit. -/
noncomputable def counit : OqSL3 R q →ₐ[R] R := desc counit3 counit3_qdet3

theorem counit_u (i j : Fin 3) : counit (R := R) (q := q) (u i j) = if i = j then 1 else 0 := by
  rw [counit, u, desc_proj, counit3_x]

end OqSL3

end QOU.AlgebraicSubstrate

