import QOU.Transcendental.MathlibExt.StraightComparison.ListIntApply

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 7 of 12: `path_listInt`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.path_listInt`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms CategoryTheory groupCohomology

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) (σ : Γ →* (ℝ →L[ℝ] ℝ))

/-- Following the contraction along a list of group elements integrates over the simplex of the moved points. -/
theorem path_listInt (hU : Convex ℝ (U : Set E)) {V : Type} [MulAction Γ V] (x : V → U) (v₀ : V)
    (hx : ∀ (g : Γ) (q : ℕ) (η : smoothForms ℝ U q) (l : List V),
      listIntegral hU q (A.formsρ σ q g η) (l.map x) = listIntegral hU q η ((l.map (g⁻¹ • ·)).map x))
    {n : ℕ} (c : smoothForms ℝ U n) : ∀ (j i : ℕ) (hi : i + j = n) (u : List V) (g : Fin j → Γ),
    (formsContraction A σ hU (x v₀)).path (n := n) c j i hi (listInt hU i ((v₀ :: u).map x)) g =
      listIntegral hU n c ((front v₀ j u g).map x)
  | 0, i, hi, u, g => by
    obtain rfl : i = n := hi
    exact listInt_apply hU i _ c
  | j + 1, i, hi, u, g => by
    refine Eq.trans ?_ (path_listInt hU x v₀ hx c j (i + 1) (by omega) ((v₀ :: u).map ((g 0)⁻¹ • ·)) (Fin.tail g))
    refine congrArg (fun l => (formsContraction A σ hU (x v₀)).path (n := n) c j (i + 1) (by omega) l (Fin.tail g))
      (LinearMap.ext fun η => ?_)
    change listInt hU i _ (A.formsρ σ i (g 0) (coneOp hU (x v₀) η)) = _
    refine Eq.trans ?_ (listInt_apply hU (i + 1) _ η).symm
    rw [listInt_apply, hx]
    exact (listIntegral_cons hU i η (x v₀) _).symm

end MathlibExt.SmoothForms
