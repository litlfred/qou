import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.ZptNe

/-!
# The volume is continuous up to dihedral angle zero: `continuousAt_term`

A step of `VolumeContinuity.lean`.

Archimedean step: T3 continuousAt_term
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology TruncatedChain QOU.Archimedean.FiveTermProof

variable {x : Fin 6 → ℝ}

/-- The term of a triangle is continuous. -/
theorem continuousAt_term (h : Signs x) {a b c : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) (hb : b.1 ≠ b.2)
    (hc : c.1 ≠ c.2) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : ContinuousAt
      (fun x => blochD ((idealPt x c - idealPt x a) / (idealPt x b - idealPt x a))) x := by
  have ca := continuousAt_zpt h ha
  have cb := continuousAt_zpt h hb
  have cc := continuousAt_zpt h hc
  have hD := continuous_blochD
  by_cases h1 : b.1 = a.2 ∧ b.2 = a.1
  · have h2 : idealPt x a ≠ idealPt x c := zpt_ne h ha hc hac fun h3 =>
      hbc (Prod.ext (h1.1.trans h3.1.symm) (h1.2.trans h3.2.symm))
    have e : (fun x => blochD ((idealPt x c - idealPt x a) / (idealPt x b - idealPt x a))) =
        fun x => -blochD ((idealPt x b - idealPt x a) / (idealPt x c - idealPt x a)) := funext fun y => by
      rw [← blochD_inv, inv_div]
    rw [e]
    exact (hD.continuousAt.comp ((cb.sub ca).div (cc.sub ca) (sub_ne_zero.2 h2.symm))).neg
  · exact hD.continuousAt.comp ((cc.sub ca).div (cb.sub ca)
      (sub_ne_zero.2 (zpt_ne h ha hb hab h1).symm))

end QOU.HyperbolicVolume.TruncatedTetrahedron
