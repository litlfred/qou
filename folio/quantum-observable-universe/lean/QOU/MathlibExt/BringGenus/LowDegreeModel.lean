import QOU.MathlibExt.BringGenus.LowDegree

/-!
# Bring's curve is not hyperelliptic

On Bring's curve in the model `t⁵x²(x − 1) = −(x + 1)` (K6), the canonical space is
`L(W) = span(1, t, xt², xt³)` (`model_canonical`, the Bring thread's file Y). Its ratios
`t` and `xt²` give back `x = xt² / t²` and `t`, which generate `F`, so by `finrank_L_eq_one`
every effective divisor of degree at most 2 has `l(D) = 1`: there is no function of degree 2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

namespace RiemannRoch

namespace Hyperelliptic

/-- On the Bring model, `t ≠ 0`. -/
theorem bringModel_t_ne_zero {k F : Type*} [Field k] [Field F] [Algebra k F] {x t : F}
    (h : IsBringModel k x t) : t ≠ 0 := by
  intro ht
  have hr := h.rel
  rw [ht] at hr
  have hx : x + 1 = 0 := by
    have : -(x + 1) = 0 := by rw [← hr]; ring
    exact neg_eq_zero.1 this
  apply h.trans
  refine ⟨X + C 1, X_add_C_ne_zero 1, ?_⟩
  simp [hx]

/-- The ratios of `span(1, t, xt², xt³)` generate `F`. -/
theorem bringModel_adjoin_ratios {k F : Type*} [Field k] [Field F] [Algebra k F] {x t : F}
    (h : IsBringModel k x t) :
    IntermediateField.adjoin k ((fun a => a / 1) ''
      (Submodule.span k (Set.range ![1, t, x * t ^ 2, x * t ^ 3]) : Set F)) = ⊤ := by
  set K := IntermediateField.adjoin k ((fun a => a / 1) ''
      (Submodule.span k (Set.range ![1, t, x * t ^ 2, x * t ^ 3]) : Set F))
  have hmem : ∀ a ∈ Set.range ![1, t, x * t ^ 2, x * t ^ 3], a ∈ K := by
    intro a ha
    refine IntermediateField.subset_adjoin k _ ⟨a, Submodule.subset_span ha, by simp⟩
  have ht : t ∈ K := hmem t ⟨1, rfl⟩
  have hxt : x * t ^ 2 ∈ K := hmem _ ⟨2, rfl⟩
  have hx : x ∈ K := by
    have : x = x * t ^ 2 / t ^ 2 :=
      (mul_div_cancel_right₀ x (pow_ne_zero 2 (bringModel_t_ne_zero h))).symm
    rw [this]
    exact div_mem hxt (pow_mem ht 2)
  rw [eq_top_iff, ← h.gen]
  refine IntermediateField.adjoin_le_iff.2 ?_
  intro a ha
  rcases ha with rfl | rfl
  · exact hx
  · exact ht

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **Bring's curve is not hyperelliptic.** On the Bring model, with a canonical `W` whose space
is `span(1, t, xt², xt³)`, every effective divisor of degree at most 2 has `l(D) = 1`. -/
theorem bring_finrank_L_eq_one
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
    {x t : F} (hB : IsBringModel k x t)
    (W : Divisor (chart₁ k F) (chart₂ k F))
    (hRR : ∀ D : Divisor (chart₁ k F) (chart₂ k F),
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
        deg k D + 1 - genus k F)
    (hW : Module.finrank k (L k F W) = genus k F)
    (hLW : L k F W = Submodule.span k (Set.range ![1, t, x * t ^ 2, x * t ^ 3]))
    (D : Divisor (chart₁ k F) (chart₂ k F)) (hD : 0 ≤ D) (hdeg : deg k D ≤ 2) :
    Module.finrank k (L k F D) = 1 := by
  have hb : (1 : F) ∈ L k F W := by
    rw [hLW]; exact Submodule.subset_span ⟨0, rfl⟩
  have hgen : IntermediateField.adjoin k ((fun a => a / 1) '' (L k F W : Set F)) = ⊤ := by
    rw [hLW]; exact bringModel_adjoin_ratios hB
  exact finrank_L_eq_one k F hk W hRR hW hb one_ne_zero hgen D hD hdeg

end Hyperelliptic

end RiemannRoch
