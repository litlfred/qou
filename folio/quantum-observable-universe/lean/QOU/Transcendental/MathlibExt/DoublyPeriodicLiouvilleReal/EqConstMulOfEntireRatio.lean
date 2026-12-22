import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal.RatioConstOfEntireRatio
import Mathlib.Analysis.Complex.Liouville
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Algebra.Order.Floor.Defs
import MathlibExt.DoublyPeriodicLiouville

/-!
# `DoublyPeriodicLiouvilleReal`, step 4 of 4: `eq_const_mul_of_entire_ratio`

Split from `QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_const_mul_of_entire_ratio
-/

set_option autoImplicit false


namespace DoublyPeriodicLiouville

open Complex Bornology Submodule Module
variable {f : ℂ → ℂ}


/-- Pointwise form of `ratio_const_of_entire_ratio`, valid **off the divisor**:
wherever `Φ` is nonzero, `Ψ = c · Φ` with the same constant. This is how the
rigidity conclusion is consumed in practice — the identity is asserted on the
complement of the pole/zero lattice, not on all of `ℂ`. -/
theorem eq_const_mul_of_entire_ratio {Φ Ψ : ℂ → ℂ} {b : Basis (Fin 2) ℝ ℂ}
    (hr : Differentiable ℂ (fun z => Ψ z / Φ z))
    (hper : ∀ i, ∀ z, Ψ (z + b i) / Φ (z + b i) = Ψ z / Φ z) :
    ∃ c, ∀ z, Φ z ≠ 0 → Ψ z = c * Φ z := by
  obtain ⟨c, hc⟩ := ratio_const_of_entire_ratio hr hper
  exact ⟨c, fun z hz => (div_eq_iff hz).mp (hc z)⟩


end DoublyPeriodicLiouville
