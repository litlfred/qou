import QOU.Transcendental.MathlibExt.InvariantPrimitive.TotalRhoHomog

/-!
# The invariant primitive of an invariant form with zero class, step 7 of 8: `exists_invariant_primitive_mem`

The overview is in `QOU.Transcendental.MathlibExt.InvariantPrimitive`.

Archimedean step: T3 `SmoothForms.Cutoff.exists_invariant_primitive_mem`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

namespace Cutoff

variable {A : SmoothAction Γ U}

/-- The invariant primitive, with a further property of cochains, given by the sets `S k`, that is
kept by its construction. -/
theorem exists_invariant_primitive_mem (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))
    (hU : Convex ℝ (U : Set E)) (L : Γ → E →L[ℝ] E) (hL : ∀ g, A.act g = L g) (x : Γ → U)
    (hx : ∀ g γ, (x (g * γ) : E) = A.act g (x γ)) (q : ℕ) (η : smoothForms F U (q + 1))
    (hη : d η = 0) (hηΓ : η ∈ (A.formsρ σ (q + 1)).invariants) (b : (Fin (q + 1) → Γ) → F)
    (hbΓ : ∀ g γ, b (fun i => g * γ i) = σ g (b γ))
    (hb : ∀ γ : Fin (q + 2) → Γ, simplexIntegral hU (q + 1) (x ∘ γ) η =
      ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • b (i.removeNth γ))
    (S : ∀ k, Set ((Fin k → Γ) → TotalForms F U))
    (hS : ∀ k, ∀ w ∈ S (k + 1), (fun γ : Fin k → Γ => HomotopyDescent.sign k •
      coneProd F hU x k γ (homog U (q + 1) η) -
        totalD (fill (c.totalAvg σ) k w γ)) ∈ S k)
    (hS' : (fun γ : Fin (q + 1) → Γ => HomotopyDescent.sign (q + 1) •
      (coneProd F hU x (q + 1) γ (homog U (q + 1) η) -
        (-1 : ℤ) ^ (q + 1) • constTotal U (b γ))) ∈ S (q + 1)) :
    ∃ w ∈ S 1, fill (c.totalAvg σ) 0 w Fin.elim0 q ∈ (A.formsρ σ q).invariants ∧
      η = d (fill (c.totalAvg σ) 0 w Fin.elim0 q) := by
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
    (fun k => S k ∩ {w | ∀ g γ, w (fun i => g * γ i) = A.totalRho σ g (w γ)})
    (fun k w ⟨hw₀, hw⟩ => ⟨hS k w hw₀, fun g γ => by
      simp only [hp, hf k w hw, map_sub, map_zsmul, A.totalRho_totalD]⟩)
    ⟨hS', fun g γ => by
      simp only [hp, hbΓ, map_sub, map_zsmul, A.totalRho_constTotal]⟩
  refine ⟨w, hw.1, fun g => ?_, hw'⟩
  refine (congrFun (hf 0 w hw.2 g Fin.elim0) q).symm.trans ?_
  exact congrArg (fun y => fill (c.totalAvg σ) 0 w y q) (Subsingleton.elim _ _)

end Cutoff

end MathlibExt.SmoothForms
