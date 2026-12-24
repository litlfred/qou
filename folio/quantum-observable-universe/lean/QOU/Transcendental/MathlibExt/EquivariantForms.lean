import QOU.Transcendental.MathlibExt.EquivariantForms.ToFormOfForm

/-!
# The Hilbert space of equivariant alternating forms with values in a Hilbert space

Let `E` be a real vector space with a finite basis `b` and let `H` be a real Hilbert space.  An
`n`-linear map from `E` to `H` is given by its values on the tuples of basis vectors, so the
`n`-linear maps form the Hilbert space `ℓ²` of the families of elements of `H` that are indexed by
these tuples.  Let a family of operators `u(k)` of `H` and of endomorphisms `a(k)` of `E` be given.
The families that belong to alternating maps `θ` with `θ(a(k) v) = u(k) θ(v)` for all `k` are a
closed subspace, hence a Hilbert space.  An operator that is defined on a subspace of `H` and
commutes with the operators `u(k)` acts on the values of the forms.

* `EquivariantForms.forms`: the space of equivariant alternating forms.
* `EquivariantForms.isClosed_forms`: it is closed.
* `EquivariantForms.comp_mem_forms`: operators act on the values.

Archimedean step: T3 `EquivariantForms.isClosed_forms`
-/

namespace MathlibExt.EquivariantForms

open Function MultilinearValues

variable {E H β κ : Type*} [AddCommGroup E] [Module ℝ E] [Fintype β]
  (b : Module.Basis β ℝ E) {n : ℕ}

variable [NormedAddCommGroup H] [InnerProductSpace ℝ H]

variable {b} {a : κ → E →ₗ[ℝ] E} {u : κ → H →L[ℝ] H}

/-- **An operator on a subspace that commutes with the group acts on the values of the forms.** -/
theorem comp_mem_forms {W : Submodule ℝ H} (T : W →ₗ[ℝ] H)
    (huW : ∀ k, ∀ w ∈ W, u k w ∈ W) (hT : ∀ k (w : W), T ⟨u k w, huW k w w.2⟩ = u k (T w))
    {F : forms b n a u} (hF : ∀ x, F.1 x ∈ W) :
    WithLp.toLp 2 (fun x => T ⟨F.1 x, hF x⟩) ∈ forms b n a u := by
  have h₁ (v : Fin n → E) : ((ext b (fun x => (⟨F.1 x, hF x⟩ : W)) v : W) : H) = ext b F.1 v :=
    (ext_comp b W.subtype (fun x => (⟨F.1 x, hF x⟩ : W)) v).symm
  have h₂ (v : Fin n → E) : ext b (WithLp.toLp 2 fun x => T ⟨F.1 x, hF x⟩) v =
      T (ext b (fun x => (⟨F.1 x, hF x⟩ : W)) v) := ext_comp b T _ v
  refine ⟨fun v i j hv hij => ?_, fun k v => ?_⟩
  · rw [h₂, show ext b (fun x => (⟨F.1 x, hF x⟩ : W)) v = 0 from
      Subtype.ext ((h₁ v).trans (F.2.1 v i j hv hij)), map_zero]
  · rw [h₂, h₂, ← hT]
    refine congrArg T (Subtype.ext ?_)
    rw [h₁]
    refine (F.2.2 k v).trans ?_
    rw [← h₁]

end MathlibExt.EquivariantForms
