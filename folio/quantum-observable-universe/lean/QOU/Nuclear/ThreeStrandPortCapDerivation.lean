/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Powerset
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.Nuclear.ProductionBindingHypotheses
import QOU.Nuclear.NuclearBindingConjectures

/-!
# QOU.Nuclear.ThreeStrandPortCapDerivation — the port cap from strand placements

Attack on the two hypotheses of `QOU.Nuclear.ProductionBindingHypotheses`
(preregistration `computations/probes/port_cap_spectral_measure/PREREGISTRATION.md`).

## The port cap (`conj:three-strand-port-cap`)

A nucleon of degree `d` places its strand pairs on its `d` bonds. A *placement weight* is a
function `w : Finset (Fin d) → K` on sets of occupied bonds; the *occupancy* of bond `i` is the
total weight of the sets that contain `i`. Three premises, each a hypothesis below:

* **P1** one strand pair per bond (sets, not multisets);
* **P2** saturation: only sets of size `m = min(3, d)` carry weight;
* **P3** symmetry: `w` is invariant under permutations of the bonds.

Proved, over any commutative ring:

* `sum_occupancy_eq` (T1): under P1 + P2 alone, `Σ_i occ_i = m · Σ_S w S`. No symmetry is needed
  for the *bond-averaged* share to be `m/d`.
* `card_mul_occupancy_eq` (T2): under P1 + P2 + P3, `d · occ_i = m · Σ_S w S` for every bond.
* `occupancy_eq_cap3Strand`: over an ordered ring, with `d ≥ 1` a unit and total weight `1`,
  every bond's occupancy is `cap3Strand d = min(1, 3·d⁻¹)`.

So the production share is not a free formula: it is the per-bond occupancy of a saturated,
permutation-invariant placement of three strand pairs. The conjecture is reduced to P1–P3: the
premise class `SymmetricSaturatedStrandPlacement` (no instance) gives
`ThreeStrandPortCap` by `threeStrandPortCap_of_placement`, and `cap3Strand_placement` shows the
premises are satisfiable (uniform placement).

## The edge rule (no-go for the geometric mean)

A bond `uv` is used when both ends hold a strand pair there. For **any** joint placement with
nonnegative weights, the joint occupancy is at most each marginal (`joint_le_left`,
`joint_le_right`: the Fréchet upper bound). The geometric mean of two unequal shares is strictly
above the smaller one, so `√(c_u c_v)` is never a joint occupancy when `c_u ≠ c_v`
(`geomean_not_joint`). For independent ends the joint occupancy is the product `c_u · c_v`
(`joint_of_independent`). This is a statement about production's edge weight, not about the cap.

No measured value enters any proof. No fraction: shares are stated multiplied out (`d · occ = m`),
and `cap3Strand` uses `Ring.inverse`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ThreeStrandPortCapDerivation

open Finset QOU.Nuclear.CKMWebPortCapAndModeSum

section Placement

variable {K : Type*} [CommRing K] {d : ℕ}

/-- Occupancy of bond `i` under the placement weight `w`: the total weight of the sets of
occupied bonds that contain `i`. -/
def occupancy (w : Finset (Fin d) → K) (i : Fin d) : K :=
  ∑ S : Finset (Fin d), if i ∈ S then w S else 0

/-- Total weight of a placement. -/
def totalWeight (w : Finset (Fin d) → K) : K :=
  ∑ S : Finset (Fin d), w S

/-- **P2, saturation.** Only sets of exactly `m` occupied bonds carry weight. -/
def Saturated (w : Finset (Fin d) → K) (m : ℕ) : Prop :=
  ∀ S : Finset (Fin d), S.card ≠ m → w S = 0

/-- **P3, symmetry.** The placement weight is invariant under every permutation of the bonds. -/
def PermInvariant (w : Finset (Fin d) → K) : Prop :=
  ∀ (σ : Equiv.Perm (Fin d)) (S : Finset (Fin d)), w (S.map σ.toEmbedding) = w S

