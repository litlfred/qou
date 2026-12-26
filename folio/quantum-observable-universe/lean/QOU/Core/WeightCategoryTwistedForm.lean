import MathlibExt.QuantumSL2.BraidedFibre
import QOU.Core.QFaithfulObservableUniverseWitness

/-!
# A crossing that is not in the span of the identity and the cup-cap, at every loop value `-(t + t⁻¹)`

In the category `CartanCat R u` of weight modules the fundamental object `objVf u` is the sum of two objects of opposite
weight. For a unit `t`, the diagonal automorphism `(t, 1)` twists the volume form and the coform:

* `twistedForm (e₀ ⊗ e₁) = t`, `twistedForm (e₁ ⊗ e₀) = -1`;
* the snake identity holds (`twisted_snake_left`), and the loop value is `-(t + t⁻¹)` (`twisted_loop`);
* if `u⁴ ≠ 1`, the braiding is not a combination of the identity and the cup-cap (`braiding_not_span`);
* the form is an eigenvector of the braiding iff `t² = 1` (`twistedForm_eigen_iff`).

So the two hypotheses of `MathlibExt.QuantumSL2.exists_fibreEnd_braiding_eq` are both needed: for `t = 1` the loop value is
`-2`, and for `t² ≠ 1` the form is not an eigenvector.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct Functor.LaxMonoidal Functor.OplaxMonoidal

universe w

namespace QOU.QFaithfulWitness

open CartanCat QOU.FreeFin

variable {R : Type w} [CommRing R] (u : Rˣ)

/-- The diagonal map `(t, 1)` of `R²`. -/
def diagL (t : R) : (Fin 2 → R) →ₗ[R] (Fin 2 → R) :=
  LinearMap.pi ![t • LinearMap.proj 0, LinearMap.proj 1]

theorem diagL_eb (t : R) (i : Fin 2) : diagL t (eb i) = (if i = 0 then t else 1) • eb i := by
  ext k
  fin_cases i <;> fin_cases k <;> simp [diagL, eb]

/-- The diagonal endomorphism `(t, 1)` of the fundamental object. -/
def diagVf (t : R) : objVf (R := R) u ⟶ objVf u :=
  mkHomBasisTo u wtV (objVf u) (diagL t) (by
    intro i; ext k
    fin_cases i <;> fin_cases k <;> simp [wtV, eb, diagL])

theorem diagVf_comp {s t : R} (h : s * t = 1) : diagVf u s ≫ diagVf u t = 𝟙 (objVf u) := by
  apply CartanCat.Hom.ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro x
  change diagL t (diagL s x) = x
  funext k
  fin_cases k
  · change t * (s * x 0) = x 0; linear_combination x 0 * h
  · rfl

/-- The volume form twisted by `(t, 1)`. -/
noncomputable def twistedForm (t : R) : objVf (R := R) u ⊗ objVf u ⟶ 𝟙_ (CartanCat R u) :=
  diagVf u t ▷ objVf u ≫ detVC u

/-- The coform twisted by the inverse of `(t, 1)`. -/
noncomputable def twistedCoform (t : Rˣ) : 𝟙_ (CartanCat R u) ⟶ objVf (R := R) u ⊗ objVf u :=
  coformVC u ≫ objVf u ◁ diagVf u (↑t⁻¹ : R)

/-- The snake identity for the twisted pair. -/
theorem twisted_snake_left (t : Rˣ) :
    twistedCoform u t ▷ objVf u ≫ (α_ _ _ _).hom ≫ objVf u ◁ twistedForm u (t : R) =
      (λ_ (objVf (R := R) u)).hom ≫ (ρ_ (objVf u)).inv := by
  have h0 := coformVC_snake_left (R := R) u
  simp only [Iso.refl_hom, Category.comp_id] at h0
  rw [Iso.inv_comp_eq, Category.comp_id] at h0
  rw [← h0, Category.assoc, Category.assoc, Category.assoc, Iso.hom_inv_id, Category.comp_id, twistedCoform, twistedForm]
  have h1 : (objVf u ◁ diagVf u (↑t⁻¹ : R)) ▷ objVf u ≫ (α_ (objVf (R := R) u) (objVf u) (objVf u)).hom ≫
      objVf u ◁ (diagVf u (t : R) ▷ objVf u) = (α_ _ _ _).hom := by
    rw [associator_naturality_middle_assoc, ← MonoidalCategory.whiskerLeft_comp, ← comp_whiskerRight,
      diagVf_comp u (Units.inv_mul t), id_whiskerRight, MonoidalCategory.whiskerLeft_id, Category.comp_id]
  rw [comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc, reassoc_of% h1]

/-- The loop value of the twisted pair is `-(t + t⁻¹)`. -/
theorem twisted_loop (t : Rˣ) :
    ε (fibreFunctorC R u) ≫ (fibreFunctorC R u).map (twistedCoform u t ≫ twistedForm u (t : R)) ≫ η (fibreFunctorC R u) =
      (-((t : R) + ↑t⁻¹)) • 𝟙 _ := by
  apply ModuleCat.hom_ext
  refine LinearMap.ext_ring ?_
  change detVL ((diagL (t : R)).rTensor (Fin 2 → R) ((diagL (↑t⁻¹ : R)).lTensor (Fin 2 → R)
    (coformVL (1 : R)))) = -((t : R) + ↑t⁻¹) * 1
  rw [coformVL_apply, one_smul]
  simp only [map_sub, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, diagL_eb, detVL_tmul]
  simp [eb]
  ring

