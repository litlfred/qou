/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.MemOfFaces

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `kk_gt`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

/-- the first edge of the right-angled tetrahedron -/
def rightEdge (q : ℝ × ℝ × ℝ × ℝ × ℝ) : ℝ := Real.arsinh √((kk q / Real.sinh q.1 ^ 2) ^ 2 - 1)

theorem kk_gt {q : ℝ × ℝ × ℝ × ℝ × ℝ} (h : Faces q) : Real.sinh q.1 ^ 2 < kk q := by
  obtain ⟨f, a, b, c, d⟩ := q
  obtain ⟨⟨h1, h2, h3, h4, h5⟩, ⟨h6, h7, h8⟩, ⟨h9, h10, h11⟩⟩ := h
  dsimp only at *
  have t1 := triDet_pos h1 h2 h4 h6 h7 h8
  have t2 := triDet_pos h1 h3 h5 h9 h10 h11
  have s := Real.sinh_pos_iff.2 h1
  have sq := Real.sinh_sq f
  set σ := Real.sinh f ^ 2 with hσ
  have σ0 : 0 < σ := by positivity
  have A := Real.cosh_pos a
  have B := Real.cosh_pos b
  unfold triDet at t1 t2
  unfold kk
  dsimp only
  -- `σ * H₁² = A² σ - m²`, `σ * H₂² = B² σ - n²`, `σ kk = A B σ² - ...`
  set m := Real.cosh f * Real.cosh a - Real.cosh c with hm
  set n := Real.cosh f * Real.cosh b - Real.cosh d with hn
  have e1 : σ < σ * Real.cosh a ^ 2 - m ^ 2 := by rw [hm, sq]; nlinarith
  have e2 : σ < σ * Real.cosh b ^ 2 - n ^ 2 := by rw [hn, sq]; nlinarith
  have e3 : Real.cosh f * (Real.cosh a * Real.cosh d + Real.cosh c * Real.cosh b) - Real.cosh a * Real.cosh b -
      Real.cosh c * Real.cosh d = σ * (Real.cosh a * Real.cosh b) - m * n := by rw [hm, hn, sq]; ring
  rw [e3]
  have p : σ ^ 2 < (σ * (Real.cosh a * Real.cosh b) - m * n) ^ 2 := by
    have : (σ * (Real.cosh a * Real.cosh b) - m * n) ^ 2 = (σ * Real.cosh a ^ 2 - m ^ 2) * (σ * Real.cosh b ^ 2 - n ^ 2) +
        σ * (Real.cosh a * n - Real.cosh b * m) ^ 2 := by ring
    rw [this]
    have := mul_lt_mul'' e1 e2 σ0.le σ0.le
    have := mul_nonneg σ0.le (sq_nonneg (Real.cosh a * n - Real.cosh b * m))
    nlinarith
  have pos : 0 < σ * (Real.cosh a * Real.cosh b) - m * n := by
    have q : (m * n) ^ 2 < (σ * (Real.cosh a * Real.cosh b)) ^ 2 := by
      have := mul_lt_mul'' (show m ^ 2 < σ * Real.cosh a ^ 2 by linarith) (show n ^ 2 < σ * Real.cosh b ^ 2 by linarith) (sq_nonneg _) (sq_nonneg _)
      nlinarith
    have := abs_lt_of_sq_lt_sq q (by positivity)
    linarith [(abs_lt.1 this).2]
  exact lt_of_pow_lt_pow_left₀ 2 pos.le p

end EdgeSpace

end

end QOU.TaylorWoodward