/-- Double counting: summing the occupancies counts each set once per element. -/
theorem sum_occupancy (w : Finset (Fin d) → K) :
    ∑ i, occupancy w i = ∑ S : Finset (Fin d), (S.card : K) * w S := by
  unfold occupancy
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul,
    Finset.filter_mem_eq_inter, Finset.univ_inter]

/-- **T1 (mean share).** Under saturation alone, the occupancies sum to `m` times the total
weight: the bond-averaged share is `m/d`, whatever the placement weights. -/
theorem sum_occupancy_eq {w : Finset (Fin d) → K} {m : ℕ} (hw : Saturated w m) :
    ∑ i, occupancy w i = (m : K) * totalWeight w := by
  rw [sum_occupancy, totalWeight, Finset.mul_sum]
  refine Finset.sum_congr rfl fun S _ => ?_
  by_cases h : S.card = m
  · rw [h]
  · rw [hw S h, mul_zero, mul_zero]

/-- Under symmetry, every bond has the same occupancy. -/
theorem occupancy_eq_of_permInvariant {w : Finset (Fin d) → K} (hw : PermInvariant w)
    (i j : Fin d) : occupancy w i = occupancy w j := by
  let σ : Equiv.Perm (Fin d) := Equiv.swap i j
  unfold occupancy
  rw [← Equiv.sum_comp (Equiv.finsetCongr σ)]
  refine Finset.sum_congr rfl fun S _ => ?_
  have hmap : (Equiv.finsetCongr σ) S = S.map σ.toEmbedding := rfl
  rw [hmap, hw σ S]
  have hmem : i ∈ S.map σ.toEmbedding ↔ j ∈ S := by
    rw [Finset.mem_map_equiv]
    simp [σ, Equiv.symm_swap]
  simp only [hmem]

/-- **T2 (per-bond share).** Under saturation and symmetry, `d · occ_i = m · total` for every
bond `i`. -/
theorem card_mul_occupancy_eq {w : Finset (Fin d) → K} {m : ℕ} (hs : Saturated w m)
    (hp : PermInvariant w) (i : Fin d) :
    (d : K) * occupancy w i = (m : K) * totalWeight w := by
  rw [← sum_occupancy_eq hs]
  have : ∑ j, occupancy w j = ∑ _j : Fin d, occupancy w i :=
    Finset.sum_congr rfl fun j _ => (occupancy_eq_of_permInvariant hp j i)
  rw [this, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]

end Placement

section Cap

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `cap3Strand d = 1` for a unit `0 < d ≤ 3`. -/
theorem cap3Strand_eq_one {d : K} (hu : IsUnit d) (hd0 : 0 < d) (hd : d ≤ 3) :
    cap3Strand d = 1 := by
  unfold cap3Strand
  rw [if_neg (not_le.mpr hd0)]
  exact min_eq_left (one_le_mul_inverse hu hd0 hd)

/-- **The port cap from strand placements.** A saturated (`m = min(3, d)`), permutation-
invariant placement of total weight `1` on `d ≥ 1` bonds (`d` a unit of `K`) gives every bond the
occupancy `cap3Strand d`. -/
theorem occupancy_eq_cap3Strand {d : ℕ} {w : Finset (Fin d) → K}
    (hs : Saturated w (min 3 d)) (hp : PermInvariant w) (htot : totalWeight w = 1)
    (hd : 1 ≤ d) (hu : IsUnit (d : K)) (i : Fin d) :
    occupancy w i = cap3Strand (d : K) := by
  have key := card_mul_occupancy_eq hs hp i
  rw [htot, mul_one] at key
  have hinv : (d : K) * Ring.inverse (d : K) = 1 := Ring.mul_inverse_cancel _ hu
  have hd0 : (0 : K) < d := by exact_mod_cast hd
  rcases le_total d 3 with h3 | h3
  · rw [min_eq_right h3] at key
    rw [cap3Strand_eq_one hu hd0 (by exact_mod_cast h3)]
    have : occupancy w i * ((d : K) * Ring.inverse (d : K)) = (d : K) * Ring.inverse (d : K) := by
      rw [← mul_assoc, mul_comm (occupancy w i), key]
    rwa [hinv, mul_one] at this
  · rw [min_eq_left h3] at key
    rw [QOU.Nuclear.NuclearBindingConjectures.cap3Strand_of_three_le hu (by exact_mod_cast h3)]
    have : occupancy w i * ((d : K) * Ring.inverse (d : K)) = 3 * Ring.inverse (d : K) := by
      rw [← mul_assoc, mul_comm (occupancy w i), key]; push_cast; ring
    rwa [hinv, mul_one] at this

