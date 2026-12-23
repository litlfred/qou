import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.TFAE

/-!
# The spider move and the dimer partition function

A spider move replaces a piece of a weighted bipartite graph, attached to the rest at four vertices
`1, 2, 3, 4`, by another piece with the same four vertices.

  the piece of `Γ`:  an inner vertex with edges `a, b, c` to `1, 4, 2`, and one with `d, e, f` to `4, 2, 3`;
  the piece of `Γ'`: an inner vertex with edges `C, B, E` to `3, 1, 2`, and one with `D, A, F` to `3, 1, 4`.

The rest of the graph is arbitrary (`Outside`), and each of its partial dimer covers may carry an arbitrary
weight, which can include a sign.

* `partition_eq`: the partition function of the whole graph is the sum over the partial covers of the
  outside of their weight times the weight `inner` of the piece with the remaining attaching vertices.
* `Faces`: formula (39) of Goncharov and Kenyon, `W' = W⁻¹`, `W'ᵢ = Wᵢ (1 + W)` for `i = 1, 3` and
  `W'ⱼ = Wⱼ (1 + W⁻¹)⁻¹` for `j = 2, 4`, where the face weights are computed from the edge weights.
* `spider_unique`: for given edge weights, formula (39) holds if and only if the modified partition
  functions `P/M_α` agree for every outside. So (39) is the only change of the face weights that preserves them.
* `spider_exists`: such edge weights on `Γ'` exist when `1 + W` is a unit.

Everything holds over a commutative ring; the edge weights are units.

The exponents of `M_α` are differences of the values of `α` on the zig-zag paths; for the two pieces
they are given by four numbers `q₁, …, q₄` with sum `1`. They may lie in any commutative ring `S`
over which the group of weights is a module: `ℤ` for every group, or `ℝ` for the positive reals.

-- Ref: [goncharov-kenyon2013] Goncharov, Kenyon, Dimers and cluster integrable systems, Theorem 4.7,
-- eqs. (39), (41)–(44), pp. 42–44.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.DimerSpider

/-! ### Dimer covers -/

/-- `D` covers every vertex of the set `T` exactly once and no other vertex. -/
def Covers {V E : Type*} [DecidableEq V] (inc : E → Finset V) (D : Finset E) (T : Finset V) : Prop :=
  ∀ v, (D.filter fun e => v ∈ inc e).card = if v ∈ T then 1 else 0

instance {V E : Type*} [DecidableEq V] [Fintype V] (inc : E → Finset V) (D : Finset E)
    (T : Finset V) : Decidable (Covers inc D T) := by unfold Covers; infer_instance

/-- The rest of the graph: its own vertices `V`, its edges `E`, each with its set of end points among the
four attaching vertices and `V`. -/
structure Outside (V E : Type*) where
  inc : E → Finset (Fin 4 ⊕ V)

/-- End points of the six edges of a piece, among the attaching vertices and two inner vertices. -/
abbrev Piece := Fin 6 → Finset (Fin 4 ⊕ Bool)

/-- The piece of `Γ`; the edges are `a, b, c, d, e, f`. The attaching vertices `1, 2, 3, 4` are
numbered `0, 1, 2, 3`. -/
def piece : Piece := ![{.inl 0, .inr false}, {.inl 3, .inr false}, {.inl 1, .inr false},
  {.inl 3, .inr true}, {.inl 1, .inr true}, {.inl 2, .inr true}]

/-- The piece of `Γ'`; the edges are `A, B, C, D, E, F`. -/
def piece' : Piece := ![{.inl 0, .inr true}, {.inl 0, .inr false}, {.inl 2, .inr false},
  {.inl 2, .inr true}, {.inl 1, .inr false}, {.inl 3, .inr true}]

section Partition

variable {V E K : Type*} [DecidableEq V] [Fintype V] [Fintype E] [DecidableEq E] [CommRing K]

