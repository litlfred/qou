/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.ThreeStrandPortCapDerivation

/-!
# QOU.Nuclear.PortCapRestated — restatements of `conj:three-strand-port-cap` that can be proved

Companion to the proposal `docs/audits/2026-12-15-port-cap-restatement.md`. The conjecture has two
clauses: a per-bond share `min(1, 3/d)` and a geometric-mean edge rule. The per-bond clause needs
premise P3 (permutation invariance), which fails on bonds of unequal energy (audit 2026-12-13 §2)
and under the pivotal Hecke weights (`QOU.Nuclear.QuantumPortPlacement`). The edge rule is not a
joint occupancy (`ThreeStrandPortCapDerivation.geomean_not_joint`). This file proves what survives.

## (a) Total share, P1 + P2 only

* `sum_occupancy_eq_min`: a saturated placement of total weight `1` has occupancies summing to
  `min(3, d)`, for any weights (no symmetry).
* `occupancy_nonneg`, `occupancy_le_totalWeight`: with nonnegative weights each bond's share lies
  in `[0, 1]`.
* `weightedGroundState_card`, `weightedGroundPlacement_saturated`: with bond energies `c i > 0`
  that may all differ (the channel-weighted case where P3 fails), every ground state has
  `min(3, d)` pairs, so P2 holds and the total share is `min(3, d)`. `exists_weightedGroundState`
  shows ground states exist. `weightedGroundState_mem_of_lt`: a ground state that uses a bond also
  uses every strictly stronger bond, so P3 is broken in the direction of the stronger bonds.
* `SaturatedStrandPlacement` (premise class for the restated conjecture, no symmetry), with the
  consequences `total_share_eq`, `share_nonneg`, `share_le_one`, `total_share_le_three`,
  `share_eq_one_of_le_three` (degree `≤ 3` gives every bond full weight, no P3), and the
  non-vacuity witness `pointShare_saturatedStrandPlacement` (one fixed set of bonds, weight `1`).
* `natCast_mul_cap3Strand`, `total_share_of_threeStrandPortCap`: the old conjecture implies the
  restated one (`d · min(1, 3/d) = min(3, d)`), so (a) is a strict weakening.
* `pointShare_not_uniform`: (a) does not give the per-bond share: at every `d ≥ 4` the witness
  gives one bond share `1` and another share `0`.

## (c) Per-bond share needs only equal occupancies

* `occupancy_eq_cap3Strand_iff_equal`: under P1 + P2 with total weight `1`, every bond has share
  `min(1, 3/d)` exactly when all bonds have equal occupancy. Permutation invariance is one
  sufficient condition (`occupancy_eq_of_permInvariant`, already proved), not a necessary one.

## (b) Edge rule: the Fréchet interval

* `joint_le_min`: the joint occupancy of a bond is at most `min(c_u, c_v)`.
* `joint_ge_frechet_lower`: it is at least `c_u + c_v − 1` (total weight `1`, nonnegative).
* `mul_mem_frechet`: the product `c_u · c_v` (independent ends) lies in that interval.
* `mul_le_min_le_geomean`: `c_u c_v ≤ min(c_u, c_v) ≤ √(c_u c_v)`, so both replacements lower the
  edge weight relative to the geometric mean.
* `pointJoint_eq_min`: the upper bound is attained when both ends place deterministically.

Not proved here: that the Fréchet upper bound is attained for arbitrary marginal placements (the
comonotone coupling), and any statement about which joint placement nature selects.

Ring-first: an ordered commutative ring throughout, no division; the only inverse is the existing
`Ring.inverse` inside `cap3Strand`. No measured value enters any proof. Every proof is complete; no new axiom.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PortCapRestated

open Finset QOU.Nuclear.CKMWebPortCapAndModeSum QOU.Nuclear.ThreeStrandPortCapDerivation
open QOU.Nuclear.ProductionBindingHypotheses

/-! ## (a) Total share from P1 + P2 -/

section TotalShare

variable {K : Type*} [CommRing K] {d : ℕ}

