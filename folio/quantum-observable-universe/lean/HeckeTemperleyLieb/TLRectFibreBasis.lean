import HeckeTemperleyLieb.TLRectFibreFull

/-!
# The Temperley–Lieb diagrams are a basis of the comodule maps

Let `K` be a commutative ring, `q` a unit, `δ = −(q + q⁻¹)`, `p = q⁻¹`. For all `n` and `m`:

* `rhoL_linearIndependent`: the linear maps `ρ(d) : (K²)^{⊗n} → (K²)^{⊗m}` of the Temperley–Lieb
  diagrams `d : n → m` are linearly independent;
* `comodMaps_basis`: they are linearly independent, and their span is exactly the set of
  `O(SU_p(2))`-comodule maps;

The number of diagrams is `RTL.card_general`: `catalan k` for `n + m = 2k`, none for `n + m` odd.

No quantum integer is assumed to be a unit or nonzero. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory RTL QOU.HeckeTemperleyLieb.TLRect Coproduct

universe u

section Basis

variable {K : Type u} [CommRing K] {q : K} (hq : IsUnit q)

include hq in
/-- **The diagram maps are linearly independent**, over every commutative ring, for every unit
`q`: a combination of diagrams is a morphism of the Temperley–Lieb category, and `ρ` is injective
on morphisms (`rhoM_injective`). -/
theorem rhoL_linearIndependent (n m : ℕ) :
    LinearIndependent K (rhoL q : TLDiagram n m → _) := by
  rw [Fintype.linearIndependent_iff]
  intro c hc d
  have h : rhoM q (show obj (-(q + Ring.inverse q)) n ⟶ obj _ m from c) = rhoM q 0 := by
    rw [rhoM_zero]
    exact hc
  exact congrFun (rhoM_injective hq rfl n m h) d

include hq in
/-- **The Temperley–Lieb diagrams are a basis of the comodule maps.** For a unit `q` of a
commutative ring `K` and `p = q⁻¹`, the maps `ρ(d)` of the diagrams `d : n → m` are linearly
independent, and a linear map `(K²)^{⊗n} → (K²)^{⊗m}` is an `O(SU_p(2))`-comodule map exactly
when it is a combination of them. -/
theorem comodMaps_basis {p : Kˣ} (hp : (p : K) = Ring.inverse q) (n m : ℕ) :
    LinearIndependent K (rhoL q : TLDiagram n m → _) ∧
      ∀ F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K),
        IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F ↔
          F ∈ Submodule.span K (Set.range (rhoL q : TLDiagram n m → _)) := by
  refine ⟨rhoL_linearIndependent hq n m, fun F => ⟨mem_span_rho hq rfl hp n m F, fun hF => ?_⟩⟩
  obtain ⟨c, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp hF
  exact (isComod_iff_exists hq rfl hp n m _).mpr
    ⟨(c : obj (-(q + Ring.inverse q)) n ⟶ obj _ m), rfl⟩

end Basis

end QOU.HeckeTemperleyLieb.TLRectFibre
