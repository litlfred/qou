import QOU.Core.QFaithfulObservableUniverseWitness

/-!
# The finite model of a quantum observable universe

Over every nonzero commutative Noetherian ring `R` and for every unit `q`, the finite free `R`-modules with
weights in `ℤ² × ℤ²`, braided by `q^{B(a,b)}`, carry a quantum observable universe with fundamental object
the doublet of weights `±(1,0)` and Haar object the `2 × 2` matrices on a doublet of weights `±(1,1)`.

* `cartanUniverse`: the model.
* `universe_exists_every_item`: every item of `prop:quantum-observable-universe-exists`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct

universe w

namespace QOU.CartanUniverse

open QOU.FreeFin QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat

/-- **The finite model**, over a nonzero commutative Noetherian ring and for a unit `q`. -/
noncomputable def cartanUniverse (R : Type w) [CommRing R] [IsNoetherianRing R] [Nontrivial R] (q : Rˣ) :
    QOU.QuantumObservableUniverse.{w + 1, w, w} R where
  C := CartanCat R q
  frobHopf := frobHopfM2 q
  fibreFunctor := CartanCat.fibreFunctorC R q
  frobenius_symmetric := frobenius_symmetric_M2 q
  unitEndEquiv := CartanCat.unitEndEquivC R q
  differentialForms := kernelForkM2 q
  differentialForms_isLimit := kernelForkM2_isLimit q
  adjointObj := adObj q
  adjointIncl := adInclC q
  adjoint_mono := adInclC_mono q
  adjoint_augmented := adInclC_augmented q
  adjoint_nontrivial := adInclC_ne_zero q
  adjoint_vanishing := unit_to_adObj_subsingleton q
  fundamentalObj := objVf q
  exteriorSquare := 𝟙_ (CartanCat R q)
  exteriorSquareProj := detVC q
  exteriorSquare_epi := detVC_epi q
  volumeIso := Iso.refl _
  twistScalar := q
  twistScalarInv := (q⁻¹ : Rˣ)
  twistScalar_mul_inv := q.mul_inv
  twist_fundamental := twist_objVf q
  exteriorSquare_antisym := detVC_antisym q
  coform := coformVC q
  coform_snake_left := coformVC_snake_left q
  coform_snake_right := coformVC_snake_right q
  vacuumNoetherian := by
    rw [transcribedCoformC_eq]
    exact MathlibExt.VacuumAlgebra.isNoetherianAlg_det R

/-- The weights `±(1,1)` of the doublet `U`. -/
def wtU : Fin 2 → Wt := ![((1, 1), (0, 0)), ((-1, -1), (0, 0))]

/-- The position of the matrix unit `E_{ij}`. -/
def unitIdx (i j : Fin 2) : Fin 4 := ⟨2 * i.val + j.val, by omega⟩

variable {R : Type w} [CommRing R]

/-- `E_{ij} E_{kl} = δ_{jk} E_{il}`. -/
theorem mulAL_units (i j k l : Fin 2) :
    mulAL (eb (unitIdx i j) ⊗ₜ[R] eb (unitIdx k l) : F4 R ⊗[R] F4 R) =
      if j = k then eb (unitIdx i l) else 0 := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    (ext m; fin_cases m <;> simp [unitIdx, eb, mulAL_tmul])

