import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathCompMem

/-!
# The points stay distinct along a half-turn

Archimedean step: T3 `genPath_injective`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology

variable {m : ℕ}

/-- Along a half-turn the points stay distinct. -/
theorem genPath_injective (j : Fin m) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    Function.Injective (genPath j t) :=
  kzRegion_subset_injective _ (by simpa using genPath_comp_mem j 1 (by simp) ht)

end KZHolonomy.Cabling
