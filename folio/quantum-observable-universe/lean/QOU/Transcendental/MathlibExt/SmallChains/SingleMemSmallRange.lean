import QOU.MathlibExt.SmallChains.ExistsBoundarySimplex

/-!
# SmallChains: `single_mem_smallRange`

* `single_mem_smallRange`

Archimedean step: T3 `single_mem_smallRange`
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

theorem single_mem_smallRange {𝒰 : Set (Set X)} {n : ℕ} (s : (toSSet.obj X) _⦋n⦌)
    (h : s ∈ (small 𝒰).obj _) : SSet.single (k := k) s ∈ smallRange 𝒰 n :=
  SSet.single_mem_chainRange h

end TopCat
