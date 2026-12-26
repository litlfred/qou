import QOU.Transcendental.MathlibExt.SmallChains.SingleMemSmallRange

/-!
# SmallChains: `map_mem_smallRange`

* `map_mem_smallRange`: chains of a member of the family are small.

Archimedean step: T3 `map_mem_smallRange`
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

/-- Chains of a member of the family are small. -/
theorem map_mem_smallRange {𝒰 : Set (Set X)} {U : Set X} (hU : U ∈ 𝒰) {n : ℕ}
    (z : ((chains k).obj (of U)).X n) :
    ((chains k).map (subι U)).f n z ∈
      smallRange 𝒰 n := by
  let f := subι U
  refine SSet.mem_of_single ((smallRange 𝒰 n).comap (((chains k).map f).f n).hom) (fun s => ?_) z
  change ((chains k).map f).f n (SSet.single s) ∈ smallRange 𝒰 n
  have e : ((chains k).map f).f n (SSet.single s) = SSet.single ((toSSet.map f).app _ s) :=
    SSet.chains_map_single _ _
  rw [e]
  refine single_mem_smallRange _ ⟨U, hU, ?_⟩
  rintro _ ⟨p, rfl⟩
  exact (toSSetObjEquiv (of U) (op ⦋n⦌) s p).2

end TopCat
