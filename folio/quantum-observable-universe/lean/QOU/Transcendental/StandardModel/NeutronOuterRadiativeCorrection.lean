import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic

/-!
# Outer radiative correction to neutron decay, and the `τ_n / Ft` ratio

Two pieces, kept apart because they have different status.

**Section 1 (generic field, proved).** In the standard factorisation of the neutron and
superallowed `0⁺ → 0⁺` rates,

  `τ_n⁻¹ = K · f_n · (1 + δ_out) · (1 + Δ_in) · V² · (1 + 3 g²)`,
  `Ft⁻¹ = K · 2 · (1 + Δ_in) · V² / c`,

the ratio `τ_n⁻¹ / Ft⁻¹` does not depend on `V` (the Cabibbo element `|V_ud|`) or on the
inner correction `Δ_in`. It equals `c · f_n · (1 + δ_out) · (1 + 3 g²) / 2`. So comparing a
predicted axial coupling `g` through this ratio needs only the outer correction `δ_out`.
The constants are variables; no measured value enters.

**Section 2 (archimedean, conjecture class, no instance).** Sirlin's outer function
`g(E, E_m)` (Sirlin, Phys. Rev. 164 (1967) 1767) is defined explicitly over `ℝ`, with energies
in units of the electron mass. `OuterRadiativeDressingClass` states that the photon dressing
of the electron line in the model's neutron decay equals `(α / 2π) · g(E, E_m)` pointwise in
the electron energy. That identification is the content of the conjecture; nothing in this
file proves it.

-- Ref: [leitner2026] Weak sector, free-neutron lifetime item (open).
-/

namespace QOU.StandardModel.NeutronOuterRadiativeCorrection

/-! ## Section 1: the ratio `τ_n⁻¹ / Ft⁻¹` is free of `V` and `Δ_in` -/

section Ratio

variable {F : Type*} [CommRing F]

/-- Neutron decay rate in the factorised form. -/
def neutronRate (K fn dOut dIn V2 g : F) : F :=
  K * fn * (1 + dOut) * (1 + dIn) * V2 * (1 + 3 * g ^ 2)

/-- Inverse corrected `Ft` of a superallowed Fermi transition (`|M_F|² = 2`), with the
normalisation constant `c` (for the standard convention, `c = ln 2`). -/
noncomputable def ftInv (K dIn V2 c : F) : F :=
  K * 2 * (1 + dIn) * V2 * Ring.inverse c

/-- The ratio of the two rates is independent of `V2` and `dIn`. -/
theorem rate_ratio_eq (K fn dOut dIn V2 g c : F)
    (hK : IsUnit K) (hIn : IsUnit (1 + dIn)) (hV : IsUnit V2) (hc : IsUnit c) :
    neutronRate K fn dOut dIn V2 g * Ring.inverse (ftInv K dIn V2 c) =
      c * fn * (1 + dOut) * (1 + 3 * g ^ 2) * Ring.inverse 2 := by
  have hu := ((hK.mul hIn).mul hV)
  have hi : Ring.inverse (Ring.inverse c) = c := by
    obtain ⟨u, rfl⟩ := hc
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have h : ftInv K dIn V2 c = (K * (1 + dIn) * V2) * (2 * Ring.inverse c) := by
    unfold ftInv
    ring
  rw [h, Ring.mul_inverse_rev, Ring.mul_inverse_rev 2, hi, neutronRate]
  linear_combination c * fn * (1 + dOut) * (1 + 3 * g ^ 2) * Ring.inverse 2 *
    Ring.mul_inverse_cancel _ hu

/-- Two values of `(V2, dIn)` give the same ratio: the Cabibbo element and the inner
correction cancel exactly. -/
theorem rate_ratio_indep (K fn dOut dIn dIn' V2 V2' g c : F)
    (hK : IsUnit K) (hIn : IsUnit (1 + dIn)) (hIn' : IsUnit (1 + dIn'))
    (hV : IsUnit V2) (hV' : IsUnit V2') (hc : IsUnit c) :
    neutronRate K fn dOut dIn V2 g * Ring.inverse (ftInv K dIn V2 c) =
      neutronRate K fn dOut dIn' V2' g * Ring.inverse (ftInv K dIn' V2' c) := by
  rw [rate_ratio_eq K fn dOut dIn V2 g c hK hIn hV hc,
    rate_ratio_eq K fn dOut dIn' V2' g c hK hIn' hV' hc]

