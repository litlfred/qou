import QOU.Transcendental.MathlibExt.InvariantPrimitive.TotalRhoHomog

/-!
# The invariant primitive of an invariant form with zero class

Let `Γ` act by continuous linear maps on a convex open set `U`, with a cutoff function, and let
`x : Γ → U` be equivariant.  A `Γ`-invariant closed form `ω` of degree `q` has a homogeneous
cocycle, `(γ₀, …, γ_q) ↦ ∫ ω` over the straight simplex with vertices `x(γ₀), …, x(γ_q)`.  If this
cocycle is the coboundary of an equivariant cochain, then `ω = dξ` with `ξ` a `Γ`-invariant form.
This is the primitive of `SmoothForms.Cutoff.exists_primitive`, and further properties kept by its
construction can be recorded in the same way.

* `SmoothForms.SmoothAction.totalRho`: the action on families of forms.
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
    ∃ ξ ∈ (A.formsρ σ q).invariants, η = d ξ := by
  have hh (g : Γ) : A.totalRho σ g (homog U (q + 1) η) = homog U (q + 1) η := by
    rw [A.totalRho_homog, hηΓ g]
  have hp (k : ℕ) (g : Γ) (γ : Fin k → Γ) :
      coneProd F hU x k (fun i => g * γ i) (homog U (q + 1) η) =
        A.totalRho σ g (coneProd F hU x k γ (homog U (q + 1) η)) := by
    rw [A.totalRho_coneProd σ hU L hL x hx, hh]
  have hf (k : ℕ) (w : (Fin (k + 1) → Γ) → TotalForms F U)
      (hw : ∀ g γ, w (fun i => g * γ i) = A.totalRho σ g (w γ)) (g : Γ) (γ : Fin k → Γ) :
      fill (c.totalAvg σ) k w (fun i => g * γ i) =
        A.totalRho σ g (fill (c.totalAvg σ) k w γ) := by
    funext n
    refine Eq.trans ?_ ((c.averaging σ n).avg_smul g fun γ₀ => w (Fin.cons γ₀ γ) n).symm
    refine congrArg (c.averaging σ n).avg (funext fun γ₀ => ?_)
    refine Eq.trans ?_ (congrFun (hw g (Fin.cons (g⁻¹ * γ₀) γ)) n)
    refine congrArg (fun y => w y n) (funext fun i => ?_)
    refine Fin.cases ?_ (fun i => ?_) i
    · exact (mul_inv_cancel_left g γ₀).symm
    · rfl
  obtain ⟨w, hw, hw'⟩ := c.exists_primitive σ hU x q η hη b hb
    (fun k => {w | ∀ g γ, w (fun i => g * γ i) = A.totalRho σ g (w γ)})
    (fun k w hw g γ => by
      simp only [hp, hf k w hw, map_sub, map_zsmul, A.totalRho_totalD])
    (fun g γ => by
      simp only [hp, hbΓ, map_sub, map_zsmul, A.totalRho_constTotal])
  refine ⟨_, fun g => ?_, hw'⟩
  refine (congrFun (hf 0 w hw g Fin.elim0) q).symm.trans ?_
  exact congrArg (fun y => fill (c.totalAvg σ) 0 w y q) (Subsingleton.elim _ _)

end Cutoff

end MathlibExt.SmoothForms
