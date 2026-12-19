import QOU.Confinement.AtomicityLieChain
import QOU.Confinement.AtomicityRankOneOrderSeparation

/-!
# Atomicity without the `TensorGenerationFree` premise

Bean `qou-atsd`. The order-separation route
(`AtomicityRankOneOrderSeparation.rankOne_of_chain_of_bridge`) derives rank one from two
premises:

1. `TensorGenerationFree W S` — the tensor-generation preorder on the simples `W` maps
   monotonically to the free commutative monoid `S → ℕ` on the fundamental objects `S`, each
   fundamental object going to its own indicator vector;
2. `IsTotal W (· ≤ ·)` — the jet-tower chain axiom.

This file shows that the self-duality route needs **neither**. What the bridge assumes, read
off its fields, is a multiplicity map from simples to fundamental weights. For the Tannaka
dual `G` the fundamental objects are indexed by the fundamental weights, one per simple root,
so the index set is `Fin (rank G)` (Bourbaki, *Lie* VI §1.10; Fulton–Harris §23.2), and the
free tower on it carries the bridge by `ι = id` (`freeTower_tensorGenerationFree`). With that
indexing the rank-one conclusion follows from self-duality alone:

  `𝔤 ≤ 𝔰𝔭(2) = 𝔰𝔩(2)` ⟹ `rank 𝔤 ≤ 1` ⟹ `rank G ≤ 1` ⟹ `Subsingleton (Fin (rank G))`,

and the chain axiom on the free tower becomes a **theorem** (`freeTower_total_of_selfDual`)
rather than a premise. The bridge is not used anywhere in the chain.

**What remains assumed.** Exactly the two named premises of the Lie route, both carried as
uninhabited classes with no instance, as in `AtomicityLieChain`:

* `SelfDualToSymplectic (Fin 1) K 𝔤` (T6): the automorphism Lie algebra of the self-dual
  two-dimensional fundamental object preserves its duality pairing. This is Tannakian content
  (the pairing `ε : V ⊗ V → 𝟙` is a morphism of the category, so `G` preserves it).
* `RankGroupEqRankLie K 𝔤 G` (T4): `rank G = rank Lie G`, standard but absent from Mathlib.

The field conditions `(2 : K) ≠ 0` and `Infinite K` are the hypotheses of the landed
`𝔰𝔩₂` rank bound. Nothing in this file adds a class, an axiom or a `sorry`.

**Scope.** This removes `TensorGenerationFree` as a premise of the *atomicity conclusion*. It
does not prove that an arbitrary simple-object index `W` of the category carries the bridge;
for the Tannaka dual of a simply connected semisimple group that is the statement that the
representation ring is the polynomial ring on the fundamental representations (Bourbaki,
*Lie* VIII §7.2; Fulton–Harris Thm 23.24), which the self-duality route does not need.

-- Ref: [bourbaki1968] Ch. VI §1.10 (fundamental weights form a basis of the weight lattice, one per simple root)
-- Ref: [fulton-harris1991] §23.2 (fundamental representations; representation ring polynomial on them)
-- Ref: [leitner2026] quantum-universes/fundamental-object.ts (def:fundamental-object); def:tannaka-dual
-/

namespace QOU.Atomicity.BridgeFromSelfDuality

open QOU.Atomicity

/-! ## The free tower carries the bridge by construction -/

/-- **The free tower satisfies `TensorGenerationFree`.** On the free commutative monoid
`S → ℕ` with its pointwise order the multiplicity map is the identity and each fundamental
object is its indicator vector. So on the free tower the bridge is a definition, not an
assumption. -/
def freeTower_tensorGenerationFree (S : Type*) [DecidableEq S] :
    TensorGenerationFree (S → ℕ) S where
  ι := id
  ι_mono h := h
  simple := fundamentalWeight
  ι_simple _ := rfl

/-- `Fin n` has at most one element exactly when `n ≤ 1`. -/
theorem subsingleton_fin_iff_le_one {n : ℕ} : Subsingleton (Fin n) ↔ n ≤ 1 := by
  constructor
  · intro h
    by_contra hn
    have h01 : (⟨0, by omega⟩ : Fin n) = ⟨1, by omega⟩ := Subsingleton.elim _ _
    exact absurd (Fin.mk.inj_iff.mp h01) (by omega)
  · exact subsingleton_fin_of_le_one

