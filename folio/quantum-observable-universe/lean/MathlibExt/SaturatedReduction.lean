import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Reduction of a saturated submodule

Let `O` be a principal ideal domain, `π : O → k` a surjective homomorphism to a field with `π h = 0`, and `F` a finite free `O`-module with reduction
`red : F → V`, whose kernel is `h F`. Let `L ⊂ F` be a submodule with `h y ∈ L → y ∈ L`.

**`le_map_of_independent`**: if the reductions of `L` lie in a subspace `D` of `V` and `L` has `dim D` linearly independent elements, then every element of `D`
is the reduction of an element of `L`.

*Proof.* `L` is free. The reductions of a basis of `L` are independent, because `L` is saturated. There are at least `dim D` of them. ∎

Base ring: a principal ideal domain and its residue field.
-/

set_option autoImplicit false

namespace SaturatedReduction

variable {O k F V : Type*} [CommRing O] [IsDomain O] [IsPrincipalIdealRing O] [Field k] [AddCommGroup F] [Module O F] [Module.Free O F] [Module.Finite O F]
  [AddCommGroup V] [Module k V] {π : O →+* k} {h : O} {red : F →ₛₗ[π] V}

theorem le_map_of_independent (hπ : Function.Surjective π) (hh : π h = 0)
    (hred : ∀ y, red y = 0 → ∃ z, y = h • z) {L : Submodule O F} (hL : ∀ y, h • y ∈ L → y ∈ L) {D : Submodule k V} [FiniteDimensional k D]
    (hD : ∀ y ∈ L, red y ∈ D) {s : Type*} [Fintype s] (hs : Module.finrank k D ≤ Fintype.card s) {v : s → F} (hv : ∀ i, v i ∈ L)
    (hind : LinearIndependent O v) : ∀ d ∈ D, ∃ y ∈ L, red y = d := by
  obtain ⟨r, b⟩ := Submodule.basisOfPid (Module.Free.chooseBasis O F) L
  have hr : Fintype.card s ≤ r := by
    have h1 : LinearIndependent O fun i => (⟨v i, hv i⟩ : L) := LinearIndependent.of_comp L.subtype hind
    have h2 := h1.fintype_card_le_finrank
    rwa [Module.finrank_eq_card_basis b, Fintype.card_fin] at h2
  have hsum : ∀ c : Fin r → O, red (∑ i, c i • (b i : F)) = ∑ i, π (c i) • red (b i) := fun c => by
    rw [map_sum]; exact Finset.sum_congr rfl fun i _ => LinearMap.map_smulₛₗ _ _ _
  -- the reductions of the basis are independent
  have hli : LinearIndependent k fun i => red (b i) := by
    refine Fintype.linearIndependent_iff.2 fun g hg => ?_
    choose c hc using fun i => hπ (g i)
    have h1 : red (∑ i, c i • (b i : F)) = 0 := by rw [hsum]; simp only [hc]; exact hg
    obtain ⟨z, hz⟩ := hred _ h1
    have h2 : z ∈ L := hL z (hz ▸ L.sum_mem fun i _ => L.smul_mem _ (b i).2)
    have h3 : ∑ i, c i • b i = h • (⟨z, h2⟩ : L) := Subtype.ext (by
      rw [L.coe_smul, ← hz, AddSubmonoidClass.coe_finset_sum]; rfl)
    intro i
    have h4 := congrArg (fun y => b.repr y i) h3
    simp only [map_sum, map_smul, Finsupp.smul_apply, smul_eq_mul, b.repr_self, Finsupp.coe_finset_sum, Finset.sum_apply] at h4
    rw [Finset.sum_eq_single i (fun j _ hj => by rw [Finsupp.single_eq_of_ne (Ne.symm hj), mul_zero]) fun h => absurd (Finset.mem_univ _) h,
      Finsupp.single_eq_same, mul_one] at h4
    rw [← hc, h4, map_mul, hh, zero_mul]
  have hle : Submodule.span k (Set.range fun i => red (b i)) ≤ D := Submodule.span_le.2 (by rintro _ ⟨i, rfl⟩; exact hD _ (b i).2)
  have heq := Submodule.eq_of_le_of_finrank_le hle (by rw [finrank_span_eq_card hli, Fintype.card_fin]; exact hs.trans hr)
  intro d hd
  rw [← heq] at hd
  obtain ⟨g, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun k).1 hd
  choose c hc using fun i => hπ (g i)
  exact ⟨∑ i, c i • (b i : F), L.sum_mem fun i _ => L.smul_mem _ (b i).2, by rw [hsum]; simp only [hc]⟩

end SaturatedReduction
