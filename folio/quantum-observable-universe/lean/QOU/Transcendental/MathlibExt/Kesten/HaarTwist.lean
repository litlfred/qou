import QOU.Transcendental.MathlibExt.Kesten.RegularRepresentation
import Mathlib.Analysis.InnerProductSpace.Dual

/-!
# The Haar state is a trace up to a twist

For every `x` in the algebra `A` of coefficients there is `x'` in `A` with `h(c x) = h(x' c)` for
all `c`.

*Why.* The functional `c ↦ h(c x)` vanishes on the coefficients of all but finitely many irreducible
corepresentations (`finite_haar`). On the span `W` of the remaining ones, a finite-dimensional space
with the inner product `h(y* c)`, it is `c ↦ h(y* c)` for some `y` in `W`. Coefficients of different
irreducible corepresentations are orthogonal, so this holds for all `c`, and `x' = y*`.

Archimedean step: T3 exists_haar_twist

-- Ref: Woronowicz, Compact quantum groups (1998); [kyed2008-l2-betti-coamenable] Theorem 4.3
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- The Haar state is a trace up to a twist. -/
theorem exists_haar_twist (G : CompactQuantumGroup.{u, v, w} A) (x : A) :
    ∃ x' : A, ∀ c, G.haar (c * x) = G.haar (x' * c) := by
  have hfin := G.finite_haar 1 x
  set F := {a | ∃ i r, G.haar (star 1 * (G.irr a).mat i r * x) ≠ 0}
  let X : Set G.Pre := ⋃ a ∈ F, ⋃ i, Set.range fun r => G.toPre ((G.irr a).mat i r)
  have hX : X.Finite := hfin.biUnion fun a _ => Set.finite_iUnion fun i => Set.finite_range _
  let W : Submodule ℂ G.Pre := Submodule.span ℂ X
  haveI : FiniteDimensional ℂ W := FiniteDimensional.span_of_finite ℂ hX
  haveI : CompleteSpace W := FiniteDimensional.complete ℂ W
  let ψ : W →ₗ[ℂ] ℂ :=
    { toFun := fun c => G.haar (G.un c.1 * x)
      map_add' := fun a b =>
        (congrArg G.haar (add_mul (G.un a.1) (G.un b.1) x)).trans (map_add _ _ _)
      map_smul' := fun t a =>
        (congrArg G.haar (smul_mul_assoc t (G.un a.1) x)).trans (map_smul _ _ _) }
  let y : W := (InnerProductSpace.toDual ℂ W).symm (LinearMap.toContinuousLinearMap ψ)
  have hy : ∀ c : W, G.haar (star (G.un y.1) * G.un c.1) = G.haar (G.un c.1 * x) := fun c =>
    InnerProductSpace.toDual_symm_apply (𝕜 := ℂ) (x := c) (y := LinearMap.toContinuousLinearMap ψ)
  refine ⟨star (G.un y.1), fun c => ?_⟩
  induction G.basis.mem_span c using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨⟨a, i, r⟩, rfl⟩ := h
    rw [G.basis_apply]
    by_cases ha : a ∈ F
    · refine (hy ⟨G.toPre ((G.irr a).mat i r), Submodule.subset_span ?_⟩).symm
      exact Set.mem_biUnion ha (Set.mem_iUnion.2 ⟨i, r, rfl⟩)
    · have h1 : G.haar ((G.irr a).mat i r * x) = 0 := by
        by_contra hne
        exact ha ⟨i, r, by rwa [star_one, one_mul]⟩
      have h2 : ∀ z ∈ W, G.haar (star (G.un z) * (G.irr a).mat i r) = 0 := by
        intro z hz
        induction hz using Submodule.span_induction with
        | mem z hz =>
          obtain ⟨b, hb, hz⟩ := Set.mem_iUnion₂.1 hz
          obtain ⟨k, l, rfl⟩ := Set.mem_iUnion.1 hz
          have hba : b ≠ a := by rintro rfl; exact ha hb
          exact G.haar_mat_ne hba k l i r
        | zero =>
          have : star (G.un 0) * (G.irr a).mat i r = 0 := by
            rw [show G.un 0 = (0 : A) from rfl, star_zero, zero_mul]
          rw [this, map_zero]
        | add z z' _ _ hz hz' =>
          rw [show G.un (z + z') = G.un z + G.un z' from rfl, star_add, add_mul, map_add, hz, hz',
            add_zero]
        | smul t z _ hz =>
          rw [show G.un (t • z) = t • G.un z from rfl, star_smul, smul_mul_assoc, map_smul, hz,
            smul_zero]
      rw [h1, h2 y.1 y.2]
  | zero => rw [zero_mul, mul_zero]
  | add a b _ _ ha hb => rw [add_mul, mul_add, map_add, map_add, ha, hb]
  | smul t a _ ha => rw [smul_mul_assoc, mul_smul_comm, map_smul, map_smul, ha]

end MathlibExt.CompactQuantumGroup
