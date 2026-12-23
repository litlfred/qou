import QOU.Transcendental.MathlibExt.InvariantDerivative.HasFDerivAtPullbackApply

/-!
# The exterior derivative in terms of the translates of a form

Let `L` be a family of linear operators `L(b)` of a normed space `E`, with a parameter `b` in a normed
space, differentiable at a point `b₀` with `L(b₀) = 1`.  Fix a point `p` of `E` and a linear map `s`
from `E` to the parameters such that the derivative of `b ↦ L(b) p` in the direction `s(x)` is `x`,
and such that the derivative of `L` in the direction `s(x)`, applied to `y`, is symmetric in `x` and
`y`.  Then the exterior derivative of a form `η` at `p` is the alternating sum of the derivatives at
`b₀` of the values at `p` of the pullbacks of `η` along `L(b)`, in the directions `s(xᵢ)`.

In the application `L(g) a = g a g*` on the Hermitian elements of a star algebra, `p = 1`, and
`s(x) = x/2`: the derivative of `L` in the direction `x/2` is the symmetric product with `x`.  So
the exterior derivative of invariant forms is the differential of relative Lie algebra cohomology,
without the terms with a bracket.

* `InvariantDerivative.extDeriv_apply_eq`: the formula.

Archimedean step: T3 `InvariantDerivative.extDeriv_apply_eq`
-/

namespace MathlibExt.InvariantDerivative

open Function

variable {E F B : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [NormedAddCommGroup B] [NormedSpace ℝ B] {n : ℕ}

/-- **The exterior derivative is the alternating sum of the derivatives of the translates.** -/
theorem extDeriv_apply_eq {η : E → E [⋀^Fin n]→L[ℝ] F} {p : E} {L : B → E →L[ℝ] E}
    {L' : E →ₗ[ℝ] B →L[ℝ] E} {b₀ : B} (hη : DifferentiableAt ℝ η p)
    (hL : ∀ x, HasFDerivAt (fun b => L b x) (L' x) b₀)
    (hL₀ : L b₀ = 1) (s : E →ₗ[ℝ] B) (hs : ∀ x, L' p (s x) = x)
    (hsymm : ∀ x y, L' y (s x) = L' x (s y)) (v : Fin (n + 1) → E) :
    extDeriv η p v = ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      fderiv ℝ (fun b => η (L b p) fun j => L b (i.removeNth v j)) b₀ (s (v i)) := by
  have h (i : Fin (n + 1)) :
      fderiv ℝ (fun b => η (L b p) fun j => L b (i.removeNth v j)) b₀ (s (v i)) =
        fderiv ℝ η p (v i) (i.removeNth v) +
          ∑ j, η p (update (i.removeNth v) j (L' (i.removeNth v j) (s (v i)))) := by
    obtain ⟨D, hD, hD'⟩ := hasFDerivAt_pullback_apply hη hL hL₀ (i.removeNth v)
    rw [hD.fderiv, hD', hs]
  let b : E →ₗ[ℝ] E →ₗ[ℝ] E := LinearMap.flip
    { toFun := fun y => (L' y : B →ₗ[ℝ] E) ∘ₗ s
      map_add' := fun x y => LinearMap.ext fun z => by simp
      map_smul' := fun c x => LinearMap.ext fun z => by simp }
  have h₀ := AlternatingInsertion.sum_neg_one_pow_smul_insert_eq_zero (R := ℝ)
    (η p).toAlternatingMap (b := b) hsymm v
  have h₁ : ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      ∑ j, η p (update (i.removeNth v) j (L' (i.removeNth v j) (s (v i)))) = 0 := h₀
  simp only [h, smul_add, Finset.sum_add_distrib]
  rw [h₁, add_zero, extDeriv, ContinuousAlternatingMap.alternatizeUncurryFin_apply]

end MathlibExt.InvariantDerivative
