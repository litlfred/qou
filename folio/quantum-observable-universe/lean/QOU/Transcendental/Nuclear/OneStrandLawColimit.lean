/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.OneStrandLawMarkov
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# The one-strand reduction at the package's convention-D trace (non-vacuity)

`QOU.Nuclear.BondWordOptions.ratio_eq_tr2_of_markovTrace` proves `r₂ = tr₂(ℓ)` for every Markov
trace at `z = q³/(q² + 1)`. Here it is applied to one that exists in the package: the Ocneanu
trace on the Hecke colimit, `SeminormalRep.ocneanuMarkovTraceColimit`, built over a field with
`q` generic. So the hypothesis-free statement has a concrete instance.
-/

namespace QOU.Transcendental.Nuclear.OneStrandLawColimit

open QOU.SchurWeyl QOU.Nuclear.BondWordOptions

variable {K : Type*} [Field K]

/-- **Non-vacuity**: on the Hecke colimit `H_∞(q)`, the package's Ocneanu Markov trace at
`z = q³/(q² + 1)` gives `r₂ = tr₂(ℓ)` with no named hypothesis. -/
theorem ratio_eq_tr2_colimit (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : K)) ^ k ≠ 1) (h2 : q ^ 2 + 1 ≠ 0) (n : ℕ)
    {a b : HeckeColimit.HeckeLim K q q⁻¹}
    (hab : a * b ∈ (SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen
      (q ^ 3 * Ring.inverse (q ^ 2 + 1))).H n)
    (hF : IsUnit ((SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen
      (q ^ 3 * Ring.inverse (q ^ 2 + 1))).tr (a * b))) (α β : K) :
    let T := SeminormalRep.ocneanuMarkovTraceColimit q hq0 hq2 hgen
      (q ^ 3 * Ring.inverse (q ^ 2 + 1))
    T.tr (a * b * (algebraMap K _ α + β • T.g n)) * Ring.inverse (T.tr (a * b))
      = tr2 q α β :=
  ratio_eq_tr2_of_markovTrace _ n hab (IsUnit.mk0 q hq0) (IsUnit.mk0 _ h2) rfl hF α β

end QOU.Transcendental.Nuclear.OneStrandLawColimit