/-- **Total share.** A saturated placement (`min(3, d)` pairs, one per bond) of total weight `1`
hands out total share `min(3, d)`, whatever the weights. No symmetry premise. -/
theorem sum_occupancy_eq_min {w : Finset (Fin d) → K} (hs : Saturated w (min 3 d))
    (ht : totalWeight w = 1) : ∑ i, occupancy w i = ((min 3 d : ℕ) : K) := by
  rw [sum_occupancy_eq hs, ht, mul_one]

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- With nonnegative weights, every share is nonnegative. -/
theorem occupancy_nonneg {w : Finset (Fin d) → K} (hw : ∀ S, 0 ≤ w S) (i : Fin d) :
    0 ≤ occupancy w i :=
  Finset.sum_nonneg fun S _ => by split_ifs <;> simp [hw]

/-- **P1 bounds each share by the total.** One pair per bond: a bond is occupied at most once in
each placement, so its occupancy is at most the total weight. -/
theorem occupancy_le_totalWeight {w : Finset (Fin d) → K} (hw : ∀ S, 0 ≤ w S) (i : Fin d) :
    occupancy w i ≤ totalWeight w :=
  Finset.sum_le_sum fun S _ => by split_ifs <;> simp [hw]

end TotalShare

/-! ### P2 with bond-dependent energies -/

section WeightedGround

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {d : ℕ}

/-- Energy of a placement when bond `i` binds with its own energy `−c i`. -/
def weightedEnergy (c : Fin d → K) (S : Finset (Fin d)) : K := -∑ i ∈ S, c i

/-- A ground state for bond-dependent energies: at most three pairs, and energy at most that of
every such placement. -/
def WeightedGroundState (c : Fin d → K) (S : Finset (Fin d)) : Prop :=
  S.card ≤ 3 ∧ ∀ T : Finset (Fin d), T.card ≤ 3 → weightedEnergy c S ≤ weightedEnergy c T

/-- Being a ground state is decidable: finitely many placements, and a decidable order. -/
instance (c : Fin d → K) (S : Finset (Fin d)) : Decidable (WeightedGroundState c S) := by
  unfold WeightedGroundState; infer_instance

/-- **P2 survives unequal bond energies.** If every bond energy is positive (`c i > 0`), every
ground state places `min(3, d)` pairs. -/
theorem weightedGroundState_card {c : Fin d → K} (hc : ∀ i, 0 < c i) {S : Finset (Fin d)}
    (h : WeightedGroundState c S) : S.card = min 3 d := by
  have hSd : S.card ≤ d := by simpa using Finset.card_le_univ S
  refine le_antisymm (le_min h.1 hSd) ?_
  by_contra hlt
  push_neg at hlt
  have hlt3 : S.card < 3 := lt_of_lt_of_le hlt (min_le_left _ _)
  have hltd : S.card < d := lt_of_lt_of_le hlt (min_le_right _ _)
  obtain ⟨j, hj⟩ : ∃ j, j ∉ S := by
    by_contra hall
    push_neg at hall
    have : S = Finset.univ := Finset.eq_univ_of_forall hall
    rw [this, Finset.card_univ, Fintype.card_fin] at hltd
    exact lt_irrefl _ hltd
  have hT : (insert j S).card ≤ 3 := by rw [Finset.card_insert_of_notMem hj]; omega
  have hle := h.2 _ hT
  unfold weightedEnergy at hle
  rw [Finset.sum_insert hj] at hle
  have := hc j
  linarith

omit [IsStrictOrderedRing K] in
/-- Ground states exist: the empty placement is admissible, and there are finitely many. -/
theorem exists_weightedGroundState (c : Fin d → K) : ∃ S, WeightedGroundState c S := by
  have hne : (Finset.univ.filter fun T : Finset (Fin d) => T.card ≤ 3).Nonempty :=
    ⟨∅, by simp⟩
  obtain ⟨S, hS, hmin⟩ := Finset.exists_min_image _ (weightedEnergy c) hne
  refine ⟨S, (Finset.mem_filter.mp hS).2, fun T hT => hmin T ?_⟩
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hT⟩

