import CompactQuantumMetrics.OqSL
import CompactQuantumMetrics.OqMatQdet
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# The family `O_q(M₂) / (qdet = t)` and its classical limit

For `t` in the base ring, `OqDet R q t` is the quotient of the quantum matrix algebra `O_q(M₂)` by
`x₀₀ x₁₁ - q x₀₁ x₁₀ = t`. At `t = 1` it is `O_q(SL₂)` (`equivSL`); at `t = 0` it is the quantum
quadric cone. At `q = 1` the family is the classical one, `R[a, b, c, d] / (ad - bc - t)`
(`equivClassical`). Over any commutative ring `R`.
-/

namespace QOU.AlgebraicSubstrate.OqMat

variable (R : Type*) [CommRing R] (q : Rˣ) (t : R)

/-- The relation `x₀₀ x₁₁ - q x₀₁ x₁₀ = t`. -/
inductive DetEqRel : OqMat R q 2 → OqMat R q 2 → Prop
  | det : DetEqRel (qdet2 q) (algebraMap R _ t)

/-- The quantum matrices of determinant `t`. -/
def OqDet : Type _ := RingQuot (DetEqRel R q t)

noncomputable instance : Ring (OqDet R q t) := inferInstanceAs (Ring (RingQuot (DetEqRel R q t)))

noncomputable instance : Algebra R (OqDet R q t) :=
  inferInstanceAs (Algebra R (RingQuot (DetEqRel R q t)))

/-- The quotient map. -/
noncomputable def toDet : OqMat R q 2 →ₐ[R] OqDet R q t := RingQuot.mkAlgHom R _

theorem toDet_qdet2 : toDet R q t (qdet2 q) = algebraMap R _ t :=
  (RingQuot.mkAlgHom_rel R DetEqRel.det).trans (AlgHom.commutes _ _)

variable {R q t} in
/-- An algebra map on `O_q(M₂)` with `qdet ↦ t` descends. -/
noncomputable def detLift {B : Type*} [Semiring B] [Algebra R B] (f : OqMat R q 2 →ₐ[R] B)
    (hf : f (qdet2 q) = algebraMap R B t) : OqDet R q t →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨f, fun _ _ h => by cases h; rw [hf, AlgHom.commutes]⟩

variable {R q t} in
@[simp] theorem detLift_toDet {B : Type*} [Semiring B] [Algebra R B] (f : OqMat R q 2 →ₐ[R] B)
    (hf : f (qdet2 q) = algebraMap R B t) (a : OqMat R q 2) :
    detLift f hf (toDet R q t a) = f a := RingQuot.liftAlgHom_mkAlgHom_apply _ _ _ _

variable {R q t} in
theorem det_hom_ext {B : Type*} [Semiring B] [Algebra R B] {f g : OqDet R q t →ₐ[R] B}
    (h : ∀ i j, f (toDet R q t (x R q 2 i j)) = g (toDet R q t (x R q 2 i j))) : f = g :=
  RingQuot.ringQuot_ext' R f g (algHom_ext h)

section SL

/-- For two by two matrices the quantum determinant is `x₀₀ x₁₁ - q x₀₁ x₁₀`. -/
theorem qdet_two_eq_qdet2 : qdet R q 2 = qdet2 q := by
  have h := mul_cofactor (isFRT_x R q 2) 0 0
  have e0 : (Finset.univ.erase 0 : Finset (Fin 2)) = {1} := by decide
  have e1 : (Finset.univ.erase 1 : Finset (Fin 2)) = {0} := by decide
  simp only [Fin.sum_univ_two, cofactor, e0, e1, minor_singleton_singleton, signUnit,
    Fin.val_zero, Fin.val_one, pow_zero, pow_one, inv_one, mul_one, Units.val_one, one_smul,
    Units.val_neg, mul_smul_comm, if_true, neg_smul] at h
  rw [qdet2, sub_eq_add_neg]
  exact h.symm

/-- At `t = 1` the family is `O_q(SL₂)`. -/
noncomputable def equivSL : OqDet R q 1 ≃ₐ[R] OqSL R q 2 :=
  AlgEquiv.ofAlgHom
    (detLift (toSL R q 2) (by rw [← qdet_two_eq_qdet2, toSL_qdet, map_one]))
    (slLift (toDet R q 1) (by rw [qdet_two_eq_qdet2, toDet_qdet2, map_one]))
    (slHom_ext fun i j => by
      change detLift _ _ (slLift _ _ (toSL R q 2 (x R q 2 i j))) = toSL R q 2 (x R q 2 i j)
      rw [slLift_toSL, detLift_toDet])
    (det_hom_ext fun i j => by
      change slLift _ _ (detLift _ _ (toDet R q 1 (x R q 2 i j))) = toDet R q 1 (x R q 2 i j)
      rw [detLift_toDet, slLift_toSL])

