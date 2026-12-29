import QOU.Transcendental.MathlibExt.QAlien.Unique.HoloDeg

/-!
# Uniqueness of strictly triangular solutions: `deg_comp`

A step of `Unique`.

Archimedean step: T1 deg_comp
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

/-- Composition with operators which preserve the slopes commutes with the parts `deg δ`. -/
theorem deg_comp {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [NormedAddCommGroup E'] [NormedSpace ℂ E'] {σ : Slopes ℂ E} {τ : Slopes ℂ E'}
    {a : E →L[ℂ] E} {b : E' →L[ℂ] E'} (ha : ∀ μ x, σ.P μ (a x) = a (σ.P μ x))
    (hb : ∀ μ x, τ.P μ (b x) = b (τ.P μ x)) (δ : ℤ) (X : E →L[ℂ] E') :
    deg σ τ δ (b.comp (X.comp a)) = b.comp ((deg σ τ δ X).comp a) :=
  ext_blk σ τ fun μ ν x => by
    rw [blk_deg]
    simp only [ContinuousLinearMap.comp_apply, hb, ← ha, blk_deg]
    split_ifs <;> simp

end MathlibExt.QAlien
