import QOU.MassTheory.PreBlochRingHom
import QOU.MassTheory.NeumannZagierBloch
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# The universal ring of a system of gluing equations

Let `(A | B)` be integer gluing rows for the shapes `z_j`. A solution over a commutative ring `R`
(`NZSolution R ι A B`) is a family of units `z_j` with `1 − z_j` units and
`∏_j z_j ^ A_kj (1 − z_j) ^ B_kj = 1` for every row. There is a smallest ring with a solution:

  `GluingRing A B = ℤ[z_j^{±1}, (1 − z_j)^{±1}] / (∏_j z_j ^ A_kj (1 − z_j) ^ B_kj − 1)`.

* `univ A B`: the solution in it.
* `lift s`, `univ_map_lift`, `hom_ext`: each solution `s` over `R` is the image of `univ` under exactly
  one homomorphism `GluingRing A B → R`.
* `preMap_lift_univ`: **the Bloch class of every solution is the image of the class of `univ`**. So every
  identity between classes that is proved over `GluingRing A B` holds for each solution, over each ring.
* `det_smul_univ_mem_blochGroup`: when `A Bᵀ` is symmetric, `det B` times the universal class is in the
  Bloch group of `GluingRing A B`.
* `NZSolution.map`, `preMap_nzClass`: base change of a solution and of its class.

No field, order, limit or value of a shape enters.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [zickert2015] Zickert, The extended Bloch group and algebraic K-theory, J. Reine Angew. Math. 704 (2015) 21-54, §3.
-/

set_option autoImplicit false

/-! ### Base change of solutions -/

namespace QOU.Archimedean.PreBlochRingHom

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.NeumannZagierBloch

noncomputable section

variable {R S : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]
  [CommRing S] [Nontrivial S] [DecidableEq S] (φ : R →+* S)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {A B : Matrix ι ι ℤ}

/-- The image of a solution of gluing equations. -/
@[simps] def _root_.QOU.Archimedean.NeumannZagierBloch.NZSolution.map {R S : Type*} [CommRing R]
    [CommRing S] (s : NZSolution R ι A B) (φ : R →+* S) : NZSolution S ι A B where
  w i := Units.map (φ : R →* S) (s.w i)
  w' i := Units.map (φ : R →* S) (s.w' i)
  hw' i := by simp [s.hw' i]
  rows k := by
    have h := congrArg (Units.map (φ : R →* S)) (s.rows k)
    simpa only [map_prod, map_mul, map_zpow, map_one] using h

theorem nzClass_eq_sum (s : NZSolution R ι A B) : nzClass s = ∑ i, cls (s.w i : R) := by
  simp only [nzClass, nzSum, cls]
  exact map_sum (QuotientAddGroup.mk' (pentagonSubgroup R)) _ _

/-- **The class of a solution is natural.** -/
theorem preMap_nzClass (s : NZSolution R ι A B) : preMap φ (nzClass s) = nzClass (s.map φ) := by
  have h : ∀ i, IsUnit (1 - (s.w i : R)) := fun i => s.hw' i ▸ (s.w' i).isUnit
  rw [nzClass_eq_sum, nzClass_eq_sum, map_sum]
  exact Finset.sum_congr rfl fun i _ => preMap_cls φ (s.w i).isUnit (h i)

end

end QOU.Archimedean.PreBlochRingHom

namespace QOU.Archimedean.UniversalGluingRing

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.PreBlochRingHom QOU.Core.ExtendedBlochRing
  MvPolynomial

noncomputable section

