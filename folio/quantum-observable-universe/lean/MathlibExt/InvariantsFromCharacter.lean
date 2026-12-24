import MathlibExt.InvariantTrilinearSchur
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.Projection
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Flat.Basic
import Mathlib.Algebra.CharP.Algebra

/-!
# A representation with character sum zero has no invariants

The part of the character formula `dim V^G = |G|⁻¹ Σ_g χ_V(g)` that a selection rule needs, over
an integral domain `R` of characteristic zero in which `|G|` is a unit, for finite free modules.
No field is assumed: the fraction field of `R` is used only inside the proof.

* `eq_zero_of_isIdempotentElem_of_trace`: an idempotent endomorphism of trace `0` is `0`.
* `invariants_eq_zero_of_sum_trace`: if `Σ_g tr ρ(g) = 0` then `ρ` has no nonzero invariants.
* `invariants_tprod_eq_zero`: the same for `V₁ ⊗ (V₂ ⊗ V₃)`, whose character is the product of the
  three characters.

-- Ref: [serre1977] J.-P. Serre, *Linear representations of finite groups*, §2.3.
-/

namespace MathlibExt.InvariantsFromCharacter

open TensorProduct Module

section Idempotent

variable {R V : Type*} [CommRing R] [IsDomain R] [CharZero R] [AddCommGroup V] [Module R V]
  [Module.Free R V] [Module.Finite R V]

/-- Over a principal ideal domain of characteristic zero an idempotent of trace `0` is `0`: its
range is free and its trace is the rank of its range. -/
private theorem eq_zero_of_trace_aux {K W : Type*} [CommRing K] [IsDomain K]
    [IsPrincipalIdealRing K] [CharZero K] [AddCommGroup W] [Module K W] [Module.Free K W]
    [Module.Finite K W] (P : W →ₗ[K] W) (hP : P ∘ₗ P = P)
    (ht : LinearMap.trace K W P = 0) : P = 0 := by
  have hproj : LinearMap.IsProj (LinearMap.range P) P :=
    ⟨fun x => ⟨x, rfl⟩, by rintro _ ⟨y, rfl⟩; exact LinearMap.congr_fun hP y⟩
  rw [hproj.trace, Nat.cast_eq_zero, Submodule.finrank_eq_zero] at ht
  exact LinearMap.range_eq_bot.1 ht

/-- **An idempotent of trace zero is zero**, over a domain of characteristic zero. -/
theorem eq_zero_of_isIdempotentElem_of_trace (P : V →ₗ[R] V) (hP : P ∘ₗ P = P)
    (ht : LinearMap.trace R V P = 0) : P = 0 := by
  let K := FractionRing R
  haveI : CharZero K := charZero_of_injective_algebraMap (IsFractionRing.injective R K)
  have h0 : P.baseChange K = 0 := by
    refine eq_zero_of_trace_aux _ ?_ ?_
    · rw [← LinearMap.baseChange_comp, hP]
    · rw [LinearMap.trace_baseChange, ht, map_zero]
  ext v
  have hinj : Function.Injective (fun v : V => (1 : K) ⊗ₜ[R] v) := by
    have h := Module.Flat.rTensor_preserves_injective_linearMap (M := V)
      (Algebra.linearMap R K) (IsFractionRing.injective R K)
    intro a b hab
    have := @h ((1 : R) ⊗ₜ a) ((1 : R) ⊗ₜ b) (by simpa using hab)
    simpa using congrArg (TensorProduct.lid R V) this
  refine hinj ?_
  simpa using LinearMap.congr_fun h0 ((1 : K) ⊗ₜ[R] v)

end Idempotent

variable {R G : Type*} [CommRing R] [IsDomain R] [CharZero R] [Group G] [Fintype G]

/-- **A representation whose character sums to zero has no nonzero invariants.** -/
theorem invariants_eq_zero_of_sum_trace {V : Type*} [AddCommGroup V] [Module R V]
    [Module.Free R V] [Module.Finite R V] (ρ : Representation R G V)
    (hG : IsUnit (Fintype.card G : R)) (hχ : ∑ g : G, LinearMap.trace R V (ρ g) = 0) :
    ∀ w ∈ ρ.invariants, w = 0 := by
  obtain ⟨c, hc⟩ := hG
  let S : V →ₗ[R] V := ∑ g : G, ρ g
  have hS : ∀ w ∈ ρ.invariants, S w = (Fintype.card G : R) • w := by
    intro w hw
    rw [LinearMap.sum_apply, Finset.sum_congr rfl fun g _ => (hw g : ρ g w = w),
      Finset.sum_const, Finset.card_univ, Nat.cast_smul_eq_nsmul]
  have hSinv : ∀ v, S v ∈ ρ.invariants := by
    intro v h
    simp only [S, LinearMap.sum_apply, map_sum, ← Module.End.mul_apply, ← map_mul]
    exact Fintype.sum_equiv (Equiv.mulLeft h) _ _ (fun _ => rfl)
  let P : V →ₗ[R] V := (↑c⁻¹ : R) • S
  have hPw : ∀ w ∈ ρ.invariants, P w = w := by
    intro w hw
    rw [LinearMap.smul_apply, hS w hw, ← hc, smul_smul, Units.inv_mul, one_smul]
  have hP0 : P = 0 := by
    refine eq_zero_of_isIdempotentElem_of_trace P ?_ ?_
    · ext v
      exact hPw _ (Submodule.smul_mem _ _ (hSinv v))
    · simp only [P, S, map_smul, map_sum, hχ, smul_zero]
  intro w hw
  rw [← hPw w hw, hP0, LinearMap.zero_apply]

/-- **No invariants in a triple tensor product**, from the three characters. -/
theorem invariants_tprod_eq_zero {V₁ V₂ V₃ : Type*} [AddCommGroup V₁] [Module R V₁]
    [Module.Free R V₁] [Module.Finite R V₁] [AddCommGroup V₂] [Module R V₂]
    [Module.Free R V₂] [Module.Finite R V₂] [AddCommGroup V₃] [Module R V₃]
    [Module.Free R V₃] [Module.Finite R V₃]
    (ρ₁ : Representation R G V₁) (ρ₂ : Representation R G V₂) (ρ₃ : Representation R G V₃)
    (hG : IsUnit (Fintype.card G : R))
    (hχ : ∑ g : G, LinearMap.trace R V₁ (ρ₁ g) *
      (LinearMap.trace R V₂ (ρ₂ g) * LinearMap.trace R V₃ (ρ₃ g)) = 0) :
    ∀ w ∈ (ρ₁.tprod (ρ₂.tprod ρ₃)).invariants, w = 0 := by
  refine invariants_eq_zero_of_sum_trace _ hG ?_
  rw [← hχ]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [Representation.tprod_apply, Representation.tprod_apply, LinearMap.trace_tensorProduct',
    LinearMap.trace_tensorProduct']

end MathlibExt.InvariantsFromCharacter
