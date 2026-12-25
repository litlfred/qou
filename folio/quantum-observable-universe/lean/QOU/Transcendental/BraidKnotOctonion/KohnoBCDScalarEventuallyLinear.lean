import BraidKnotOctonion.BMWReduction
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDTendstoScalar

/-!
# Three strands: the scalar in the cases `so(1)` and `sp(2)`

Here `t₂ = a + b e₂` with `a δ + b = r⁻¹`: for `sp(2)`, `a = q` and `b = q⁻¹`; for `so(1)`, `a = 0`
and `b = 1`. The scalar of `e₁ t₂ e₁` satisfies a quadratic equation (`scalar_eq_inv_of_linear`),
and the second root is excluded near the base point.

Archimedean step: T1 `eventually_scalar_eq_inv_of_linear`
-/

namespace QOU.KohnoBCD

open Filter Topology

variable {X A : Type*} [NormedRing A] [NormedAlgebra ℂ A] {l : Filter X}

/-- **`e₁ t₂ e₁ = r⁻¹ e₁` and `e₁ e₂ e₁ = e₁` near the base point**, when `t₂ = a + b e₂`. -/
theorem eventually_scalar_eq_inv_of_linear {z r r' δ a b c c' : X → ℂ} {t₁ t₂ e₁ e₂ : X → A}
    (h : ∀ᶠ x in l, ThreeStrand (z x) (r x) (r' x) (δ x) (t₁ x) (t₂ x) (e₁ x) (e₂ x))
    (hc : ∀ᶠ x in l, e₁ x * t₂ x * e₁ x = c x • e₁ x)
    (hc' : ∀ᶠ x in l, e₁ x * e₂ x * e₁ x = c' x • e₁ x)
    (ht : ∀ᶠ x in l, t₂ x = a x • 1 + b x • e₂ x) (hab : ∀ᶠ x in l, a x * δ x + b x = r' x)
    {r₀ b₀ c₀ : ℂ} {E T : A} (hz₀ : Tendsto z l (𝓝 0)) (hr₀ : Tendsto r l (𝓝 r₀))
    (hb₀ : Tendsto b l (𝓝 b₀)) (he₀ : Tendsto e₁ l (𝓝 E)) (ht₀ : Tendsto t₂ l (𝓝 T))
    (hE : E ≠ 0) (hET : E * T * E = c₀ • E) (h₁ : 1 - b₀ * r₀ - c₀ * b₀ ≠ 0) :
    ∀ᶠ x in l, e₁ x * t₂ x * e₁ x = r' x • e₁ x ∧ e₁ x * e₂ x * e₁ x = e₁ x := by
  have hcl : Tendsto c l (𝓝 c₀) :=
    tendsto_scalar hE he₀ (hET ▸ (he₀.mul ht₀).mul he₀) hc
  have f₁ : Tendsto (fun x => 1 - b x * r x - c x * (b x + z x)) l
      (𝓝 (1 - b₀ * r₀ - c₀ * b₀)) := by
    simpa using (tendsto_const_nhds.sub (hb₀.mul hr₀)).sub (hcl.mul (hb₀.add hz₀))
  filter_upwards [h, hc, hc', ht, hab, f₁.eventually_ne h₁, he₀.eventually_ne hE]
    with x h hc hc' ht hab g₁ g₄
  obtain ⟨k, k'⟩ := h.scalar_eq_inv_of_linear ht hab hc hc'
    (fun a ha => (eq_zero_or_eq_zero_of_smul_eq_zero ha).resolve_right g₄) (IsRegular.of_ne_zero g₁)
  exact ⟨by rw [hc, k], by rw [hc', k', one_smul]⟩

end QOU.KohnoBCD
