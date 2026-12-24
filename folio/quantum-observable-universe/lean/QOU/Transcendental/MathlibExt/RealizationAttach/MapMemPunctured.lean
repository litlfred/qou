import QOU.Transcendental.MathlibExt.RealizationAttach.IsOpenPunctured

/-!
# RealizationAttach: `map_mem_punctured`

* `map_mem_punctured`

Archimedean step: T3 `map_mem_punctured`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem map_mem_punctured (p : toTop.obj F) : toTop.map f p ∈ punctured y := fun e =>
  (h.mem_range_iff (bary m)).mp ⟨p, e⟩ interior_bary

end IsAttach

end SSet
