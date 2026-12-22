import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.HasDerivAtNegLogTwoSin
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 5 of 10: `hasDerivAt_deriv_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_deriv_Lob
-/

namespace QOU.Knot.Rivin

open Real

/-- **`Λ″(t) = −cot t` on `(0, π)`** — bean `qou-mlgp` Gap 2, the analytic input
`qou-krvm` (iv) was missing.

Together with `cot_quadratic_pos` this says: the Hessian of `Λ(α)+Λ(β)+Λ(γ)` is
`diag(−cot α, −cot β, −cot γ)`, and it is negative definite on the tangent space
of `α+β+γ = π`.  That is Rivin concavity for one ideal tetrahedron.

⚠ Read the sign, and do not generalise it: `−cot` is negative on `(0, π/2)` and
**positive** on `(π/2, π)`, so `Λ` is concave on the first and **convex** on the
second.  The concavity is a property of the constrained sum, never of `Λ`. -/
theorem hasDerivAt_deriv_Lob {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    HasDerivAt (deriv BlochWignerLobachevsky.Lob) (-Real.cot t) t := by
  have hev : deriv BlochWignerLobachevsky.Lob
      =ᶠ[nhds t] fun s : ℝ => -Real.log (2 * Real.sin s) := by
    filter_upwards [Ioo_mem_nhds h0 h1] with s hs
    exact (hasDerivAt_Lob hs.1 hs.2).deriv
  have hcot : -Real.cot t = -(Real.cos t / Real.sin t) := by
    rw [Real.cot_eq_cos_div_sin]
  rw [hcot]
  exact (hasDerivAt_neg_log_two_sin h0 h1).congr_of_eventuallyEq hev

end QOU.Knot.Rivin