/-- The integer power `a ^ n`, where `a'` stands for the inverse of `a`. -/
def pw {R : Type*} [CommRing R] (a a' : R) (n : ℤ) : R := a ^ n.toNat * a' ^ (-n).toNat

theorem pw_units {R : Type*} [CommRing R] (v : Rˣ) {a a' : R} (h : (v : R) = a)
    (h' : ((v⁻¹ : Rˣ) : R) = a') (n : ℤ) : ((v ^ n : Rˣ) : R) = pw a a' n := by
  subst h h'
  cases n with
  | ofNat n => simp [pw]
  | negSucc n => simp [pw, zpow_negSucc, Int.neg_negSucc, ← inv_pow]

theorem map_pw {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (a a' : R) (n : ℤ) :
    φ (pw a a' n) = pw (φ a) (φ a') n := by simp [pw]

variable {ι : Type*} [Fintype ι] (A B : Matrix ι ι ℤ)

/-- The polynomials `z_i` and `c_i`, where `c_i` stands for `1 / (z_i (1 − z_i))`. -/
abbrev Z (i : ι) : MvPolynomial (ι ⊕ ι) ℤ := X (Sum.inl i)

/-- The polynomial `c_i`. -/
abbrev C' (i : ι) : MvPolynomial (ι ⊕ ι) ℤ := X (Sum.inr i)

/-- The relation `z_i (1 − z_i) c_i = 1`. -/
def unitRel (i : ι) : MvPolynomial (ι ⊕ ι) ℤ := Z i * (1 - Z i) * C' i - 1

/-- The relation of the row `k`. -/
def rowRel (k : ι) : MvPolynomial (ι ⊕ ι) ℤ :=
  ∏ j, (pw (Z j) ((1 - Z j) * C' j) (A k j) * pw (1 - Z j) (Z j * C' j) (B k j)) - 1

/-- The ideal of the relations. -/
def relIdeal : Ideal (MvPolynomial (ι ⊕ ι) ℤ) :=
  Ideal.span (Set.range unitRel ∪ Set.range (rowRel A B))

/-- **The universal ring of the gluing rows `(A | B)`.** -/
abbrev GluingRing : Type _ := MvPolynomial (ι ⊕ ι) ℤ ⧸ relIdeal A B

variable {A B}

theorem mk_unitRel (i : ι) : (Ideal.Quotient.mk (relIdeal A B)) (unitRel i) = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Or.inl ⟨i, rfl⟩))

theorem mk_rowRel (k : ι) : (Ideal.Quotient.mk (relIdeal A B)) (rowRel A B k) = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Or.inr ⟨k, rfl⟩))

variable (A B)

