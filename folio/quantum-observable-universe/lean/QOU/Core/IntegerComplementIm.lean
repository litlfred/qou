import Mathlib.Analysis.Complex.IntegerCompl

set_option autoImplicit false

/-!
# A non-real complex number is not an integer: the algebraic part

**Moved out of `QOU.Transcendental.MassTheory.BernoulliInvExpSeries`** (per-theorem strangler,
issue #11909); name, namespace and statement unchanged. Membership in `ℂ \ ℤ` of a number with
nonzero imaginary part uses no analysis: an integer has zero imaginary part.
-/

namespace QOU.Archimedean
namespace BernoulliInvExpSeries

open Complex

theorem mem_integerComplement_of_im (z : ℂ) (h : z.im ≠ 0) : z ∈ integerComplement := by
  rintro ⟨n, hn⟩
  apply h; rw [← hn]; simp

end BernoulliInvExpSeries
end QOU.Archimedean
