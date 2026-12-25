import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentRelation

/-!
# The Coulomb dipole resolvent: `resolvent_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resolvent_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The resolvent on an exponential**: `χ` solves the radial Coulomb equation with source `2κ (1 − t)^{−2ν} r^{ν−1} e^{−pr}`, `p = κ(1 + t)/(1 − t)`, for every real `ν > β`. -/
theorem resolvent_ode {ν β κ t : ℝ} (ht : |t| < 1) (hβ : β < ν) {r : ℝ} (hr : 0 < r) :
    ∃ χ' : ℝ → ℝ, ∃ χ'' : ℝ, (∀ x, 0 < x → HasDerivAt (chi ν β κ t) (χ' x) x) ∧
      HasDerivAt χ' χ'' r ∧
      -χ'' + ν * (ν - 1) / r ^ 2 * chi ν β κ t r - 2 * (β * κ) / r * chi ν β κ t r
          + κ ^ 2 * chi ν β κ t r
        = 2 * κ * (1 - t) ^ (-(2 * ν)) * (r ^ (ν - 1) * exp (-(κ * (1 + t) / (1 - t) * r))) := by
  have hM := fun j x => moment_hasDerivAt (κ := κ) ht hβ j x
  have hp : ∀ (a x : ℝ), 0 < x → HasDerivAt (fun x : ℝ => x ^ a) (a * x ^ (a - 1)) x :=
    fun a x hx => Real.hasDerivAt_rpow_const (Or.inl hx.ne')
  refine ⟨fun x => ν * x ^ (ν - 1) * moment ν β κ t 0 x + x ^ ν * -moment ν β κ t 1 x, _,
    fun x hx => (hp ν x hx).mul (hM 0 x),
    ((((hp (ν - 1) r hr).const_mul ν).mul (hM 0 r)).add ((hp ν r hr).mul (hM 1 r).neg)), ?_⟩
  have rel := moment_relation (κ := κ) ht hβ r
  have e1 : r ^ ν = r ^ (ν - 1) * r := by rw [← Real.rpow_add_one hr.ne']; ring_nf
  have e2 : r ^ (ν - 1 - 1) = r ^ (ν - 1) / r := Real.rpow_sub_one hr.ne' _
  simp only [chi]
  rw [e1, e2]
  generalize r ^ (ν - 1) = ρ at *
  have : 2 * κ * (1 - t) ^ (-(2 * ν)) * (ρ * exp (-(κ * (1 + t) / (1 - t) * r)))
      = ρ * (2 * κ * (1 - t) ^ (-(2 * ν)) * exp (-(κ * (1 + t) / (1 - t) * r))) := by ring
  rw [this, ← rel]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
