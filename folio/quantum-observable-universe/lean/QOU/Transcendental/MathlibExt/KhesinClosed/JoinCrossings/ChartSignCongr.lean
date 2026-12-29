import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.RegRev

/-!
# Crossings of a disc with joined and reversed curves: `chartSign_congr`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 chartSign_congr
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M E3} {G : ℂ → M} {a a' : ℝ}
  {η η' : ℝ → E3} {X X' : Finset (ℂ × ℝ)}

/-- The number of the crossings `X`, with signs. -/
noncomputable def crossSum (k : OpenPartialHomeomorph M E3) (G : ℂ → M) (η : ℝ → E3)
    (X : Finset (ℂ × ℝ)) : ℤ := ∑ p ∈ X, (chartSign k G η p.1 p.2 : ℤ)

lemma chartSign_congr {ζ : ℝ → E3} {t : ℝ} (h : deriv ζ t = deriv η t) (w : ℂ) :
    chartSign k G ζ w t = chartSign k G η w t := by rw [chartSign, h, chartSign]

end

end MathlibExt.KhesinClosed
