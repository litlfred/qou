import Mathlib.Tactic

set_option autoImplicit false

/-!
# U-1's factor `q` has no Hecke reason: the parity no-go (T9)

Issue #11264, bean `qou-b7w0`. Preregistration:
`docs/audits/2026-12-04-electron-closure-unit-preregistration.md`; results:
`docs/audits/2026-12-04-e0-pole-in-decay.md` (T7–T9).

Convention D: `σ² = hσ + 1`, `h = q − q⁻¹`, Markov parameter `z = q³/(q²+1)`. The sign
automorphism `θ : σᵢ ↦ −σᵢ, q ↦ −q` preserves the Hecke relation, and the Markov trace of a word of
length `ℓ` satisfies `tr(w)(−q) = (−1)^ℓ tr(w)(q)` (checked exactly in
`computations/qbeta/e0_closure_unit_parity_probe.py`). Call `f` **θ-homogeneous** if
`f(−x) = s·f(x)` with `s = ±1`.

## What is proved (no measured value enters)

1. `parity_simple_zero_forces_zero_at_neg_one`: if `w` is θ-homogeneous and `w = (x−1)·g`, then
   `g(−1) = 0`.
2. `u1_leftover_not_from_homogeneous`: so U-1's leftover `g = id` (`E₀ = m_e/(q(q−1))`) is the
   leftover of no θ-homogeneous weight.
3. `u1_weight_not_homogeneous`: the U-1 weight `x(x−1)` itself is not θ-homogeneous.
4. `u1_parity_sectors`: `1/(x(x−1)) = 1/(x²−1) + 1/(x(x²−1))`, the even and odd sectors of the
   resolvent `Σ_{k≥2} x^{−k}`; each sector has the θ-homogeneous pole `x² − 1`.
5. `closure_channel_odd`: the electron's closure rewrite channel `h z²` is odd, so the T5 unit
   `m_e/(h z²)` is θ-homogeneous; its leftover `g` vanishes at `−1` as item 1 requires.

Reading: the factor `q` in U-1 appears only by adding the two parity sectors with weights `1` and
`q⁻¹`. No single Hecke/Markov quantity of convention D produces it.

**Ground ring**: `ℚ` (functions `ℚ → ℚ`; items 4–5 away from the poles).
-/

namespace QOU.Observations.E0ParityNoGo

/-- θ-homogeneity of a function of `q`. -/
def ThetaHomogeneous (w : ℚ → ℚ) : Prop :=
  ∃ s : ℚ, (s = 1 ∨ s = -1) ∧ ∀ x, w (-x) = s * w x

/-- A θ-homogeneous weight with a simple factor `(x − 1)` has leftover vanishing at `−1`. -/
theorem parity_simple_zero_forces_zero_at_neg_one (w g : ℚ → ℚ) (hw : ThetaHomogeneous w)
    (hfac : ∀ x, w x = (x - 1) * g x) : g (-1) = 0 := by
  obtain ⟨s, _, hpar⟩ := hw
  have h1 : w 1 = 0 := by rw [hfac]; ring
  have hm : w (-1) = 0 := by rw [hpar 1, h1, mul_zero]
  have : (-1 - 1 : ℚ) * g (-1) = 0 := by rw [← hfac]; exact hm
  have h2 : (-1 - 1 : ℚ) ≠ 0 := by norm_num
  exact (mul_eq_zero.mp this).resolve_left h2

/-- U-1's leftover `g = id` is not the leftover of any θ-homogeneous weight. -/
theorem u1_leftover_not_from_homogeneous (w : ℚ → ℚ) (hfac : ∀ x, w x = (x - 1) * x) :
    ¬ ThetaHomogeneous w := by
  intro hw
  have := parity_simple_zero_forces_zero_at_neg_one w id hw (by intro x; simp [hfac x])
  norm_num at this

/-- The U-1 weight `x(x−1)` is not θ-homogeneous. -/
theorem u1_weight_not_homogeneous : ¬ ThetaHomogeneous (fun x : ℚ => x * (x - 1)) :=
  u1_leftover_not_from_homogeneous _ (by intro x; ring)

/-- The resolvent `1/(x(x−1))` is the sum of its even and odd parity sectors. -/
theorem u1_parity_sectors (x : ℚ) (hx : x ≠ 0) (h1 : x - 1 ≠ 0) (h2 : x + 1 ≠ 0) :
    1 / (x * (x - 1)) = 1 / (x ^ 2 - 1) + 1 / (x * (x ^ 2 - 1)) := by
  have h3 : x ^ 2 - 1 ≠ 0 := by
    have : x ^ 2 - 1 = (x - 1) * (x + 1) := by ring
    rw [this]; exact mul_ne_zero h1 h2
  field_simp
  ring

/-- Each parity sector is θ-homogeneous: the even sector is even. -/
theorem even_sector_even (x : ℚ) : 1 / ((-x) ^ 2 - 1) = 1 / (x ^ 2 - 1) := by ring

/-- The odd sector is odd. -/
theorem odd_sector_odd (x : ℚ) : 1 / ((-x) * ((-x) ^ 2 - 1)) = -(1 / (x * (x ^ 2 - 1))) := by
  rw [neg_mul, one_div_neg_eq_neg_one_div]; ring

/-- The electron's closure rewrite channel `h z²` (convention D). -/
noncomputable def closureChannel (x : ℚ) : ℚ := (x - x⁻¹) * (x ^ 3 / (x ^ 2 + 1)) ^ 2

/-- `h z²` is odd, so the T5 closure unit is θ-homogeneous. -/
theorem closure_channel_odd (x : ℚ) : closureChannel (-x) = -closureChannel x := by
  unfold closureChannel
  rw [inv_neg]
  ring

/-- `h z² = (x − 1)·g` with `g = x⁵(x+1)/(x²+1)²`, and `g(−1) = 0`. -/
theorem closure_channel_factor (x : ℚ) (hx : x ≠ 0) :
    closureChannel x = (x - 1) * (x ^ 5 * (x + 1) / (x ^ 2 + 1) ^ 2) := by
  unfold closureChannel
  have hq : x ^ 2 + 1 ≠ 0 := by positivity
  field_simp
  ring

theorem closure_leftover_at_neg_one :
    ((-1 : ℚ) ^ 5 * ((-1) + 1) / ((-1) ^ 2 + 1) ^ 2) = 0 := by norm_num

end QOU.Observations.E0ParityNoGo

-- Ref: [leitner2026] nuclear-interactions/energy-scale-planck (rem:energy-scale-planck)