/-- The end points of the edges of the whole graph. -/
def glue (P : Piece) (O : Outside V E) : Fin 6 ⊕ E → Finset (Fin 4 ⊕ (Bool ⊕ V)) :=
  Sum.elim (fun e => (P e).map ((Function.Embedding.refl _).sumMap Function.Embedding.inl))
    fun e => (O.inc e).map ((Function.Embedding.refl _).sumMap Function.Embedding.inr)

/-- The partition function of the whole graph: the sum over the dimer covers `D` of the product of the
weights of the edges of `D` in the piece and the weight `ω` of the part of `D` outside. -/
def partition (P : Piece) (w : Fin 6 → K) (O : Outside V E) (ω : Finset E → K) : K :=
  ∑ D : Finset (Fin 6 ⊕ E) with Covers (glue P O) D univ, (∏ e ∈ D.toLeft, w e) * ω D.toRight

/-- The weight of the piece when it has to cover its two inner vertices and the attaching vertices in `T`. -/
def inner (P : Piece) (w : Fin 6 → K) (T : Finset (Fin 4)) : K :=
  ∑ D : Finset (Fin 6) with Covers P D (T.disjSum univ), ∏ e ∈ D, w e

/-- The attaching vertices that `D` does not cover. -/
def rest (O : Outside V E) (D : Finset E) : Finset (Fin 4) :=
  univ.filter fun i => (D.filter fun e => Sum.inl i ∈ O.inc e).card = 0

/-- `D` covers the vertices outside once, and the attaching vertices at most once. -/
def IsPartial (O : Outside V E) (D : Finset E) : Prop := Covers O.inc D ((rest O D)ᶜ.disjSum univ)

instance (O : Outside V E) (D : Finset E) : Decidable (IsPartial O D) := by
  unfold IsPartial; infer_instance

theorem covers_glue_iff (P : Piece) (O : Outside V E) (D : Finset (Fin 6 ⊕ E)) :
    Covers (glue P O) D univ ↔
      IsPartial O D.toRight ∧ Covers P D.toLeft ((rest O D.toRight).disjSum univ) := by
  have key : ∀ v, (D.filter fun e => v ∈ glue P O e).card =
      (D.toLeft.filter fun e => v ∈ glue P O (.inl e)).card +
        (D.toRight.filter fun e => v ∈ glue P O (.inr e)).card := fun v => by
    conv_lhs => rw [← toLeft_disjSum_toRight (u := D)]
    rw [card_filter, sum_disjSum, card_filter, card_filter]
  have k1 : ∀ i, (D.filter fun e => .inl i ∈ glue P O e).card =
      (D.toLeft.filter fun e => .inl i ∈ P e).card +
        (D.toRight.filter fun e => .inl i ∈ O.inc e).card := fun i => by
    rw [key]; simp [glue]
  have k2 : ∀ b, (D.filter fun e => .inr (.inl b) ∈ glue P O e).card =
      (D.toLeft.filter fun e => .inr b ∈ P e).card := fun b => by
    rw [key]; simp [glue]
  have k3 : ∀ v, (D.filter fun e => .inr (.inr v) ∈ glue P O e).card =
      (D.toRight.filter fun e => .inr v ∈ O.inc e).card := fun v => by
    rw [key]; simp [glue]
  have hr : ∀ i, i ∈ rest O D.toRight ↔
      (D.toRight.filter fun e => .inl i ∈ O.inc e).card = 0 := fun i => by simp [rest]
  unfold IsPartial Covers
  simp only [Sum.forall, k1, k2, k3, mem_univ, if_true, inl_mem_disjSum, inr_mem_disjSum, mem_compl, hr]
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨⟨fun i => by have := h1 i; split_ifs <;> omega, h3⟩,
      fun i => by have := h1 i; split_ifs <;> omega, h2⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨fun i => by have := h1 i; have := h3 i; split_ifs at * <;> omega, h4, h2⟩

