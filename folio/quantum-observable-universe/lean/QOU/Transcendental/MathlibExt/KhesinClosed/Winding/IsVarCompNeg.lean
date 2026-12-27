import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarComp

/-!
# The variation of the angle along a curve in the circle: `IsVar.comp_neg`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.comp_neg
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- The variation along the reversed curve. -/
lemma IsVar.comp_neg {a b : ℝ} (h : IsVar f a b w) {σ : ℝ → ℝ} (hσ : ContinuousOn σ (Icc s t))
    (hm : ∀ u ∈ Icc s t, σ u ∈ Icc a b) (hs : σ s = b) (ht : σ t = a) :
    IsVar (fun u => f (σ u)) s t (-w) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  exact ⟨fun u => θ (σ u), h1.comp hσ hm, fun u hu => h2 _ (hm u hu), by
    beta_reduce; rw [hs, ht]; ring⟩

end MathlibExt.KhesinClosed
