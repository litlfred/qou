import MathlibExt.BilinearFormHopf
import Mathlib.RingTheory.Bialgebra.Equiv

/-!
# The Hopf algebra of a bilinear form does not see the scale of the form

`V` is a module over a commutative ring `R` with two forms `E` and `E' = c E`, for a unit `c`, each with a dual element.

* `cup_scale`: the dual element of `E` is `c` times that of `E'`.
* `carries_scale_iff`: a map `V → V ⊗ B` preserves `E` and its dual element if and only if it preserves `E'` and its dual.
* `nonempty_scaleEquiv`: **the two Hopf algebras are isomorphic as bialgebras.**
-/

set_option autoImplicit false

open TensorProduct

universe u v w

namespace MathlibExt.BilinearFormHopf

open TensorBialgebra

variable {R : Type u} [CommRing R] {V : Type w} [AddCommGroup V] [Module R V] {D D' : DualForm R V} {c : R}

/-- The dual element of the form scales by the inverse: that of `E` is `c` times that of `c E`. -/
theorem cup_scale (h : D'.E = c • D.E) : D.cup = c • D'.cup := by
  have h1 : ∀ i, TensorAlgebra.ι R (D.b i) =
      ∑ j, (c * D.E (D.b i) (D'.a j)) • TensorAlgebra.ι R (D'.b j) := fun i => by
    conv_lhs => rw [← D'.left (D.b i), h]
    simp only [map_sum, map_smul, LinearMap.smul_apply, smul_eq_mul]
  have h2 : ∀ j, TensorAlgebra.ι R (D'.a j) = ∑ i, D.E (D.b i) (D'.a j) • TensorAlgebra.ι R (D.a i) := fun j => by
    conv_lhs => rw [← D.right (D'.a j)]
    simp only [map_sum, map_smul]
  change ∑ i, TensorAlgebra.ι R (D.a i) * TensorAlgebra.ι R (D.b i) =
    c • ∑ j, TensorAlgebra.ι R (D'.a j) * TensorAlgebra.ι R (D'.b j)
  simp only [h1, h2, Finset.mul_sum, Finset.sum_mul, Finset.smul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, smul_smul]

variable {B : Type v} [Ring B] [Algebra R B]

/-- One direction of `carries_scale_iff`. -/
theorem carries_scale (hc : IsUnit c) (h : D'.E = c • D.E) {M : V →ₗ[R] V ⊗[R] B}
    (hM : Carries D.tensors D.tensors M) : Carries D'.tensors D'.tensors M := by
  obtain ⟨h1, h2⟩ := DualForm.carries_iff.mp hM
  have h3 : ∀ z z' : V ⊗[R] B, contr (c • D.E) z z' = c • contr D.E z z' := fun z z' => by
    have h4 : contr (B := B) (c • D.E) = c • contr D.E := by
      refine TensorProduct.ext' fun x b => TensorProduct.ext' fun y d => ?_
      simp [mul_smul]
    rw [h4]; rfl
  refine DualForm.carries_iff.mpr ⟨fun x y => ?_, ?_⟩
  · rw [h, h3, h1, LinearMap.smul_apply, LinearMap.smul_apply, smul_eq_mul, map_mul, Algebra.smul_def]
  · rw [cup_scale h, map_smul, ← smul_tmul'] at h2
    obtain ⟨u, rfl⟩ := hc
    exact (u.isUnit.smul_left_cancel).mp h2

/-- **The maps that preserve `E` are the maps that preserve `c E`.** -/
theorem carries_scale_iff (hc : IsUnit c) (h : D'.E = c • D.E) {M : V →ₗ[R] V ⊗[R] B} :
    Carries D.tensors D.tensors M ↔ Carries D'.tensors D'.tensors M := by
  obtain ⟨u, rfl⟩ := hc
  exact ⟨carries_scale u.isUnit h, carries_scale u⁻¹.isUnit (by
    rw [h, smul_smul, Units.inv_mul, one_smul])⟩

/-- **The Hopf algebras of `E` and of `c E` are isomorphic as bialgebras**, for a unit `c`. -/
theorem nonempty_scaleEquiv [Module.Finite R V] [Module.Projective R V] (hc : IsUnit c) (h : D'.E = c • D.E) :
    Nonempty (D.Alg ≃ₐc[R] D'.Alg) := by
  have h1 := (carries_scale_iff hc h).mpr (carries_gen D'.tensors)
  have h2 := (carries_scale_iff hc h).mp (carries_gen D.tensors)
  let f : D.Alg →ₐ[R] D'.Alg := TensorBialgebra.lift _ _ h1
  let g : D'.Alg →ₐ[R] D.Alg := TensorBialgebra.lift _ _ h2
  have hf : push f (gen D.tensors) = gen D'.tensors := push_lift _ _ h1
  have hg : push g (gen D'.tensors) = gen D.tensors := push_lift _ _ h2
  have h3 : g.comp f = AlgHom.id R _ := algHom_ext _ (by rw [push_comp, hf, hg, push_id])
  have h4 : f.comp g = AlgHom.id R _ := algHom_ext _ (by rw [push_comp, hg, hf, push_id])
  refine ⟨BialgEquiv.ofBijective (BialgHom.ofAlgHom f ?_ ?_) ⟨fun a b hab => ?_, fun b => ⟨g b, AlgHom.congr_fun h4 b⟩⟩⟩
  · refine algHom_ext _ ?_
    rw [push_comp, hf]
    exact (push_counit D'.tensors).trans (push_counit D.tensors).symm
  · refine algHom_ext _ ?_
    have h5 : Algebra.TensorProduct.map f f =
        (Algebra.TensorProduct.map f (AlgHom.id R _)).comp (Algebra.TensorProduct.map (AlgHom.id R _) f) :=
      Algebra.TensorProduct.ext' fun _ _ => rfl
    rw [push_comp, push_comp, hf,
      show push (Bialgebra.comulAlgHom R D.Alg) (gen D.tensors) = compose (gen _) (gen _) from push_comul _,
      show push (Bialgebra.comulAlgHom R D'.Alg) (gen D'.tensors) = compose (gen _) (gen _) from push_comul _, h5,
      push_comp, push_map_right, push_map_left, hf]
  · exact (AlgHom.congr_fun h3 a).symm.trans ((congrArg g hab).trans (AlgHom.congr_fun h3 b))

end MathlibExt.BilinearFormHopf
