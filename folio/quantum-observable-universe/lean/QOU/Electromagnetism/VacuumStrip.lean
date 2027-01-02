import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The vacuum strip fixes a ratio, not an impedance

Algebra for `docs/audits/2027-01-02-the-vacuum-strip.md`, over a commutative ring.

The page `prop:colour-ladder-massive-kenyon-chain` (Lean `KenyonChainKron.strip_dirichlet_eq_ladder`
and `TriangularStrip.tri_dirichlet_eq_ladder` at `d = 0`) realises the colour ladder `T` on the middle
row of a square strip with row conductance `a` and vertical conductance `b`, under the condition
`2 b = m a` with `m = [2] - 2`.

* `mass_condition_scale`: the condition is unchanged when `a` and `b` are multiplied by a common unit.
  So the strip fixes only the ratio `b/a`; the product `a b` stays free.
* `kenyon_weights`: Kenyon's critical weights `a = t'`, `b = t` (`t t' = 1`, `cot θ` and `tan θ`) have
  product `1` for every `t`, and for them the condition is `2 t² = m`.
* `mean_and_ratio`: a pair of costs is fixed, up to sign, by its product and its ratio. The product
  is the impedance (`Z₀/2 = √(a a_s)` in the network of light) and the ratio the speed
  (`√(a/a_s)`), so fixing the ratio alone, as the strip does, leaves the impedance free.
-/

namespace QOU.Electromagnetism.VacuumStrip

variable {R : Type*} [CommRing R]

/-- **Only the ratio.** `2(s b) = m (s a) ↔ 2 b = m a` for a unit `s`. -/
theorem mass_condition_scale (a b m s s' : R) (hs : s * s' = 1) :
    2 * (s * b) = m * (s * a) ↔ 2 * b = m * a := by
  constructor
  · intro h; linear_combination s' * h - (2 * b - m * a) * hs
  · intro h; linear_combination s * h

/-- **Kenyon's weights.** With `a = t'`, `b = t` and `t t' = 1`: `a b = 1`, and the strip condition
`2 b = m a` is `2 t² = m`. -/
theorem kenyon_weights (t t' m : R) (ht : t * t' = 1) :
    t' * t = 1 ∧ (2 * t = m * t' ↔ 2 * t ^ 2 = m) := by
  refine ⟨by rw [mul_comm]; exact ht, ?_⟩
  constructor
  · intro h; linear_combination t * h + m * ht
  · intro h; linear_combination t' * h - 2 * t * ht

/-- **Product and ratio fix the pair up to sign.** If two pairs of costs have the same product
(`a b = a₁ b₁`) and the same ratio (`b a₁ = b₁ a`), then `b² = b₁²` and `a² = a₁²`, both times the
other factors: `a a₁ b² = a a₁ b₁²` and `a² b b₁ = a₁² b b₁`. -/
theorem mean_and_ratio (a b a₁ b₁ : R) (hp : a * b = a₁ * b₁) (hr : b * a₁ = b₁ * a) :
    a * a₁ * b ^ 2 = a * a₁ * b₁ ^ 2 ∧ a ^ 2 * (b * b₁) = a₁ ^ 2 * (b * b₁) := by
  constructor
  · linear_combination (b * a₁) * hp + (a₁ * b₁) * hr
  · linear_combination (b₁ * a) * hp - (a₁ * b₁) * hr

end QOU.Electromagnetism.VacuumStrip
