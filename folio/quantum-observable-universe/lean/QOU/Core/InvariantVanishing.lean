import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.GroupWithZero.Action.Defs

/-!
# No invariant vectors in a non-trivial irreducible representation (Schur)

Ring-first form of the vanishing half of the fibre adjoint orbit statement: if a group `G`
acts on an additive group `W` with scalars `K`, irreducibly (every `G`-stable, `K`-stable
additive subgroup is `0` or everything) and non-trivially, then the only `G`-fixed vector
is `0`, i.e. `Hom(𝟏, W) = 0`.
-/

set_option autoImplicit false

namespace QOU.InvariantVanishing

variable {G K W : Type*} [Group G] [AddCommGroup W] [DistribMulAction G W] [SMul K W]

/-- `W` is irreducible: a `G`-stable, `K`-stable additive subgroup is `⊥` or `⊤`. -/
def Irreducible (G K W : Type*) [Group G] [AddCommGroup W] [DistribMulAction G W] [SMul K W] :
    Prop :=
  ∀ S : AddSubgroup W, (∀ g : G, ∀ w ∈ S, g • w ∈ S) → (∀ k : K, ∀ w ∈ S, k • w ∈ S) →
    S = ⊥ ∨ S = ⊤

/-- The fixed vectors. -/
def fixed (G W : Type*) [Group G] [AddCommGroup W] [DistribMulAction G W] : AddSubgroup W where
  carrier := {w | ∀ g : G, g • w = w}
  zero_mem' := fun g => smul_zero g
  add_mem' := fun ha hb g => by rw [smul_add, ha g, hb g]
  neg_mem' := fun ha g => by rw [smul_neg, ha g]

/-- **Schur vanishing.** In a non-trivial irreducible representation every fixed vector
is zero. -/
theorem fixed_eq_zero [SMulCommClass K G W] (hirr : Irreducible G K W)
    (hnt : ∃ (g : G) (w : W), g • w ≠ w) (w : W) (hw : ∀ g : G, g • w = w) : w = 0 := by
  have hG : ∀ g : G, ∀ x ∈ fixed G W, g • x ∈ fixed G W := by
    intro g x hx h; rw [hx g, hx h]
  have hK : ∀ k : K, ∀ x ∈ fixed G W, k • x ∈ fixed G W := by
    intro k x hx h; rw [← smul_comm k h x, hx h]
  rcases hirr _ hG hK with h | h
  · have : w ∈ fixed G W := hw
    rw [h] at this; exact (AddSubgroup.mem_bot).1 this
  · exfalso
    obtain ⟨g, v, hv⟩ := hnt
    have : v ∈ fixed G W := by rw [h]; exact AddSubgroup.mem_top v
    exact hv (this g)

end QOU.InvariantVanishing
