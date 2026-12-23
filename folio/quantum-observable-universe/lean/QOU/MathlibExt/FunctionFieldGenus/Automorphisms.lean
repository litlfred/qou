import QOU.MathlibExt.FunctionFieldGenus.CanonicalClass
import QOU.MathlibExt.FunctionFieldGenus.CoordinateChange

/-!
# Automorphisms and canonical divisors

For a `k`-isomorphism `e : F ≃ F₂` of function fields and the matching `π` of places:

* `map_L_congr`: `e (L(D)) = L(π D)`.
* `map_L_canonical` (`F₂ = F`): an automorphism carries
  `L(W)` to `f⁻¹ · L(W)` for some `f ≠ 0`, where `W` is a canonical divisor.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
  {F₂ : Type*} [Field F₂] [Algebra k F₂] [Algebra k[X] F₂]
  [Algebra (RatFunc k) F₂] [IsScalarTower k[X] (RatFunc k) F₂] [IsScalarTower k k[X] F₂]
  [IsScalarTower k (RatFunc k) F₂] [FiniteDimensional (RatFunc k) F₂]
  [Algebra.IsSeparable (RatFunc k) F₂]

/-- The image of a divisor under a matching of places. -/
noncomputable def divMap (π : Place (chart₁ k F) (chart₂ k F) ≃ Place (chart₁ k F₂) (chart₂ k F₂))
    (D : Divisor (chart₁ k F) (chart₂ k F)) : Divisor (chart₁ k F₂) (chart₂ k F₂) :=
  divEquiv k F₂ (((divEquiv k F).symm D).equivMapDomain π)

variable {e : F ≃ₐ[k] F₂} {π : Place (chart₁ k F) (chart₂ k F) ≃ Place (chart₁ k F₂) (chart₂ k F₂)}
  (hπ : ∀ p x, x ≠ 0 → pord (π p) (e x) = pord p x)
include hπ

/-- **`e (L(D)) = L(π D)`.** -/
theorem map_L_congr (D : Divisor (chart₁ k F) (chart₂ k F)) :
    (L k F D).map e.toLinearEquiv.toLinearMap = L k F₂ (divMap π D) := by
  ext y
  obtain ⟨x, rfl⟩ := e.surjective y
  have h1 : e x ∈ (L k F D).map e.toLinearEquiv.toLinearMap ↔ x ∈ L k F D :=
    ⟨fun ⟨z, hz, h⟩ => e.injective h ▸ hz, fun h => ⟨x, h, rfl⟩⟩
  rw [h1]
  by_cases hx : x = 0
  · rw [hx, map_zero]; exact ⟨fun _ => zero_mem _, fun _ => zero_mem _⟩
  rw [mem_L_iff_pord hx, mem_L_iff_pord (by simpa using hx), ← π.forall_congr_right]
  refine forall_congr' fun p => ?_
  rw [hπ p x hx, divMap, dcoeff_divEquiv, Finsupp.equivMapDomain_apply, Equiv.symm_apply_apply,
    ← dcoeff_divEquiv, AddEquiv.apply_symm_apply]

theorem finrank_divMap (D : Divisor (chart₁ k F) (chart₂ k F)) :
    Module.finrank k (L k F₂ (divMap π D)) = Module.finrank k (L k F D) := by
  rw [← map_L_congr hπ]
  exact (e.toLinearEquiv.submoduleMap _).finrank_eq.symm

theorem deg_divMap (D : Divisor (chart₁ k F) (chart₂ k F)) :
    deg k (divMap π D) = deg k D := by
  rw [divMap, deg_congr hπ, AddEquiv.apply_symm_apply]

end RiemannRoch

namespace RiemannRoch

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **An automorphism carries `L(W)` to a multiple of `L(W)`**: for a canonical `W`
(`deg W = 2g - 2`, `l(W) = g`) there is `f ≠ 0` with `f · σ(L(W)) = L(W)`. -/
theorem map_L_canonical (σ : F ≃ₐ[k] F) {W : Divisor (chart₁ k F) (chart₂ k F)}
    (hRR : ∀ D : Divisor (chart₁ k F) (chart₂ k F),
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
        deg k D + 1 - genus k F)
    (hW : deg k W = 2 * genus k F - 2) (hlW : Module.finrank k (L k F W) = genus k F) :
    ∃ f : F, f ≠ 0 ∧ ∀ z ∈ L k F W, f * σ z ∈ L k F W := by
  obtain ⟨π, hπ⟩ := exists_place_equiv σ
  obtain ⟨f, hf, hDW, -⟩ := canonical_of_finrank (genus k F : ℤ) hRR hW
    (fun g hg => deg_pdiv k F hg) (D := divMap π W) (by rw [deg_divMap hπ, hW])
    (by rw [finrank_divMap hπ, hlW])
  refine ⟨f, hf, fun z hz => ?_⟩
  have h1 : σ z ∈ L k F (divMap π W) := by
    rw [← map_L_congr hπ]; exact ⟨z, hz, rfl⟩
  rw [← hDW, L_pdiv _ hf]
  exact ⟨σ z, h1, rfl⟩

end RiemannRoch
