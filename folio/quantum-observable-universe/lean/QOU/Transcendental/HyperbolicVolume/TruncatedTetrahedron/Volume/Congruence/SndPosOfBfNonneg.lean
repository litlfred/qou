import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# Truncated tetrahedra with the same angles are congruent: `snd_pos_of_Bf_nonneg`

A step of `Congruence.lean`.

Archimedean step: T3 snd_pos_of_Bf_nonneg
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- A timelike vector that has a nonnegative product with a point is a future vector. -/
theorem snd_pos_of_Bf_nonneg {Y : ℝ × ℂ × ℝ} (hQ : 0 < Q Y) {p : H3}
    (h : 0 ≤ Bf Y (liftH p)) : 0 < Y.2.2 := by
  by_contra hneg
  have hne : Y.2.2 ≠ 0 := by
    intro h0
    rw [Q_eq, h0] at hQ
    nlinarith [sq_nonneg Y.2.1.re, sq_nonneg Y.2.1.im]
  have hlt : 0 < ((-1 : ℝ) • Y).2.2 := by
    have := lt_of_le_of_ne (not_lt.1 hneg) hne
    simpa using this
  have hQ' : 0 < Q ((-1 : ℝ) • Y) := by
    rw [Q_eq] at hQ ⊢
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
    linarith
  obtain ⟨q, hq, -⟩ := exists_liftH_eq hQ' hlt
  have h1 := Bf_liftH_pos q p
  rw [hq, Bf_smul_left, Bf_smul_left] at h1
  have h2 := (mul_pos_iff_of_pos_left (inv_pos.2 hlt)).1 h1
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
