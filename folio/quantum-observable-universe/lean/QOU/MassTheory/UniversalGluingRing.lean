import QOU.MassTheory.PreBlochRingHom
import QOU.Core.GluingLattice
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# The universal ring of a system of gluing equations

A system of gluing equations is a homomorphism `ρ : L → ExpVec ι` from a group of equations to the lattice
of exponents (`QOU.Core.GluingLattice`). A solution over a commutative ring `R` (`Solution R ρ`) is a family
of units `z_j` with `1 − z_j` units and `∏_j z_j ^ a_j (1 − z_j) ^ b_j = 1` for each exponent vector
`(a, b) = ρ x`. There is a smallest ring with a solution:

  `GluingRing ρ = ℤ[z_j^{±1}, (1 − z_j)^{±1}] / (∏_j z_j ^ a_j (1 − z_j) ^ b_j − 1)`.

* `univ ρ`: the solution in it.
* `lift s`, `univ_map_lift`, `hom_ext`, `equiv`: each solution `s` over `R` is the image of `univ` under
  exactly one homomorphism `GluingRing ρ → R`.
* `Solution.map`, `preMap_blochClass`: base change of a solution and of its class.
* `preMap_lift_univ`: **the Bloch class of every solution is the image of the class of `univ`**. So every
  identity between classes that is proved over `GluingRing ρ` holds for each solution, over each ring.
* `smul_blochClass_mem`: when `ρ` is isotropic and `m` is a common denominator of `ρ`, then `m` times the
  class of each solution is in the Bloch group.

No field, order, limit or value of a shape enters.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [zickert2015] Zickert, The extended Bloch group and algebraic K-theory, J. Reine Angew. Math. 704 (2015) 21-54, §3.
-/

set_option autoImplicit false

namespace QOU.Archimedean.UniversalGluingRing

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.PreBlochRingHom QOU.Core.GluingLattice MvPolynomial

noncomputable section

variable {ι L : Type*} [Fintype ι] [AddCommGroup L]

/-! ### Solutions -/

/-- **A solution of the gluing equations `ρ` over `R`**: shapes `z_j` and `1 − z_j`, all units, with
`∏_j z_j ^ a_j (1 − z_j) ^ b_j = 1` for each `(a, b) = ρ x`. -/
structure Solution (R : Type*) [CommRing R] (ρ : L →+ ExpVec ι) where
  /-- The shapes. -/
  w : ι → Rˣ
  /-- The complementary shapes `1 − z`. -/
  w' : ι → Rˣ
  hw' : ∀ i, (w' i : R) = 1 - w i
  rows : ∀ x, ∏ j, (w j ^ (ρ x).1 j * w' j ^ (ρ x).2 j) = 1

/-- A solution is determined by its shapes. -/
theorem Solution.ext_w {R : Type*} [CommRing R] {ρ : L →+ ExpVec ι} {s t : Solution R ρ}
    (h : ∀ i, (s.w i : R) = t.w i) : s = t := by
  obtain ⟨w, w', hw, r⟩ := s
  obtain ⟨v, v', hv, r'⟩ := t
  obtain rfl : w = v := funext fun i => Units.ext (h i)
  obtain rfl : w' = v' := funext fun i => Units.ext ((hw i).trans (hv i).symm)
  rfl

/-- The image of a solution under a homomorphism. -/
@[simps] def Solution.map {R S : Type*} [CommRing R] [CommRing S] {ρ : L →+ ExpVec ι}
    (s : Solution R ρ) (φ : R →+* S) : Solution S ρ where
  w i := Units.map (φ : R →* S) (s.w i)
  w' i := Units.map (φ : R →* S) (s.w' i)
  hw' i := by simp [s.hw' i]
  rows x := by
    have h := congrArg (Units.map (φ : R →* S)) (s.rows x)
    simpa only [map_prod, map_mul, map_zpow, map_one] using h