/-- If `q² = 1`, the braiding of the fundamental object with itself is an involution. -/
theorem braiding_symmetric_on_Vf (q : Rˣ) (hq2 : (q : R) ^ 2 = 1) :
    (β_ (objVf (R := R) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom = 𝟙 (objVf q ⊗ objVf q) := by
  have hu : q * q = 1 := Units.ext (by rw [Units.val_mul, Units.val_one, ← pow_two, hq2])
  have hw : ∀ i j : Fin 2, lorentzForm (wtV i) (wtV j) = 1 ∨ lorentzForm (wtV i) (wtV j) = -1 := by decide
  have hz : ∀ i j : Fin 2, q ^ lorentzForm (wtV j) (wtV i) * q ^ lorentzForm (wtV i) (wtV j) = 1 := fun i j => by
    have hi : q⁻¹ = q := inv_eq_of_mul_eq_one_left hu
    rcases hw i j with h | h <;> rcases hw j i with h' | h' <;> simp [h, h', hi, hu]
  let b := (Pi.basisFun R (Fin 2)).tensorProduct (Pi.basisFun R (Fin 2))
  let β : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] (Fin 2 → R) ⊗[R] (Fin 2 → R) := (braidRaw q (mkBasisObj q wtV) (mkBasisObj q wtV)).hom.hom
  have hb : ∀ i j : Fin 2, β (eb i ⊗ₜ[R] eb j) = ((q ^ lorentzForm (wtV i) (wtV j) : Rˣ) : R) • (eb j ⊗ₜ[R] eb i) := fun i j =>
    braidRaw_eb_tmul q wtV wtV i j
  have key : β ∘ₗ β = LinearMap.id := b.ext fun ⟨i, j⟩ => by
    have he : b (i, j) = eb i ⊗ₜ[R] eb j := by
      rw [Module.Basis.tensorProduct_apply, Pi.basisFun_apply, Pi.basisFun_apply]; rfl
    rw [he, LinearMap.comp_apply, hb, map_smul, hb, smul_smul, ← Units.val_mul, mul_comm, hz, Units.val_one, one_smul, LinearMap.id_apply]
  apply CartanCat.hom_ext
  rw [CartanCat.comp_hom, CartanCat.braiding_hom_hom, CartanCat.id_hom]
  ext1
  apply ModuleCat.hom_ext; exact key

/-- **The existence of a quantum observable universe, every item.** Let `R` be a nonzero commutative Noetherian ring
and `q` a unit. `cartanUniverse R q` is a quantum observable universe over `R` such that:
(1) its category is that of the finite free `R`-modules with a complete finite family of orthogonal weight idempotents
`P_a`, `a ∈ ℤ² × ℤ²`. The morphisms are the linear maps that commute with them. The braiding is `q^{B(a,b)}` times
the flip on weights `a`, `b`, and the twist is `q^{B(a,a)}` on weight `a`, where
`B(a, b) = a₁b₁ - a₂b₂ + 2a₃b₃ - a₃b₄ - a₄b₃ + 2a₄b₄`. Every object has a dual.
(2) The fundamental object is the doublet of weights `±(1,0)`, with volume form the determinant, and its coform is
`e₁ ⊗ e₀ - e₀ ⊗ e₁`.
(3) The Haar object is the algebra of `2 × 2` matrices, with `E_{ij}` in the weight `uᵢ - uⱼ`, `u = ±(1,1)`, the
trace as counit and the adjugate as antipode, an involution.
(4) The adjoint object has weights `±(2,2)` and receives no nonzero morphism from the unit.
(5) The braiding of the fundamental object with itself is an involution exactly when `q² = 1`. -/
theorem universe_exists_every_item [IsNoetherianRing R] [Nontrivial R] (q : Rˣ) :
    ((cartanUniverse R q).C = CartanCat R q ∧
      (∀ a b : Wt, lorentzForm a b = a.1.1 * b.1.1 - a.1.2 * b.1.2 +
        (2 * a.2.1 * b.2.1 - a.2.1 * b.2.2 - a.2.2 * b.2.1 + 2 * a.2.2 * b.2.2)) ∧
      (∀ (X Y : CartanCat R q) (f : X.V ⟶ Y.V), (∃ g : X ⟶ Y, g.hom = f) ↔
        ∀ a, X.wtProj a ≫ f = f ≫ Y.wtProj a) ∧
      (∀ (X Y : CartanCat R q) (a b : Wt), (X.wtProj a ⊗ₘ Y.wtProj b) ≫ (β_ X Y).hom.hom =
        ((q ^ lorentzForm a b : Rˣ) : R) • ((X.wtProj a ⊗ₘ Y.wtProj b) ≫ (β_ X.V Y.V).hom)) ∧
      (∀ (X : CartanCat R q) (a : Wt), X.wtProj a ≫ (MathlibExt.BalancedCategory.twist X).hom =
        ((q ^ lorentzForm a a : Rˣ) : R) • X.wtProj a) ∧
      ∀ X : CartanCat R q, Nonempty (HasRightDual X)) ∧
    ((cartanUniverse R q).fundamentalObj = mkBasisObj q ![((1, 0), (0, 0)), ((-1, 0), (0, 0))] ∧
      (cartanUniverse R q).exteriorSquareProj = detVC q ∧
      (∀ x y : Fin 2 → R, (detVC (R := R) q).hom.hom (x ⊗ₜ[R] y) = x 0 * y 1 - x 1 * y 0) ∧
      (cartanUniverse R q).coform = coformVC q ∧
      (coformVC (R := R) q).hom.hom (1 : R) = (eb 1 : Fin 2 → R) ⊗ₜ[R] eb 0 - (eb 0 : Fin 2 → R) ⊗ₜ[R] eb 1 ∧
      (cartanUniverse R q).twistScalar = q) ∧
    ((cartanUniverse R q).frobHopf = frobHopfM2 q ∧
      (frobHopfM2 (R := R) q).obj = mkBasisObj q wtA ∧
      (∀ i j, wtA (unitIdx i j) = wtU i - wtU j) ∧
      (∀ i j k l : Fin 2, (frobHopfM2 (R := R) q).mul.hom.hom (eb (unitIdx i j) ⊗ₜ[R] eb (unitIdx k l)) =
        if j = k then eb (unitIdx i l) else (0 : F4 R)) ∧
      (∀ x : F4 R, (frobHopfM2 (R := R) q).counit.hom.hom x = x 0 + x 3) ∧
      (∀ x : F4 R, (frobHopfM2 (R := R) q).antipode.hom.hom x = ![x 3, -x 1, -x 2, x 0]) ∧
      (frobHopfM2 (R := R) q).antipode ≫ (frobHopfM2 q).antipode = 𝟙 _) ∧
    ((cartanUniverse R q).adjointObj = mkBasisObj q ![((2, 2), (0, 0)), ((-2, -2), (0, 0))] ∧
      Subsingleton (𝟙_ (CartanCat R q) ⟶ adObj q)) ∧
    ((q : R) ^ 2 ≠ 1 ↔ (β_ (objVf (R := R) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom ≠
      𝟙 (objVf q ⊗ objVf q)) :=
  ⟨⟨rfl, fun _ _ => rfl, fun X Y f => ⟨fun ⟨g, hg⟩ a => hg ▸ g.comm a, fun h => ⟨⟨f, h⟩, rfl⟩⟩,
      fun X Y a b => by rw [braiding_hom_hom]; exact braidRaw_on_proj q X Y a b,
      fun X a => twistRaw_on_proj q X a, fun X => ⟨hasRightDualC X⟩⟩,
    ⟨rfl, rfl, fun _ _ => rfl, rfl, by
      change coformVL (R := R) 1 = _
      rw [coformVL_apply, one_smul]; rfl, rfl⟩,
    ⟨rfl, rfl, by decide, mulAL_units, fun _ => rfl, fun _ => rfl, frobHopfM2_antipode_involutive q⟩,
    ⟨rfl, unit_to_adObj_subsingleton q⟩, braiding_not_symmetric_on_Vf q, fun h h2 => h (braiding_symmetric_on_Vf q h2)⟩

end QOU.CartanUniverse
