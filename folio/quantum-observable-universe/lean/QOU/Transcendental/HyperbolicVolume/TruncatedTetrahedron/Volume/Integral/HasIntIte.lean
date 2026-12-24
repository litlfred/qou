import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Integral.Defs

/-!
# The volume of a truncated tetrahedron is a sum over boundary triangles: `hasInt_ite`

A step of `Integral.lean`.

Archimedean step: T3 hasInt_ite
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

variable {T : H3 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → ℝ}
  {t : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → ℝ}

/-- The indicator function of a set of finite volume. -/
theorem hasInt_ite {P : H3 → Prop} [DecidablePred P] (hm : MeasurableSet {p | P p})
    (hfin : H3.vol {p | P p} ≠ ⊤) :
    HasInt (fun p => if P p then 1 else 0) (H3.vol {p | P p}).toReal := by
  have e : (fun p => if P p then (1 : ℝ) else 0) = {p | P p}.indicator 1 := by
    funext p
    by_cases h : P p
    · rw [if_pos h, Set.indicator_of_mem (show p ∈ {p | P p} from h)]; rfl
    · rw [if_neg h, Set.indicator_of_notMem (show p ∉ {p | P p} from h)]
  rw [e]
  exact ⟨(integrable_indicator_iff hm).2 (integrableOn_const hfin), integral_indicator_one hm⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
