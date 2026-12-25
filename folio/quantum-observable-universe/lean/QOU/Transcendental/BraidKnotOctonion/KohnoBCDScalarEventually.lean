import BraidKnotOctonion.BMWReduction
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDTendstoScalar

/-!
# Three strands: the scalar is `r⁻¹` near the base point

A family of pairs of braid generators with `e₁ t₂ e₁ = c e₁`, `e₁ e₂ e₁ = c' e₁`. By `scalar_eq`,
`c` is a root of a cubic; if at the base point `c₀` is not a root of the other two factors, then
`c = r⁻¹` near the base point, and `c' = 1`. For `so(N)` at `κ = 0` the two factors are `N - 1` and
`N + 2`; for `sp(N)` they are `N + 1` and `2 - N`. The remaining cases `so(1)`, `sp(2)` are in
`KohnoBCDScalarEventuallyLinear`.

Archimedean step: T1 `eventually_scalar_eq_inv`
-/

namespace QOU.KohnoBCD

open Filter Topology

variable {X A : Type*} [NormedRing A] [NormedAlgebra ℂ A] {l : Filter X}

/-- **`e₁ t₂ e₁ = r⁻¹ e₁` and `e₁ e₂ e₁ = e₁` near the base point.** -/
theorem eventually_scalar_eq_inv {z r r' δ c c' : X → ℂ} {t₁ t₂ e₁ e₂ : X → A}
    (h : ∀ᶠ x in l, ThreeStrand (z x) (r x) (r' x) (δ x) (t₁ x) (t₂ x) (e₁ x) (e₂ x))
    (hc : ∀ᶠ x in l, e₁ x * t₂ x * e₁ x = c x • e₁ x)
    (hc' : ∀ᶠ x in l, e₁ x * e₂ x * e₁ x = c' x • e₁ x) (hz : ∀ᶠ x in l, z x ≠ 0)
    {r₀ δ₀ c₀ : ℂ} {E T : A} (hz₀ : Tendsto z l (𝓝 0)) (hr₀ : Tendsto r l (𝓝 r₀))
    (hδ₀ : Tendsto δ l (𝓝 δ₀)) (he₀ : Tendsto e₁ l (𝓝 E)) (ht₀ : Tendsto t₂ l (𝓝 T))
    (hE : E ≠ 0) (hET : E * T * E = c₀ • E) (hr : r₀ ≠ 0) (h₁ : r₀ * δ₀ - c₀ ≠ 0)
    (h₂ : δ₀ + 2 * c₀ * r₀ ≠ 0) :
    ∀ᶠ x in l, e₁ x * t₂ x * e₁ x = r' x • e₁ x ∧ e₁ x * e₂ x * e₁ x = e₁ x := by
  have hcl : Tendsto c l (𝓝 c₀) :=
    tendsto_scalar hE he₀ (hET ▸ (he₀.mul ht₀).mul he₀) hc
  have f₁ := (hr₀.mul hδ₀).sub hcl
  have f₂ : Tendsto (fun x => δ x + 2 * c x * r x + c x * z x + c x * r x * z x ^ 2 -
      c x ^ 2 * r x * z x) l (𝓝 (δ₀ + 2 * c₀ * r₀)) := by
    have := (((hδ₀.add ((hcl.const_mul 2).mul hr₀)).add (hcl.mul hz₀)).add
      ((hcl.mul hr₀).mul (hz₀.pow 2))).sub (((hcl.pow 2).mul hr₀).mul hz₀)
    simpa using this
  have f₃ : Tendsto (fun x => r x - z x) l (𝓝 r₀) := by simpa using hr₀.sub hz₀
  filter_upwards [h, hc, hc', hz, f₁.eventually_ne h₁, f₂.eventually_ne h₂, f₃.eventually_ne hr,
    he₀.eventually_ne hE] with x h hc hc' hz g₁ g₂ g₃ g₄
  have hf (a : ℂ) (ha : a • e₁ x = 0) : a = 0 := (eq_zero_or_eq_zero_of_smul_eq_zero ha).resolve_right g₄
  have k : c x = r' x := h.scalar_eq_inv hc hc' hf (isRegular_of_ne_zero hz)
    (isRegular_of_ne_zero g₁) (isRegular_of_ne_zero g₂)
  rw [k] at hc
  refine ⟨hc, ?_⟩
  rw [hc', h.loop_two_eq_one hc hc' hf fun a ha => (mul_eq_zero.1 ha).resolve_right g₃, one_smul]

end QOU.KohnoBCD
