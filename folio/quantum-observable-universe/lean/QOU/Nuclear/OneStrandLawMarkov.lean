/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.BondWordOptions
import HeckeTemperleyLieb.OcneanuTrace
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# The one-strand law is a theorem for every Markov trace in the package

`QOU.Nuclear.BondWordOptions` reduces the two-nucleon ratio `r₂` to the two-strand trace
`tr₂` (`ratio_eq_tr2`) under a named hypothesis, `OneStrandLaw`:
`τ (a * b * σ) = z * τ (a * b)` with `z = tr₂(σ) = q³/(q² + 1)`.

Here the hypothesis is discharged inside the Lake package. It is the Markov axiom (T3) of the
package's tower trace interface `QOU.MathlibExt.OcneanuTrace.MarkovTrace`: when `a * b` lies
in the `n`-strand subalgebra and `σ` is the next generator, the law holds with the trace's own
parameter `z`. So `ratio_eq_tr2` holds for every Markov trace whose parameter is
`q³/(q² + 1)`, with no hypothesis left beyond the subalgebra membership and a unit
denominator (`ratio_eq_tr2_of_markovTrace`).

The traces this applies to exist in the package: the colimit trace
`SeminormalRep.ocneanuMarkovTraceColimit q … z` is a `MarkovTrace` at every `z` (over a field,
`q` generic), so in particular at `z = q³/(q² + 1)`; `ratio_eq_tr2_colimit` states the
reduction for that trace with no named hypothesis.

Generic over `[CommRing F]` (§7c). No ordering, no `ℝ`.
-/

namespace QOU.Nuclear.BondWordOptions

open QOU.MathlibExt.OcneanuTrace

variable {F A : Type*} [CommRing F] [Ring A] [Algebra F A]

/-- **The one-strand law holds for every Markov trace**, with the trace's own parameter:
for `a * b` in the `n`-strand subalgebra and the next generator `g n`. -/
theorem oneStrandLaw_of_markovTrace (T : MarkovTrace F A) (n : ℕ) {a b : A}
    (hab : a * b ∈ T.H n) : OneStrandLaw T.tr a b (T.g n) T.z :=
  T.markov n (a * b) hab

/-- At the convention-D parameter the law holds with `z = tr₂(σ)`. -/
theorem oneStrandLaw_tr2_of_markovTrace (T : MarkovTrace F A) (n : ℕ) {a b : A}
    (hab : a * b ∈ T.H n) {q : F} (hz : T.z = tr2 q 0 1) :
    OneStrandLaw T.tr a b (T.g n) (tr2 q 0 1) := by
  rw [← hz]; exact oneStrandLaw_of_markovTrace T n hab

/-- **`r₂ = tr₂(ℓ)` for every Markov trace at the convention-D parameter**, with the
one-strand law proved rather than assumed. The parameter condition is stated as
`T.z = q³/(q² + 1)`, the closed form of `tr₂(σ)` (`tr2_sigma`). -/
theorem ratio_eq_tr2_of_markovTrace (T : MarkovTrace F A) (n : ℕ) {a b : A}
    (hab : a * b ∈ T.H n) {q : F} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (hz : T.z = q ^ 3 * Ring.inverse (q ^ 2 + 1)) (hF : IsUnit (T.tr (a * b))) (α β : F) :
    T.tr (a * b * (algebraMap F A α + β • T.g n)) * Ring.inverse (T.tr (a * b))
      = tr2 q α β :=
  ratio_eq_tr2 T.tr a b (T.g n) hq h2
    (oneStrandLaw_tr2_of_markovTrace T n hab (hz.trans (tr2_sigma hq h2).symm)) hF α β

/-! ## Non-vacuity: the package's convention-D trace -/

open QOU.SchurWeyl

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

end QOU.Nuclear.BondWordOptions
