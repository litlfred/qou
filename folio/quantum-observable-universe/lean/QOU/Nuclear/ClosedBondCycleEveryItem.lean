import QOU.Nuclear.BondWordReadingsTrace
import QOU.Nuclear.VacuumRingStrandCycle

/-! # A closed cycle of bonds can have a negative trace: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.BondWordReadingsTrace

open QOU.MathlibExt.OcneanuTrace

/-- **The trace of a closed cycle of bonds, every item.** (a) For a Markov trace with
`(q² + 1) z = q³` and `E_i = q - σ_i`: the four values of the traces of `E₀E₁`, `E₀E₁E₀`, `σ₀σ₁E₀`
and `E₀E₁σ₀`; over an ordered ring with `q > 0` the last two are negative, and
`q tr(E₀E₁E₀) = (q² + 1) tr(E₀E₁)`. (b) If `e₁² = (q + q⁻¹) e₁`, `e₀e₁e₀ = e₀`, `σ = q - e₁`,
`σ⁻¹ = q⁻¹ - e₁` and `τ` is linear with `τ e₀ = (q + q⁻¹) τ (e₀e₁)`, then the third bond, passed over
or under the middle strand, multiplies `τ (e₀e₁)` by `-q⁻³` or by `-q³`. -/
theorem closed_bond_cycle_every_item :
    (∀ {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (T : MarkovTrace R A)
        {q qi : R}, q * qi = 1 → (q ^ 2 + 1) * T.z = q ^ 3 →
        T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1 →
      (q ^ 2 + 1) ^ 2 * T.tr ((q • 1 - T.g 0) * (q • 1 - T.g 1)) = q ^ 2 ∧
      (q ^ 2 + 1) * T.tr ((q • 1 - T.g 0) * (q • 1 - T.g 1) * (q • 1 - T.g 0)) = q ∧
      (q ^ 2 + 1) ^ 2 * T.tr (T.g 0 * T.g 1 * (q • 1 - T.g 0)) = -q ^ 3 ∧
      (q ^ 2 + 1) ^ 2 * T.tr ((q • 1 - T.g 0) * (q • 1 - T.g 1) * T.g 0) = -q) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {A : Type*} [Ring A]
        [Algebra R A] (T : MarkovTrace R A) {q qi : R}, 0 < q → q * qi = 1 →
        (q ^ 2 + 1) * T.z = q ^ 3 → T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1 →
      T.tr (T.g 0 * T.g 1 * (q • 1 - T.g 0)) < 0 ∧
      T.tr ((q • 1 - T.g 0) * (q • 1 - T.g 1) * T.g 0) < 0 ∧
      q * T.tr ((q • 1 - T.g 0) * (q • 1 - T.g 1) * (q • 1 - T.g 0))
        = (q ^ 2 + 1) * T.tr ((q • 1 - T.g 0) * (q • 1 - T.g 1))) ∧
    ∀ {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {q qi : R} {e₀ e₁ : A}
        (τ : A →+ R), (∀ (c : R) (x : A), τ (c • x) = c * τ x) → q * qi = 1 →
        e₁ * e₁ = (q + qi) • e₁ → e₀ * e₁ * e₀ = e₀ → τ e₀ = (q + qi) * τ (e₀ * e₁) →
      (q • (1 : A) - e₁) * (qi • (1 : A) - e₁) = 1 ∧
      τ (e₀ * e₁ * ((q • (1 : A) - e₁) * e₀ * (qi • (1 : A) - e₁))) = -(qi ^ 3) * τ (e₀ * e₁) ∧
      τ (e₀ * e₁ * ((qi • (1 : A) - e₁) * e₀ * (q • (1 : A) - e₁))) = -(q ^ 3) * τ (e₀ * e₁) := by
  refine ⟨fun {R} _ {A} _ _ T {q qi} h hz hg => ⟨tr_EE T h hz, tr_EEE T h hz hg, tr_ggE T h hz hg,
      tr_EEg T h hz hg⟩,
    fun {R} _ _ _ {A} _ _ T {q qi} hq h hz hg => ⟨tr_ggE_neg T hq h hz hg, tr_EEg_neg T hq h hz hg,
      close_factor_E T h hz hg⟩,
    fun {R} _ {A} _ _ {q qi e₀ e₁} τ hτ h h1 h2 h3 =>
      ⟨VacuumRingStrandCycle.sig_mul_sigInv q qi e₁ h h1,
        VacuumRingStrandCycle.trace_cycle_pos q qi e₀ e₁ τ hτ h h1 h2 h3,
        VacuumRingStrandCycle.trace_cycle_neg q qi e₀ e₁ τ hτ h h1 h2 h3⟩⟩

end QOU.Nuclear.BondWordReadingsTrace