/-- **P3 fails towards the stronger bonds.** If a ground state uses bond `i` and bond `j` binds
strictly more strongly (`c i < c j`), it uses `j` too. -/
theorem weightedGroundState_mem_of_lt {c : Fin d → K} {S : Finset (Fin d)}
    (h : WeightedGroundState c S) {i j : Fin d} (hi : i ∈ S) (hij : c i < c j) : j ∈ S := by
  by_contra hj
  have hjS : j ∉ S.erase i := fun hm => hj (Finset.mem_of_mem_erase hm)
  have hcard : (insert j (S.erase i)).card ≤ 3 := by
    rw [Finset.card_insert_of_notMem hjS, Finset.card_erase_of_mem hi]
    have := h.1
    have : 1 ≤ S.card := Finset.card_pos.mpr ⟨i, hi⟩
    omega
  have hle := h.2 _ hcard
  unfold weightedEnergy at hle
  rw [Finset.sum_insert hjS, ← Finset.add_sum_erase S c hi] at *
  linarith

/-- A placement weight `g` restricted to the ground states of the bond energies `c`. Being a
ground state is decided over the finite set of placements, so no choice is used. -/
def weightedGroundPlacement (c : Fin d → K) (g : Finset (Fin d) → K) :
    Finset (Fin d) → K :=
  fun S => if WeightedGroundState c S then g S else 0

/-- **P2 for every ground-state weight**, with bond-dependent positive energies. -/
theorem weightedGroundPlacement_saturated {c : Fin d → K} (hc : ∀ i, 0 < c i)
    (g : Finset (Fin d) → K) : Saturated (weightedGroundPlacement c g) (min 3 d) := by
  intro S hS
  unfold weightedGroundPlacement
  rw [if_neg (fun h => hS (weightedGroundState_card hc h))]

/-- **Total share with channel-weighted bonds.** Any normalised weight on the ground states of
positive bond energies `c` (which may all differ) hands out total share `min(3, d)`. -/
theorem weightedGround_total_share {c : Fin d → K} (hc : ∀ i, 0 < c i)
    (g : Finset (Fin d) → K) (ht : totalWeight (weightedGroundPlacement c g) = 1) :
    ∑ i, occupancy (weightedGroundPlacement c g) i = ((min 3 d : ℕ) : K) :=
  sum_occupancy_eq_min (weightedGroundPlacement_saturated hc g) ht

end WeightedGround

/-! ### The restated conjecture (a) as a premise class -/

section RestatedClass

/-- **Restated port cap (a), premises.** For every degree `d`, the shares `share d i` of the
bonds `i` are the occupancies of a saturated placement (`min(3, d)` pairs, one per bond) with
nonnegative weights of total `1`. No symmetry between bonds is assumed: the weights may be
classical, channel-weighted, or pivotal. -/
class SaturatedStrandPlacement (K : Type*) [CommRing K] [LinearOrder K]
    (share : (d : ℕ) → Fin d → K) : Prop where
  placement : ∀ d : ℕ, ∃ w : Finset (Fin d) → K, (∀ S, 0 ≤ w S) ∧ Saturated w (min 3 d) ∧
    totalWeight w = 1 ∧ ∀ i : Fin d, share d i = occupancy w i

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {share : (d : ℕ) → Fin d → K}

omit [IsStrictOrderedRing K] in
/-- **Restated port cap (a).** A nucleon of degree `d` hands out total share `min(3, d)`. -/
theorem total_share_eq [h : SaturatedStrandPlacement K share] (d : ℕ) :
    ∑ i, share d i = ((min 3 d : ℕ) : K) := by
  obtain ⟨w, _, hs, ht, hw⟩ := h.placement d
  simp only [hw]
  exact sum_occupancy_eq_min hs ht

theorem share_nonneg [h : SaturatedStrandPlacement K share] (d : ℕ) (i : Fin d) :
    0 ≤ share d i := by
  obtain ⟨w, hw0, _, _, hw⟩ := h.placement d
  rw [hw]; exact occupancy_nonneg hw0 i

/-- Every bond gets at most its full weight. -/
theorem share_le_one [h : SaturatedStrandPlacement K share] (d : ℕ) (i : Fin d) :
    share d i ≤ 1 := by
  obtain ⟨w, hw0, _, ht, hw⟩ := h.placement d
  rw [hw, ← ht]; exact occupancy_le_totalWeight hw0 i

