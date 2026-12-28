import QOU.Transcendental.MathlibExt.HyperbolicReflection.Crossing.ExistsEq
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

/-!
# Connected sets that touch all sides of a triangle

Archimedean step: T3 `false_of_corner`
-/

set_option autoImplicit false
open unitInterval
namespace MathlibExt.Crossing

variable {X : Type*} [TopologicalSpace X] {U V : Set X} {ℓ : Fin 3 → X → ℝ}

/-- The case of two sides that meet in a vertex, with the points in alternating order. -/
theorem false_of_corner (hUV : Disjoint U V) (hU : IsPathConnected U) (hV : IsPathConnected V)
    (hℓ : ∀ i, Continuous (ℓ i)) (h0 : ∀ i, ∀ x ∈ U ∪ V, 0 ≤ ℓ i x)
    {i j : Fin 3} (hinj : ∀ x ∈ U ∪ V, ∀ y ∈ U ∪ V, ℓ i x = ℓ i y → ℓ j x = ℓ j y → x = y)
    {u u' v v' : X} (hu : u ∈ U) (hu' : u' ∈ U) (hv : v ∈ V) (hv' : v' ∈ V)
    (h1 : ℓ i u = 0) (h2 : ℓ i v = 0) (h3 : ℓ j u' = 0) (h4 : ℓ j v' = 0)
    (h5 : ℓ j u < ℓ j v) (h6 : ℓ i v' < ℓ i u') : False := by
  obtain ⟨β, hβ⟩ := hU.joinedIn u hu u' hu'
  obtain ⟨α, hα⟩ := hV.joinedIn v hv v' hv'
  obtain ⟨s, t, hst⟩ := exists_eq (fun s => ⟨ℓ j (α s), ℓ i (α s)⟩)
    (fun t => ⟨ℓ j (β t), ℓ i (β t)⟩)
    (Complex.equivRealProdCLM.symm.continuous.comp
      (((hℓ j).comp α.continuous).prodMk ((hℓ i).comp α.continuous)))
    (Complex.equivRealProdCLM.symm.continuous.comp
      (((hℓ j).comp β.continuous).prodMk ((hℓ i).comp β.continuous)))
    (fun s => h0 _ _ (Or.inr (hα s))) (fun s => h0 _ _ (Or.inr (hα s)))
    (fun s => h0 _ _ (Or.inl (hβ s))) (fun s => h0 _ _ (Or.inl (hβ s)))
    (by simpa using h2) (by simpa using h4) (by simpa using h1) (by simpa using h3)
    (by simpa using h5) (by simpa using h6)
  have e := hinj _ (Or.inr (hα s)) _ (Or.inl (hβ t)) (congrArg Complex.im hst)
    (congrArg Complex.re hst)
  exact Set.disjoint_left.1 hUV (hβ t) (e ▸ hα s)

end MathlibExt.Crossing
