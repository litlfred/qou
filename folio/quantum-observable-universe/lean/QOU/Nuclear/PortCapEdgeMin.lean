/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.PortCapRestated

/-!
# QOU.Nuclear.PortCapEdgeMin — the edge weight `min(c_u, c_v)` is attained

`conj:three-strand-port-cap` leaves the edge rule open: a bond `uv` is used when both ends hold a
pair on it, and under any joint placement that joint weight lies in the Fréchet interval
`[c_u + c_v − 1, min(c_u, c_v)]` (`PortCapRestated.joint_le_min`,
`PortCapRestated.joint_ge_frechet_lower`). This file proves that the upper end is reached for
**any** two marginal placements, not only deterministic ones: the Fréchet upper bound is sharp.

The joint placement is the comonotone coupling of the two events "end `u` puts a pair on slot `i`"
and "end `v` puts a pair on slot `j`" (Fréchet 1951; Nelsen, *An Introduction to Copulas*, 2006,
§2.5). With `a = c_u ≤ b = c_v`, it weights `(S, T)` by `u S · v T` times

| | `j ∈ T` | `j ∉ T` |
|---|---|---|
| `i ∈ S` | `1 − a` | `0` |
| `i ∉ S` | `b − a` | `b` |

which has total `D = b(1 − a)`, marginals `D · u` and `D · v`, and joint occupancy `D · a`. Stated
with the scale `D` kept, so there is no division (ring-first); over a field one divides by `D`.

* `sum_mul_ite`: `Σ_T v T · (if j ∈ T then c₁ else c₂) = c₂ · total + (c₁ − c₂) · occ`.
* `comonotone_*`: the coupling for `a ≤ b`: nonnegative, its marginals, its joint occupancy.
* `swapJoint_*`: exchanging the two ends.
* `exists_joint_eq_min`: for nonnegative placements of total `1` at both ends there are `D > 0`
  and a nonnegative joint weight with marginals `D · u`, `D · v` and joint occupancy
  `D · min(c_u, c_v)`. When `D = b(1 − a)` vanishes (`b = 0` or `a = 1`) the product of the two
  placements already reaches the minimum, with `D = 1`.
* `frechet_upper_sharp`: so `min(c_u, c_v)` is the largest joint weight, and it is attained.

What this does not say: which joint placement the strand dynamics selects. The rule
`min(c_u, c_v)` is consistent with a joint placement for every pair of nucleons; so is the
product `c_u · c_v` (`ThreeStrandPortCapDerivation.joint_of_independent`).

Ring-first: an ordered commutative ring, no division, no inverse, no choice of witness. No
measured value enters any proof. No `sorry`, no new axiom.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PortCapEdgeMin

open Finset QOU.Nuclear.ThreeStrandPortCapDerivation QOU.Nuclear.PortCapRestated

variable {K : Type*} [CommRing K] {d e : ℕ}

/-- Summing a placement against a weight that depends only on whether slot `j` is occupied. -/
theorem sum_mul_ite (v : Finset (Fin e) → K) (j : Fin e) (c₁ c₂ : K) :
    ∑ T, v T * (if j ∈ T then c₁ else c₂) =
      c₂ * totalWeight v + (c₁ - c₂) * occupancy v j := by
  unfold totalWeight occupancy
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun T _ => ?_
  split_ifs <;> ring

/-- The product placement: the two ends place independently. -/
def productJoint (u : Finset (Fin d) → K) (v : Finset (Fin e) → K) :
    Finset (Fin d) × Finset (Fin e) → K :=
  fun p => u p.1 * v p.2

theorem productJoint_marginalLeft (u : Finset (Fin d) → K) (v : Finset (Fin e) → K)
    (hv1 : totalWeight v = 1) : marginalLeft (productJoint u v) = fun S => 1 * u S := by
  funext S
  unfold marginalLeft productJoint
  show ∑ T, u S * v T = 1 * u S
  rw [← Finset.mul_sum, ← totalWeight, hv1]; ring