/-- The total share a nucleon hands out is at most three bonds' worth. -/
theorem total_share_le_three [SaturatedStrandPlacement K share] (d : ℕ) :
    ∑ i, share d i ≤ 3 := by
  rw [total_share_eq]
  exact_mod_cast min_le_left 3 d

/-- **Full weight at low degree, without P3.** Under (a), a nucleon with at most three bonds
gives every bond share `1`: the shares are at most `1` and sum to `d`. -/
theorem share_eq_one_of_le_three [h : SaturatedStrandPlacement K share] {d : ℕ} (hd : d ≤ 3)
    (i : Fin d) : share d i = 1 := by
  have hsum := total_share_eq (share := share) d
  rw [min_eq_right hd] at hsum
  have hzero : ∑ j, (1 - share d j) = 0 := by
    rw [Finset.sum_sub_distrib, hsum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one, sub_self]
  have := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => sub_nonneg.mpr (share_le_one d j)).mp
    hzero i (Finset.mem_univ _)
  linarith

/-- `d · min(1, 3/d) = min(3, d)` for a unit degree (and trivially at `d = 0`). -/
theorem natCast_mul_cap3Strand {d : ℕ} (hu : 1 ≤ d → IsUnit (d : K)) :
    (d : K) * cap3Strand (d : K) = ((min 3 d : ℕ) : K) := by
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · simp
  · have hu' := hu hd
    have hd0 : (0 : K) < d := by exact_mod_cast hd
    rcases le_total d 3 with h3 | h3
    · rw [min_eq_right h3, cap3Strand_eq_one hu' hd0 (by exact_mod_cast h3), mul_one]
    · rw [min_eq_left h3,
        QOU.Nuclear.NuclearBindingConjectures.cap3Strand_of_three_le hu' (by exact_mod_cast h3),
        mul_left_comm, Ring.mul_inverse_cancel _ hu', mul_one]
      norm_num

/-- **The old conjecture implies the restated one.** Under `ThreeStrandPortCap` (uniform share
`min(1, 3/d)` on each of `d` bonds) the total share is `min(3, d)`. -/
theorem total_share_of_threeStrandPortCap {s : ℕ → K} [h : ThreeStrandPortCap K s] {d : ℕ}
    (hu : 1 ≤ d → IsUnit (d : K)) :
    ∑ _i : Fin d, s d = ((min 3 d : ℕ) : K) := by
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, h.share_eq d]
  exact natCast_mul_cap3Strand hu

/-- A fixed set of `min(3, d)` bonds: the first `min(3, d)` of them. Explicit, no choice. -/
def seed (d : ℕ) : Finset (Fin d) :=
  (Finset.range (min 3 d)).attachFin fun m hm => by
    rw [Finset.mem_range] at hm; exact lt_of_lt_of_le hm (min_le_right 3 d)

theorem seed_card (d : ℕ) : (seed d).card = min 3 d := by
  rw [seed, Finset.card_attachFin, Finset.card_range]

/-- The deterministic placement on the seed: weight `1` on `seed d`, `0` elsewhere. -/
def pointPlacement (d : ℕ) : Finset (Fin d) → K :=
  fun S => if S = seed d then 1 else 0

/-- Its shares: `1` on the seed bonds, `0` on the others. -/
def pointShare (d : ℕ) (i : Fin d) : K := if i ∈ seed d then 1 else 0

theorem occupancy_pointPlacement (d : ℕ) (i : Fin d) :
    occupancy (pointPlacement (K := K) d) i = pointShare d i := by
  unfold occupancy pointPlacement pointShare
  by_cases hi : i ∈ seed d
  · rw [if_pos hi, Finset.sum_eq_single (seed d)]
    · simp [hi]
    · intro S _ hS; simp [hS]
    · simp
  · rw [if_neg hi]
    refine Finset.sum_eq_zero fun S _ => ?_
    by_cases hS : S = seed d
    · subst hS; simp [hi]
    · simp [hS]

/-- **Non-vacuity of (a).** The deterministic placement on a fixed set of `min(3, d)` bonds
satisfies the premises; it is not permutation invariant once `d ≥ 4`. -/
theorem pointShare_saturatedStrandPlacement :
    SaturatedStrandPlacement K (fun d i => pointShare d i) where
  placement d := by
    refine ⟨pointPlacement d, fun S => ?_, fun S hS => ?_, ?_, fun i => ?_⟩
    · unfold pointPlacement; split_ifs <;> norm_num
    · unfold pointPlacement
      rw [if_neg (fun h : S = seed d => hS (h ▸ seed_card d))]
    · unfold totalWeight pointPlacement
      rw [Finset.sum_ite_eq' Finset.univ (seed d) (fun _ => (1 : K))]
      simp
    · exact (occupancy_pointPlacement d i).symm

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **(a) does not fix the per-bond share.** For `d ≥ 4` the witness gives one bond share `1`
and another share `0`; so P1 + P2 alone do not give the uniform `min(1, 3/d)`. -/
theorem pointShare_not_uniform {d : ℕ} (hd : 4 ≤ d) :
    ∃ i j : Fin d, pointShare (K := K) d i = 1 ∧ pointShare (K := K) d j = 0 := by
  have hc : (seed d).card = 3 := by rw [seed_card]; omega
  obtain ⟨i, hi⟩ : (seed d).Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨j, hj⟩ : ∃ j, j ∉ seed d := by
    by_contra hall
    push_neg at hall
    have : seed d = Finset.univ := Finset.eq_univ_of_forall hall
    rw [this, Finset.card_univ, Fintype.card_fin] at hc
    omega
  exact ⟨i, j, by simp [pointShare, hi], by simp [pointShare, hj]⟩

end RestatedClass

/-! ## (c) The per-bond share needs only equal occupancies -/

section EqualShare

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {d : ℕ}

/-- **Uniform share iff equal occupancies.** Under P1 + P2 with total weight `1` on `d`
bonds (`d` a unit), every bond has share `min(1, 3/d)` exactly when all bonds have equal
occupancy. P3 is one way to get equal occupancies, not the only one. -/
theorem occupancy_eq_cap3Strand_iff_equal {w : Finset (Fin d) → K}
    (hs : Saturated w (min 3 d)) (ht : totalWeight w = 1) (hu : IsUnit (d : K)) :
    (∀ i, occupancy w i = cap3Strand (d : K)) ↔ ∀ i j, occupancy w i = occupancy w j := by
  constructor
  · intro h i j; rw [h i, h j]
  · intro h i
    have hsum := sum_occupancy_eq_min hs ht
    have hconst : ∑ j, occupancy w j = (d : K) * occupancy w i := by
      rw [Finset.sum_congr rfl fun j _ => h j i, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul]
    apply hu.mul_left_cancel
    rw [← hconst, hsum, natCast_mul_cap3Strand fun _ => hu]

end EqualShare

/-! ## (b) The edge rule: Fréchet interval -/

section EdgeRule

variable {K : Type*} [CommRing K] {d e : ℕ}

/-- The first end's occupancy, written as a sum over joint placements. -/
theorem occupancy_marginalLeft (J : Finset (Fin d) × Finset (Fin e) → K) (i : Fin d) :
    occupancy (marginalLeft J) i = ∑ p, if i ∈ p.1 then J p else 0 := by
  unfold occupancy marginalLeft
  rw [← Finset.univ_product_univ, Finset.sum_product]
  refine Finset.sum_congr rfl fun S _ => ?_
  by_cases hi : i ∈ S <;> simp [hi]

/-- The second end's occupancy, written as a sum over joint placements. -/
theorem occupancy_marginalRight (J : Finset (Fin d) × Finset (Fin e) → K) (j : Fin e) :
    occupancy (marginalRight J) j = ∑ p, if j ∈ p.2 then J p else 0 := by
  unfold occupancy marginalRight
  rw [← Finset.univ_product_univ, Finset.sum_product_right]
  refine Finset.sum_congr rfl fun T _ => ?_
  by_cases hj : j ∈ T <;> simp [hj]

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **Fréchet upper bound.** The joint occupancy is at most the smaller end share. -/
theorem joint_le_min {J : Finset (Fin d) × Finset (Fin e) → K} (hJ : ∀ p, 0 ≤ J p)
    (i : Fin d) (j : Fin e) :
    jointOccupancy J i j ≤ min (occupancy (marginalLeft J) i) (occupancy (marginalRight J) j) :=
  le_min (joint_le_left hJ i j) (joint_le_right hJ i j)

/-- **Fréchet lower bound.** The joint occupancy is at least `c_u + c_v − total`. -/
theorem joint_ge_frechet_lower {J : Finset (Fin d) × Finset (Fin e) → K} (hJ : ∀ p, 0 ≤ J p)
    (i : Fin d) (j : Fin e) :
    occupancy (marginalLeft J) i + occupancy (marginalRight J) j - ∑ p, J p ≤
      jointOccupancy J i j := by
  rw [occupancy_marginalLeft, occupancy_marginalRight, ← sub_nonneg]
  unfold jointOccupancy
  rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_nonneg fun p _ => ?_
  have := hJ p
  by_cases h1 : i ∈ p.1 <;> by_cases h2 : j ∈ p.2 <;> simp [h1, h2, this]

/-- The product of two shares in `[0, 1]` lies in the Fréchet interval: independence is a joint
placement consistent with both bounds. -/
theorem mul_mem_frechet {a b : K} (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb0 : 0 ≤ b) (hb1 : b ≤ 1) :
    a + b - 1 ≤ a * b ∧ a * b ≤ min a b := by
  refine ⟨by nlinarith, le_min (by nlinarith) (by nlinarith)⟩

/-- **Ordering of the three edge rules.** For shares in `[0, 1]` and their geometric mean `g`
(`g ≥ 0`, `g² = a b`): product `≤` smaller share `≤` geometric mean. -/
theorem mul_le_min_le_geomean {a b g : K} (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb0 : 0 ≤ b)
    (hb1 : b ≤ 1) (hg : 0 ≤ g) (hgg : g ^ 2 = a * b) :
    a * b ≤ min a b ∧ min a b ≤ g := by
  refine ⟨(mul_mem_frechet ha0 ha1 hb0 hb1).2, ?_⟩
  have hm0 : 0 ≤ min a b := le_min ha0 hb0
  have hmm : min a b * min a b ≤ a * b :=
    mul_le_mul (min_le_left _ _) (min_le_right _ _) hm0 ha0
  by_contra hlt
  push_neg at hlt
  nlinarith

/-- **The upper bound is attained by deterministic ends.** If both ends place deterministically
(`J` is `1` at one pair `(S₀, T₀)`), the joint occupancy is the smaller end share. -/
theorem pointJoint_eq_min (S₀ : Finset (Fin d)) (T₀ : Finset (Fin e)) (i : Fin d) (j : Fin e) :
    let J : Finset (Fin d) × Finset (Fin e) → K := fun p => if p = (S₀, T₀) then 1 else 0
    jointOccupancy J i j = min (occupancy (marginalLeft J) i) (occupancy (marginalRight J) j) := by
  intro J
  have hjoint : jointOccupancy J i j = if i ∈ S₀ ∧ j ∈ T₀ then 1 else 0 := by
    unfold jointOccupancy
    rw [Finset.sum_eq_single (S₀, T₀)]
    · simp [J]
    · intro p _ hp; simp [J, hp]
    · simp
  have hl : occupancy (marginalLeft J) i = if i ∈ S₀ then 1 else 0 := by
    rw [occupancy_marginalLeft, Finset.sum_eq_single (S₀, T₀)]
    · simp [J]
    · intro p _ hp; simp [J, hp]
    · simp
  have hr : occupancy (marginalRight J) j = if j ∈ T₀ then 1 else 0 := by
    rw [occupancy_marginalRight, Finset.sum_eq_single (S₀, T₀)]
    · simp [J]
    · intro p _ hp; simp [J, hp]
    · simp
  rw [hjoint, hl, hr]
  by_cases h1 : i ∈ S₀ <;> by_cases h2 : j ∈ T₀ <;> simp [h1, h2]

end EdgeRule

end QOU.Nuclear.PortCapRestated