/-- **On the free tower, the chain axiom is the rank bound.** For the fundamental objects
`Fin r`, the tensor-generation order on `Fin r → ℕ` is total iff `r ≤ 1`. -/
theorem freeTower_total_iff_rank_le_one {r : ℕ} :
    IsTotal (Fin r → ℕ) (· ≤ ·) ↔ r ≤ 1 := by
  rw [← subsingleton_fin_iff_le_one]
  constructor
  · intro h
    exact freeGen_total_forces_subsingleton ⟨fun a b => h.total a b⟩
  · intro h
    exact ⟨fun a b => (subsingleton_forces_freeGen_total h).total a b⟩

/-! ## Rank one from self-duality, with no bridge and no chain axiom -/

section SelfDual

variable {K G : Type*} [Field K] [Infinite K] [AlgebraicGroupRank G]

/-- **Atomicity without `TensorGenerationFree`.** Under the two premises of the Lie route
(T6: `𝔤 ≤ 𝔰𝔭(2)`; T4: `rank G = rank Lie G`) the fundamental objects `Fin (rank G)` form a
subsingleton. This is the conclusion of `rankOne_of_chain_of_bridge`, reached without the
bridge class and without the chain axiom. -/
theorem fundamentals_subsingleton_of_selfDual (h2 : (2 : K) ≠ 0)
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    [SelfDualToSymplectic (Fin 1) K 𝔤] [RankGroupEqRankLie K 𝔤 G] :
    Subsingleton (Fin (groupRank G)) :=
  subsingleton_fin_of_le_one (LieChain.group_rank_le_one_of_selfDual h2 𝔤)

/-- **The chain axiom is derived.** Under the same two premises, the tensor-generation order
on the free tower `Fin (rank G) → ℕ` is total. In `rankOne_of_chain_of_bridge` this was an
input; here it is an output. -/
theorem freeTower_total_of_selfDual (h2 : (2 : K) ≠ 0)
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    [SelfDualToSymplectic (Fin 1) K 𝔤] [RankGroupEqRankLie K 𝔤 G] :
    IsTotal (Fin (groupRank G) → ℕ) (· ≤ ·) :=
  freeTower_total_iff_rank_le_one.mpr (LieChain.group_rank_le_one_of_selfDual h2 𝔤)

/-- **Both premises of the bridge route hold on the free tower.** Under T4 and T6, the free
tower `Fin (rank G) → ℕ` carries `TensorGenerationFree` (by construction) and is a chain (by
self-duality). So everything `rankOne_of_chain_of_bridge` assumed is available, and its
conclusion agrees with `fundamentals_subsingleton_of_selfDual`. -/
theorem bridge_premises_of_selfDual (h2 : (2 : K) ≠ 0)
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    [SelfDualToSymplectic (Fin 1) K 𝔤] [RankGroupEqRankLie K 𝔤 G] :
    Nonempty (TensorGenerationFree (Fin (groupRank G) → ℕ) (Fin (groupRank G))) ∧
      IsTotal (Fin (groupRank G) → ℕ) (· ≤ ·) :=
  ⟨⟨freeTower_tensorGenerationFree _⟩, freeTower_total_of_selfDual h2 𝔤⟩

/-- **The two routes agree.** Feeding the derived premises into the order-separation
theorem `rankOne_of_chain_of_bridge` gives the same rank-one conclusion. -/
theorem rankOne_of_chain_of_bridge_via_selfDual (h2 : (2 : K) ≠ 0)
    (𝔤 : LieSubalgebra K (Matrix (Fin 1 ⊕ Fin 1) (Fin 1 ⊕ Fin 1) K))
    [SelfDualToSymplectic (Fin 1) K 𝔤] [RankGroupEqRankLie K 𝔤 G] :
    Subsingleton (Fin (groupRank G)) :=
  @rankOne_of_chain_of_bridge (Fin (groupRank G) → ℕ) _ (Fin (groupRank G)) _
    (freeTower_tensorGenerationFree _) (freeTower_total_of_selfDual h2 𝔤)

end SelfDual

/-! ## Self-duality is what does the work

The bridge alone does not force rank one: the free tower of rank two carries
`TensorGenerationFree` and is not a chain. So the bridge was never the source of atomicity;
the rank bound comes from `𝔰𝔭(2) = 𝔰𝔩(2)`. -/

/-- The rank-two free tower carries the bridge but is not a chain. -/
theorem bridge_does_not_force_rankOne :
    Nonempty (TensorGenerationFree (Fin 2 → ℕ) (Fin 2)) ∧
      ¬ IsTotal (Fin 2 → ℕ) (· ≤ ·) :=
  ⟨⟨freeTower_tensorGenerationFree _⟩, fun h => by
    have := freeTower_total_iff_rank_le_one.mp h
    omega⟩

end QOU.Atomicity.BridgeFromSelfDuality