end Cap

section EdgeRule

variable {K : Type*} [CommRing K] {d e : ℕ}

/-- Joint occupancy of the bond slot `i` at one end and `j` at the other, under a joint placement
weight `J` on pairs of occupied sets. -/
def jointOccupancy (J : Finset (Fin d) × Finset (Fin e) → K) (i : Fin d) (j : Fin e) : K :=
  ∑ p : Finset (Fin d) × Finset (Fin e), if i ∈ p.1 ∧ j ∈ p.2 then J p else 0

/-- Marginal placement weight at the first end. -/
def marginalLeft (J : Finset (Fin d) × Finset (Fin e) → K) (S : Finset (Fin d)) : K :=
  ∑ T : Finset (Fin e), J (S, T)

/-- Marginal placement weight at the second end. -/
def marginalRight (J : Finset (Fin d) × Finset (Fin e) → K) (T : Finset (Fin e)) : K :=
  ∑ S : Finset (Fin d), J (S, T)

/-- **Fréchet upper bound, left.** With nonnegative joint weights, the joint occupancy is at most
the first end's occupancy. -/
theorem joint_le_left [LinearOrder K] [IsStrictOrderedRing K] {J : Finset (Fin d) × Finset (Fin e) → K} (hJ : ∀ p, 0 ≤ J p)
    (i : Fin d) (j : Fin e) :
    jointOccupancy J i j ≤ occupancy (marginalLeft J) i := by
  unfold jointOccupancy occupancy marginalLeft
  rw [← Finset.univ_product_univ, Finset.sum_product]
  refine Finset.sum_le_sum fun S _ => ?_
  by_cases hi : i ∈ S
  · simp only [hi, true_and, if_true]
    exact Finset.sum_le_sum fun T _ => by split_ifs <;> simp [hJ]
  · simp [hi]

/-- **Fréchet upper bound, right.** -/
theorem joint_le_right [LinearOrder K] [IsStrictOrderedRing K] {J : Finset (Fin d) × Finset (Fin e) → K} (hJ : ∀ p, 0 ≤ J p)
    (i : Fin d) (j : Fin e) :
    jointOccupancy J i j ≤ occupancy (marginalRight J) j := by
  unfold jointOccupancy occupancy marginalRight
  rw [← Finset.univ_product_univ, Finset.sum_product, Finset.sum_comm]
  refine Finset.sum_le_sum fun T _ => ?_
  by_cases hj : j ∈ T
  · simp only [hj, and_true, if_true]
    exact Finset.sum_le_sum fun S _ => by split_ifs <;> simp [hJ]
  · simp [hj]

