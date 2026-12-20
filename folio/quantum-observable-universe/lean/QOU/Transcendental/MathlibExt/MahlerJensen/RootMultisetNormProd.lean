import QOU.Transcendental.MathlibExt.MahlerJensen.MahlerMeasureCMulXSubC
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 4 of 12: `_root_.Multiset.norm_prod`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 _root_.Multiset.norm_prod
-/


open Real Finset

namespace Polynomial


/-! ### From the Jensen form to coefficient heights, by Vieta

The reverse of the bound in the next section: this one goes *up* from `M(p)` to the
coefficients, and it is the direction Gelfond applies to each factor. -/

/-- The norm of a multiset product is the product of the norms. -/
theorem _root_.Multiset.norm_prod {α : Type*} [NormedField α] (t : Multiset α) :
    ‖t.prod‖ = (t.map (fun a => ‖a‖)).prod := by
  simpa using (t.prod_hom (normHom : α →*₀ ℝ)).symm


end Polynomial
