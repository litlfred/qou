import QOU.Transcendental.MathlibExt.StraightSimplex.PullConeOp

/-!
# Integration of forms over straight simplices

Let `U` be a convex open subset of a real normed space.  The cone operator with vertex `p ∈ U`
maps smooth forms of degree `n + 1` on `U` to smooth forms of degree `n`.  The integral of a form
of degree `n` over the straight simplex with vertices `p₀, …, pₙ` is defined by applying the cone
operators with vertices `p₀, …, pₙ₋₁` in turn and evaluating the resulting function at `pₙ`.  The
homotopy formula for the cone operators gives Stokes' formula

`∫_{[p₀, …, pₙ₊₁]} dη = ∑ᵢ (-1)ⁱ ∫_{[p₀, …, p̂ᵢ, …, pₙ₊₁]} η`,

with no integration theory on simplices.  The integral is natural for continuous linear maps.

* `SmoothForms.coneOp`: the cone operator on smooth forms.
* `SmoothForms.simplexIntegral`: the integral over a straight simplex.
* `SmoothForms.simplexIntegral_d`: Stokes' formula.
* `SmoothForms.simplexIntegral_pull`: naturality.

Archimedean step: T3 `SmoothForms.simplexIntegral_pull`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

/-- The integral over a straight simplex is natural for linear maps. -/
theorem simplexIntegral_pull (hU : Convex ℝ (U : Set E)) (hV : Convex ℝ (V : Set E'))
    (a : E →L[ℝ] E') (h : MapsTo a U V) (n : ℕ) (p : Fin (n + 1) → U) (η : smoothForms F V n) :
    simplexIntegral hU n p (pull a a.contDiff.contDiffOn h η) =
      simplexIntegral hV n (fun i => ⟨a (p i), h (p i).2⟩) η := by
  induction n with
  | zero =>
    change (pull a _ h η).1 (p 0) ![] = η.1 (a (p 0)) ![]
    rw [pull_apply _ _ _ (p 0).2]
    exact congrArg (η.1 (a (p 0))) (funext fun i => i.elim0)
  | succ n ih =>
    change simplexIntegral hU n (Fin.tail p) (coneOp hU (p 0) _) = _
    rw [← pull_coneOp hU hV a h, ih]
    rfl

end MathlibExt.SmoothForms
