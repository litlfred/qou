import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.Set.Defs

/-!
# QOU.AlgebraicSubstrate.HqBiFiltration.BiFiltration

**Canonical declaration** for content block at
[`quantum-observable-universe/mass-theory/hq-bi-filtration.ts`](../../../../mass-theory/hq-bi-filtration.ts).

Formalises the manuscript **definition** of the knot-indexed bi-filtration:
for a depth filtration `G^(0) ⊆ G^(1) ⊆ ⋯` on the substrate convolution
algebra and a central primitive idempotent `e = e_{λ_K}`, the
knot-`K`-localised depth-`n` stratum is
`H_q^{(n,K)} = { α ∈ G^(n) : e·α·e = α }`. Pure algebra over a generic ring
(§7c-clean; zero `opaque` declarations, matching the content-block sibling
`mass-theory/hq-bi-filtration.lean`).
-/

namespace QOU.AlgebraicSubstrate.HqBiFiltration

/-- Data for the bi-filtration on a ring `A`.

    A `definition` carrier: the idempotent `e = e_{λ_K}` (`e² = e`), and the
    depth filtration `G : ℕ → Set A` (monotone, the horizontal Goncharov
    axis). -/
structure BiFiltration (A : Type*) [Ring A] where
  /-- The central primitive idempotent `e_{λ_K}`. -/
  e : A
  /-- `e` is idempotent. -/
  e_idem : e * e = e
  /-- The iterated-integral depth filtration `G^(n)`. -/
  G : ℕ → Set A
  /-- The filtration is monotone: `G^(n) ⊆ G^(n+1)`. -/
  G_mono : ∀ n, G n ⊆ G (n + 1)

namespace BiFiltration

variable {A : Type*} [Ring A] (F : BiFiltration A)

/-- The knot-`K` projector `p(α) = e·α·e`. -/
def proj (α : A) : A := F.e * α * F.e

/-- The knot-`K`-localised depth-`n` stratum
    `H_q^{(n,K)} = { α ∈ G^(n) : e·α·e = α }`. -/
def stratum (n : ℕ) : Set A := {α | α ∈ F.G n ∧ F.proj α = α}

/-- `e` absorbs on the left of a projected element. -/
theorem e_mul_proj (α : A) : F.e * F.proj α = F.proj α := by
  unfold proj; rw [← mul_assoc, ← mul_assoc, F.e_idem]

/-- `e` absorbs on the right of a projected element. -/
theorem proj_mul_e (α : A) : F.proj α * F.e = F.proj α := by
  unfold proj; rw [mul_assoc, F.e_idem]

/-- The projector is idempotent: `p(p(α)) = p(α)` (from `e² = e`). -/
theorem proj_idem (α : A) : F.proj (F.proj α) = F.proj α := by
  calc F.proj (F.proj α) = F.e * F.proj α * F.e := rfl
    _ = F.proj α * F.e := by rw [F.e_mul_proj]
    _ = F.proj α := F.proj_mul_e α

/-- `α` lies in some stratum iff it is in the corresponding depth level and is
    `e`-fixed. -/
theorem mem_stratum {n : ℕ} {α : A} :
    α ∈ F.stratum n ↔ α ∈ F.G n ∧ F.proj α = α := Iff.rfl

/-- Depth monotonicity transfers to every knot-localised stratum:
    `H_q^{(n,K)} ⊆ H_q^{(n+1,K)}`. -/
theorem stratum_mono (n : ℕ) : F.stratum n ⊆ F.stratum (n + 1) :=
  fun _ hα => ⟨F.G_mono n hα.1, hα.2⟩

/-- Zero lies in `F.stratum n` whenever `0 ∈ F.G n`. -/
theorem zero_mem_stratum {n : ℕ} (h0 : (0 : A) ∈ F.G n) : (0 : A) ∈ F.stratum n :=
  ⟨h0, by simp [proj]⟩

/-- The stratum is closed under addition (an additive subgroup of `G^(n)`
    modulo the filtration): if `α, β` are both `e`-fixed then so is `α + β`. -/
theorem proj_add_fixed {α β : A} (hα : F.proj α = α) (hβ : F.proj β = β) :
    F.proj (α + β) = α + β := by
  unfold proj at hα hβ ⊢
  rw [mul_add, add_mul, hα, hβ]

/-- Multiplicative / convolution closure on `e`-fixed elements: if `α` and `β`
    are `e`-fixed (`e α e = α`, `e β e = β`), then `α * β` is also `e`-fixed, so
    filtered multiplication `G^(n₁) * G^(n₂) ⊆ G^(n₁ + n₂)` sends
    `F.stratum n₁ × F.stratum n₂ → F.stratum (n₁ + n₂)`. -/
theorem mul_mem_stratum {n₁ n₂ : ℕ} {α β : A}
    (hG_mul : ∀ {x y : A}, x ∈ F.G n₁ → y ∈ F.G n₂ → x * y ∈ F.G (n₁ + n₂))
    (hα : α ∈ F.stratum n₁) (hβ : β ∈ F.stratum n₂) :
    α * β ∈ F.stratum (n₁ + n₂) := by
  refine ⟨hG_mul hα.1 hβ.1, ?_⟩
  unfold proj
  have h1 : F.e * α = α := by rw [← hα.2, F.e_mul_proj]
  have h2 : β * F.e = β := by rw [← hβ.2, F.proj_mul_e]
  calc F.e * (α * β) * F.e = (F.e * α) * (β * F.e) := by simp [mul_assoc]
    _ = α * β := by rw [h1, h2]

/-- Bar / mirror compatibility: any anti-multiplicative map `bar : A → A`
    (`bar (x * y) = bar y * bar x`) sending `F.e ↦ F'.e` and `F.G n` into
    `F'.G n` maps the knot-`K` stratum `F.stratum n` into the mirror stratum
    `F'.stratum n` (replaces the earlier tautological `P → P` placeholder). -/
theorem bar_maps_stratum {F' : BiFiltration A} (bar : A → A)
    (hbar_anti : ∀ x y : A, bar (x * y) = bar y * bar x)
    (hbar_e : bar F.e = F'.e)
    {n : ℕ} (hbar_G : ∀ x ∈ F.G n, bar x ∈ F'.G n)
    {α : A} (hα : α ∈ F.stratum n) :
    bar α ∈ F'.stratum n := by
  refine ⟨hbar_G α hα.1, ?_⟩
  unfold proj
  calc F'.e * bar α * F'.e
      = bar F.e * bar α * bar F.e := by rw [← hbar_e]
    _ = bar (α * F.e) * bar F.e := by rw [← hbar_anti α F.e]
    _ = bar (F.e * (α * F.e)) := by rw [← hbar_anti F.e (α * F.e)]
    _ = bar α := by rw [← mul_assoc, show F.e * α * F.e = α from hα.2]

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hq-bi-filtration.ts

end BiFiltration

end QOU.AlgebraicSubstrate.HqBiFiltration
