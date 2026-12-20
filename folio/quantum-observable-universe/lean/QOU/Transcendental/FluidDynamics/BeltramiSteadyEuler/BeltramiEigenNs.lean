import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 36 of 37: `beltrami_eigen_ns`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 beltrami_eigen_ns
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section

/-- **Exact NS from a Beltrami eigenfield.** Let `u` be divergence-free, Beltrami
(`curl u = λu`), with `Δuᵢ = −μ uᵢ`. Then `U(t) = e^{−νμt} u`,
`P(t) = −e^{−2νμt}|u|²/2` solves incompressible Navier–Stokes exactly on
ℝₜ × ℝ³. The nonlinear term is balanced by the pressure, and the viscous term
by the time derivative. -/
theorem beltrami_eigen_ns (u : VField) (hu : u.SlicesDiff) {lam μ ν : ℝ}
    (hb : u.IsBeltrami lam) (hdiv : ∀ x y z, u.div x y z = 0)
    (hlap : ∀ x y z, lap u.u₁ x y z = -μ * u.u₁ x y z ∧ lap u.u₂ x y z = -μ * u.u₂ x y z ∧
      lap u.u₃ x y z = -μ * u.u₃ x y z) :
    IsNS ν (fun t => u.smul (Real.exp (-(ν * μ) * t)))
      (fun t a b c => Real.exp (-(ν * μ) * t) ^ 2 * (-u.ke a b c)) := by
  intro t x y z
  obtain ⟨g1, g2, g3⟩ := beltrami_adv_grad u hu hb x y z
  obtain ⟨l1, l2, l3⟩ := hlap x y z
  have dt : ∀ f : SField, deriv (fun s => Real.exp (-(ν * μ) * s) * f x y z) t =
      -(ν * μ) * (Real.exp (-(ν * μ) * t) * f x y z) :=
    fun f => deriv_exp_decay (ν * μ) (f x y z) t
  have nx : px (fun a b c => -u.ke a b c) x y z = -px u.ke x y z := by
    simp only [px]; exact deriv_neg_fun _ _
  have ny : py (fun a b c => -u.ke a b c) x y z = -py u.ke x y z := by
    simp only [py]; exact deriv_neg_fun _ _
  have nz : pz (fun a b c => -u.ke a b c) x y z = -pz u.ke x y z := by
    simp only [pz]; exact deriv_neg_fun _ _
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [VField.div, VField.smul, px_const_mul, py_const_mul, pz_const_mul]
    have := hdiv x y z; simp only [VField.div] at this
    rw [← mul_add, ← mul_add, this, mul_zero]
  · simp only [nsRes₁, VField.adv, VField.smul, px_const_mul, py_const_mul, pz_const_mul,
      lap_const_mul, dt, nx, l1]
    simp only [VField.adv] at g1; rw [← g1]; ring
  · simp only [nsRes₂, VField.adv, VField.smul, px_const_mul, py_const_mul, pz_const_mul,
      lap_const_mul, dt, ny, l2]
    simp only [VField.adv] at g2; rw [← g2]; ring
  · simp only [nsRes₃, VField.adv, VField.smul, px_const_mul, py_const_mul, pz_const_mul,
      lap_const_mul, dt, nz, l3]
    simp only [VField.adv] at g3; rw [← g3]; ring
end
end QOU.FluidDynamics.BeltramiSteadyEuler