/-- Applying the outer correction to a lifetime computed without it divides the lifetime
by `1 + dOut`. -/
theorem lifetime_with_outer (K fn dOut dIn V2 g : F)
    :
    Ring.inverse (neutronRate K fn dOut dIn V2 g) =
      Ring.inverse (neutronRate K fn 0 dIn V2 g) * Ring.inverse (1 + dOut) := by
  have h : neutronRate K fn dOut dIn V2 g = (1 + dOut) * neutronRate K fn 0 dIn V2 g := by
    unfold neutronRate
    ring
  rw [h, Ring.mul_inverse_rev]

end Ratio

/-! ## Section 2: Sirlin's outer function and the dressing conjecture -/

section Outer

/-- Spence function `L(x) = ∫₀ˣ log(1 - t) / t dt`. -/
noncomputable def spenceL (x : ℝ) : ℝ :=
  ∫ t in (0 : ℝ)..x, Real.log (1 - t) / t

/-- `artanh β`, written with the logarithm. -/
noncomputable def artanh (b : ℝ) : ℝ :=
  Real.log ((1 + b) / (1 - b)) / 2

/-- Sirlin's outer function `g(E, E_m)` with energies in units of the electron mass:
`E` the electron total energy, `Em` its endpoint, `M` the nucleon-to-electron mass ratio,
`β = √(E² - 1) / E`. -/
noncomputable def sirlinG (M Em E : ℝ) : ℝ :=
  let b := Real.sqrt (E ^ 2 - 1) / E
  let th := artanh b
  3 * Real.log M - 3 / 4
    + 4 * (th / b - 1) * ((Em - E) / (3 * E) - 3 / 2 + Real.log (2 * (Em - E)))
    + 4 / b * spenceL (2 * b / (1 + b))
    + th / b * (2 * (1 + b ^ 2) + (Em - E) ^ 2 / (6 * E ^ 2) - 4 * th)

/-- **Reading (no instance; `rem:neutron-outer-radiative-dressing`).** The first-order photon dressing of the electron line in
the model's neutron decay is Sirlin's outer function: at each electron energy `E` in the open
spectrum, the term of order `α` is `dressing E = (α / 2π) · g(E, E_m)`. The factor `1 + dressing E`
is not the exact rate factor: it is negative near the endpoint (`NeutronOuterDressingEndpoint`). Here `α`, `M` and `Em` are the model's fine
structure constant, nucleon-to-electron mass ratio and endpoint. The fields are hypotheses
about given values; the identification is the content of the reading. -/
class OuterRadiativeDressingClass where
  /-- The model's fine-structure constant. -/
  alpha : ℝ
  /-- Nucleon-to-electron mass ratio. -/
  M : ℝ
  /-- Endpoint total energy in units of `m_e`. -/
  Em : ℝ
  /-- First-order photon dressing of the electron line, as a function of the electron energy. -/
  dressing : ℝ → ℝ
  /-- The identification with Sirlin's outer function. -/
  dressing_eq : ∀ E, 1 < E → E < Em → dressing E = alpha / (2 * Real.pi) * sirlinG M Em E
  alpha_pos : 0 < alpha
  endpoint_gt_one : 1 < Em

/-- Under the class, the dressing is `α / 2π` times Sirlin's function at every energy in the
open spectrum; so it scales linearly in `α` at fixed kinematics. -/
theorem dressing_ratio [inst : OuterRadiativeDressingClass] (E E' : ℝ)
    (hE : 1 < E) (hE' : E < inst.Em) (hF : 1 < E') (hF' : E' < inst.Em)
    (hg : sirlinG inst.M inst.Em E' ≠ 0) :
    inst.dressing E / inst.dressing E' =
      sirlinG inst.M inst.Em E / sirlinG inst.M inst.Em E' := by
  rw [inst.dressing_eq E hE hE', inst.dressing_eq E' hF hF']
  have ha : inst.alpha / (2 * Real.pi) ≠ 0 :=
    div_ne_zero (ne_of_gt inst.alpha_pos) (by positivity)
  have hα : inst.alpha ≠ 0 := ne_of_gt inst.alpha_pos
  field_simp

end Outer

end QOU.StandardModel.NeutronOuterRadiativeCorrection
