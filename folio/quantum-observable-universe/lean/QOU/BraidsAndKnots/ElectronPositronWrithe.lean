import HeckeTemperleyLieb.BraidGroup
import Mathlib.Tactic.Group

/-!
# The electron word and its time reversal are a mirror pair, told apart by the writhe

Owner ruling 2026-11-21: the electron is `e⁻ = σ₀σ₁σ₀ ∈ B₃`, whose closure is
the positive Hopf link. Its mirror word `e⁻ᵀ = σ₀⁻¹σ₁⁻¹σ₀⁻¹` closes to the
negative Hopf link. Under Route A (owner card 2026-12-05) reversing every crossing
is time reversal, so `e⁻ᵀ` is the time-reversed electron. The positron is not this
word: it is `σ₀σ₁σ₀` with dual strand weights (`QOU.StandardModel.Particles.antiparticle`).
Until 2026-12-05 this file called `e⁻ᵀ` the positron.

The trefoil, the backup electron, is chiral as an unoriented knot. The Hopf
link is not: its mirror is itself with one component reversed. So the
distinction between a word and its time reversal cannot be read off the
unoriented closure. This file records where it does live, at the level of the
braid group:

* `electronTimeReversed_eq_inv` — `e⁻ᵀ = (e⁻)⁻¹`;
* `exponentSum_electron`, `exponentSum_electronTimeReversed` — writhe `+3` and `−3`, a
  well-defined invariant of the braid (`QOU.MathlibExt.Braid.exponentSum`);
* `electron_ne_electronTimeReversed` — hence `e⁻ ≠ e⁻ᵀ` in `B₃`.

-- Ref: [leitner2026] predicted-spectra, chirality-trefoil-electron-positron
-- Ref: docs/coordination/owner-rulings.md (electron word, 2026-11-21)
-/

namespace QOU.BraidKnot.ElectronPositronWrithe

open QOU.MathlibExt.Braid

/-- The electron word `e⁻ = σ₀σ₁σ₀ ∈ B₃`. -/
def electron : BraidGroup 2 := σ 0 * σ 1 * σ 0

/-- The time-reversed electron word `e⁻ᵀ = σ₀⁻¹σ₁⁻¹σ₀⁻¹ ∈ B₃`. -/
def electronTimeReversed : BraidGroup 2 := (σ 0)⁻¹ * (σ 1)⁻¹ * (σ 0)⁻¹

/-- The mirror word is the inverse braid. -/
theorem electronTimeReversed_eq_inv : electronTimeReversed = electron⁻¹ := by
  unfold electronTimeReversed electron
  group

/-- The electron word has writhe `+3`. -/
theorem exponentSum_electron :
    exponentSum 2 electron = Multiplicative.ofAdd (3 : ℤ) := by
  unfold electron
  simp only [map_mul, exponentSum_σ]
  rfl

/-- The time-reversed electron word has writhe `−3`. -/
theorem exponentSum_electronTimeReversed :
    exponentSum 2 electronTimeReversed = Multiplicative.ofAdd (-3 : ℤ) := by
  rw [electronTimeReversed_eq_inv, map_inv, exponentSum_electron]
  rfl

/-- **The electron word and its time reversal are distinct braids.** -/
theorem electron_ne_electronTimeReversed : electron ≠ electronTimeReversed := by
  intro h
  have h3 := congrArg (exponentSum 2) h
  rw [exponentSum_electron, exponentSum_electronTimeReversed] at h3
  exact absurd (Multiplicative.ofAdd.injective h3) (by decide)

end QOU.BraidKnot.ElectronPositronWrithe
