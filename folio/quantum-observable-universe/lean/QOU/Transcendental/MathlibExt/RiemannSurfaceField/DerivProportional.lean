/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Complex.Basic

set_option autoImplicit false

/-!
# Derivatives of proportional vectors

If `G z = c(z) H z` near `u` and `H u ≠ 0`, then `G' = c(u) H' + c'(u) H` at `u`. The factor `c` need not be given as a
differentiable function: it is a quotient of two coordinates.

Archimedean step: T3 `exists_deriv_proportional`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {ι : Type*}

theorem exists_deriv_proportional {G H : ℂ → ι → ℂ} {u c₀ : ℂ} (hG : ∀ i, DifferentiableAt ℂ (fun z => G z i) u)
    (hH : ∀ i, DifferentiableAt ℂ (fun z => H z i) u) (h : ∀ᶠ z in 𝓝 u, ∃ c : ℂ, G z = c • H z) (h0 : G u = c₀ • H u)
    (hne : H u ≠ 0) : ∃ c' : ℂ, ∀ i, deriv (fun z => G z i) u = c₀ * deriv (fun z => H z i) u + c' * H u i := by
  obtain ⟨j, hj⟩ := Function.ne_iff.1 hne
  replace hj : H u j ≠ 0 := hj
  have hd : DifferentiableAt ℂ (fun z => G z j / H z j) u := (hG j).div (hH j) hj
  have e0 : G u j / H u j = c₀ := by
    rw [h0, Pi.smul_apply, smul_eq_mul, mul_div_cancel_right₀ _ hj]
  refine ⟨deriv (fun z => G z j / H z j) u, fun i => ?_⟩
  have e : (fun z => G z i) =ᶠ[𝓝 u] fun z => G z j / H z j * H z i := by
    filter_upwards [h, (hH j).continuousAt.eventually_ne hj] with z hz hzj
    obtain ⟨c, hc⟩ := hz
    rw [hc]
    simp only [Pi.smul_apply, smul_eq_mul]
    rw [mul_div_cancel_right₀ _ hzj]
  rw [e.deriv_eq]
  refine ((hd.hasDerivAt.mul (hH i).hasDerivAt).deriv).trans ?_
  rw [e0, add_comm]

end RiemannSurfaceField
