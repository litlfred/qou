import QOU.Transcendental.MathlibExt.InvariantPrimitive.ExistsInvariantPrimitiveMem

/-!
# The invariant primitive of an invariant form with zero class

Let `Γ` act by continuous linear maps on a convex open set `U`, with a cutoff function, and let
`x : Γ → U` be equivariant.  A `Γ`-invariant closed form `ω` of degree `q` has a homogeneous
cocycle, `(γ₀, …, γ_q) ↦ ∫ ω` over the straight simplex with vertices `x(γ₀), …, x(γ_q)`.  If this
cocycle is the coboundary of an equivariant cochain, then `ω = dξ` with `ξ` a `Γ`-invariant form.
This is the primitive of `SmoothForms.Cutoff.exists_primitive`, and further properties kept by its
construction are recorded in the same way.

* `SmoothForms.SmoothAction.totalRho`: the action on families of forms.
* `SmoothForms.Cutoff.exists_invariant_primitive_mem`: the invariant primitive, with a further
  property.
* `SmoothForms.Cutoff.exists_invariant_primitive`: the invariant primitive.

Archimedean step: T3 `SmoothForms.Cutoff.exists_invariant_primitive`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

namespace Cutoff

variable {A : SmoothAction Γ U}

/-- An invariant form whose integrals over the simplices with vertices in an orbit are the
coboundary of an equivariant cochain has an invariant primitive. -/
theorem exists_invariant_primitive (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))
    (hU : Convex ℝ (U : Set E)) (L : Γ → E →L[ℝ] E) (hL : ∀ g, A.act g = L g) (x : Γ → U)
    (hx : ∀ g γ, (x (g * γ) : E) = A.act g (x γ)) (q : ℕ) (η : smoothForms F U (q + 1))
    (hη : d η = 0) (hηΓ : η ∈ (A.formsρ σ (q + 1)).invariants) (b : (Fin (q + 1) → Γ) → F)
    (hbΓ : ∀ g γ, b (fun i => g * γ i) = σ g (b γ))
    (hb : ∀ γ : Fin (q + 2) → Γ, simplexIntegral hU (q + 1) (x ∘ γ) η =
      ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • b (i.removeNth γ)) :
    ∃ ξ ∈ (A.formsρ σ q).invariants, η = d ξ :=
  have ⟨_, _, h, h'⟩ := c.exists_invariant_primitive_mem σ hU L hL x hx q η hη hηΓ b hbΓ hb
    (fun _ => univ) (fun _ _ _ => mem_univ _) (mem_univ _)
  ⟨_, h, h'⟩

end Cutoff

end MathlibExt.SmoothForms
