import QOU.Transcendental.Observations.StarPlaquetteCoulomb
import QOU.Electromagnetism.DualNetworks

/-!
# The strength of the far field is the edge resistance over `4π`

Companion of `docs/audits/2027-01-02-dual-networks-lean.md`, item 6.

Uses `QOU.Electromagnetism.DualNetworks.div_static_smul`: the field equation is linear.

`star_plaquette_resistance`: give every face of the plaquette action on the four-dimensional star
lattice the weight `κ`, with `κ r = 1`. For a charge at rest the face spanned by `p₀` and `p_b` acts as
the space link along `p_b`, and `κ` is the conductance of that link. The field of a unit charge at rest along `p₀` then solves `κ · div = source`,
and far away it equals `r/(4π|x|)` up to `C |v|⁻³`. So the strength of the `1/|x|` tail is the edge
resistance `r` divided by `4π`, with `|x|` the position in space in the units of the projected
lattice (the body-centred cubic neighbours `(±1, ±1, ±1)`).

Hypotheses are those of `star_plaquette_coulomb`: the plaquette action with equal weights on the
star lattice, the linear coupling of the charge, and the direction of rest `p₀`.

Archimedean step: T3 star_plaquette_resistance
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.StarPlaquetteResistance

open QOU.Observations.StaticLatticeReduction QOU.Electromagnetism.StarPlaquetteField Real

/-- **The far field for links of resistance `r`.** -/
theorem star_plaquette_resistance (r κ : ℝ) (hr : 0 < r) (hκ : κ * r = 1) :
    ∃ g : (Fin 3 → ℤ) → ℝ,
      (∀ a x, κ * div starStep (static (g ∘ restCoord)) a x
        = if a = 0 then if restCoord x = 0 then 1 else 0 else 0) ∧
      ∃ C, 0 < C ∧ ∀ v : Fin 3 → ℤ, v ≠ 0 →
        |g v - r / (4 * π * √(∑ b, (position v b : ℝ) ^ 2))|
          ≤ C * (∑ i, (v i : ℝ) ^ 2) ^ (-(3 / 2) : ℝ) := by
  obtain ⟨g, hg, C, hC, hb⟩ := StarPlaquetteCoulomb.star_plaquette_coulomb
  refine ⟨fun v => r * g v, fun a x => ?_, r * C, mul_pos hr hC, fun v hv => ?_⟩
  · have : static ((fun v => r * g v) ∘ restCoord) = static (fun y => r * (g ∘ restCoord) y) := rfl
    rw [this, QOU.Electromagnetism.DualNetworks.div_static_smul, ← mul_assoc, hκ, one_mul, hg]
  · have e : r * g v - r / (4 * π * √(∑ b, (position v b : ℝ) ^ 2))
        = r * (g v - 1 / (4 * π * √(∑ b, (position v b : ℝ) ^ 2))) := by ring
    rw [e, abs_mul, abs_of_pos hr, mul_assoc r C]
    exact mul_le_mul_of_nonneg_left (hb v hv) hr.le

end QOU.Transcendental.Observations.StarPlaquetteResistance
