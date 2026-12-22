import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal
import Mathlib.Analysis.Complex.Liouville
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Algebra.Order.Floor.Defs
import MathlibExt.DoublyPeriodicLiouville

/-!
# `DoublyPeriodicLiouvilleReal`, step 2 of 4: `ratio_const_of_doublyPeriodic`

Split from `QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ratio_const_of_doublyPeriodic
-/

set_option autoImplicit false


namespace DoublyPeriodicLiouville

open Complex Bornology Submodule Module
variable {f : ℂ → ℂ}


/-- **Rigidity bridge — the reduced form of `PentagonRigidity.uniqueUpToScalar`.**
If two entire functions `Φ, Ψ` with `Φ` nowhere zero have a ratio that is genuinely
periodic (prefactors cancelled) under both vectors of an `ℝ`-basis of `ℂ`, then
`Ψ = c · Φ` for a constant `c`. This is exactly the Faddeev–Volkov rigidity content
the L4 pentagon file (`QOU.QBeta.CyclicDilogPentagon`) carried as an open hypothesis:
the two remaining inputs are now explicit and *smaller* — `Ψ/Φ` is entire (the zeros
coincide) and the two quasi-period ratios cancel to genuine periods with independent
periods (`b` a basis) — while the doubly-periodic ⇒ constant Liouville step is proved
above. -/
theorem ratio_const_of_doublyPeriodic {Φ Ψ : ℂ → ℂ} {b : Basis (Fin 2) ℝ ℂ}
    (hΦ : Differentiable ℂ Φ) (hΨ : Differentiable ℂ Ψ) (hΦ0 : ∀ z, Φ z ≠ 0)
    (hper : ∀ i, ∀ z, Ψ (z + b i) / Φ (z + b i) = Ψ z / Φ z) :
    ∃ c, ∀ z, Ψ z = c * Φ z := by
  have hdiff : Differentiable ℂ (fun z => Ψ z / Φ z) := hΨ.div hΦ hΦ0
  obtain ⟨c, hc⟩ := const_of_doublyPeriodic hdiff hper
  exact ⟨c, fun z => (div_eq_iff (hΦ0 z)).mp (hc z)⟩


end DoublyPeriodicLiouville