/-- The equations of a solution, written additively. -/
theorem Solution.combo_eq_zero {R : Type*} [CommRing R] {ρ : L →+ ExpVec ι} (s : Solution R ρ) (x : L) :
    combo (fun j => Additive.ofMul (s.w j)) (fun j => Additive.ofMul (s.w' j)) (ρ x) = 0 := by
  have h := congrArg Additive.ofMul (s.rows x)
  simpa [combo_apply, ofMul_prod, ofMul_mul, ofMul_zpow] using h

section BlochClass

variable {R S : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]
  [CommRing S] [Nontrivial S] [DecidableEq S] {ρ : L →+ ExpVec ι}

/-- **The Bloch class of a solution**, `∑_i [z_i]`. -/
def Solution.blochClass (s : Solution R ρ) : PreBloch R := shapeClass fun i => (s.w i : R)

theorem Solution.isUnit_sub (s : Solution R ρ) (i : ι) : IsUnit (1 - (s.w i : R)) :=
  s.hw' i ▸ (s.w' i).isUnit

/-- **The class of a solution is natural.** -/
theorem preMap_blochClass (φ : R →+* S) (s : Solution R ρ) :
    preMap φ s.blochClass = (s.map φ).blochClass :=
  preMap_shapeClass φ (fun i => (s.w i).isUnit) s.isUnit_sub

/-- **The Bloch class of an isotropic system**: a common denominator times the class is in the Bloch
group. -/
theorem smul_blochClass_mem [DecidableEq ι] (hI : Isotropic ρ) {m : ℤ} (hm : Clears ρ m)
    (s : Solution R ρ) : m • s.blochClass ∈ BlochGroup R := by
  rw [BlochGroup, AddMonoidHom.mem_ker, map_zsmul, Solution.blochClass, shapeClass, map_sum]
  have h : ∀ i, deltaP (wedge R) wedge_antisymm (cls (s.w i : R)) =
      wedge R (Additive.ofMul (s.w i)) (Additive.ofMul (s.w' i)) := fun i => by
    rw [cls, deltaP_mk, delta_gen _ (s.w i).isUnit (s.isUnit_sub i), ← s.hw' i, u_units, u_units]
  simp only [h]
  exact smul_sum_eq_zero (wedge R) wedge_self hI hm s.combo_eq_zero

end BlochClass

/-! ### The universal ring -/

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

variable (ρ : L →+ ExpVec ι)

/-- The polynomials `z_i` and `c_i`, where `c_i` stands for `1 / (z_i (1 − z_i))`. -/
abbrev Z (i : ι) : MvPolynomial (ι ⊕ ι) ℤ := X (Sum.inl i)

/-- The polynomial `c_i`. -/
abbrev C' (i : ι) : MvPolynomial (ι ⊕ ι) ℤ := X (Sum.inr i)

/-- The relation `z_i (1 − z_i) c_i = 1`. -/
def unitRel (i : ι) : MvPolynomial (ι ⊕ ι) ℤ := Z i * (1 - Z i) * C' i - 1

/-- The relation of the equation `k`. -/
def rowRel (k : L) : MvPolynomial (ι ⊕ ι) ℤ :=
  ∏ j, (pw (Z j) ((1 - Z j) * C' j) ((ρ k).1 j) * pw (1 - Z j) (Z j * C' j) ((ρ k).2 j)) - 1

/-- The ideal of the relations. -/
def relIdeal : Ideal (MvPolynomial (ι ⊕ ι) ℤ) :=
  Ideal.span (Set.range unitRel ∪ Set.range (rowRel ρ))

/-- **The universal ring of the gluing equations `ρ`.** -/
abbrev GluingRing : Type _ := MvPolynomial (ι ⊕ ι) ℤ ⧸ relIdeal ρ

variable {ρ}

theorem mk_unitRel (i : ι) : (Ideal.Quotient.mk (relIdeal ρ)) (unitRel i) = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Or.inl ⟨i, rfl⟩))

theorem mk_rowRel (k : L) : (Ideal.Quotient.mk (relIdeal ρ)) (rowRel ρ k) = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Or.inr ⟨k, rfl⟩))

variable (ρ)

