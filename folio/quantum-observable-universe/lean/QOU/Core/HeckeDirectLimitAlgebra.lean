/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.LiftingDescent.DirectLimitAlgebra
import HeckeTemperleyLieb.HeckeInclusion

/-!
# The Hecke tower as a `DirectLimitAlgebra`, over any commutative ring

`QOU.LiftingDescent.DirectLimitAlgebra` (`def:direct-limit-algebra`) is a tower of modules
`levelMod 0 → levelMod 1 → ⋯` whose connecting maps are **injective**. This file builds one
from the two-parameter Iwahori–Hecke tower:

* `levelMod n := Hecke K q qi n`, the Hecke algebra on `n + 1` strands;
* `connect n := heckeIncl`, the tower inclusion `σᵢ ↦ σᵢ`, as a `K`-linear map.

The only input is that every inclusion is injective. That is a hypothesis here, because over an
arbitrary commutative ring it can fail. At generic `q` over a field of characteristic zero it is
a theorem, `SeminormalRep.heckeIncl_injective`, and
`QOU.Transcendental.LiftingDescent.heckeDirectLimitAlgebraGeneric` supplies it there. So the
paper's definition has an inhabitant.

The colimit itself, and the fact that each level embeds into it, are already proved in
`QOU.SchurWeyl.HeckeColimit.ofLim_injective`. This file only records that the tower meets the
definition.

## Base ring (§7c)

Generic `[CommRing K]`, generic `q qi : K`. No field, no ordering.

-- Ref: [leitner2026] §3 Lifting and Descent, def:direct-limit-algebra; bean qou-ltwg.
-/

namespace QOU.LiftingDescent

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion

variable (K : Type*) [CommRing K] (q qi : K)

/-- **The Hecke tower as a direct-limit algebra**, given that every tower inclusion is
injective. Levels are the Hecke algebras `H_{n+1}(q)`; connecting maps are the inclusions. -/
noncomputable def heckeDirectLimitAlgebraOf
    (hinj : ∀ n, Function.Injective (heckeIncl K q qi n)) : DirectLimitAlgebra K where
  levelMod n := Hecke K q qi n
  instAddCommGroup _ := inferInstance
  instModule _ := inferInstance
  connect n := (heckeIncl K q qi n).toLinearMap
  connect_injective := hinj

/-- The connecting map sends the generator `σᵢ` to the generator with the same index one level
up. -/
theorem heckeDirectLimitAlgebraOf_connect_σ
    (hinj : ∀ n, Function.Injective (heckeIncl K q qi n)) (n : ℕ) (i : Fin n) :
    (heckeDirectLimitAlgebraOf K q qi hinj).connect n (σ K q qi n i)
      = σ K q qi (n + 1) i.castSucc :=
  heckeIncl_σ K q qi n i

end QOU.LiftingDescent
