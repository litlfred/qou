import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcNonzero
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# Beltrami fields: steady Euler, exact Navier–Stokes, and the sl₂ Reeb field

Bean `qou-byzu` (NS vector 5). Audit:
`docs/audits/2026-10-12-ns-v5-beltrami-reeb.md`.

This file proves three groups of facts. All are sorry-free, use no `axiom`,
and state no manifold-level Navier–Stokes fact as a hypothesis.

**Part A: flat calculus on ℝ³, in coordinates.** Partial derivatives are
Mathlib `deriv` of coordinate slices.
* `lamb₁/₂/₃`: the Lamb identity `(u·∇)u = ∇(|u|²/2) − u × curl u`.
* `beltrami_steady_euler`: if `curl u = λ u` and `div u = 0`, then `u` solves
  steady Euler with pressure `p = −|u|²/2`.
* `beltrami_eigen_ns`: if in addition `Δu = −μ u`, then
  `U(t) = e^{−νμt} u` with `P(t) = −e^{−2νμt}|u|²/2` solves incompressible
  Navier–Stokes exactly.

**Part B: the ABC flow on T³.** The field
`u = (A sin z + C cos y, B sin x + A cos z, C sin y + B cos x)` satisfies
`curl u = u`, `div u = 0` and `Δu = −u`, computed by `deriv` with no
hypothesis. Hence `e^{−νt} u` is an exact, globally smooth, `2π`-periodic NS
solution (`abc_ns_exact`, `abc_periodic`).

**Part C: the left-invariant model of `UT(Σ_g) = Γ\PSL₂(ℝ)`** (the metric Lie algebra
`(sl₂, diag(1, 1, s²))`: the structure `L3`, the Koszul connection `nab`,
`curl`, `ric`, `rough`, and the identities on `V`) lives in `QOU.Core.BeltramiSteadyEuler`,
same namespace, same names, over a commutative ring with `s` and `2` units. Over `ℝ` each
statement specialises by `isUnit_iff_ne_zero` and `Ring.inverse_eq_inv'`. The `2 × 2` matrix
check of the bracket (`sl2_brackets`, `L3.toMat_br`) stays here, over `ℝ`.

This file is split into a chain under `BeltramiSteadyEuler/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section

theorem lap_const_mul (c : ℝ) (f : SField) (x y z : ℝ) :
    lap (fun a b d => c * f a b d) x y z = c * lap f x y z := by
  have hx : px (fun a b d => c * f a b d) = fun a b d => c * px f a b d := by
    funext a b d; exact px_const_mul c f a b d
  have hy : py (fun a b d => c * f a b d) = fun a b d => c * py f a b d := by
    funext a b d; exact py_const_mul c f a b d
  have hz : pz (fun a b d => c * f a b d) = fun a b d => c * pz f a b d := by
    funext a b d; exact pz_const_mul c f a b d
  simp only [lap, hx, hy, hz, px_const_mul, py_const_mul, pz_const_mul]
  ring
section ABC
variable (A B C : ℝ)

end ABC

/-! ## Part C — the `2 × 2` matrix check of the `sl₂` bracket

The metric Lie algebra itself is in `QOU.Core.BeltramiSteadyEuler`. -/

/-- `X = H/2` (geodesic flow), `Y = (E+F)/2`, `V = (E−F)/2` (fibre rotation). -/
def Xm : Matrix (Fin 2) (Fin 2) ℝ := !![1/2, 0; 0, -1/2]
def Ym : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1/2; 1/2, 0]
def Vm : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1/2; -1/2, 0]

theorem sl2_brackets :
    Xm * Ym - Ym * Xm = Vm ∧ Xm * Vm - Vm * Xm = Ym ∧ Ym * Vm - Vm * Ym = -Xm := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [Xm, Ym, Vm, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num

namespace L3

def toMat (u : L3 ℝ) : Matrix (Fin 2) (Fin 2) ℝ := u.a • Xm + u.b • Ym + u.c • Vm

/-- `br` is the matrix commutator, so the coefficient bracket is the bracket of `sl₂`. -/
theorem toMat_br (u v : L3 ℝ) : (br u v).toMat = u.toMat * v.toMat - v.toMat * u.toMat := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [toMat, br, Xm, Ym, Vm, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

end L3

end

end QOU.FluidDynamics.BeltramiSteadyEuler
