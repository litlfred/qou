import Mathlib.Tactic

/-!
# Mirror invariance of the nucleon states, stated explicitly

Postulate (corpus, `ga_qcg_state_derivation`): physical spin-flavour states are the vectors fixed by the
mirror diagonal braid action `T_i = Ř_i^spin ⊗ (Ř_i^iso)⁻¹`. This file states it as a hypothesis on a
module and proves the one consequence used for the n↔p element: a state obtained from a mirror-fixed
state by an operator commuting with every `T_i` (the isospin lowering `Δ(F)`) is again mirror-fixed;
an operator that fails to commute need not preserve it.

The postulate is a hypothesis `MirrorFixed`, not a theorem. The commutation of `Δ(F)` with the `T_i` is
the hypothesis `hcomm` (checked numerically at q₀, defect 1e-51; opposite coproduct 0.7).

-- Ref: [leitner2026] Precision tests, axial coupling (open).
-/

namespace QOU.StandardModel.MirrorInvariantNeutron

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The mirror postulate for a family of braid operators `T`: `v` is fixed by every `T i`. -/
def MirrorFixed {ι : Type*} (T : ι → M →ₗ[R] M) (v : M) : Prop := ∀ i, T i v = v

/-- A neutron obtained from a mirror-fixed proton by an operator commuting with the mirror action is
mirror-fixed. -/
theorem lowering_preserves_mirror {ι : Type*} (T : ι → M →ₗ[R] M) (F : M →ₗ[R] M) (p : M)
    (hp : MirrorFixed T p) (hcomm : ∀ i, T i ∘ₗ F = F ∘ₗ T i) : MirrorFixed T (F p) := by
  intro i
  have := congrArg (fun L => L p) (hcomm i)
  simp only [LinearMap.comp_apply] at this
  rw [this, hp i]

/-- Products of operators fixing `p` fix `p`. -/
theorem mul_fixes (a b : Module.End R M) (p : M) (ha : a p = p) (hb : b p = p) : (a * b) p = p := by
  rw [Module.End.mul_apply, hb, ha]

/-- The inverse of a unit fixing `p` fixes `p`. -/
theorem inv_fixes (u : (Module.End R M)ˣ) (p : M) (hu : (u : Module.End R M) p = p) :
    ((u⁻¹ : (Module.End R M)ˣ) : Module.End R M) p = p := by
  have : ((u⁻¹ : (Module.End R M)ˣ) : Module.End R M) ((u : Module.End R M) p) = p := by
    rw [← Module.End.mul_apply, Units.inv_mul]; rfl
  rwa [hu] at this

/-- The folding-word core `V₀³ = (T₀ T₁⁻¹)³` acts as the identity on any state fixed by `T₀` and `T₁`:
the nucleon core of the beta-decay folding word carries no matrix-element weight on mirror-fixed states. -/
theorem core_word_fixes (u v : (Module.End R M)ˣ) (p : M) (hu : (u : Module.End R M) p = p)
    (hv : (v : Module.End R M) p = p) :
    (((u * v⁻¹ : (Module.End R M)ˣ) ^ 3 : (Module.End R M)ˣ) : Module.End R M) p = p := by
  have h1 : ((u * v⁻¹ : (Module.End R M)ˣ) : Module.End R M) p = p := by
    rw [Units.val_mul]; exact mul_fixes _ _ p hu (inv_fixes v p hv)
  have key : ∀ k : ℕ, ((((u * v⁻¹ : (Module.End R M)ˣ) ^ k : (Module.End R M)ˣ)) : Module.End R M) p = p := by
    intro k; induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, Units.val_mul]; exact mul_fixes _ _ p ih h1
  exact key 3

end QOU.StandardModel.MirrorInvariantNeutron
