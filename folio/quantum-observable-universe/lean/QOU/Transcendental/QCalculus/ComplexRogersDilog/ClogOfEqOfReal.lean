import QOU.Transcendental.QCalculus.ComplexRogersDilog.HasDerivAtCRogersLComp

/-!
# `ComplexRogersDilog`, step 5 of 18: `clog_of_eq_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_of_eq_ofReal
-/

namespace QOU.MathlibExt
open Complex

/-! ## The pentagon's log expansions, on the positive real region

Assembling the five-term identity needs the three expansions

    log a₃ = log(1−x) − log(1−xy),   log(1−a₃) = log x + log(1−y) − log(1−xy)
    log(1−a₄) = log x + log y

and their `a₅` companions. These are **branch conditions**, not identities: they
are exactly where flattening enters, and Route 45 measured the pentagon sum
drifting once one of them fails.

On the positive real square `0 < x, y < 1` every pentagon argument is a positive
real, so all logarithms are real and the expansions hold outright. That is the
base region from which analytic continuation carries the identity outward — the
same shape as the `Landen` proof already in the corpus, which pins its constant
on a real interval and continues.

⚠ This does **not** give the expansions anywhere else. Off the real square they
can and do fail, which is the whole content of Routes 45–46. -/

/-- **The one move every branch condition on the real square makes**: a complex
expression that happens to equal a *positive real* has complex logarithm the cast
of the real logarithm. Everything else is then `Real.log_mul` / `Real.log_div`,
with no branch left to choose. -/
theorem clog_of_eq_ofReal {a : ℝ} (ha : 0 < a) {z : ℂ} (hz : z = (a : ℂ)) :
    Complex.log z = ((Real.log a : ℝ) : ℂ) := by
  rw [hz, ← Complex.ofReal_log ha.le]

end QOU.MathlibExt