end SL

section Classical

/-- At `q = 1` the quantum matrix algebra is commutative. -/
theorem oqMat_one_mul_comm (n : ℕ) (a b : OqMat R 1 n) : a * b = b * a := by
  have hgen : ∀ i j k l, x R 1 n i j * x R 1 n k l = x R 1 n k l * x R 1 n i j := by
    intro i j k l
    have h := isFRT_x R 1 n
    rcases lt_trichotomy i k with hik | rfl | hik <;> rcases lt_trichotomy j l with hjl | rfl | hjl
    · simpa using h.diag hik hjl
    · simpa using h.col hik
    · exact h.anti hik hjl
    · simpa using h.row hjl
    · rfl
    · simpa using (h.row hjl).symm
    · exact (h.anti hik hjl).symm
    · simpa using (h.col hik).symm
    · simpa using (h.diag hik hjl).symm
  have ha : a ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => x R 1 n p.1 p.2) := by
    rw [adjoin_x]; exact Algebra.mem_top
  have hb : b ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => x R 1 n p.1 p.2) := by
    rw [adjoin_x]; exact Algebra.mem_top
  refine Algebra.commute_of_mem_adjoin_of_forall_mem_commute (R := R) hb ?_
  rintro _ ⟨p, rfl⟩
  refine (Algebra.commute_of_mem_adjoin_of_forall_mem_commute (R := R) ha ?_).symm
  rintro _ ⟨p', rfl⟩
  exact hgen _ _ _ _

/-- At `q = 1` the family is commutative. -/
noncomputable instance : CommRing (OqDet R 1 t) :=
  { (inferInstance : Ring (OqDet R 1 t)) with
    mul_comm := fun a b => by
      obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R (DetEqRel R 1 t) a
      obtain ⟨b, rfl⟩ := RingQuot.mkAlgHom_surjective R (DetEqRel R 1 t) b
      change toDet R 1 t a * toDet R 1 t b = toDet R 1 t b * toDet R 1 t a
      rw [← map_mul, oqMat_one_mul_comm, map_mul] }

/-- The variables `a, b, c, d`, as a two by two array. -/
noncomputable def var (i j : Fin 2) : MvPolynomial (Fin 2 × Fin 2) R := MvPolynomial.X (i, j)

/-- The equation `ad - bc = t`. -/
noncomputable def classicalRel : Ideal (MvPolynomial (Fin 2 × Fin 2) R) :=
  Ideal.span {var R 0 0 * var R 1 1 - var R 0 1 * var R 1 0 - MvPolynomial.C t}

/-- The coordinate ring of the two by two matrices of determinant `t`. -/
abbrev ClassicalDet : Type _ := MvPolynomial (Fin 2 × Fin 2) R ⧸ classicalRel R t

/-- The matrix entries. -/
noncomputable def entry (i j : Fin 2) : ClassicalDet R t := Ideal.Quotient.mk _ (var R i j)

theorem entry_det : entry R t 0 0 * entry R t 1 1 - entry R t 0 1 * entry R t 1 0 =
    algebraMap R _ t := by
  have h := Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span rfl :
    var R 0 0 * var R 1 1 - var R 0 1 * var R 1 0 - MvPolynomial.C t ∈ classicalRel R t)
  rw [map_sub, map_sub, map_mul, map_mul] at h
  exact sub_eq_zero.1 h

variable {R t} in
/-- Algebra maps out of the classical family. -/
noncomputable def classicalLift {B : Type*} [CommRing B] [Algebra R B] (y : Fin 2 → Fin 2 → B)
    (hy : y 0 0 * y 1 1 - y 0 1 * y 1 0 = algebraMap R B t) : ClassicalDet R t →ₐ[R] B :=
  Ideal.Quotient.liftₐ _ (MvPolynomial.aeval fun p : Fin 2 × Fin 2 => y p.1 p.2) (by
    have : classicalRel R t ≤ RingHom.ker
        (MvPolynomial.aeval (fun p : Fin 2 × Fin 2 => y p.1 p.2) :
          MvPolynomial (Fin 2 × Fin 2) R →ₐ[R] B) := by
      rw [classicalRel, Ideal.span_le, Set.singleton_subset_iff]
      change MvPolynomial.aeval _ _ = 0
      simp only [var, map_sub, map_mul, MvPolynomial.aeval_X, MvPolynomial.aeval_C]
      rw [hy, sub_self]
    exact fun a ha => this ha)

