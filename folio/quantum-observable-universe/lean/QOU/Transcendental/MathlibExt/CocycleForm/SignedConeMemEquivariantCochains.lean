import QOU.Transcendental.MathlibExt.CocycleForm.CobdMemEquivariantCochains

/-!
# The form of a cocycle, and its growth, step 8 of 13: `signedCone_mem_equivariantCochains`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.Cutoff.signedCone_mem_equivariantCochains`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))

/-- The signed products of cone operators with vertices in an orbit are equivariant. -/
theorem signedCone_mem_equivariantCochains (hU : Convex ℝ (U : Set E)) (L : Γ → E →L[ℝ] E)
    (hL : ∀ g, A.act g = L g) (x : Γ → U) (hx : ∀ g γ, (x (g * γ) : E) = A.act g (x γ)) (q : ℕ)
    {η : smoothForms F U q} (hηΓ : η ∈ (A.formsρ σ q).invariants) (k : ℕ) :
    signedCone hU x q η k ∈ equivariantCochains A σ k := fun g γ => by
  refine Eq.trans ?_ (map_zsmul (A.totalRho σ g) _ _).symm
  rw [A.totalRho_coneProd σ hU L hL x hx, A.totalRho_homog, hηΓ g]
  rfl

end Cutoff

end MathlibExt.SmoothForms
