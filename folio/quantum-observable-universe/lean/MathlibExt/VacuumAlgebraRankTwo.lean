import MathlibExt.VacuumAlgebra
import MathlibExt.CupAlgebraNotNoetherianAll
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# A Noetherian vacuum algebra on a free module has rank at most two

Let `M` be a free `R`-module with basis `b : Basis (Fin n) R M` and `w : M ⊗ M` any coform. With
`E i j` the coordinates of `w` in the basis `bᵢ ⊗ bⱼ`, the vacuum algebra `T(M)/(w)` maps onto the
cup algebra `R⟨x₁, …, xₙ⟩/(Σ Eᵢⱼ xᵢ xⱼ)` (`toCupAlg`, surjective), sending `bᵢ ↦ xᵢ`. A quotient of a
Noetherian ring is Noetherian, and the cup algebra is not left Noetherian for any `n ≥ 3` over any
nontrivial commutative ring (`CupAlgebra.not_isNoetherianRing_of_three_le`). So a left Noetherian
vacuum algebra forces `n ≤ 2` (`rank_le_two_of_isNoetherianRing`). No hypothesis on `w`.

Ring-first: any commutative ring, no field, no `q`.
-/

set_option autoImplicit false

namespace MathlibExt.VacuumAlgebra

open TensorProduct Module

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M] {n : ℕ}

/-- Coordinates of the coform in the basis `bᵢ ⊗ bⱼ`. -/
noncomputable def coformCoeffs (b : Basis (Fin n) R M) (w : M ⊗[R] M) : Fin n → Fin n → R :=
  fun i j => (b.tensorProduct b).repr w (i, j)

/-- The generators of `T(M)` sent to the cup algebra along the basis. -/
noncomputable def genMap (b : Basis (Fin n) R M) (w : M ⊗[R] M) :
    M →ₗ[R] CupAlgebra.CupAlg (coformCoeffs b w) :=
  b.constr R (CupAlgebra.gen (coformCoeffs b w))

lemma relator_to_cup (b : Basis (Fin n) R M) (w : M ⊗[R] M) :
    TensorAlgebra.lift R (genMap b w) (relator R w) =
      RingQuot.mkAlgHom R (CupAlgebra.CupRel (coformCoeffs b w))
        (CupAlgebra.cup (coformCoeffs b w)) := by
  set E := coformCoeffs b w
  have hw : w = ∑ p : Fin n × Fin n, E p.1 p.2 • (b p.1 ⊗ₜ[R] b p.2) := by
    conv_lhs => rw [← (b.tensorProduct b).sum_repr w]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [Basis.tensorProduct_apply]
    rfl
  have hrel : ∀ x : M ⊗[R] M, TensorAlgebra.lift R (genMap b w) (relator R x) =
      TensorProduct.lift ((LinearMap.mul R _).compl₁₂ (genMap b w) (genMap b w)) x := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero => simp [relator]
    | tmul a c => simp [relator_tmul]
    | add x y hx hy => rw [relator, map_add, ← relator, ← relator, map_add, hx, hy, map_add]
  have hsum := congrArg
    (TensorProduct.lift ((LinearMap.mul R (CupAlgebra.CupAlg E)).compl₁₂ (genMap b w) (genMap b w))) hw
  rw [hrel, hsum, map_sum, CupAlgebra.cup, map_sum, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [genMap, LinearMap.compl₁₂_apply, TensorProduct.lift.tmul, LinearMap.mul_apply',
    map_smul, map_mul]
  rw [Basis.constr_basis, Basis.constr_basis]
  rfl

/-- **The vacuum algebra maps onto the cup algebra** of its coform's coordinates. -/
noncomputable def toCupAlg (b : Basis (Fin n) R M) (w : M ⊗[R] M) :
    Vac R w →ₐ[R] CupAlgebra.CupAlg (coformCoeffs b w) :=
  RingQuot.liftAlgHom R ⟨TensorAlgebra.lift R (genMap b w), by
    rintro _ _ ⟨⟩
    rw [relator_to_cup, map_zero]
    rw [← map_zero (RingQuot.mkAlgHom R (CupAlgebra.CupRel (coformCoeffs b w)))]
    exact RingQuot.mkAlgHom_rel R (CupAlgebra.CupRel.cup)⟩

lemma toCupAlg_surjective (b : Basis (Fin n) R M) (w : M ⊗[R] M) :
    Function.Surjective (toCupAlg b w) := by
  intro z
  obtain ⟨t, rfl⟩ := RingQuot.mkAlgHom_surjective R (CupAlgebra.CupRel (coformCoeffs b w)) z
  induction t using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, by simp⟩
  | grade1 i =>
    refine ⟨mk R w (TensorAlgebra.ι R (b i)), ?_⟩
    simp [toCupAlg, genMap, CupAlgebra.gen]
  | mul a c ha hc =>
    obtain ⟨x, hx⟩ := ha; obtain ⟨y, hy⟩ := hc
    exact ⟨x * y, by rw [map_mul, map_mul, hx, hy]⟩
  | add a c ha hc =>
    obtain ⟨x, hx⟩ := ha; obtain ⟨y, hy⟩ := hc
    exact ⟨x + y, by rw [map_add, map_add, hx, hy]⟩

/-- **A Noetherian vacuum algebra on a free module of rank `n` forces `n ≤ 2`.** -/
theorem rank_le_two_of_isNoetherianRing [Nontrivial R] (b : Basis (Fin n) R M) (w : M ⊗[R] M)
    (h : IsNoetherianRing (Vac R w)) : n ≤ 2 := by
  haveI := h
  exact CupAlgebra.le_two_of_isNoetherianRing (coformCoeffs b w)
    (isNoetherianRing_of_surjective _ _ (toCupAlg b w).toRingHom (toCupAlg_surjective b w))

end MathlibExt.VacuumAlgebra
