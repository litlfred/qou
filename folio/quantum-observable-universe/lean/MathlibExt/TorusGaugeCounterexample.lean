import MathlibExt.GaugeTerminal
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# A Hopf algebra with a map that is not a conjugation

The Hopf algebra `R[t, t⁻¹]` of functions on the one-dimensional torus, with the comodule `t ⊕ t⁻¹`. The
quarter turn `(x, y) ↦ (y, -x)` has determinant one and exchanges the two summands, up to sign. It is covered by
the algebra map `t ↦ t⁻¹`. Every conjugation is the identity, because a point commutes with everything here.
So the maps that preserve the comodule and its volume form are not all conjugate, and no pair is terminal
up to gauge.
-/

set_option autoImplicit false

open CategoryTheory TensorProduct LaurentPolynomial

universe r u₁ v₁

namespace MathlibExt.TorusGaugeCounterexample

open FundamentalComoduleMaps GeneratedBialgebra

variable (R : Type r) [CommRing R]

/-- The coaction `(x, y) ↦ (1, 0) ⊗ x t + (0, 1) ⊗ y t⁻¹` on `R²`. -/
noncomputable def torusCoaction : R × R →ₗ[R] (R × R) ⊗[R] R[T;T⁻¹] :=
  LinearMap.coprod (LinearMap.toSpanSingleton R _ ((1, 0) ⊗ₜ T 1))
    (LinearMap.toSpanSingleton R _ ((0, 1) ⊗ₜ T (-1)))

theorem torusCoaction_apply (p : R × R) : torusCoaction R p =
    p.1 • ((1, 0) ⊗ₜ T 1) + p.2 • ((0, 1) ⊗ₜ T (-1)) := by simp [torusCoaction]

/-- The torus with its comodule `t ⊕ t⁻¹`. -/
noncomputable def torusPair : GeneratedBialgebra.{r, r, r} R where
  A := R[T;T⁻¹]
  V := R × R
  ρ := torusCoaction R
  coassoc p := by
    refine LinearMap.congr_fun (f := (TensorProduct.assoc R (R × R) R[T;T⁻¹] R[T;T⁻¹]).toLinearMap ∘ₗ
      (torusCoaction R).rTensor R[T;T⁻¹] ∘ₗ torusCoaction R)
      (g := (Coalgebra.comul (R := R)).lTensor (R × R) ∘ₗ torusCoaction R)
      (LinearMap.prod_ext (LinearMap.ext_ring ?_) (LinearMap.ext_ring ?_)) p <;>
    simp [torusCoaction]
  counit p := by
    simp only [torusCoaction_apply, map_add, map_smul, LinearMap.lTensor_tmul]
    rw [counit_T, counit_T, smul_tmul', smul_tmul', ← add_tmul]
    simp
  generates := by
    set S := Algebra.adjoin R {a | ∃ (f : R × R →ₗ[R] R) (x : R × R),
      TensorProduct.lid R R[T;T⁻¹] (f.rTensor R[T;T⁻¹] (torusCoaction R x)) = a} with hS
    rw [eq_top_iff]
    rintro f -
    have h1 : (T 1 : R[T;T⁻¹]) ∈ S :=
      Algebra.subset_adjoin ⟨LinearMap.fst R R R, (1, 0), by simp [torusCoaction_apply]⟩
    have h2 : (T (-1) : R[T;T⁻¹]) ∈ S :=
      Algebra.subset_adjoin ⟨LinearMap.snd R R R, (0, 1), by simp [torusCoaction_apply]⟩
    have hT : ∀ m : ℤ, (T m : R[T;T⁻¹]) ∈ S := by
      intro m
      obtain ⟨k, rfl | rfl⟩ := m.eq_nat_or_neg
      · have := pow_mem h1 k
        rwa [T_pow, mul_one] at this
      · have := pow_mem h2 k
        rwa [T_pow, mul_neg_one] at this
    induction f using LaurentPolynomial.induction_on' with
    | add f g hf hg => exact add_mem hf hg
    | C_mul_T m a => exact mul_mem (Subalgebra.algebraMap_mem _ a) (hT m)

/-- The family with this one member; the allowed isomorphisms have determinant one. -/
noncomputable def torusFamily : Family.{r, r, r, 0} R where
  ι := Unit
  H _ := torusPair R
  Allowed := fun {_ _} (g : (R × R) ≃ₗ[R] (R × R)) => LinearMap.det g.toLinearMap = 1
  refl _ := LinearMap.det_id
  trans := fun {_ _ _} (g h : (R × R) ≃ₗ[R] (R × R)) hg hh => by
    change LinearMap.det (h.toLinearMap ∘ₗ g.toLinearMap) = 1
    rw [LinearMap.det_comp, hg, hh, one_mul]

/-- The quarter turn. -/
def turn : (R × R) ≃ₗ[R] (R × R) where
  toFun p := (p.2, -p.1)
  invFun p := (-p.2, p.1)
  map_add' p q := by ext <;> simp [add_comm]
  map_smul' r p := by ext <;> simp
  left_inv p := by simp
  right_inv p := by simp

theorem det_turn : LinearMap.det (turn R).toLinearMap = 1 := by
  let e := Module.Basis.finTwoProd R
  have h1 : (turn R).toLinearMap ∘ e =
      Function.update (e ∘ Equiv.swap 0 1) 0 (-(e ∘ Equiv.swap 0 1) 0) := by
    funext i
    fin_cases i <;> simp [e, turn]
  have h2 := e.det_comp (turn R).toLinearMap e
  rw [e.det_self, mul_one, h1, AlternatingMap.map_update_neg, Function.update_eq_self,
    AlternatingMap.map_swap _ _ (by decide), neg_neg, e.det_self] at h2
  exact h2.symm

