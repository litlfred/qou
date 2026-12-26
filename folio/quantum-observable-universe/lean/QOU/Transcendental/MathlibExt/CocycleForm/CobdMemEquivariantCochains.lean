import QOU.Transcendental.MathlibExt.CocycleForm.CobdSignedConeSelf

/-!
# The form of a cocycle, and its growth, step 7 of 13: `cobd_mem_equivariantCochains`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.Cutoff.cobd_mem_equivariantCochains`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))

variable (A) in
/-- The equivariant cochains with values in families of forms. -/
def equivariantCochains (k : ℕ) : AddSubgroup ((Fin k → Γ) → TotalForms F U) where
  carrier := {w | ∀ g γ, w (fun i => g * γ i) = A.totalRho σ g (w γ)}
  zero_mem' g _ := (map_zero (A.totalRho σ g)).symm
  add_mem' h h' g γ := (congrArg₂ (· + ·) (h g γ) (h' g γ)).trans (map_add _ _ _).symm
  neg_mem' h g γ := (congrArg Neg.neg (h g γ)).trans (map_neg _ _).symm

omit [CompleteSpace F] in
/-- The coboundary keeps equivariance. -/
theorem cobd_mem_equivariantCochains (k : ℕ) {w : (Fin k → Γ) → TotalForms F U}
    (hw : w ∈ equivariantCochains A σ k) :
    cobd (R := ℝ) k w ∈ equivariantCochains A σ (k + 1) := fun g γ => by
  rw [cobd_apply, cobd_apply, map_sum]
  exact Finset.sum_congr rfl fun i _ =>
    (congrArg ((-1 : ℤ) ^ (i : ℕ) • ·) (hw g (i.removeNth γ))).trans (map_zsmul _ _ _).symm

end Cutoff

end MathlibExt.SmoothForms
