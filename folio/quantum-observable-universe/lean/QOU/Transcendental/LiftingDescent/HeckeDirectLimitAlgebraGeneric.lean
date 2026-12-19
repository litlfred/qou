/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.HeckeDirectLimitAlgebra
import BraidKnotOctonion.HeckeInclInjective

/-!
# The Hecke direct-limit algebra at generic `q`

This module discharges the one hypothesis of `QOU.LiftingDescent.heckeDirectLimitAlgebraOf`,
injectivity of the tower inclusions, with `SeminormalRep.heckeIncl_injective`. That theorem holds
over a field of characteristic zero, at `q ≠ 0` and `q` not a root of unity, which is why this
file sits behind the transcendental boundary rather than in `QOU/Core`.

This module contains no analytic statement. It is here only because it needs a field.

At a root of unity the inclusion need not be injective, and no instance is claimed there.

-- Ref: [leitner2026] §3 Lifting and Descent, def:direct-limit-algebra; bean qou-ltwg.
-/

namespace QOU.Transcendental.LiftingDescent

open QOU.SchurWeyl

/-- **The Hecke tower is a direct-limit algebra** at generic `q`: the inclusions
`H_{n+1}(q) → H_{n+2}(q)` are injective (`heckeIncl_injective`). -/
noncomputable def heckeDirectLimitAlgebraGeneric {K : Type*} [Field K] [CharZero K] (q : K)
    (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) :
    QOU.LiftingDescent.DirectLimitAlgebra K :=
  QOU.LiftingDescent.heckeDirectLimitAlgebraOf K q q⁻¹
    (SeminormalRep.heckeIncl_injective hq0 hq2)

end QOU.Transcendental.LiftingDescent
