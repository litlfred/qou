import MathlibExt.AveragingZigzag
import Mathlib.RingTheory.SimpleModule.InjectiveProjective
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Algebra.Group.Pi.Lemmas

/-!
# Coboundaries of invariant cochains are detected by finite sums

Let a group `Γ` act on the functions of `k` elements of `Γ` by translation, and let `F` be a module
over a semisimple commutative ring `K`, such as a field, with trivial action.  An `F`-valued cochain `j` of degree `k + 1`
is the coboundary of an invariant cochain exactly when each finite linear combination of its values
is zero, if the same combination of the values of every coboundary of an invariant cochain is zero.

So a pointwise limit of coboundaries of invariant cochains is one.  No finiteness of `Γ` or of its
homology is needed.

* `AveragingZigzag.exists_invariant_cobd_eq`: the criterion.
-/


namespace MathlibExt.AveragingZigzag

variable {K F Γ : Type*} [CommRing K] [AddCommGroup F] [Module K F]

/-- A linear map applied to the values commutes with `cobd`. -/
theorem cobd_linearMap_comp {T : Type*} [AddCommGroup T] [Module K T] (k : ℕ) (C : T →ₗ[K] F)
    (c : (Fin k → Γ) → T) (γ : Fin (k + 1) → Γ) :
    cobd (R := K) k (fun δ => C (c δ)) γ = C (cobd (R := K) k c γ) := by
  rw [cobd_apply, cobd_apply, map_sum]
  exact Finset.sum_congr rfl fun i _ => (map_zsmul C _ _).symm

variable [Group Γ] [IsSemisimpleRing K]

/-- An invariant cochain on which every relation between the values of coboundaries holds is the
coboundary of an invariant cochain. -/
theorem exists_invariant_cobd_eq (k : ℕ) (j : (Fin (k + 1) → Γ) → F)
    (h : ∀ z : (Fin (k + 1) → Γ) →₀ K,
      (∀ c : (Fin k → Γ) → F, (∀ (g : Γ) γ, c (fun i => g * γ i) = c γ) →
        Finsupp.linearCombination K (cobd (R := K) k c) z = 0) →
      Finsupp.linearCombination K j z = 0) :
    ∃ b : (Fin k → Γ) → F, (∀ (g : Γ) γ, b (fun i => g * γ i) = b γ) ∧
      j = cobd (R := K) k b := by
  let Q := MulAction.orbitRel.Quotient Γ (Fin k → Γ)
  let u : (Fin k → Γ) → Q →₀ K := fun γ => Finsupp.single (Quotient.mk'' γ) 1
  have hu (g : Γ) (γ : Fin k → Γ) : u (fun i => g * γ i) = u γ :=
    congrArg (fun q : Q => Finsupp.single q (1 : K))
      (Quotient.sound' (MulAction.orbitRel_apply.2 ⟨g, rfl⟩))
  let D : ((Fin (k + 1) → Γ) →₀ K) →ₗ[K] Q →₀ K :=
    Finsupp.linearCombination K (cobd (R := K) k u)
  let J : ((Fin (k + 1) → Γ) →₀ K) →ₗ[K] F := Finsupp.linearCombination K j
  have hJ : LinearMap.ker D ≤ LinearMap.ker J := fun z hz => h z fun c hc => by
    let C : (Q →₀ K) →ₗ[K] F := Finsupp.linearCombination K
      (Quotient.lift c fun γ δ hγ => by
        obtain ⟨g, rfl⟩ := MulAction.orbitRel_apply.1 hγ
        exact hc g δ)
    have hC (γ : Fin k → Γ) : C (u γ) = c γ :=
      (Finsupp.linearCombination_single K (1 : K) _).trans (one_smul K _)
    have hC' (γ : Fin (k + 1) → Γ) : cobd (R := K) k c γ = C (cobd (R := K) k u γ) := by
      rw [← cobd_linearMap_comp]
      simp only [hC]
    have h₁ : Finsupp.linearCombination K (cobd (R := K) k c) = C ∘ₗ D :=
      Finsupp.lhom_ext fun γ a => by
        simp only [D, LinearMap.comp_apply, Finsupp.linearCombination_single, map_smul, hC']
    rw [h₁, LinearMap.comp_apply, show D z = 0 from hz, map_zero]
  have : Module.Projective K (LinearMap.range D) :=
    @Module.projective_of_isSemisimpleRing K _ _ (LinearMap.range D) (Submodule.addCommGroup _) _
  obtain ⟨s, hs⟩ := D.rangeRestrict.exists_rightInverse_of_surjective D.range_rangeRestrict
  letI : AddCommGroup (LinearMap.range D) := Submodule.addCommGroup _
  obtain ⟨p, hp⟩ := IsSemisimpleModule.extension_property (LinearMap.range D).subtype
    (LinearMap.range D).subtype_injective LinearMap.id
  refine ⟨fun γ => J (s (p (u γ))), fun g γ => congrArg (fun y => J (s (p y))) (hu g γ), funext fun γ => ?_⟩
  refine Eq.trans ?_ (cobd_linearMap_comp k (J ∘ₗ s ∘ₗ p) u γ).symm
  have h₂ : cobd (R := K) k u γ = D (Finsupp.single γ 1) := by
    simp only [D, Finsupp.linearCombination_single, one_smul]
  have h₃ : p (D (Finsupp.single γ 1)) = D.rangeRestrict (Finsupp.single γ 1) :=
    LinearMap.congr_fun hp (D.rangeRestrict (Finsupp.single γ 1))
  have h₄ : Finsupp.single γ 1 - s (D.rangeRestrict (Finsupp.single γ 1)) ∈ LinearMap.ker D := by
    have h₅ := congrArg Subtype.val (LinearMap.congr_fun hs (D.rangeRestrict (Finsupp.single γ 1)))
    rw [LinearMap.mem_ker, map_sub, sub_eq_zero]
    exact h₅.symm
  have h₆ := hJ h₄
  rw [LinearMap.mem_ker, map_sub, sub_eq_zero] at h₆
  rw [h₂, LinearMap.comp_apply, LinearMap.comp_apply, h₃, ← h₆]
  simp only [J, Finsupp.linearCombination_single, one_smul]

end MathlibExt.AveragingZigzag