/-- **Independent ends give the product.** If `J (S, T) = u S · v T`, the joint occupancy is the
product of the two occupancies. -/
theorem joint_of_independent (u : Finset (Fin d) → K) (v : Finset (Fin e) → K)
    (i : Fin d) (j : Fin e) :
    jointOccupancy (fun p => u p.1 * v p.2) i j = occupancy u i * occupancy v j := by
  unfold jointOccupancy occupancy
  rw [← Finset.univ_product_univ, Finset.sum_product, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun S _ => Finset.sum_congr rfl fun T _ => ?_
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ T <;> simp [hi, hj]

/-- **No-go for the geometric-mean edge weight.** If the shares at the two ends differ
(`0 < a < b`) and `g ≥ 0` with `g² = a·b` is their geometric mean, then `g` is strictly above any
joint occupancy `p` that obeys the Fréchet bound `p ≤ a`. -/
theorem geomean_gt_frechet [LinearOrder K] [IsStrictOrderedRing K] {a b g p : K} (ha : 0 < a) (hab : a < b) (hg : 0 ≤ g)
    (hgg : g ^ 2 = a * b) (hp : p ≤ a) : p < g := by
  have : a < g := by
    by_contra h
    push_neg at h
    have : g ^ 2 ≤ a ^ 2 := pow_le_pow_left₀ hg h 2
    nlinarith
  linarith

/-- **The geometric mean is never a joint occupancy of unequal shares.** For any nonnegative
joint placement whose end occupancies are `a < b` (`0 < a`), the joint occupancy differs from the
geometric mean `√(a b)`. -/
theorem geomean_not_joint [LinearOrder K] [IsStrictOrderedRing K] {J : Finset (Fin d) × Finset (Fin e) → K} (hJ : ∀ p, 0 ≤ J p)
    (i : Fin d) (j : Fin e) {g : K} (hg : 0 ≤ g)
    (ha : 0 < occupancy (marginalLeft J) i)
    (hab : occupancy (marginalLeft J) i < occupancy (marginalRight J) j)
    (hgg : g ^ 2 = occupancy (marginalLeft J) i * occupancy (marginalRight J) j) :
    jointOccupancy J i j ≠ g :=
  (geomean_gt_frechet ha hab hg hgg (joint_le_left hJ i j)).ne

end EdgeRule

section Instance

open QOU.Nuclear.ProductionBindingHypotheses

/-- **Premises P1–P3 (no instance).** For every degree `d ≥ 1` the share `share d` is the
occupancy of a bond under a saturated (`min(3, d)` pairs, one per bond), permutation-invariant
placement of total weight `1`; a nucleon with no bond keeps the full share `1`. -/
class SymmetricSaturatedStrandPlacement (K : Type*) [CommRing K] (share : ℕ → K) : Prop where
  degree_unit : ∀ d : ℕ, 1 ≤ d → IsUnit (d : K)
  share_zero : share 0 = 1
  placement : ∀ d : ℕ, 1 ≤ d → ∃ w : Finset (Fin d) → K, Saturated w (min 3 d) ∧
    PermInvariant w ∧ totalWeight w = 1 ∧ ∀ i : Fin d, share d = occupancy w i

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The port cap is derived from P1–P3.** -/
instance threeStrandPortCap_of_placement (share : ℕ → K)
    [h : SymmetricSaturatedStrandPlacement K share] : ThreeStrandPortCap K share where
  share_eq d := by
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · rw [h.share_zero]; unfold cap3Strand; simp
    · obtain ⟨w, hs, hp, ht, hw⟩ := h.placement d hd
      have hu : IsUnit (d : K) := h.degree_unit d hd
      rw [hw ⟨0, hd⟩]
      exact occupancy_eq_cap3Strand hs hp ht hd hu ⟨0, hd⟩

/-- The uniform placement: every set of `m` bonds gets weight `1 / C(d, m)`. -/
noncomputable def uniformPlacement (d m : ℕ) : Finset (Fin d) → K :=
  fun S => if S.card = m then Ring.inverse ((d.choose m : ℕ) : K) else 0

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem uniformPlacement_saturated (d m : ℕ) : Saturated (uniformPlacement (K := K) d m) m :=
  fun S hS => by simp [uniformPlacement, hS]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem uniformPlacement_permInvariant (d m : ℕ) :
    PermInvariant (uniformPlacement (K := K) d m) :=
  fun σ S => by simp [uniformPlacement, Finset.card_map]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem uniformPlacement_total {d m : ℕ} (hc0 : IsUnit ((d.choose m : ℕ) : K)) :
    totalWeight (uniformPlacement (K := K) d m) = 1 := by
  unfold totalWeight uniformPlacement
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul]
  have hc : (Finset.univ.filter fun S : Finset (Fin d) => S.card = m).card = d.choose m := by
    rw [← Finset.powerset_univ, ← Finset.powersetCard_eq_filter, Finset.card_powersetCard,
      Finset.card_univ, Fintype.card_fin]
  rw [hc]
  exact Ring.mul_inverse_cancel _ hc0