theorem productJoint_marginalRight (u : Finset (Fin d) → K) (v : Finset (Fin e) → K)
    (hu1 : totalWeight u = 1) : marginalRight (productJoint u v) = fun T => 1 * v T := by
  funext T
  unfold marginalRight productJoint
  show ∑ S, u S * v T = 1 * v T
  rw [← Finset.sum_mul, ← totalWeight, hu1]

/-! ## The comonotone coupling, case `a ≤ b` -/

/-- The weight of the comonotone coupling on `(S, T)`, given the two end shares `a ≤ b`. -/
def comonotoneFactor (i : Fin d) (j : Fin e) (a b : K) (S : Finset (Fin d))
    (T : Finset (Fin e)) : K :=
  if i ∈ S then (if j ∈ T then 1 - a else 0) else (if j ∈ T then b - a else b)

/-- The comonotone coupling of `u` and `v` at the slots `i`, `j` (shares `a = c_u ≤ b = c_v`). -/
def comonotoneJoint (u : Finset (Fin d) → K) (v : Finset (Fin e) → K) (i : Fin d) (j : Fin e) :
    Finset (Fin d) × Finset (Fin e) → K :=
  fun p => u p.1 * v p.2 *
    comonotoneFactor i j (occupancy u i) (occupancy v j) p.1 p.2

theorem comonotone_marginalLeft (u : Finset (Fin d) → K) (v : Finset (Fin e) → K)
    (hv1 : totalWeight v = 1) (i : Fin d) (j : Fin e) :
    marginalLeft (comonotoneJoint u v i j) =
      fun S => (occupancy v j * (1 - occupancy u i)) * u S := by
  funext S
  unfold marginalLeft comonotoneJoint
  simp_rw [mul_assoc]
  rw [← Finset.mul_sum]
  unfold comonotoneFactor
  by_cases hi : i ∈ S
  · simp only [hi, if_true]
    rw [sum_mul_ite, hv1]; ring
  · simp only [hi, if_false]
    rw [sum_mul_ite, hv1]; ring

theorem comonotone_marginalRight (u : Finset (Fin d) → K) (v : Finset (Fin e) → K)
    (hu1 : totalWeight u = 1) (i : Fin d) (j : Fin e) :
    marginalRight (comonotoneJoint u v i j) =
      fun T => (occupancy v j * (1 - occupancy u i)) * v T := by
  funext T
  unfold marginalRight comonotoneJoint
  have hterm : ∀ S : Finset (Fin d),
      u S * v T * comonotoneFactor i j (occupancy u i) (occupancy v j) S T =
        v T * (u S * (if i ∈ S then
          (if j ∈ T then 1 - occupancy u i else 0) else
          (if j ∈ T then occupancy v j - occupancy u i else occupancy v j))) := by
    intro S; unfold comonotoneFactor; ring
  simp_rw [hterm]
  rw [← Finset.mul_sum, sum_mul_ite, hu1]
  by_cases hj : j ∈ T
  · simp only [hj, if_true]; ring
  · simp only [hj, if_false]; ring

