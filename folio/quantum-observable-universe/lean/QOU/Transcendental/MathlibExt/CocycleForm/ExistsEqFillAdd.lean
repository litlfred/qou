import QOU.Transcendental.MathlibExt.CocycleForm.PullTotalD

/-!
# The form of a cocycle, and its growth, step 12 of 13: `exists_eq_fill_add`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.Cutoff.exists_eq_fill_add`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))

/-- A closed invariant form is the form of its cocycle up to the differential of an invariant form.
The sets `Q k` record a property that holds for constants and is kept by averages followed by the
exterior derivative. -/
theorem exists_eq_fill_add (hU : Convex ℝ (U : Set E)) (L : Γ → E →L[ℝ] E)
    (hL : ∀ g, A.act g = L g) (x : Γ → U) (hx : ∀ g γ, (x (g * γ) : E) = A.act g (x γ)) (q : ℕ)
    (η : smoothForms F U q) (hη : d η = 0) (hηΓ : η ∈ (A.formsρ σ q).invariants)
    (Q : ∀ k, Set ((Fin k → Γ) → TotalForms F U))
    (hQ : ∀ k, ∀ w ∈ Q (k + 1), (fun γ => totalD (fill (c.totalAvg σ) k w γ)) ∈ Q k)
    (hQ' : ∀ b : (Fin (q + 1) → Γ) → F, (fun γ => constTotal U (b γ)) ∈ Q (q + 1)) :
    ∃ w ∈ Q 1, fill (c.totalAvg σ) 0 w Fin.elim0 q ∈ (A.formsρ σ q).invariants ∧
      ∃ ξ : TotalForms F U, (∀ g, A.totalRho σ g ξ = ξ) ∧
        η = fill (c.totalAvg σ) 0 w Fin.elim0 q + totalD ξ q := by
  have hc : cobd (R := ℝ) q (signedCone hU x q η q) ∈ Q (q + 1) := by
    rw [funext (cobd_signedCone_self hU x q hη)]
    exact hQ' _
  have havg (t : TotalForms F U) : c.totalAvg σ (fun _ => t) = t :=
    funext fun n => (c.averaging σ n).avg_const (t n)
  have huP := signedCone_mem_equivariantCochains σ hU L hL x hx q hηΓ
  obtain ⟨w, hw, hwP, ξ, hξ, h⟩ := AveragingZigzag.exists_eq_fill_add (R := ℝ) havg
    totalD_totalD (equivariantCochains A σ)
    (fun k w hw => AveragedCones.fill_totalAvg_smul σ c k w hw)
    (fun k w hw g γ => (congrArg totalD (hw g γ)).trans (A.totalRho_totalD σ g _).symm)
    Q hQ q (signedCone hU x q η) (totalD_signedCone hU x q hη) huP hc
    (cobd_mem_equivariantCochains σ q (huP q))
  have hf (w : (Fin 1 → Γ) → TotalForms F U) (hw : w ∈ equivariantCochains A σ 1) (g : Γ) :
      A.totalRho σ g (fill (c.totalAvg σ) 0 w Fin.elim0) = fill (c.totalAvg σ) 0 w Fin.elim0 :=
    (AveragedCones.fill_totalAvg_smul σ c 0 w hw g Fin.elim0).symm.trans
      (congrArg (fill (c.totalAvg σ) 0 w) (Subsingleton.elim _ _))
  refine ⟨w, hw, fun g => congrFun (hf w hwP g) q, _, hf ξ hξ, ?_⟩
  refine (Pi.single_eq_same (M := fun n => smoothForms F U n) q η).symm.trans ?_
  exact congrFun ((one_smul ℤ (homog U q η)).symm.trans h) q

end Cutoff

end MathlibExt.SmoothForms
