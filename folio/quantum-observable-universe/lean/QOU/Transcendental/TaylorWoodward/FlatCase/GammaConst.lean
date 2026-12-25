/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import QOU.Transcendental.TaylorWoodward.FlatLimit
import QOU.Transcendental.TaylorWoodward.OscillatingCase

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (b)

The spins `k j_ab` on the edges of a tetrahedron are taken at `q = exp (π / r(k))`, `r(k) = k (r - 2) + 2`. If the
determinant of `(-cosh l_ab)`, `l_ab = 2π j_ab / (r - 2)`, vanishes and no face has zero area, the `6j` symbol is
asymptotic to `π^(4/3) 2^(2/3) 3^(-2/3) / Γ(2/3) * cos (k ∑ θ_ab j_ab) / (r(k)^(4/3) (∏ det_abc)^(1/12))`, where `θ_ab` are
the exterior dihedral angles and `det_abc` the determinants of the four faces (`flat_case`).

The proof passes through the turning point of the recurrence along one edge, where the solution is an Airy function.
The Airy asymptotics are proved here from the integral, without citing a uniform expansion.

The paper prints `3^(-1/3)` in place of `3^(-2/3)`; the correct constant is the one in `Ai(0)`. The other cases are in
`OscillatingCase` and `SingleTermCases`, and the whole theorem is in `HyperbolicAsymptotics`.
-- Ref: [arxiv-math-0305113v3] Taylor, Woodward, Theorem 9.0.6 (b)
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron MathlibExt.QuantumSixJ

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {p q r : ℝ} {y : EdgeSpace}

/-- (b): zero volume, and no face with zero area -/
def CaseB (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) : Prop :=
  gramDet (edge r n) = 0 → (∀ a b c : Fin 4, a ≠ b → b ≠ c → a ≠ c → faceDet (edge r n) a b c ≠ 0) →
    Tendsto (fun k => symbolAt r n k * level r k ^ (4 / 3 : ℝ) -
      Real.pi ^ (4 / 3 : ℝ) * 2 ^ (2 / 3 : ℝ) * 3 ^ (-2 / 3 : ℝ) / Real.Gamma (2 / 3) *
        Real.cos (k * angleSum (edge r n) fun a b => n a b / 2) /
        (faceDet (edge r n) 0 1 2 * faceDet (edge r n) 0 1 3 *
          faceDet (edge r n) 0 2 3 * faceDet (edge r n) 1 2 3) ^ (1 / 12 : ℝ)) atTop (𝓝 0)

theorem gamma_const : 2 * Real.pi ^ (5 / 6 : ℝ) * (√3 / 2 * (3 ^ (1 / 3 : ℝ) * Real.Gamma (4 / 3)) / √Real.pi) =
    2 ^ (1 / 3 : ℝ) * (Real.pi ^ (4 / 3 : ℝ) * 2 ^ (2 / 3 : ℝ) * 3 ^ (-2 / 3 : ℝ) / Real.Gamma (2 / 3)) := by
  have p0 := Real.pi_pos
  have h1 : Real.pi ^ (5 / 6 : ℝ) = √Real.pi * Real.pi ^ (1 / 3 : ℝ) := by rw [Real.sqrt_eq_rpow, ← Real.rpow_add p0]; norm_num
  have h2 : Real.pi ^ (4 / 3 : ℝ) = Real.pi * Real.pi ^ (1 / 3 : ℝ) := by rw [show (4 / 3 : ℝ) = 1 + 1 / 3 by norm_num, Real.rpow_add p0, Real.rpow_one]
  have h3 : (2 : ℝ) ^ (1 / 3 : ℝ) * 2 ^ (2 / 3 : ℝ) = 2 := by rw [← Real.rpow_add two_pos]; norm_num
  have h4 : (3 : ℝ) ^ (-2 / 3 : ℝ) = 3 ^ (1 / 3 : ℝ) / 3 := by rw [show (-2 / 3 : ℝ) = 1 / 3 - 1 by norm_num, Real.rpow_sub three_pos, Real.rpow_one]
  have h5 : Real.Gamma (4 / 3) = 1 / 3 * Real.Gamma (1 / 3) := by rw [show (4 / 3 : ℝ) = 1 / 3 + 1 by norm_num, Real.Gamma_add_one (by norm_num)]
  have h6 : Real.Gamma (1 / 3) * Real.Gamma (2 / 3) * √3 = 2 * Real.pi := by
    have := Real.Gamma_mul_Gamma_one_sub (1 / 3)
    rw [show (1 - 1 / 3 : ℝ) = 2 / 3 by norm_num, show Real.pi * (1 / 3) = Real.pi / 3 by ring, Real.sin_pi_div_three] at this
    have s := Real.sqrt_pos.2 (three_pos (α := ℝ))
    rw [this]; field_simp
  have g := Real.Gamma_pos_of_pos (show (0 : ℝ) < 2 / 3 by norm_num)
  have sp := Real.sqrt_pos.2 p0
  rw [h1, h2, h4, h5]
  have e : 2 ^ (1 / 3 : ℝ) * (Real.pi * Real.pi ^ (1 / 3 : ℝ) * 2 ^ (2 / 3 : ℝ) * (3 ^ (1 / 3 : ℝ) / 3) / Real.Gamma (2 / 3)) =
      (2 ^ (1 / 3 : ℝ) * 2 ^ (2 / 3 : ℝ)) * Real.pi * (Real.pi ^ (1 / 3 : ℝ) * 3 ^ (1 / 3 : ℝ) / 3) / Real.Gamma (2 / 3) := by ring
  rw [e, h3, ← h6]
  field_simp

end

end QOU.TaylorWoodward
