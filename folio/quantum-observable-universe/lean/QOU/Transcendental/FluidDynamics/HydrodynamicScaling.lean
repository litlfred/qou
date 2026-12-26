import QOU.Transcendental.FluidDynamics.HydrodynamicScaling.ResidualDil
import QOU.FluidDynamics.DECNavierStokes

/-!
# The hydrodynamic ε-expansion against the expansion in q - 1

Bean qou-tgq7. Source: [bredberg2011] I. Bredberg, C. Keeler, V. Lysov, A. Strominger, *From Navier-Stokes to Einstein*, arXiv:1101.2451, §3.

**The paper's statement** (`nsResidual_dil`). Let `v^ε(t, x) = ε v(ε² t, ε x)` and
`P^ε(t, x) = ε² P(ε² t, ε x)`. The momentum residual of `(v^ε, P^ε)` is `ε³` times that of `(v, P)`,
with the same viscosity. So the viscosity stays fixed while `ε → 0`, and every solution gives a family
of solutions.

**What changes when ε is q - 1** (`nsResidual_qstep`). In the algebraic layer of
`def:qns-unit-layers` the viscosity is `ν_q = (1 - q⁻¹)/2`, and `ν_q ≤ ε/2` at `q = 1 + ε`. Then the
residual of `(v^ε, P^ε)` at viscosity `ν_q` is `ε³` times the *Euler* residual of `(v, P)`, up to
`(ε⁴/2) |Δv|`. So the leading order is the incompressible Euler equation, not Navier-Stokes. The
expansion of the paper is recovered in the physical layer, where the viscosity tends to `1/2`.

No differentiability is assumed: the identities hold for the derivatives as Mathlib defines them,
which are `0` where a derivative does not exist.

Archimedean step: T3 nsResidual_qstep
-/

namespace QOU.FluidDynamics.HydrodynamicScaling

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- At `q = 1 + ε` the residual of the dilated fields, at the viscosity `ν_q = (1 - q⁻¹)/2`, is `ε³`
times the Euler residual (viscosity `0`), up to `(ε⁴/2) |Δv|`. -/
theorem nsResidual_qstep {ε : ℝ} (hε : 0 ≤ ε) (v : ℝ → (ι → ℝ) → ι → ℝ) (P : ℝ → (ι → ℝ) → ℝ)
    (t : ℝ) (x : ι → ℝ) (i : ι) :
    |nsResidual (DEC.nuQ (1 + ε)⁻¹ 2⁻¹) (dilV ε v) (dilP ε P) t x i
        - ε ^ 3 * nsResidual 0 v P (ε ^ 2 * t) (ε • x) i|
      ≤ ε ^ 4 / 2 * |∑ j, pd j (pd j fun y => v (ε ^ 2 * t) y i) (ε • x)| := by
  have h0 : 0 ≤ DEC.nuQ (1 + ε)⁻¹ 2⁻¹ := by
    have : (1 + ε)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith)
    unfold DEC.nuQ; nlinarith
  have h1 := DEC.nuQ_one_add_le ε (1 + ε)⁻¹ 2⁻¹ hε
    (mul_inv_cancel₀ (by positivity)) (by norm_num)
  rw [nsResidual_dil]
  set S := ∑ j, pd j (pd j fun y => v (ε ^ 2 * t) y i) (ε • x) with hS
  have e : ε ^ 3 * nsResidual (DEC.nuQ (1 + ε)⁻¹ 2⁻¹) v P (ε ^ 2 * t) (ε • x) i
      - ε ^ 3 * nsResidual 0 v P (ε ^ 2 * t) (ε • x) i = -(ε ^ 3 * DEC.nuQ (1 + ε)⁻¹ 2⁻¹) * S := by
    simp only [nsResidual, ← hS]; ring
  rw [e, abs_mul, abs_neg, abs_of_nonneg (by positivity)]
  refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
  nlinarith [mul_le_mul_of_nonneg_left h1 (pow_nonneg hε 3)]

end QOU.FluidDynamics.HydrodynamicScaling