theorem mk_unit_eq (i : ι) : Ideal.Quotient.mk (relIdeal ρ) (Z i) *
    (1 - Ideal.Quotient.mk (relIdeal ρ) (Z i)) * Ideal.Quotient.mk (relIdeal ρ) (C' i) = 1 := by
  have h := mk_unitRel (ρ := ρ) i
  rwa [unitRel, map_sub, map_mul, map_mul, map_sub, map_one, sub_eq_zero] at h

/-- The universal shape, a unit. -/
def shape (i : ι) : (GluingRing ρ)ˣ where
  val := Ideal.Quotient.mk _ (Z i)
  inv := (1 - Ideal.Quotient.mk _ (Z i)) * Ideal.Quotient.mk _ (C' i)
  val_inv := by linear_combination mk_unit_eq ρ i
  inv_val := by linear_combination mk_unit_eq ρ i

/-- The complement of the universal shape, a unit. -/
def coshape (i : ι) : (GluingRing ρ)ˣ where
  val := 1 - Ideal.Quotient.mk _ (Z i)
  inv := Ideal.Quotient.mk _ (Z i) * Ideal.Quotient.mk _ (C' i)
  val_inv := by linear_combination mk_unit_eq ρ i
  inv_val := by linear_combination mk_unit_eq ρ i

theorem shape_rows (k : L) : ∏ j, (shape ρ j ^ (ρ k).1 j * coshape ρ j ^ (ρ k).2 j) = 1 := by
  have hk := mk_rowRel (ρ := ρ) k
  rw [rowRel, map_sub, map_one, sub_eq_zero, map_prod] at hk
  refine Units.ext ?_
  rw [Units.val_one, Units.coe_prod]
  refine Eq.trans (Finset.prod_congr rfl fun j _ => ?_) hk
  rw [Units.val_mul, map_mul, map_pw, map_pw, map_mul, map_mul, map_sub, map_one]
  exact congrArg₂ (· * ·) (pw_units (shape ρ j) rfl rfl _) (pw_units (coshape ρ j) rfl rfl _)

/-- **The universal solution.** -/
def univ : Solution (GluingRing ρ) ρ where
  w := shape ρ
  w' := coshape ρ
  hw' _ := rfl
  rows := shape_rows ρ

theorem univ_w (i : ι) : ((univ ρ).w i : GluingRing ρ) = Ideal.Quotient.mk _ (Z i) := rfl

variable {ρ} {R : Type*} [CommRing R]

/-- The homomorphism of a solution, on polynomials. -/
def liftPoly (s : Solution R ρ) : MvPolynomial (ι ⊕ ι) ℤ →+* R :=
  eval₂Hom (Int.castRingHom R)
    (Sum.elim (fun i => (s.w i : R)) fun i => (((s.w i)⁻¹ * (s.w' i)⁻¹ : Rˣ) : R))

theorem liftPoly_eq_zero (s : Solution R ρ) (a : MvPolynomial (ι ⊕ ι) ℤ)
    (ha : a ∈ relIdeal ρ) : liftPoly s a = 0 := by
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
def lift (s : Solution R ρ) : GluingRing ρ →+* R :=
  Ideal.Quotient.lift (relIdeal ρ) (liftPoly s) (liftPoly_eq_zero s)

theorem lift_univ_w (s : Solution R ρ) (i : ι) : lift s ((univ ρ).w i) = s.w i := by
  rw [univ_w, lift, Ideal.Quotient.lift_mk, liftPoly, coe_eval₂Hom, eval₂_X, Sum.elim_inl]

/-- **Each solution is an image of the universal one.** -/
theorem univ_map_lift (s : Solution R ρ) : (univ ρ).map (lift s) = s :=
  Solution.ext_w fun i => by
    rw [Solution.map_w]
    exact lift_univ_w s i

/-- **A homomorphism from the universal ring is determined by the shapes.** -/
theorem hom_ext {φ ψ : GluingRing ρ →+* R}
    (h : ∀ i, φ ((univ ρ).w i) = ψ ((univ ρ).w i)) : φ = ψ := by
  have hs : (univ ρ).map φ = (univ ρ).map ψ := Solution.ext_w fun i => by
    rw [Solution.map_w, Solution.map_w]
    exact h i
  refine Ideal.Quotient.ringHom_ext (MvPolynomial.ringHom_ext (fun n => by simp) ?_)
  rintro (i | i)
  · exact h i
  · have e : Ideal.Quotient.mk (relIdeal ρ) (C' i) =
        ((((univ ρ).w i)⁻¹ * ((univ ρ).w' i)⁻¹ : (GluingRing ρ)ˣ) : GluingRing ρ) := by
      change _ = (1 - Ideal.Quotient.mk _ (Z i)) * Ideal.Quotient.mk _ (C' i) *
        (Ideal.Quotient.mk _ (Z i) * Ideal.Quotient.mk _ (C' i))
      have h := mk_unitRel (ρ := ρ) i
      simp only [unitRel, map_sub, map_mul, map_one] at h
      linear_combination (-Ideal.Quotient.mk (relIdeal ρ) (C' i)) * h
    have hm : ∀ χ : GluingRing ρ →+* R, χ (Ideal.Quotient.mk (relIdeal ρ) (C' i)) =
        (((((univ ρ).map χ).w i)⁻¹ * (((univ ρ).map χ).w' i)⁻¹ : Rˣ) : R) := fun χ => by
      rw [e, Solution.map_w, Solution.map_w', ← map_inv, ← map_inv, ← map_mul]
      rfl
    change φ (Ideal.Quotient.mk _ (C' i)) = ψ (Ideal.Quotient.mk _ (C' i))
    rw [hm, hm, hs]

/-- **The solutions over `R` are the homomorphisms from the universal ring to `R`.** -/
def equiv : (GluingRing ρ →+* R) ≃ Solution R ρ where
  toFun φ := (univ ρ).map φ
  invFun := lift
  left_inv _ := hom_ext fun i => lift_univ_w _ i
  right_inv := univ_map_lift

/-! ### The universal Bloch class -/

section Class

/-- The universal ring is not zero when there is one solution over a ring that is not zero. -/
theorem nontrivial_of_solution {S : Type*} [CommRing S] [Nontrivial S] (s : Solution S ρ) :
    Nontrivial (GluingRing ρ) := (lift s).domain_nontrivial

variable [Nontrivial (GluingRing ρ)] [DecidableEq (GluingRing ρ)] [Nontrivial R]
  [DecidableEq R]

/-- **Every Bloch class of a solution is the image of the universal class.** -/
theorem preMap_lift_univ (s : Solution R ρ) :
    preMap (lift s) ((univ ρ).blochClass) = s.blochClass := by
  rw [preMap_blochClass, univ_map_lift]

end Class

end

end QOU.Archimedean.UniversalGluingRing