/-- **The premises are satisfiable**: when every positive natural is a unit of `K`, the share
`cap3Strand` itself, realised by the uniform placement, satisfies P1–P3. So
`SymmetricSaturatedStrandPlacement` is not vacuous. -/
theorem cap3Strand_placement (hunit : ∀ n : ℕ, 1 ≤ n → IsUnit (n : K)) :
    SymmetricSaturatedStrandPlacement K (fun d : ℕ => cap3Strand (d : K)) where
  degree_unit := hunit
  share_zero := by unfold cap3Strand; simp
  placement d hd := by
    have hc0 : IsUnit ((d.choose (min 3 d) : ℕ) : K) :=
      hunit _ (Nat.choose_pos (min_le_right 3 d))
    refine ⟨uniformPlacement d (min 3 d), uniformPlacement_saturated d _,
      uniformPlacement_permInvariant d _, uniformPlacement_total hc0, fun i => ?_⟩
    exact (occupancy_eq_cap3Strand (uniformPlacement_saturated d _)
      (uniformPlacement_permInvariant d _) (uniformPlacement_total hc0) hd (hunit d hd) i).symm

end Instance

section Premises

/-! ### Where P1–P3 come from

**P1 from the density web and `K₄` saturation.** A nucleon's density operator is a `(3, 3)`-web
with `6` ports (`ckm_ket_vs_density_port_cap`, proved). If every bond uses `p` ports at each end
and `⁴He = K₄` uses all six ports of each nucleon (degree `3`), then `3p = 6`, so `p = 2`: a bond
uses one strand pair, and a nucleon has `6/2 = 3` pairs to place (`bond_uses_one_pair`). The
`K₄` saturation is the corpus reading of `⁴He`; with it P1 is forced, and W6 (`p = 1`) is
excluded.

**P2 from energy minimisation.** Each placed pair binds with energy `−c`, `c > 0`, the same on
every bond. An admissible placement is a set of at most `3` bonds (three pairs, one per bond).
The placements of least energy are exactly those of size `min(3, d)` (`groundState_iff`).
Minimising energy is an owner-sanctioned selection rule (ruling 2026-11-22).

**P3 from bond-independent energy.** If the placement weight depends on a placement only
through its energy, and the energy only through the number of pairs placed, the weight is
invariant under every permutation of the bonds (`permInvariant_of_card`).

Together: a placement weight that is a function of energy, supported on the ground states, is
saturated and symmetric (`groundStatePlacement_saturated`, `groundStatePlacement_permInvariant`).
-/

open QOU.Nuclear.CKMWebPortCapAndModeSum

/-- **P1.** With the `6`-port density web (proved) and `K₄` using every port of each of its
degree-`3` nucleons, a bond uses `2` ports (one strand pair) and each nucleon has `3` pairs. -/
theorem bond_uses_one_pair (p : ℕ) (hsat : 3 * p = baryonDensityWeb.totalPorts) :
    p = 2 ∧ baryonDensityWeb.totalPorts / p = 3 := by
  have h6 : baryonDensityWeb.totalPorts = 6 := (ckm_ket_vs_density_port_cap 0).2.1
  rw [h6] at hsat ⊢
  have : p = 2 := by omega
  subst this
  exact ⟨rfl, rfl⟩

variable {K : Type*} [CommRing K] {d : ℕ}

