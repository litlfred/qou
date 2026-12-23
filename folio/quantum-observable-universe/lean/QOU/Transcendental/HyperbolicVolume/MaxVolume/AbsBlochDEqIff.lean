import QOU.Transcendental.HyperbolicVolume.MaxVolume.EqOmegaOfAnglePair

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `abs_blochD_eq_iff`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `abs_blochD_eq_iff`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- **Equality case:** `|D(z)| = D(ωReg)` exactly for `z = ωReg` and `z = ωReḡ`. -/
theorem abs_blochD_eq_iff (z : ℂ) :
    |blochD z| = blochD ωReg ↔ z = ωReg ∨ z = (starRingEnd ℂ) ωReg := by
  have up : ∀ {u : ℂ}, 0 < u.im → blochD u = blochD ωReg → u = ωReg := by
    intro u hu he
    rw [blochD_eq_volChart hu, blochD_ω] at he
    have hmax : IsMaxOn volChart angleSimplex (anglePair u) := by
      intro q hq; show volChart q ≤ volChart (anglePair u)
      rw [he]; exact volChart_isMaxOn_regular hq
    exact eq_ω_of_anglePair hu
      (strictConcaveOn_volChart.eq_of_isMaxOn hmax volChart_isMaxOn_regular
        (anglePair_mem hu) regular_mem)
  constructor
  · intro he
    rcases lt_trichotomy z.im 0 with h | h | h
    · have hc : 0 < ((starRingEnd ℂ) z).im := by simpa using h
      have hneg : blochD z < 0 := blochD_neg_of_im_neg h
      rw [abs_of_neg hneg, ← blochD_conj] at he
      right; rw [← up hc he]; simp
    · have hz : z = (z.re : ℂ) := Complex.ext (by simp) (by simp [h])
      rw [hz, blochD_ofReal, abs_zero] at he; linarith [blochD_ω_pos]
    · rw [abs_of_pos (blochD_pos' h)] at he; exact Or.inl (up h he)
  · rintro (rfl | rfl)
    · exact abs_of_pos blochD_ω_pos
    · rw [blochD_conj, abs_neg]; exact abs_of_pos blochD_ω_pos

end QOU.HyperbolicVolume