theorem comonotone_joint (u : Finset (Fin d) → K) (v : Finset (Fin e) → K)
    (i : Fin d) (j : Fin e) :
    jointOccupancy (comonotoneJoint u v i j) i j =
      (occupancy v j * (1 - occupancy u i)) * occupancy u i := by
  unfold jointOccupancy
  have hterm : ∀ p : Finset (Fin d) × Finset (Fin e),
      (if i ∈ p.1 ∧ j ∈ p.2 then comonotoneJoint u v i j p else 0) =
        (if i ∈ p.1 then u p.1 else 0) * (if j ∈ p.2 then v p.2 else 0) *
          (1 - occupancy u i) := by
    intro p
    unfold comonotoneJoint comonotoneFactor
    by_cases h1 : i ∈ p.1 <;> by_cases h2 : j ∈ p.2 <;> simp [h1, h2]
  simp_rw [hterm]
  rw [← Finset.sum_mul, ← Finset.univ_product_univ, Finset.sum_product]
  simp_rw [← Finset.mul_sum]
  rw [← Finset.sum_mul]
  change occupancy u i * occupancy v j * (1 - occupancy u i) = _
  ring

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem comonotone_nonneg {u : Finset (Fin d) → K} {v : Finset (Fin e) → K}
    (hu : ∀ S, 0 ≤ u S) (hv : ∀ T, 0 ≤ v T) (hu1 : totalWeight u = 1) {i : Fin d} {j : Fin e}
    (hab : occupancy u i ≤ occupancy v j) (p : Finset (Fin d) × Finset (Fin e)) :
    0 ≤ comonotoneJoint u v i j p := by
  have ha1 : occupancy u i ≤ 1 := hu1 ▸ occupancy_le_totalWeight hu i
  have hb0 : 0 ≤ occupancy v j := occupancy_nonneg hv j
  refine mul_nonneg (mul_nonneg (hu _) (hv _)) ?_
  unfold comonotoneFactor
  split_ifs <;> linarith

/-! ## Exchanging the ends -/

/-- The joint placement seen from the other end. -/
def swapJoint (J : Finset (Fin e) × Finset (Fin d) → K) :
    Finset (Fin d) × Finset (Fin e) → K :=
  fun p => J (p.2, p.1)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem swapJoint_marginalLeft (J : Finset (Fin e) × Finset (Fin d) → K) :
    marginalLeft (swapJoint J) = marginalRight J := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem swapJoint_marginalRight (J : Finset (Fin e) × Finset (Fin d) → K) :
    marginalRight (swapJoint J) = marginalLeft J := rfl

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem swapJoint_joint (J : Finset (Fin e) × Finset (Fin d) → K) (i : Fin d) (j : Fin e) :
    jointOccupancy (swapJoint J) i j = jointOccupancy J j i := by
  unfold jointOccupancy swapJoint
  exact Fintype.sum_equiv (Equiv.prodComm _ _) _ _ fun p => by
    simp only [Equiv.prodComm_apply, Prod.fst_swap, Prod.snd_swap, and_comm]; rfl

/-! ## The Fréchet upper bound is attained -/

/-- Attainment when the left share is the smaller one. -/
theorem exists_joint_eq_min_of_le {u : Finset (Fin d) → K} {v : Finset (Fin e) → K}
    (hu : ∀ S, 0 ≤ u S) (hv : ∀ T, 0 ≤ v T) (hu1 : totalWeight u = 1)
    (hv1 : totalWeight v = 1) {i : Fin d} {j : Fin e}
    (hab : occupancy u i ≤ occupancy v j) :
    ∃ (D : K) (J : Finset (Fin d) × Finset (Fin e) → K), 0 < D ∧ (∀ p, 0 ≤ J p) ∧
      marginalLeft J = (fun S => D * u S) ∧ marginalRight J = (fun T => D * v T) ∧
      jointOccupancy J i j = D * occupancy u i := by
  have ha0 : 0 ≤ occupancy u i := occupancy_nonneg hu i
  have ha1 : occupancy u i ≤ 1 := hu1 ▸ occupancy_le_totalWeight hu i
  have hb0 : 0 ≤ occupancy v j := occupancy_nonneg hv j
  have hb1 : occupancy v j ≤ 1 := hv1 ▸ occupancy_le_totalWeight hv j
  rcases (mul_nonneg hb0 (sub_nonneg.mpr ha1)).lt_or_eq with hD | hD
  · exact ⟨_, comonotoneJoint u v i j, hD, comonotone_nonneg hu hv hu1 hab,
      comonotone_marginalLeft u v hv1 i j, comonotone_marginalRight u v hu1 i j,
      comonotone_joint u v i j⟩
  · -- `b (1 − a) = 0`: either `b = 0` (so `a = 0`) or `a = 1` (so `b = 1`); the product works.
    refine ⟨1, productJoint u v, one_pos, fun p => mul_nonneg (hu _) (hv _),
      productJoint_marginalLeft u v hv1, productJoint_marginalRight u v hu1, ?_⟩
    unfold productJoint
    rw [joint_of_independent]
    rcases mul_eq_zero.mp hD.symm with hb | ha
    · have : occupancy u i = 0 := le_antisymm (hb ▸ hab) ha0
      rw [this, hb]; ring
    · have ha : occupancy u i = 1 := by linarith
      have hb : occupancy v j = 1 := le_antisymm hb1 (ha ▸ hab)
      rw [ha, hb]

