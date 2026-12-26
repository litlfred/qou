import QOU.Core.HyperbolicVolume.LorentzReflection
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Body

/-!
# The two halves of a prism have the same volume: `snd_pos_of_Bf_pos`

A step of `Reflect.lean`.

Archimedean step: T3 snd_pos_of_Bf_pos
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedRegions

variable {K : Fin 4 → ℝ × ℂ × ℝ} {w : Fin 4 → Fin 4 → ℝ} {s c r : Fin 4 → Fin 4 → ℝ}

/-- A timelike vector that pairs positively with a point lies in the upper sheet. -/
theorem snd_pos_of_Bf_pos {Y : ℝ × ℂ × ℝ} (hQ : 0 < Q Y) {p : H3} (h : 0 < Bf Y (liftH p)) :
    0 < Y.2.2 := by
  by_contra hneg
  have hne : Y.2.2 ≠ 0 := by
    intro h0
    rw [Q_eq, h0] at hQ
    nlinarith [sq_nonneg Y.2.1.re, sq_nonneg Y.2.1.im]
  have hlt : 0 < ((-1 : ℝ) • Y).2.2 := by
    have := lt_of_le_of_ne (not_lt.1 hneg) hne
    simpa using this
  obtain ⟨p', hp', -⟩ := exists_liftH_eq (X := (-1 : ℝ) • Y) (by rw [Q_smul]; simpa using hQ) hlt
  have h1 := Bf_liftH_pos p' p
  rw [hp', smul_smul, show liftH p = (1 : ℝ) • liftH p by rw [one_smul], Bf_smul] at h1
  have h2 := inv_pos.2 hlt
  nlinarith [mul_pos h2 h]

end QOU.HyperbolicVolume.TruncatedTetrahedron