theorem mk_unit_eq (i : ι) : Ideal.Quotient.mk (relIdeal A B) (Z i) *
    (1 - Ideal.Quotient.mk (relIdeal A B) (Z i)) * Ideal.Quotient.mk (relIdeal A B) (C' i) = 1 := by
  have h := mk_unitRel (A := A) (B := B) i
  rwa [unitRel, map_sub, map_mul, map_mul, map_sub, map_one, sub_eq_zero] at h

/-- The universal shape, a unit. -/
def shape (i : ι) : (GluingRing A B)ˣ where
  val := Ideal.Quotient.mk _ (Z i)
  inv := (1 - Ideal.Quotient.mk _ (Z i)) * Ideal.Quotient.mk _ (C' i)
  val_inv := by linear_combination mk_unit_eq A B i
  inv_val := by linear_combination mk_unit_eq A B i

/-- The complement of the universal shape, a unit. -/
def coshape (i : ι) : (GluingRing A B)ˣ where
  val := 1 - Ideal.Quotient.mk _ (Z i)
  inv := Ideal.Quotient.mk _ (Z i) * Ideal.Quotient.mk _ (C' i)
  val_inv := by linear_combination mk_unit_eq A B i
  inv_val := by linear_combination mk_unit_eq A B i

theorem shape_rows (k : ι) : ∏ j, (shape A B j ^ A k j * coshape A B j ^ B k j) = 1 := by
  have hk := mk_rowRel (A := A) (B := B) k
  rw [rowRel, map_sub, map_one, sub_eq_zero, map_prod] at hk
  refine Units.ext ?_
  rw [Units.val_one, Units.coe_prod]
  refine Eq.trans (Finset.prod_congr rfl fun j _ => ?_) hk
  rw [Units.val_mul, map_mul, map_pw, map_pw, map_mul, map_mul, map_sub, map_one]
  exact congrArg₂ (· * ·) (pw_units (shape A B j) rfl rfl _) (pw_units (coshape A B j) rfl rfl _)

/-- **The universal solution.** -/
def univ : NZSolution (GluingRing A B) ι A B where
  w := shape A B
  w' := coshape A B
  hw' _ := rfl
  rows := shape_rows A B

theorem univ_w (i : ι) : ((univ A B).w i : GluingRing A B) = Ideal.Quotient.mk _ (Z i) := rfl

variable {A B} {R : Type*} [CommRing R]

/-- The homomorphism of a solution, on polynomials. -/
def liftPoly (s : NZSolution R ι A B) : MvPolynomial (ι ⊕ ι) ℤ →+* R :=
  eval₂Hom (Int.castRingHom R)
    (Sum.elim (fun i => (s.w i : R)) fun i => (((s.w i)⁻¹ * (s.w' i)⁻¹ : Rˣ) : R))

theorem liftPoly_eq_zero (s : NZSolution R ι A B) (a : MvPolynomial (ι ⊕ ι) ℤ)
    (ha : a ∈ relIdeal A B) : liftPoly s a = 0 := by
  unfold liftPoly
  have hz : ∀ i, (s.w i : R) * ((s.w i)⁻¹ : Rˣ) = 1 := fun i => (s.w i).mul_inv
  have hz' : ∀ i, (s.w' i : R) * ((s.w' i)⁻¹ : Rˣ) = 1 := fun i => (s.w' i).mul_inv
  rw [← RingHom.mem_ker]
  refine (Ideal.span_le (I := RingHom.ker _)).2 ?_ ha
  rintro _ (⟨i, rfl⟩ | ⟨k, rfl⟩)
  · rw [SetLike.mem_coe, RingHom.mem_ker, unitRel]
    simp only [map_sub, map_mul, map_one, coe_eval₂Hom, eval₂_X, Sum.elim_inl, Sum.elim_inr,
      Units.val_mul, ← s.hw' i]
    linear_combination (s.w' i : R) * ((s.w' i)⁻¹ : Rˣ) * hz i + hz' i
  · rw [SetLike.mem_coe, RingHom.mem_ker, rowRel, map_sub, map_one, sub_eq_zero, map_prod]
    have h := congrArg (Units.val) (s.rows k)
    rw [Units.val_one, Units.coe_prod] at h
    rw [← h]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [map_mul, map_pw, map_pw, Units.val_mul]
    simp only [map_sub, map_mul, map_one, coe_eval₂Hom, eval₂_X, Sum.elim_inl, Sum.elim_inr,
      Units.val_mul, ← s.hw' j]
    congr 1
    · exact (pw_units _ rfl (by linear_combination (-((s.w j)⁻¹ : Rˣ) : R) * hz' j) _).symm
    · exact (pw_units _ rfl (by linear_combination (-((s.w' j)⁻¹ : Rˣ) : R) * hz j) _).symm

/-- **The homomorphism of a solution.** -/
def lift (s : NZSolution R ι A B) : GluingRing A B →+* R :=
  Ideal.Quotient.lift (relIdeal A B) (liftPoly s) (liftPoly_eq_zero s)

theorem lift_univ_w (s : NZSolution R ι A B) (i : ι) : lift s ((univ A B).w i) = s.w i := by
  rw [univ_w, lift, Ideal.Quotient.lift_mk, liftPoly, coe_eval₂Hom, eval₂_X, Sum.elim_inl]

theorem _root_.QOU.Archimedean.NeumannZagierBloch.NZSolution.ext_w {s t : NZSolution R ι A B}
    (h : ∀ i, (s.w i : R) = t.w i) : s = t := by
  obtain ⟨w, w', hw, r⟩ := s
  obtain ⟨v, v', hv, r'⟩ := t
  obtain rfl : w = v := funext fun i => Units.ext (h i)
  obtain rfl : w' = v' := funext fun i => Units.ext ((hw i).trans (hv i).symm)
  rfl

/-- **Each solution is an image of the universal one.** -/
theorem univ_map_lift (s : NZSolution R ι A B) : (univ A B).map (lift s) = s :=
  NZSolution.ext_w fun i => by
    rw [NZSolution.map_w]
    exact lift_univ_w s i

/-- **A homomorphism from the universal ring is determined by the shapes.** -/
theorem hom_ext {φ ψ : GluingRing A B →+* R}
    (h : ∀ i, φ ((univ A B).w i) = ψ ((univ A B).w i)) : φ = ψ := by
  have hs : (univ A B).map φ = (univ A B).map ψ := NZSolution.ext_w fun i => by
    rw [NZSolution.map_w, NZSolution.map_w]
    exact h i
  refine Ideal.Quotient.ringHom_ext (MvPolynomial.ringHom_ext (fun n => by simp) ?_)
  rintro (i | i)
  · exact h i
  · have e : Ideal.Quotient.mk (relIdeal A B) (C' i) =
        ((((univ A B).w i)⁻¹ * ((univ A B).w' i)⁻¹ : (GluingRing A B)ˣ) : GluingRing A B) := by
      change _ = (1 - Ideal.Quotient.mk _ (Z i)) * Ideal.Quotient.mk _ (C' i) *
        (Ideal.Quotient.mk _ (Z i) * Ideal.Quotient.mk _ (C' i))
      have h := mk_unitRel (A := A) (B := B) i
      simp only [unitRel, map_sub, map_mul, map_one] at h
      linear_combination (-Ideal.Quotient.mk (relIdeal A B) (C' i)) * h
    have hm : ∀ χ : GluingRing A B →+* R, χ (Ideal.Quotient.mk (relIdeal A B) (C' i)) =
        (((((univ A B).map χ).w i)⁻¹ * (((univ A B).map χ).w' i)⁻¹ : Rˣ) : R) := fun χ => by
      rw [e, NZSolution.map_w, NZSolution.map_w', ← map_inv, ← map_inv, ← map_mul]
      rfl
    change φ (Ideal.Quotient.mk _ (C' i)) = ψ (Ideal.Quotient.mk _ (C' i))
    rw [hm, hm, hs]

/-- **The solutions over `R` are the homomorphisms from the universal ring to `R`.** -/
def equiv : (GluingRing A B →+* R) ≃ NZSolution R ι A B where
  toFun φ := (univ A B).map φ
  invFun := lift
  left_inv _ := hom_ext fun i => lift_univ_w _ i
  right_inv := univ_map_lift

/-! ### The universal Bloch class -/

section Class

/-- The universal ring is not zero when there is one solution over a ring that is not zero. -/
theorem nontrivial_of_solution {S : Type*} [CommRing S] [Nontrivial S] (s : NZSolution S ι A B) :
    Nontrivial (GluingRing A B) := (lift s).domain_nontrivial

variable [DecidableEq ι] [Nontrivial (GluingRing A B)] [DecidableEq (GluingRing A B)] [Nontrivial R]
  [DecidableEq R]

/-- **Every Bloch class of a solution is the image of the universal class.** -/
theorem preMap_lift_univ (s : NZSolution R ι A B) :
    preMap (lift s) (nzClass (univ A B)) = nzClass s := by
  rw [preMap_nzClass, univ_map_lift]

/-- `det B` times the universal class is in the Bloch group of the universal ring. -/
theorem det_smul_univ_mem_blochGroup (hS : (A * B.transpose).IsSymm) :
    B.det • nzClass (univ A B) ∈ BlochGroup (GluingRing A B) :=
  det_smul_nzClass_mem_blochGroup hS _

end Class

end

end QOU.Archimedean.UniversalGluingRing