variable {R t} in
@[simp] theorem classicalLift_entry {B : Type*} [CommRing B] [Algebra R B] (y : Fin 2 → Fin 2 → B)
    (hy) (i j : Fin 2) : classicalLift (R := R) (t := t) y hy (entry R t i j) = y i j := by
  change MvPolynomial.aeval (fun p : Fin 2 × Fin 2 => y p.1 p.2) (MvPolynomial.X (i, j)) = y i j
  exact MvPolynomial.aeval_X _ _

variable {R t} in
theorem classical_hom_ext {B : Type*} [CommRing B] [Algebra R B] {f g : ClassicalDet R t →ₐ[R] B}
    (h : ∀ i j, f (entry R t i j) = g (entry R t i j)) : f = g :=
  Ideal.Quotient.algHom_ext R (MvPolynomial.algHom_ext fun p => h p.1 p.2)

theorem isFRT_entry : IsFRT (R := R) (q := 1) (entry R t) where
  row _ := by simp [mul_comm]
  col _ := by simp [mul_comm]
  anti _ _ := mul_comm _ _
  diag _ _ := by simp [mul_comm]

/-- The map from the family at `q = 1` to the classical family. -/
noncomputable def toClassical : OqDet R 1 t →ₐ[R] ClassicalDet R t :=
  detLift (lift (entry R t) (isFRT_entry R t)) (by
    rw [qdet2, map_sub, map_smul, map_mul, map_mul, lift_x, lift_x, lift_x, lift_x,
      Units.val_one, one_smul, entry_det])

theorem toClassical_x (i j : Fin 2) :
    toClassical R t (toDet R 1 t (x R 1 2 i j)) = entry R t i j := by
  rw [toClassical, detLift_toDet, lift_x]

theorem det_one_rel : toDet R 1 t (x R 1 2 0 0) * toDet R 1 t (x R 1 2 1 1) -
    toDet R 1 t (x R 1 2 0 1) * toDet R 1 t (x R 1 2 1 0) = algebraMap R _ t := by
  have h := toDet_qdet2 R 1 t
  rwa [qdet2, map_sub, map_smul, map_mul, map_mul, Units.val_one, one_smul] at h

/-- The map from the classical family. -/
noncomputable def ofClassical : ClassicalDet R t →ₐ[R] OqDet R 1 t :=
  classicalLift (fun i j => toDet R 1 t (x R 1 2 i j)) (det_one_rel R t)

theorem ofClassical_entry (i j : Fin 2) :
    ofClassical R t (entry R t i j) = toDet R 1 t (x R 1 2 i j) := classicalLift_entry _ _ i j

theorem toClassical_ofClassical (a : ClassicalDet R t) :
    toClassical R t (ofClassical R t a) = a := by
  have h : (toClassical R t).comp (ofClassical R t) = AlgHom.id R _ :=
    classical_hom_ext fun i j => by
      rw [AlgHom.comp_apply, ofClassical_entry, toClassical_x, AlgHom.id_apply]
  exact DFunLike.congr_fun h a

theorem ofClassical_toClassical (a : OqDet R 1 t) :
    ofClassical R t (toClassical R t a) = a := by
  have h : (ofClassical R t).comp (toClassical R t) = AlgHom.id R _ :=
    det_hom_ext fun i j => by
      rw [AlgHom.comp_apply, toClassical_x, ofClassical_entry, AlgHom.id_apply]
  exact DFunLike.congr_fun h a

/-- **The classical limit of the family.** At `q = 1` it is `R[a, b, c, d] / (ad - bc - t)`. -/
noncomputable def equivClassical : OqDet R 1 t ≃ₐ[R] ClassicalDet R t :=
  { toClassical R t with
    invFun := ofClassical R t
    left_inv := ofClassical_toClassical R t
    right_inv := toClassical_ofClassical R t }

end Classical

end QOU.AlgebraicSubstrate.OqMat
