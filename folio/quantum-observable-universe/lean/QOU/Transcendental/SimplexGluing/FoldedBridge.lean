import QOU.Transcendental.SimplexGluing.FanBridge
import QOU.Transcendental.SimplexGluing.PillowSlope

/-!
# SimplexGluing: a product with both ends folded along curves is the closed-up product without the link

* `exists_folded_bridge`: let the two ends of `(pillowcase without corners) × [0, 1]` be folded along the strips of
  `isFan_pillow`, moved by two homeomorphisms `T₀` and `T₁` of the pillowcase that take the curves `2 x + y = const`
  to those of the slopes `k₀` and `k₁`. The quotient is `Bridge ℝ k₀ k₁` without the four strands over the corners.

Archimedean step: T3 `exists_folded_bridge`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The folded product is the closed-up product without the link.** -/
theorem exists_folded_bridge {T₀ T₁ : Pillowcase ℝ ≃ Pillowcase ℝ} (c₀ : Continuous T₀) (c₁ : Continuous T₁)
    (hT₀ : ∀ z, (T₀ z).IsCorner ↔ z.IsCorner) (hT₁ : ∀ z, (T₁ z).IsCorner ↔ z.IsCorner) {m₀ n₀ m n : ℤ}
    (k₀ : ∀ z z', Pillowcase.slopeSetoid ℝ m₀ n₀ (T₀ z) (T₀ z') ↔ Pillowcase.slopeSetoid ℝ 2 1 z z')
    (k₁ : ∀ z z', Pillowcase.slopeSetoid ℝ m n (T₁ z) (T₁ z') ↔ Pillowcase.slopeSetoid ℝ 2 1 z z')
    {r₀ r₁ : OpenPillow → OpenPillow → Prop}
    (h₀ : ∀ z z', Relation.EqvGen r₀ z z' ↔ (isFan_pillow.1.transport T₀ hT₀).fold z.1 z'.1)
    (h₁ : ∀ z z', Relation.EqvGen r₁ z z' ↔ (isFan_pillow.1.transport T₁ hT₁).fold z.1 z'.1) :
    Nonempty (Folded (fun _ : OpenPillow => (1 : ℝ)) r₀ r₁ ≃ₜ {y : Bridge ℝ m₀ n₀ m n // ¬y.IsLink}) := by
  obtain ⟨hC, agree⟩ := pillow_slope
  have cE := isFan_pillow.2.1
  exact exists_fan_bridge hC (isFan_pillow.1.transport T₀ hT₀) (fun i => c₀.comp (cE i)) (isFan_pillow.1.transport T₁ hT₁) (fun i => c₁.comp (cE i))
    (agree.transport hT₀ k₀) (agree.transport hT₁ k₁) h₀ h₁

end QOU.Core.SimplexGluing
