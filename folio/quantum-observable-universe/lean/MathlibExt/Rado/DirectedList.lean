/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Data.List.Basic

/-!
# Reversing a list of directed edges

The steps of `QOU.Transcendental.MathlibExt.Rado.Chains` that use no analysis.
-/

namespace MathlibExt.Rado

namespace Chain

variable {E : Type*}

/-- The reversed direction. -/
def flip (d : E × Bool) : E × Bool := (d.1, !d.2)

/-- The reversed list. -/
def rev (ds : List (E × Bool)) : List (E × Bool) := (ds.map flip).reverse

@[simp] theorem fst_flip (d : E × Bool) : (flip d).1 = d.1 := rfl

theorem map_fst_rev (ds : List (E × Bool)) : (rev ds).map Prod.fst = (ds.map Prod.fst).reverse := by
  simp [rev, List.map_reverse, Function.comp_def]

end Chain

end MathlibExt.Rado
