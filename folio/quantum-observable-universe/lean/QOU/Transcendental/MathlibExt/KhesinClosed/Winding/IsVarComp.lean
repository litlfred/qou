import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarAdd

/-!
# The variation of the angle along a curve in the circle: `IsVar.comp`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.comp
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- The variation along a curve that runs in the line, if the angle is chosen on the line. -/
lemma IsVar.comp {a b : ℝ} (h : IsVar f a b w) {σ : ℝ → ℝ} (hσ : ContinuousOn σ (Icc s t))
    (hm : ∀ u ∈ Icc s t, σ u ∈ Icc a b) (hs : σ s = a) (ht : σ t = b) :
    IsVar (fun u => f (σ u)) s t w := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  exact ⟨fun u => θ (σ u), h1.comp hσ hm, fun u hu => h2 _ (hm u hu), by beta_reduce; rw [hs, ht]⟩

end MathlibExt.KhesinClosed
