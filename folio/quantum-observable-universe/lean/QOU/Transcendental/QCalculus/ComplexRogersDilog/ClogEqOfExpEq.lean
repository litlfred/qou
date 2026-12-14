import QOU.Transcendental.QCalculus.ComplexRogersDilog.CRogersLAddInv

/-!
# `ComplexRogersDilog`, step 10 of 18: `clog_eq_of_exp_eq`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 clog_eq_of_exp_eq
-/

namespace QOU.MathlibExt
open Complex

/-! ## Pinning a branch integer by a window

Route 58's remaining links all have the same shape: an algebraic identity such as
`a₃³·y₁ = −y₃` gives `3·log a₃ + log y₁ = log(−y₃) + 2πik`, and the work is
showing `k = 0`. The window that does it need not be tight — the arguments
involved live in `(0, π)` and `(0, π/2)`, so the sum lands in `(0, 5π/2)`, and
the only value there congruent to `π` mod `2π` is `π` itself.

`Archimedean/BranchIntegerPinning.lean` pins such an integer along a *continuous
family*; this is the single-point version, and it is what the saddle needs. -/

/-- If `exp u = c` and `Im u` lies in `(−π, π]`, then `u` **is** `log c`. -/
theorem clog_eq_of_exp_eq {u c : ℂ} (h : Complex.exp u = c)
    (hlo : -Real.pi < u.im) (hhi : u.im ≤ Real.pi) : Complex.log c = u := by
  rw [← h, Complex.log_exp hlo hhi]

end QOU.MathlibExt