/-- **The crossing is not in the span of the identity and the cup-cap**, for every `t`, if `u⁴ ≠ 1`. -/
theorem braiding_not_span (h4 : (u : R) ^ 4 ≠ 1) (t : Rˣ) (a s : R) :
    MathlibExt.QuantumSL2.fibreEnd (fibreFunctorC R u) (objVf u) (β_ (objVf (R := R) u) (objVf u)).hom ≠
      a • 𝟙 _ + s • MathlibExt.QuantumSL2.fibreEnd (fibreFunctorC R u) (objVf u) (twistedForm u (t : R) ≫ twistedCoform u t) := by
  intro h
  have hL : ∀ v : (Fin 2 → R) ⊗[R] (Fin 2 → R), crossVf u v = a • v + s • ((diagL (↑t⁻¹ : R)).lTensor (Fin 2 → R)
      (coformVL (detVL ((diagL (t : R)).rTensor (Fin 2 → R) v)))) := fun v =>
    congrArg (fun φ => φ.hom v) h
  have w00 : lorentzForm (wtV 0) (wtV 0) = 1 := rfl
  have w01 : lorentzForm (wtV 0) (wtV 1) = -1 := rfl
  have w10 : lorentzForm (wtV 1) (wtV 0) = -1 := rfl
  have e00 := congrArg (coordVf 0 0) (hL (eb 0 ⊗ₜ[R] eb 0))
  have e01 := congrArg (coordVf 0 1) (hL (eb 0 ⊗ₜ[R] eb 1))
  have e01' := congrArg (coordVf 1 0) (hL (eb 0 ⊗ₜ[R] eb 1))
  have e10 := congrArg (coordVf 1 0) (hL (eb 1 ⊗ₜ[R] eb 0))
  have e10' := congrArg (coordVf 0 1) (hL (eb 1 ⊗ₜ[R] eb 0))
  simp only [crossVf_eb, map_smul, map_add, w00, w01, w10, zpow_one, zpow_neg, coordVf_tmul,
    LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, map_sub, diagL_eb, detVL_tmul, coformVL_apply] at e00 e01 e01' e10 e10'
  simp [eb] at e00 e01 e01' e10 e10'
  have h1 : (u : R) * ↑u⁻¹ = 1 := Units.mul_inv u
  have h2 : (t : R) * ↑t⁻¹ = 1 := Units.mul_inv t
  rw [← e00, ← e01'] at e01 e10
  have f1 : (u : R) ^ 2 = t := by linear_combination -(u : R) * e01 + (t : R) * h1
  have f2 : (u : R) ^ 2 = ↑t⁻¹ := by linear_combination -(u : R) * e10 + (↑t⁻¹ : R) * h1
  exact h4 (by linear_combination (u : R) ^ 2 * f1 + (t : R) * f2 + h2)

/-- The twisted form is an eigenvector of the braiding iff `t² = 1`. -/
theorem twistedForm_eigen_iff (t : R) :
    (∃ l : R, (fibreFunctorC R u).map ((β_ (objVf (R := R) u) (objVf u)).hom ≫ twistedForm u t) =
      l • (fibreFunctorC R u).map (twistedForm u t)) ↔ t ^ 2 = 1 := by
  have h1 : (u : R) * ↑u⁻¹ = 1 := Units.mul_inv u
  have w00 : lorentzForm (wtV 0) (wtV 0) = 1 := rfl
  have w01 : lorentzForm (wtV 0) (wtV 1) = -1 := rfl
  have w10 : lorentzForm (wtV 1) (wtV 0) = -1 := rfl
  have w11 : lorentzForm (wtV 1) (wtV 1) = 1 := rfl
  constructor
  · rintro ⟨l, h⟩
    have hL : ∀ v : (Fin 2 → R) ⊗[R] (Fin 2 → R), detVL ((diagL t).rTensor (Fin 2 → R) (crossVf u v)) =
        l • detVL ((diagL t).rTensor (Fin 2 → R) v) := fun v => congrArg (fun φ => φ.hom v) h
    have e01 := hL (eb 0 ⊗ₜ[R] eb 1)
    have e10 := hL (eb 1 ⊗ₜ[R] eb 0)
    simp only [crossVf_eb, map_smul, w01, w10, zpow_neg, zpow_one, LinearMap.rTensor_tmul, diagL_eb, detVL_tmul] at e01 e10
    simp [eb] at e01 e10
    linear_combination (u : R) * t * e10 + (u : R) * e01 + (1 - t ^ 2) * h1
  · intro ht
    refine ⟨-(↑u⁻¹ * t), ModuleCat.hom_ext ?_⟩
    change detVL ∘ₗ (diagL t).rTensor (Fin 2 → R) ∘ₗ crossVf u = (-(↑u⁻¹ * t)) • (detVL ∘ₗ (diagL t).rTensor (Fin 2 → R))
    apply eq_of_eb_tmul
    refine forall_fin2 ?_ ?_ <;> refine forall_fin2 ?_ ?_ <;>
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, crossVf_eb, map_smul, w00, w01, w10, w11, zpow_neg, zpow_one,
        LinearMap.rTensor_tmul, diagL_eb, detVL_tmul] <;> simp [eb]
    linear_combination -(↑u⁻¹ : R) * ht

end QOU.QFaithfulWitness
