import MathlibExt.DualQuasiBialgebra.Crossing
import MathlibExt.DualQuasiBialgebra.ProductAntipode

/-!
# The crossing of a product and of lines

`HopfTransmutation.Crossing R H` is a crossing on a Hopf algebra whose antipode reverses products and whose matrix
coefficients span.

* `Crossing.ofQuasitriangular`: a dual quasitriangular form with these two properties is a crossing.
* `coefficientsSpan_prod`, `coefficientsSpan_line`, `coefficientsSpan_base`: matrix coefficients span a product if they span
  both factors; they span a group algebra, and the base ring.
* `Crossing.prod`, `Crossing.line`, `Crossing.base`: the crossings.

No hypothesis on the commutative ring `R` is needed.
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra DualQuasiBialgebra.CharacterBalancing DualQuasiBialgebra.DualComodule

namespace DualQuasiBialgebra.CharacterBalancing

variable {R H K : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] [Ring K] [HopfAlgebra R K]

/-- A map of coalgebras keeps matrix coefficients. -/
theorem Corep.map {ι : Type*} [Fintype ι] [DecidableEq ι] {C : ι → ι → H} (hC : Corep (R := R) C) (f : H →ₗc[R] K) :
    Corep (R := R) fun i j => f (C i j) where
  coprod_eq i j := by
    rw [← CoalgHomClass.map_comp_comul_apply, hC.coprod_eq, map_sum]
    rfl
  counit_eq i j := (CoalgHomClass.counit_comp_apply f _).trans (hC.counit_eq i j)

/-- The matrix coefficients of a product span, if those of the factors span. -/
theorem coefficientsSpan_prod (hH : CoefficientsSpan R H) (hK : CoefficientsSpan R K) : CoefficientsSpan R (H ⊗[R] K) := by
  intro x
  induction x with
  | add a b ha hb => exact Submodule.add_mem _ ha hb
  | tmul h k =>
    refine Submodule.span_induction₂ (p := fun h k _ _ => h ⊗ₜ[R] k ∈ Submodule.span R
      {y | ∃ (m : ℕ) (C : Fin m → Fin m → H ⊗[R] K), Corep (R := R) C ∧ ∃ i j, y = C i j}) ?_ ?_ ?_ ?_ ?_ ?_ ?_ (hH h) (hK k)
    · rintro _ _ ⟨m, D, hD, i, j, rfl⟩ ⟨m', E, hE, a, b, rfl⟩
      refine Submodule.subset_span ⟨m * m', _, isCorep_reindex (isCorep_mul (hD.map (inclL R H K)) (hE.map (inclR R H K)))
        finProdFinEquiv.symm, finProdFinEquiv (i, a), finProdFinEquiv (j, b), ?_⟩
      simp only [Equiv.symm_apply_apply]
      exact (congrArg₂ (· ⊗ₜ[R] ·) (_root_.mul_one (D i j)).symm (_root_.one_mul (E a b)).symm).trans
        (Algebra.TensorProduct.tmul_mul_tmul (D i j) 1 1 (E a b)).symm
    · intro b _; rw [TensorProduct.zero_tmul]; exact Submodule.zero_mem _
    · intro a _; rw [TensorProduct.tmul_zero]; exact Submodule.zero_mem _
    · intro a b c _ _ _ h h'; rw [TensorProduct.add_tmul]; exact Submodule.add_mem _ h h'
    · intro a b c _ _ _ h h'; rw [TensorProduct.tmul_add]; exact Submodule.add_mem _ h h'
    · intro c a b _ _ h; rw [← TensorProduct.smul_tmul']; exact Submodule.smul_mem _ c h
    · intro c a b _ _ h; rw [TensorProduct.tmul_smul]; exact Submodule.smul_mem _ c h

/-- A group-like element is a matrix coefficient of size one. -/
theorem corep_of_groupLike {g : H} (hg : GroupLike R g) : Corep (R := R) fun _ _ : Fin 1 => g where
  coprod_eq _ _ := hg.1.trans (Fin.sum_univ_one fun _ => g ⊗ₜ[R] g).symm
  counit_eq i j := hg.2.trans (ite_eq_left (Subsingleton.elim i j)).symm

/-- The elements of the group are matrix coefficients, and they span the group algebra. -/
theorem coefficientsSpan_line {G : Type*} [CommGroup G] : CoefficientsSpan R (MonoidAlgebra R G) := by
  intro x
  induction x using MonoidAlgebra.induction_linear with
  | zero => exact Submodule.zero_mem _
  | add a b ha hb => exact Submodule.add_mem _ ha hb
  | single g c =>
    rw [show MonoidAlgebra.single g c = c • δ R g by simp [δ]]
    exact Submodule.smul_mem _ c (Submodule.subset_span ⟨1, _, corep_of_groupLike (groupLike_δ g), 0, 0, rfl⟩)

theorem coefficientsSpan_base : CoefficientsSpan R R := fun c => by
  rw [show c = c • (1 : R) from (_root_.mul_one c).symm]
  exact Submodule.smul_mem _ c (Submodule.subset_span ⟨1, _, corep_of_groupLike ⟨Bialgebra.comul_one, Bialgebra.counit_one⟩,
    0, 0, rfl⟩)

end DualQuasiBialgebra.CharacterBalancing

namespace HopfTransmutation

variable {R H K : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] [Ring K] [HopfAlgebra R K]

/-- A dual quasitriangular form on a Hopf algebra spanned by its matrix coefficients is a crossing. -/
@[reducible] def Crossing.ofQuasitriangular (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H))
    (hS : IsAntipode R (HopfAlgebra.antipode R (A := H))) (hH : CoefficientsSpan R H) : Crossing R H where
  u := T.r
  left := T.mul_left_apply
  right := T.mul_right_apply
  comm := T.quasi_comm
  isAntipode := hS
  span := hH

theorem quasitriangular_ofQuasitriangular (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H))
    (hS : IsAntipode R (HopfAlgebra.antipode R (A := H))) (hH : CoefficientsSpan R H) :
    quasitriangular (Crossing.ofQuasitriangular T hS hH) = T := rfl

/-- **The crossing of a product.** -/
@[reducible] noncomputable def Crossing.prod (s : Crossing R H) (t : Crossing R K) : Crossing R (H ⊗[R] K) :=
  .ofQuasitriangular ((quasitriangular s).prod (quasitriangular t)) (isAntipode_prod s.isAntipode t.isAntipode)
    (coefficientsSpan_prod s.span t.span)

/-- **The crossing of lines** with charges in a commutative group `G` and a bicharacter `χ`. -/
@[reducible] noncomputable def Crossing.line {G : Type*} [CommGroup G] (χ : G → G → Rˣ)
    (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z) (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) :
    Crossing R (MonoidAlgebra R G) :=
  .ofQuasitriangular (lineCrossing χ hl hr) isAntipode_line coefficientsSpan_line

end HopfTransmutation
