import QOU.Transcendental.MathlibExt.EquivariantForms.ContinuousExt

/-!
# The Hilbert space of equivariant alternating forms with values in a Hilbert space, step 2 of 6: `isClosed_forms`

The overview is in `QOU.Transcendental.MathlibExt.EquivariantForms`.

Archimedean step: T3 `EquivariantForms.isClosed_forms`
-/

namespace MathlibExt.EquivariantForms

open Function MultilinearValues

variable {E H β κ : Type*} [AddCommGroup E] [Module ℝ E] [Fintype β]
  (b : Module.Basis β ℝ E) {n : ℕ}

variable [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- The equivariant alternating forms, given by their values on the tuples of basis vectors. -/
def forms (n : ℕ) (a : κ → E →ₗ[ℝ] E) (u : κ → H →L[ℝ] H) :
    Submodule ℝ (PiLp 2 fun _ : Fin n → β => H) where
  carrier := {F | (∀ v i j, v i = v j → i ≠ j → ext b F v = 0) ∧
    ∀ k v, ext b F (fun i => a k (v i)) = u k (ext b F v)}
  zero_mem' := by
    have h (v : Fin n → E) : ext b (0 : PiLp 2 fun _ : Fin n → β => H) v = 0 := by
      rw [ext_apply]
      exact Finset.sum_eq_zero fun x _ => smul_zero _
    exact ⟨fun v _ _ _ _ => h v, fun k v => by rw [h, h, map_zero]⟩
  add_mem' {F G} hF hG := by
    have h (v : Fin n → E) : ext b (F + G) v = ext b F v + ext b G v := by
      simp only [ext_apply, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun x _ => smul_add _ _ _
    exact ⟨fun v i j hv hij => by rw [h, hF.1 v i j hv hij, hG.1 v i j hv hij, add_zero],
      fun k v => by rw [h, h, hF.2, hG.2, map_add]⟩
  smul_mem' c F hF := by
    have h (v : Fin n → E) : ext b (c • F) v = c • ext b F v := by
      simp only [ext_apply, Finset.smul_sum]
      exact Finset.sum_congr rfl fun x _ => smul_comm _ _ _
    exact ⟨fun v i j hv hij => by rw [h, hF.1 v i j hv hij, smul_zero],
      fun k v => by rw [h, h, hF.2, map_smul]⟩

variable {b} {a : κ → E →ₗ[ℝ] E} {u : κ → H →L[ℝ] H}

/-- **The equivariant alternating forms are a closed subspace.** -/
theorem isClosed_forms : IsClosed (forms b n a u : Set (PiLp 2 fun _ : Fin n → β => H)) := by
  have h₁ : IsClosed {F : PiLp 2 fun _ : Fin n → β => H |
      ∀ v i j, v i = v j → i ≠ j → ext b F v = 0} := by
    simp only [Set.setOf_forall]
    exact isClosed_iInter fun v => isClosed_iInter fun i => isClosed_iInter fun j =>
      isClosed_iInter fun _ => isClosed_iInter fun _ =>
        isClosed_eq (continuous_ext b v) continuous_const
  have h₂ : IsClosed {F : PiLp 2 fun _ : Fin n → β => H |
      ∀ k v, ext b F (fun i => a k (v i)) = u k (ext b F v)} := by
    simp only [Set.setOf_forall]
    exact isClosed_iInter fun k => isClosed_iInter fun v =>
      isClosed_eq (continuous_ext b _) ((u k).continuous.comp (continuous_ext b v))
  exact h₁.inter h₂

end MathlibExt.EquivariantForms
