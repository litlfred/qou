import QOU.Transcendental.MathlibExt.EquivariantForms.ToFormBasis

/-!
# The Hilbert space of equivariant alternating forms with values in a Hilbert space, step 5 of 6: `toForm_ofForm`

The overview is in `QOU.Transcendental.MathlibExt.EquivariantForms`.

Archimedean step: T3 `EquivariantForms.toForm_ofForm`
-/

namespace MathlibExt.EquivariantForms

open Function MultilinearValues

variable {E H β κ : Type*} [AddCommGroup E] [Module ℝ E] [Fintype β]
  (b : Module.Basis β ℝ E) {n : ℕ}

variable [NormedAddCommGroup H] [InnerProductSpace ℝ H]

variable {b} {a : κ → E →ₗ[ℝ] E} {u : κ → H →L[ℝ] H}

/-- The values of an equivariant alternating map. -/
noncomputable def ofForm (θ : E [⋀^Fin n]→ₗ[ℝ] H)
    (hθ : ∀ k v, θ (fun i => a k (v i)) = u k (θ v)) : forms b n a u :=
  ⟨WithLp.toLp 2 fun x => θ fun i => b (x i), by
    have h (v : Fin n → E) : ext b (WithLp.toLp 2 fun x : Fin n → β => θ fun i => b (x i)) v = θ v :=
      congrArg (fun f : MultilinearMap ℝ (fun _ : Fin n => E) H => f v)
        (ext_values b θ.toMultilinearMap)
    exact ⟨fun v i j hv hij => (h v).trans (θ.map_eq_zero_of_eq v hv hij),
      fun k v => by rw [h, h, hθ]⟩⟩

theorem toForm_ofForm (θ : E [⋀^Fin n]→ₗ[ℝ] H) (hθ : ∀ k v, θ (fun i => a k (v i)) = u k (θ v)) :
    toForm (ofForm (b := b) θ hθ) = θ :=
  AlternatingMap.ext fun v => congrArg (fun f : MultilinearMap ℝ (fun _ : Fin n => E) H => f v)
    (ext_values b θ.toMultilinearMap)

end MathlibExt.EquivariantForms
