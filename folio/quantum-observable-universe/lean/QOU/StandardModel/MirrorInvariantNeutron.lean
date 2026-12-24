import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

/-!
# Mirror invariance of the nucleon states, stated explicitly

Postulate (corpus, `ga_qcg_state_derivation`): physical spin-flavour states are the elements fixed by the
mirror diagonal braid action `T_i = Ř_i^spin ⊗ (Ř_i^iso)⁻¹`. This file states it as a ring-free monoid-action
hypothesis (`Stage T0`) and proves the consequences used for the n↔p element: a state obtained from a
mirror-fixed state by an operator commuting with every `T_i` (the isospin lowering `Δ(F)`) is again mirror-fixed;
an operator that fails to commute need not preserve it.

The postulate is a hypothesis `MirrorFixed`, not a theorem. The commutation of `Δ(F)` with the `T_i` is
the hypothesis `hcomm` (checked numerically at q₀, defect 1e-51; opposite coproduct 0.7).

-- Ref: [leitner2026] Precision tests, axial coupling (open).
-/

namespace QOU.StandardModel.MirrorInvariantNeutron

variable {E M : Type*} [Monoid E] [MulAction E M]

/-- The mirror postulate for a family of braid operators `T`: `v` is fixed by every `T i`. -/
def MirrorFixed {ι : Type*} (T : ι → E) (v : M) : Prop := ∀ i, T i • v = v

/-- A neutron obtained from a mirror-fixed proton by an operator commuting with the mirror action is
mirror-fixed. -/
theorem lowering_preserves_mirror {ι : Type*} (T : ι → E) (F : E) (p : M)
    (hp : MirrorFixed T p) (hcomm : ∀ i, T i * F = F * T i) : MirrorFixed T (F • p) := by
  intro i
  rw [← mul_smul, hcomm i, mul_smul, hp i]

/-- Products of operators fixing `p` fix `p`. -/
theorem mul_fixes (a b : E) (p : M) (ha : a • p = p) (hb : b • p = p) : (a * b) • p = p := by
  rw [mul_smul, hb, ha]

/-- The inverse of a unit fixing `p` fixes `p`. -/
theorem inv_fixes (u : Eˣ) (p : M) (hu : (u : E) • p = p) :
    ((u⁻¹ : Eˣ) : E) • p = p := by
  calc
    ((u⁻¹ : Eˣ) : E) • p = ((u⁻¹ : Eˣ) : E) • ((u : E) • p) := by rw [hu]
    _ = (((u⁻¹ * u : Eˣ) : E)) • p := by rw [Units.val_mul, mul_smul]
    _ = p := by simp

/-- The folding-word core `V₀³ = (T₀ T₁⁻¹)³` acts as the identity on any state fixed by `T₀` and `T₁`:
the nucleon core of the beta-decay folding word carries no matrix-element weight on mirror-fixed states. -/
theorem core_word_fixes (u v : Eˣ) (p : M) (hu : (u : E) • p = p)
    (hv : (v : E) • p = p) :
    (((u * v⁻¹ : Eˣ) ^ 3 : Eˣ) : E) • p = p := by
  have h1 : ((u * v⁻¹ : Eˣ) : E) • p = p := by
    rw [Units.val_mul]; exact mul_fixes _ _ p hu (inv_fixes v p hv)
  have key : ∀ k : ℕ, ((((u * v⁻¹ : Eˣ) ^ k : Eˣ)) : E) • p = p := by
    intro k; induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, Units.val_mul]; exact mul_fixes _ _ p ih h1
  exact key 3

end QOU.StandardModel.MirrorInvariantNeutron