omit [CommRing K] in
/-- A weight that depends on a set of bonds only through its size is permutation invariant. -/
theorem permInvariant_of_card (f : ℕ → K) :
    PermInvariant (fun S : Finset (Fin d) => f S.card) :=
  fun σ S => by simp [Finset.card_map]

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- Energy of a placement: each placed pair binds with `−c`. -/
def placementEnergy (c : K) (S : Finset (Fin d)) : K := -(c * S.card)

/-- Admissible placements: at most three pairs, one per bond. -/
def Admissible (S : Finset (Fin d)) : Prop := S.card ≤ 3

/-- A ground state: admissible, and of energy at most that of every admissible placement. -/
def GroundState (c : K) (S : Finset (Fin d)) : Prop :=
  Admissible S ∧ ∀ T : Finset (Fin d), Admissible T → placementEnergy c S ≤ placementEnergy c T

/-- **P2.** For `c > 0` the ground states are exactly the placements of `min(3, d)` pairs. -/
theorem groundState_iff {c : K} (hc : 0 < c) (S : Finset (Fin d)) :
    GroundState c S ↔ S.card = min 3 d := by
  have hle : S.card ≤ d := by simpa using Finset.card_le_univ S
  -- an admissible set of the maximal size exists
  obtain ⟨T, hT⟩ : ∃ T : Finset (Fin d), T.card = min 3 d :=
    Finset.exists_subset_card_eq (s := Finset.univ) (by simp) |>.imp fun _ h => h.2
  unfold GroundState Admissible placementEnergy
  constructor
  · rintro ⟨hS3, hmin⟩
    have h := hmin T (by rw [hT]; exact min_le_left _ _)
    rw [hT] at h
    have hcast : ((min 3 d : ℕ) : K) ≤ (S.card : K) := by
      by_contra hn; push_neg at hn; nlinarith
    have : min 3 d ≤ S.card := by exact_mod_cast hcast
    exact le_antisymm (le_min hS3 hle) this
  · intro h
    refine ⟨by rw [h]; exact min_le_left _ _, fun U hU => ?_⟩
    have hUd : U.card ≤ d := by simpa using Finset.card_le_univ U
    have : U.card ≤ S.card := by rw [h]; exact le_min hU hUd
    have hcast : (U.card : K) ≤ (S.card : K) := by exact_mod_cast this
    nlinarith

/-- A placement weight that depends on the energy only, supported on ground states. -/
noncomputable def groundStatePlacement (c : K) (g : K → K) : Finset (Fin d) → K :=
  fun S => if S.card = min 3 d then g (placementEnergy c S) else 0

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **P2 for the ground-state weight.** -/
theorem groundStatePlacement_saturated (c : K) (g : K → K) :
    Saturated (groundStatePlacement (d := d) c g) (min 3 d) :=
  fun S hS => by simp [groundStatePlacement, hS]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **P3 for the ground-state weight.** -/
theorem groundStatePlacement_permInvariant (c : K) (g : K → K) :
    PermInvariant (groundStatePlacement (d := d) c g) :=
  fun σ S => by simp [groundStatePlacement, placementEnergy, Finset.card_map]

end Premises

section GroundStateCap

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The port cap from energy minimisation.** For any weight that depends on a placement only
through its energy and is supported on the ground states (bond-independent pair energy `c > 0`),
normalised to total weight `1`, every bond of a degree-`d ≥ 1` nucleon (`d` a unit of `K`) has occupancy
`cap3Strand d = min(1, 3·d⁻¹)`. -/
theorem groundState_occupancy_eq_cap3Strand {d : ℕ} (c : K) (g : K → K)
    (htot : totalWeight (groundStatePlacement (d := d) c g) = 1) (hd : 1 ≤ d)
    (hu : IsUnit (d : K)) (i : Fin d) :
    occupancy (groundStatePlacement (d := d) c g) i = cap3Strand (d : K) :=
  occupancy_eq_cap3Strand (groundStatePlacement_saturated c g)
    (groundStatePlacement_permInvariant c g) htot hd hu i

end GroundStateCap

end QOU.Nuclear.ThreeStrandPortCapDerivation
