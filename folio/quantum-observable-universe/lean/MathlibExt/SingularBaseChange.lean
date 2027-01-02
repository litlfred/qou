/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.LimitSection

/-!
# Change of coefficients for relative singular cycles

For an algebra `A` over a commutative ring `R`, the change of coefficients sends relative cycles to relative cycles, and relative cycles with the same class
to relative cycles with the same class.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularBaseChange

open Finsupp Set MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.MayerVietorisChains MathlibExt.CycleClass
  MathlibExt.SingularNaturality MathlibExt.LimitSection

variable (R : Type) [CommRing R] (A : Type) [CommRing A] [Algebra R A] {X : Type} [TopologicalSpace X]

/-- The change of coefficients. -/
def scalars (n : ℕ) : SC (singular X) R n →ₗ[R] SC (singular X) A n := linearCombination R fun σ => single σ 1

theorem scalars_single {n : ℕ} (σ : (singular X).S n) : scalars R A n (single σ (1 : R)) = single σ 1 := by
  rw [scalars, linearCombination_single, one_smul]

/-- The change of coefficients commutes with the boundary. -/
theorem scalars_sbd {n : ℕ} (u : SC (singular X) R (n + 1)) : scalars R A n (sbd n u) = sbd n (scalars R A (n + 1) u) := by
  refine LinearMap.congr_fun (f := scalars R A n ∘ₗ sbd n) (g := (sbd n).restrictScalars R ∘ₗ scalars R A (n + 1)) ?_ u
  refine Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_
  show scalars R A n (sbd n (single σ 1)) = sbd n (scalars R A (n + 1) (single σ 1))
  rw [scalars_single, sbd_single, sbd_single, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, scalars_single, ← algebraMap_smul A ((-1 : R) ^ (i : ℕ)), map_pow, map_neg, map_one]

/-- The change of coefficients keeps the chains on a set. -/
theorem scalars_mem {B : Set X} {n : ℕ} {u : SC (singular X) R n} (hu : u ∈ (onSetCpx R (inS B)).N n) :
    scalars R A n u ∈ (onSetCpx A (inS B)).N n := by
  have h1 : (onSetCpx R (inS B)).N n ≤ (((onSetCpx A (inS B)).N n).restrictScalars R).comap (scalars R A n) := by
    refine le_trans (le_of_eq (Finsupp.supported_eq_span_single R {σ : (singular X).S n | (inS B).P σ})) (Submodule.span_le.2 ?_)
    rintro _ ⟨σ, hσ, rfl⟩
    show scalars R A n (single σ 1) ∈ (onSetCpx A (inS B)).N n
    rw [scalars_single]
    exact single_mem_supported A 1 hσ
  exact h1 hu

theorem scalars_mem_relCyc {B : Set X} {n : ℕ} {u : SC (singular X) R (n + 1)} (hu : u ∈ relCyc (onSetCpx R (inS B)) n) :
    scalars R A (n + 1) u ∈ relCyc (onSetCpx A (inS B)) n := by
  show sbd n (scalars R A (n + 1) u) ∈ (onSetCpx A (inS B)).N n
  rw [← scalars_sbd]
  exact scalars_mem R A hu

/-- **Relative cycles with the same class have the same class after the change of coefficients.** -/
theorem relCls_scalars_eq {B : Set X} {n : ℕ} {u v : relCyc (onSetCpx R (inS B)) n} (h : relCls _ n u = relCls _ n v) :
    relCls _ n ⟨_, scalars_mem_relCyc R A u.2⟩ = relCls _ n ⟨_, scalars_mem_relCyc R A v.2⟩ := by
  rw [← sub_eq_zero, ← map_sub, relCls_eq_zero_iff] at h
  obtain ⟨b, hb⟩ := h
  refine relCls_eq (b := scalars R A (n + 2) b) ?_
  show scalars R A (n + 1) u.1 - scalars R A (n + 1) v.1 - _ ∈ _
  rw [← scalars_sbd, ← map_sub, ← map_sub]
  exact scalars_mem R A hb

end MathlibExt.SingularBaseChange

end