/-- **The Fréchet upper bound is attained.** For nonnegative placements `u`, `v` of total `1` at
the two ends of a bond, there is a nonnegative joint weight of total `D > 0` whose marginals are
`D · u` and `D · v` and whose joint occupancy at the slots `i`, `j` is `D · min(c_u, c_v)`. -/
theorem exists_joint_eq_min {u : Finset (Fin d) → K} {v : Finset (Fin e) → K}
    (hu : ∀ S, 0 ≤ u S) (hv : ∀ T, 0 ≤ v T) (hu1 : totalWeight u = 1)
    (hv1 : totalWeight v = 1) (i : Fin d) (j : Fin e) :
    ∃ (D : K) (J : Finset (Fin d) × Finset (Fin e) → K), 0 < D ∧ (∀ p, 0 ≤ J p) ∧
      marginalLeft J = (fun S => D * u S) ∧ marginalRight J = (fun T => D * v T) ∧
      jointOccupancy J i j = D * min (occupancy u i) (occupancy v j) := by
  rcases le_total (occupancy u i) (occupancy v j) with hab | hba
  · obtain ⟨D, J, hD, hJ, hl, hr, hj⟩ := exists_joint_eq_min_of_le hu hv hu1 hv1 hab
    exact ⟨D, J, hD, hJ, hl, hr, by rw [hj, min_eq_left hab]⟩
  · obtain ⟨D, J, hD, hJ, hl, hr, hj⟩ := exists_joint_eq_min_of_le hv hu hv1 hu1 hba
    refine ⟨D, swapJoint J, hD, fun p => hJ _, ?_, ?_, ?_⟩
    · rw [swapJoint_marginalLeft, hr]
    · rw [swapJoint_marginalRight, hl]
    · rw [swapJoint_joint, hj, min_eq_right hba]

/-- **`min(c_u, c_v)` is the largest edge weight, and it is attained.** Every nonnegative joint
weight has joint occupancy at most the smaller of its two end occupancies (`joint_le_min`), and
for any two end placements some joint weight reaches it, up to the scale `D`. -/
theorem frechet_upper_sharp {u : Finset (Fin d) → K} {v : Finset (Fin e) → K}
    (hu : ∀ S, 0 ≤ u S) (hv : ∀ T, 0 ≤ v T) (hu1 : totalWeight u = 1)
    (hv1 : totalWeight v = 1) (i : Fin d) (j : Fin e) :
    ∃ (D : K) (J : Finset (Fin d) × Finset (Fin e) → K), 0 < D ∧ (∀ p, 0 ≤ J p) ∧
      occupancy (marginalLeft J) i = D * occupancy u i ∧
      occupancy (marginalRight J) j = D * occupancy v j ∧
      jointOccupancy J i j =
        min (occupancy (marginalLeft J) i) (occupancy (marginalRight J) j) := by
  obtain ⟨D, J, hD, hJ, hl, hr, hj⟩ := exists_joint_eq_min hu hv hu1 hv1 i j
  have hli : occupancy (marginalLeft J) i = D * occupancy u i := by
    rw [hl]; unfold occupancy; rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun S _ => by split_ifs <;> simp
  have hrj : occupancy (marginalRight J) j = D * occupancy v j := by
    rw [hr]; unfold occupancy; rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun T _ => by split_ifs <;> simp
  refine ⟨D, J, hD, hJ, hli, hrj, ?_⟩
  rw [hj, hli, hrj, mul_min_of_nonneg _ _ hD.le]

end QOU.Nuclear.PortCapEdgeMin