/-- **The map `t ↦ t⁻¹` covers the quarter turn.** -/
theorem covers_turn : Covers (X := torusPair R) (Y := torusPair R)
    (invert (R := R) : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]) (turn R) := by
  intro (p : R × R)
  change torusCoaction R (p.2, -p.1) = TensorProduct.map (turn R).toLinearMap
    (invert (R := R) : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]).toLinearMap (torusCoaction R p)
  have e1 : turn R (1, 0) = -(0, 1) := by ext <;> simp [turn]
  have e2 : turn R (0, 1) = (1, 0) := by ext <;> simp [turn]
  rw [torusCoaction_apply, torusCoaction_apply]
  simp only [map_add, map_smul, TensorProduct.map_tmul, LinearEquiv.coe_coe, e1, e2]
  have e3 : ∀ z : (R × R) ⊗[R] R[T;T⁻¹], (-p.1) • z = -(p.1 • z) := fun z => neg_smul p.1 z
  rw [neg_tmul]
  simp [add_comm, e3]

/-- Every conjugation is the identity. -/
theorem conj_eq_id (P : (torusPair R).Point) : P.conj = AlgHom.id R R[T;T⁻¹] := by
  have hΔ : (Bialgebra.comulAlgHom R R[T;T⁻¹]) (T 1) = T 1 ⊗ₜ T 1 := comul_T 1
  let χ : R[T;T⁻¹] →ₐ[R] R := P.χ
  let ψ : R[T;T⁻¹] →ₐ[R] R := P.inv
  have h1 : χ (T 1) * ψ (T 1) = 1 := by
    have h := DFunLike.congr_fun P.mul_inv (T 1 : R[T;T⁻¹])
    change (Algebra.TensorProduct.lid R R) ((Algebra.TensorProduct.map χ ψ)
      ((Bialgebra.comulAlgHom R R[T;T⁻¹]) (T 1))) = (Coalgebra.counit (R := R) (T 1 : R[T;T⁻¹])) at h
    rw [hΔ] at h
    simpa using h
  have h2 : (torusPair R).right P.χ (T 1 : R[T;T⁻¹]) = χ (T 1) • (T 1 : R[T;T⁻¹]) := by
    change (Algebra.TensorProduct.rid R R R[T;T⁻¹]) ((Algebra.TensorProduct.map (AlgHom.id R _) χ)
      ((Bialgebra.comulAlgHom R R[T;T⁻¹]) (T 1))) = _
    rw [hΔ]; simp
  have h3 : (torusPair R).left P.inv (T 1 : R[T;T⁻¹]) = ψ (T 1) • (T 1 : R[T;T⁻¹]) := by
    change (Algebra.TensorProduct.lid R R[T;T⁻¹]) ((Algebra.TensorProduct.map ψ (AlgHom.id R _))
      ((Bialgebra.comulAlgHom R R[T;T⁻¹]) (T 1))) = _
    rw [hΔ]; simp
  have h4 : (torusPair R).left P.inv ((torusPair R).right P.χ (T 1 : R[T;T⁻¹])) =
      (T 1 : R[T;T⁻¹]) := by
    rw [h2]
    refine (map_smul ((torusPair R).left P.inv) (χ (T 1)) (T 1 : R[T;T⁻¹])).trans ?_
    refine (congrArg (fun a : R[T;T⁻¹] => χ (T 1) • a) h3).trans ?_
    exact (smul_smul (χ (T 1)) (ψ (T 1)) (T 1 : R[T;T⁻¹])).trans (by rw [h1, one_smul])
  have h5 : ∀ φ ψ : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹], φ (T 1) = ψ (T 1) → φ = ψ := by
    intro φ ψ h
    refine AddMonoidAlgebra.algHom_ext' (MonoidHom.ext_mint ?_)
    exact h
  exact h5 _ _ h4

/-- **The maps that preserve the comodule and its volume form are not all conjugate.** -/
theorem torus_not_gaugeRigid [Nontrivial R] (a b : (torusFamily R).ι) :
    ¬ (torusFamily R).GaugeRigid a b := by
  intro h
  obtain ⟨P, hP⟩ := h (AlgHom.id R _) (invert (R := R) : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹])
    (.id (torusFamily R) a) ⟨turn R, det_turn R, covers_turn R⟩
  have h1 : (invert (R := R) : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹]) = AlgHom.id R _ :=
    hP.trans (conj_eq_id R P)
  have h2 := congrArg (fun f : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹] => f (T 1)) h1
  have h3 : (T (-1) : R[T;T⁻¹]) = T 1 := by simpa using h2
  have h4 := congrArg (fun f : ℤ →₀ R => f 1) h3
  simp only [T] at h4
  have h5 : (Finsupp.single (-1 : ℤ) (1 : R)) 1 = (Finsupp.single (1 : ℤ) (1 : R)) 1 := h4
  rw [Finsupp.single_eq_same, Finsupp.single_eq_of_ne (by decide)] at h5
  exact zero_ne_one h5

/-- **No pair over the torus is terminal, even up to gauge.** -/
theorem torus_not_isTerminal [Nontrivial R] {𝓑 : Type u₁} [Category.{v₁} 𝓑]
    (Y : Pair 𝓑 (torusFamily R)) :
    IsEmpty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) :=
  ⟨fun h => torus_not_gaugeRigid R _ _ (((nonempty_isTerminal_gauge_iff Y).mp ⟨h⟩).2 Y.idx).2⟩

end MathlibExt.TorusGaugeCounterexample
