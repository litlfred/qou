import Mathlib.Tactic.Ring

/-!
# The β⁻ antineutrino framing factor and its β⁺ mirror (pass 10, scope a)

Pure algebra over a commutative ring, with `qi` the inverse of `q`. No measured value.
Convention D framing: writhe `w` contributes `a^w`, `a = q⁻² = qi²`.

* `antineutrino_factor`: the β⁻ factor is `qi²`. Pass 11 reads it as `a^{−w(ν̄)}`, the framing
  carried away by the emitted antineutrino `ν̄ = σ₁⁻¹` (`w = −1`, `ChiralFermionBraidWords`).
  The pass-10 reading "right-handed, `f = +1`" is withdrawn.
* `writhe_nubar`: the antineutrino word `[−1]` has writhe `−1`.
* `mirror_product`: the β⁺ neutrino (`f = −1`, factor `q²`) and the β⁻ factor multiply to `1`.
  Decay reversal (`q ↔ qi`) swaps them.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 10
-/

namespace QOU.Nuclear.NeutronAntineutrinoFraming

variable {R : Type*} [CommRing R]

/-- Framing factor `a^f` for `f ∈ {+1, −1}`, with `a = qi²` and `a⁻¹ = q²`. -/
def framingFactor (q qi : R) : Bool → R
  | true => qi ^ 2
  | false => q ^ 2

theorem antineutrino_factor (q qi : R) : framingFactor q qi true = qi ^ 2 := rfl

theorem mirror_product (q qi : R) (h : q * qi = 1) :
    framingFactor q qi true * framingFactor q qi false = 1 := by
  simp only [framingFactor]
  calc qi ^ 2 * q ^ 2 = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [h]; ring

/-- Writhe of a braid word given as a list of signed generator indices. -/
def writhe : List Int → Int
  | [] => 0
  | g :: gs => (if 0 < g then 1 else -1) + writhe gs

theorem writhe_nubar : writhe [-1] = -1 := by decide

theorem bar_swaps (q qi : R) : framingFactor qi q true = framingFactor q qi false := rfl

end QOU.Nuclear.NeutronAntineutrinoFraming