/-- **The partition function in terms of the piece.** -/
theorem partition_eq (P : Piece) (w : Fin 6 → K) (O : Outside V E) (ω : Finset E → K) :
    partition P w O ω = ∑ D : Finset E with IsPartial O D, ω D * inner P w (rest O D) := by
  simp_rw [partition, inner, mul_sum]
  rw [sum_sigma']
  refine sum_nbij' (fun D => ⟨D.toRight, D.toLeft⟩) (fun x => x.2.disjSum x.1) ?_ ?_ ?_ ?_ ?_
  · intro D hD
    simpa [covers_glue_iff] using hD
  · intro x hx
    simpa [covers_glue_iff] using hx
  · intro D _; exact toLeft_disjSum_toRight
  · intro x _; simp
  · intro D _; exact mul_comm _ _

end Partition

/-! ### The two pieces -/

section Pieces

variable {K : Type*} [CommRing K]

/-- The weights (43) of the piece of `Γ`. The key is the set of attaching vertices that the piece covers. -/
theorem inner_piece (w : Fin 6 → K) (T : Finset (Fin 4)) : inner piece w T =
    if T = {2, 3} then w 1 * w 5 else if T = {1, 3} then w 1 * w 4 + w 2 * w 3
    else if T = {1, 2} then w 2 * w 5 else if T = {0, 3} then w 0 * w 3
    else if T = {0, 2} then w 0 * w 5 else if T = {0, 1} then w 0 * w 4 else 0 := by
  have h : (univ.filter fun D : Finset (Fin 6) => Covers piece D (T.disjSum univ)) =
      if T = {2, 3} then {{1, 5}} else if T = {1, 3} then {{1, 4}, {2, 3}}
      else if T = {1, 2} then {{2, 5}} else if T = {0, 3} then {{0, 3}}
      else if T = {0, 2} then {{0, 5}} else if T = {0, 1} then {{0, 4}} else ∅ := by
    revert T; decide
  rw [inner, h]
  split_ifs
  · simp
  · rw [sum_pair (by decide), prod_pair (by decide), prod_pair (by decide)]
  all_goals simp

/-- The weights (44) of the piece of `Γ'`. -/
theorem inner_piece' (w : Fin 6 → K) (T : Finset (Fin 4)) : inner piece' w T =
    if T = {2, 3} then w 2 * w 5 else if T = {1, 3} then w 4 * w 5
    else if T = {1, 2} then w 3 * w 4 else if T = {0, 3} then w 1 * w 5
    else if T = {0, 2} then w 0 * w 2 + w 1 * w 3 else if T = {0, 1} then w 0 * w 4 else 0 := by
  have h : (univ.filter fun D : Finset (Fin 6) => Covers piece' D (T.disjSum univ)) =
      if T = {2, 3} then {{2, 5}} else if T = {1, 3} then {{4, 5}}
      else if T = {1, 2} then {{3, 4}} else if T = {0, 3} then {{1, 5}}
      else if T = {0, 2} then {{0, 2}, {1, 3}} else if T = {0, 1} then {{0, 4}} else ∅ := by
    revert T; decide
  rw [inner, h]
  split_ifs
  · simp
  · simp
  · simp
  · simp
  · rw [sum_pair (by decide), prod_pair (by decide), prod_pair (by decide)]
  all_goals simp

/-- The weights of the two pieces are proportional, eq. (42). -/
def Proportional (w w' : Fin 6 → K) (C : K) : Prop :=
  ∀ T, inner piece w T = C * inner piece' w' T

theorem proportional_iff (w w' : Fin 6 → K) (C : K) : Proportional w w' C ↔
    w 1 * w 5 = C * (w' 2 * w' 5) ∧ w 1 * w 4 + w 2 * w 3 = C * (w' 4 * w' 5) ∧
    w 2 * w 5 = C * (w' 3 * w' 4) ∧ w 0 * w 3 = C * (w' 1 * w' 5) ∧
    w 0 * w 5 = C * (w' 0 * w' 2 + w' 1 * w' 3) ∧ w 0 * w 4 = C * (w' 0 * w' 4) := by
  constructor
  · intro h
    have e := fun T => (inner_piece w T).symm.trans ((h T).trans (congrArg (C * ·) (inner_piece' w' T)))
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · simpa (decide := true) using e {2, 3}
    · simpa (decide := true) using e {1, 3}
    · simpa (decide := true) using e {1, 2}
    · simpa (decide := true) using e {0, 3}
    · simpa (decide := true) using e {0, 2}
    · simpa (decide := true) using e {0, 1}
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩ T
    rw [inner_piece, inner_piece']
    split_ifs <;> simp [*]

end Pieces

/-! ### The face weights -/

section Faces

variable {K : Type*} [CommRing K]

/-- The weight `W = dc/(be)` of the central face of `Γ`. -/
def center (w : Fin 6 → Kˣ) : Kˣ := w 3 * w 2 / (w 1 * w 4)

/-- The weight `W' = AC/(BD)` of the central face of `Γ'`. -/
def center' (w : Fin 6 → Kˣ) : Kˣ := w 0 * w 2 / (w 1 * w 3)

/-- The weights `W₁, …, W₄` of the four faces around the centre of `Γ`. The factors `y i` collect the
edges outside the piece, which are the same for both graphs. -/
def faces (w : Fin 6 → Kˣ) (y : Fin 4 → Kˣ) : Fin 4 → Kˣ :=
  ![w 1 / w 0 * y 0, w 0 / w 2 * y 1, w 4 / w 5 * y 2, w 5 / w 3 * y 3]

/-- The weights `W'₁, …, W'₄` of the four faces around the centre of `Γ'`. -/
def faces' (w : Fin 6 → Kˣ) (y : Fin 4 → Kˣ) : Fin 4 → Kˣ :=
  ![w 5 / w 0 * y 0, w 1 / w 4 * y 1, w 4 / w 2 * y 2, w 3 / w 5 * y 3]

/-- Formula (39), the cluster Poisson mutation at the central face. The formulas for `W'₂` and `W'₄` are
written without a denominator; they make `1 + W⁻¹` a unit, because the face weights are units. -/
def Mutation (w w' : Fin 6 → Kˣ) (y : Fin 4 → Kˣ) : Prop :=
  center' w' = (center w)⁻¹ ∧
  (faces' w' y 0 : K) = faces w y 0 * (1 + center w) ∧
  (faces' w' y 1 : K) * (1 + ((center w)⁻¹ : Kˣ)) = faces w y 1 ∧
  (faces' w' y 2 : K) = faces w y 2 * (1 + center w) ∧
  (faces' w' y 3 : K) * (1 + ((center w)⁻¹ : Kˣ)) = faces w y 3

/-- An identity in a commutative group that follows from another one by cancellation. -/
local macro "cancel_from " h:term : tactic => `(tactic| (
  have h0 := congrArg Additive.ofMul $h
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_div, ofMul_inv] at h0 ⊢
  linear_combination (norm := module) h0))

/-- (39) in terms of the edge weights, with the unit `δ = be + cd`. -/
theorem mutation_iff_edges (w w' : Fin 6 → Kˣ) (y : Fin 4 → Kˣ) : Mutation w w' y ↔
    ∃ δ : Kˣ, (δ : K) = w 1 * w 4 + w 2 * w 3 ∧
      w' 5 * (w 0 * w 4) = w' 0 * δ ∧ w' 1 * δ = w 0 * w 3 * w' 4 ∧
      w' 4 * (w 1 * w 5) = w' 2 * δ ∧ w' 3 * δ = w 2 * w 5 * w' 5 := by
  have h1 : (w 1 * w 4 : K) * (1 + center w) = w 1 * w 4 + w 2 * w 3 := by
    have : (w 1 * w 4 : K) * center w = w 3 * w 2 := by
      rw [center]; norm_cast; rw [mul_div_cancel]
    linear_combination this
  have h2 : (w 2 * w 3 : K) * (1 + ((center w)⁻¹ : Kˣ)) = w 1 * w 4 + w 2 * w 3 := by
    have : (w 2 * w 3 : K) * ((center w)⁻¹ : Kˣ) = w 1 * w 4 := by
      rw [center, inv_div]; norm_cast; rw [mul_comm (w 2), mul_div_cancel]
    linear_combination this
  -- the two sums as units
  have s1 : ∀ δ : Kˣ, (δ : K) = w 1 * w 4 + w 2 * w 3 →
      (1 + center w : K) = (δ / (w 1 * w 4) : Kˣ) := fun δ hδ => by
    refine (w 1 * w 4).isUnit.mul_left_cancel ?_
    rw [← Units.val_mul, mul_div_cancel, hδ, ← h1, Units.val_mul]
  have s2 : ∀ δ : Kˣ, (δ : K) = w 1 * w 4 + w 2 * w 3 →
      (1 + ((center w)⁻¹ : Kˣ) : K) = (δ / (w 2 * w 3) : Kˣ) := fun δ hδ => by
    refine (w 2 * w 3).isUnit.mul_left_cancel ?_
    rw [← Units.val_mul, mul_div_cancel, hδ, ← h2, Units.val_mul]
  constructor
  · rintro ⟨-, r1, r2, r3, r4⟩
    have hu : IsUnit (w 1 * w 4 + w 2 * w 3 : K) := by
      rw [← h2]
      exact ((w 2).isUnit.mul (w 3).isUnit).mul
        (isUnit_of_mul_isUnit_right (x := (faces' w' y 1 : K)) (r2 ▸ Units.isUnit _))
    obtain ⟨δ, hδ⟩ := hu
    rw [s1 δ hδ, ← Units.val_mul, Units.val_inj] at r1 r3
    rw [s2 δ hδ, ← Units.val_mul, Units.val_inj] at r2 r4
    simp only [faces, faces', Matrix.cons_val] at r1 r2 r3 r4
    exact ⟨δ, hδ, by cancel_from r1, by cancel_from r2, by cancel_from r3, by cancel_from r4⟩
  · rintro ⟨δ, hδ, r1, r2, r3, r4⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · have e := congrArg₂ (· * ·) (congrArg₂ (· * ·) r1 r3) (congrArg₂ (· * ·) r2 r4)
      dsimp only at e
      rw [center, center']
      cancel_from e.symm
    · rw [s1 δ hδ, ← Units.val_mul, Units.val_inj]
      simp only [faces, faces', Matrix.cons_val]; cancel_from r1
    · rw [s2 δ hδ, ← Units.val_mul, Units.val_inj]
      simp only [faces, faces', Matrix.cons_val]; cancel_from r2
    · rw [s1 δ hδ, ← Units.val_mul, Units.val_inj]
      simp only [faces, faces', Matrix.cons_val]; cancel_from r3
    · rw [s2 δ hδ, ← Units.val_mul, Units.val_inj]
      simp only [faces, faces', Matrix.cons_val]; cancel_from r4

/-- **(39) is equivalent to (42).** -/
theorem mutation_iff (w w' : Fin 6 → Kˣ) (y : Fin 4 → Kˣ) : Mutation w w' y ↔
    ∃ C, Proportional (fun e => (w e : K)) (fun e => (w' e : K)) C := by
  rw [mutation_iff_edges]
  simp only [proportional_iff]
  constructor
  · rintro ⟨δ, hδ, r1, r2, r3, r4⟩
    set c : Kˣ := δ / (w' 4 * w' 5) with hc
    refine ⟨c, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · norm_cast; rw [hc]; cancel_from r3
    · rw [← hδ]; norm_cast; rw [hc, div_mul_cancel]
    · norm_cast; rw [hc]; cancel_from r4.symm
    · norm_cast; rw [hc]; cancel_from r2.symm
    · have hcδ : (c : K) * (w' 4 * w' 5) = δ := by norm_cast; rw [hc, div_mul_cancel]
      have r1' := congrArg Units.val r1; have r2' := congrArg Units.val r2
      have r3' := congrArg Units.val r3; have r4' := congrArg Units.val r4
      push_cast at r1' r2' r3' r4'
      refine (δ * (w' 4 * w' 5)).isUnit.mul_left_cancel ?_
      push_cast
      linear_combination (w' 2 * δ : K) * r1' + (w 0 * w 4 * w' 5 : K) * r3' -
        (w' 1 * δ : K) * r4' - (w 2 * w 5 * w' 5 : K) * r2' +
        (w' 4 * w' 5 * w 0 * w 5 : K) * hδ - (δ * (w' 0 * w' 2 + w' 1 * w' 3) : K) * hcδ
    · norm_cast; rw [hc]; cancel_from r1
  · rintro ⟨C, h1, h2, h3, h4, -, h6⟩
    have hC : IsUnit C := isUnit_of_mul_isUnit_left (h1 ▸ (w 1).isUnit.mul (w 5).isUnit)
    obtain ⟨c, rfl⟩ := hC
    have hd : ((c * (w' 4 * w' 5) : Kˣ) : K) = w 1 * w 4 + w 2 * w 3 := by push_cast; exact h2.symm
    norm_cast at h1 h3 h4 h6
    refine ⟨_, hd, ?_, ?_, ?_, ?_⟩
    · cancel_from h6
    · cancel_from h4.symm
    · cancel_from h1
    · cancel_from h3.symm

/-- **Existence.** For edge weights on `Γ` such that `1 + W` is a unit there are edge weights on `Γ'` for
which (39) holds. -/
theorem spider_exists (w : Fin 6 → Kˣ) (h : IsUnit (1 + center w : K)) :
    ∃ w' : Fin 6 → Kˣ, ∀ y : Fin 4 → Kˣ, Mutation w w' y := by
  obtain ⟨v, hv⟩ := h
  have hδ : ((w 1 * w 4 * v : Kˣ) : K) = w 1 * w 4 + w 2 * w 3 := by
    have : (w 1 * w 4 : K) * center w = w 3 * w 2 := by
      rw [center]; norm_cast; rw [mul_div_cancel]
    push_cast
    rw [hv]
    linear_combination this
  refine ⟨![w 0 * w 4 / (w 1 * w 4 * v), w 0 * w 3 / (w 1 * w 4 * v), w 1 * w 5 / (w 1 * w 4 * v),
    w 2 * w 5 / (w 1 * w 4 * v), 1, 1], fun y => (mutation_iff_edges _ _ y).2 ⟨_, hδ, ?_⟩⟩
  simp only [Matrix.cons_val, div_mul_cancel, one_mul, mul_one, and_self]

end Faces

/-! ### The modified partition function -/

section Modified

variable {S U K : Type*} [CommRing S] [CommGroup U] [Module S (Additive U)] [CommRing K]

/-- The exponents `φ_α` of the edges `a, …, f` of the piece of `Γ`. -/
def expo (q : Fin 4 → S) : Fin 6 → S := ![q 2 + q 3, q 1, q 0, q 2, q 3, q 0 + q 1]

/-- The exponents `φ_α` of the edges `A, …, F` of the piece of `Γ'`. -/
def expo' (q : Fin 4 → S) : Fin 6 → S := ![q 3, q 2, q 1, q 0, q 0 + q 3, q 1 + q 2]

/-- The monomial `M_α = Π_e u(e)^{φ(e)}` of the piece. -/
def monomial (φ : Fin 6 → S) (u : Fin 6 → U) : U :=
  Additive.toMul (∑ e, φ e • Additive.ofMul (u e))

/-- The modified partition function `P / M_α`. The edges outside the piece contribute the same factor to `M_α`
for both graphs, and that factor is part of the weight `ω`. -/
def modified {V E : Type*} [DecidableEq V] [Fintype V] [Fintype E] [DecidableEq E] (ι : U →* Kˣ)
    (P : Piece) (φ : Fin 6 → S) (u : Fin 6 → U) (O : Outside V E) (ω : Finset E → K) : K :=
  partition P (fun e => (ι (u e) : K)) O ω * ((ι (monomial φ u))⁻¹ : Kˣ)

/-- The outside with two edges, from the attaching vertices `i` and `j` to one new vertex each. -/
def pendant (i j : Fin 4) : Outside (Fin 2) (Fin 2) where
  inc := ![{.inl i, .inr 0}, {.inl j, .inr 1}]

theorem partition_pendant (P : Piece) (w : Fin 6 → K) {i j : Fin 4} (hij : i ≠ j) :
    partition P w (pendant i j) (fun _ => 1) = inner P w {i, j}ᶜ := by
  have h : (univ.filter fun D : Finset (Fin 2) => IsPartial (pendant i j) D) = {univ} := by
    revert i j; decide
  have h2 : rest (pendant i j) univ = {i, j}ᶜ := by revert i j; decide
  rw [partition_eq, h, sum_singleton, h2, one_mul]

theorem monomial_eq {ι : U →* Kˣ} (hι : Function.Injective ι) {q : Fin 4 → S} (hq : ∑ i, q i = 1)
    {u u' : Fin 6 → U} {C : K}
    (h : Proportional (fun e => (ι (u e) : K)) (fun e => (ι (u' e) : K)) C) :
    (ι (monomial (expo q) u) : K) = C * ι (monomial (expo' q) u') := by
  obtain ⟨h1, -, h3, h4, -, h6⟩ := (proportional_iff _ _ _).1 h
  set c : U := u 2 * u 5 * (u' 3 * u' 4)⁻¹ with hc
  have hC : C = ι c := by
    rw [hc, map_mul, map_inv, Units.val_mul, map_mul, Units.val_mul, h3, map_mul, ← Units.val_mul,
      mul_assoc, Units.mul_inv, mul_one]
  have lift : ∀ x y : U, (ι x : K) = C * ι y → Additive.ofMul x = Additive.ofMul c + Additive.ofMul y :=
    fun x y hxy => by
      rw [hC, ← Units.val_mul, ← map_mul] at hxy
      exact congrArg Additive.ofMul (hι (Units.ext hxy))
  have g1 := lift (u 1 * u 5) (u' 2 * u' 5) (by push_cast [map_mul]; exact h1)
  have g3 := lift (u 2 * u 5) (u' 3 * u' 4) (by push_cast [map_mul]; exact h3)
  have g4 := lift (u 0 * u 3) (u' 1 * u' 5) (by push_cast [map_mul]; exact h4)
  have g6 := lift (u 0 * u 4) (u' 0 * u' 4) (by push_cast [map_mul]; exact h6)
  simp only [ofMul_mul] at g1 g3 g4 g6
  rw [hC, ← Units.val_mul, ← map_mul]
  congr 2
  apply Additive.ofMul.injective
  simp only [monomial, ofMul_mul, ofMul_toMul, Fin.sum_univ_six, expo, expo', Matrix.cons_val]
  have hq' : q 0 + q 1 + q 2 + q 3 = 1 := by rw [← hq, Fin.sum_univ_four]
  have hone : Additive.ofMul c = (q 0 + q 1 + q 2 + q 3) • Additive.ofMul c := by rw [hq', one_smul]
  rw [hone]
  linear_combination (norm := module) q 0 • g3 + q 1 • g1 + q 2 • g4 + q 3 • g6

/-- **The spider move preserves the modified partition function**, for every outside. -/
theorem modified_eq {V E : Type*} [DecidableEq V] [Fintype V] [Fintype E] [DecidableEq E]
    {ι : U →* Kˣ} (hι : Function.Injective ι) {q : Fin 4 → S} (hq : ∑ i, q i = 1)
    {u u' : Fin 6 → U} {y : Fin 4 → Kˣ} (h : Mutation (fun e => ι (u e)) (fun e => ι (u' e)) y)
    (O : Outside V E) (ω : Finset E → K) :
    modified ι piece (expo q) u O ω = modified ι piece' (expo' q) u' O ω := by
  obtain ⟨C, hC⟩ := (mutation_iff _ _ y).1 h
  have hM := monomial_eq hι hq hC
  have hP : partition piece (fun e => (ι (u e) : K)) O ω =
      C * partition piece' (fun e => (ι (u' e) : K)) O ω := by
    rw [partition_eq, partition_eq, mul_sum]
    exact sum_congr rfl fun D _ => by rw [hC]; ring
  rw [modified, modified, Units.mul_inv_eq_iff_eq_mul, hM, hP]
  linear_combination (-(C * partition piece' (fun e => (ι (u' e) : K)) O ω)) *
    (ι (monomial (expo' q) u')).inv_mul

/-- **Goncharov–Kenyon, Theorem 4.7**, over any commutative ring. For given edge weights on the two
graphs of a spider move, formula (39) for the face weights holds if and only if the modified partition
functions agree for every graph outside the piece and every weight on its partial covers. It is enough
to test six outsides, each with two edges.
Cited result: arxiv-1107.5588v2#theorem:4.7 -/
theorem spider_unique {ι : U →* Kˣ} (hι : Function.Injective ι) {q : Fin 4 → S} (hq : ∑ i, q i = 1)
    (u u' : Fin 6 → U) (y : Fin 4 → Kˣ) : List.TFAE [
      Mutation (fun e => ι (u e)) (fun e => ι (u' e)) y,
      ∀ (V E : Type) [DecidableEq V] [Fintype V] [Fintype E] [DecidableEq E] (O : Outside V E)
        (ω : Finset E → K),
        modified ι piece (expo q) u O ω = modified ι piece' (expo' q) u' O ω,
      ∀ i j, i ≠ j → modified ι piece (expo q) u (pendant i j) (fun _ => (1 : K)) =
        modified ι piece' (expo' q) u' (pendant i j) fun _ => 1] := by
  tfae_have 1 → 2 := fun h V E _ _ _ _ O ω => modified_eq hι hq h O ω
  tfae_have 2 → 3 := fun h i j _ => h _ _ _ _
  tfae_have 3 → 1 := fun h => by
    refine (mutation_iff _ _ y).2
      ⟨(ι (monomial (expo q) u) * (ι (monomial (expo' q) u'))⁻¹ : Kˣ), fun T => ?_⟩
    by_cases hT : ∃ i j : Fin 4, i ≠ j ∧ T = {i, j}ᶜ
    · obtain ⟨i, j, hij, rfl⟩ := hT
      have e := h i j hij
      rw [modified, modified, partition_pendant _ _ hij, partition_pendant _ _ hij,
        Units.mul_inv_eq_iff_eq_mul] at e
      rw [e]
      push_cast
      ring
    · have hT' : T ≠ {2, 3} ∧ T ≠ {1, 3} ∧ T ≠ {1, 2} ∧ T ≠ {0, 3} ∧ T ≠ {0, 2} ∧ T ≠ {0, 1} := by
        revert T; decide
      obtain ⟨t1, t2, t3, t4, t5, t6⟩ := hT'
      rw [inner_piece, inner_piece']
      simp [t1, t2, t3, t4, t5, t6]
  tfae_finish

end Modified

end MathlibExt.DimerSpider
