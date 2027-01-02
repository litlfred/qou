import CompactQuantumMetrics.PickKernelSOS
import CompactQuantumMetrics.OqSU2HaarState
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# The Haar moment kernels of `O_q(SU(2))` are weighted sums of squares

Over a linearly ordered field with `0 < q < 1`, everything here is a finite identity
between rational functions of `q`: no series, no limits.

* `lamQ q k = (1 - q²) (-q)^k / (1 - q^(2(k+1)))` are Woronowicz's Haar moments
  `h((βγ)^k)`.
* `GV q d` and `GW q a` are the moments twisted by `α^d δ^d = ∏ (1 + q^(2s+1) ζ)` and
  `δ^a α^a = ∏ (1 + q^(-(2s+1)) ζ)`, defined by the one-step recursions those products
  give. `GV_closed` and `GW_closed` give their closed forms: a positive constant times
  `(-q)^k` (times `q^(2ak)`) over `denQ q (d+1) k = ∏_{m ≤ d} (1 - q^(2(k+1+m)))`.
* `isWSOS_qPick`: for `c₀ ≥ 0` and any `ρ`, the kernel
  `(i, j) ↦ c₀ ρ^(i+j) / denQ q A (i+j+n)` is a weighted sum of squares on every finite
  set of indices. It is a Hadamard product of `A` Pick kernels at the points
  `q^(n+m+2i+1)`, rescaled.
* `lamQ_quadForm_nonneg`: `∑ cᵢ cⱼ λ_{i+j} ≥ 0`, i.e. `h(f(ζ)²) ≥ 0` on the
  weight-zero part.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

section RingSpecialization

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- Woronowicz's Haar moments `h((βγ)^k) = (-q)^k / [k+1]_{q²}` over any `[CommRing K]`, the
division being `Ring.inverse` (the honest inverse whenever `[k+1]_{q²}` is a unit). -/
noncomputable def haarMoment (k : ℕ) : K := (-(q : K)) ^ k * Ring.inverse (qSqNum q k)

/-- Modularity of `haarMoment` when every `[k+1]_{q²}` is a unit, deduced directly from the
theorem `haarMomentUnits_modular` with zero `field_simp`. -/
theorem haarMoment_modular (hq : ∀ k, IsUnit (qSqNum q k)) :
    IsModularMoments q (haarMoment q) := by
  let uSq : ℕ → Kˣ := fun k => (hq k).unit
  have heq : haarMoment q = haarMomentUnits q uSq := by
    ext k
    have hi := Ring.inverse_unit (hq k).unit
    rw [IsUnit.unit_spec] at hi
    simp only [haarMoment, haarMomentUnits, uSq, hi]
  rw [heq]
  exact haarMomentUnits_modular q uSq (fun _ => rfl)

/-- The Haar functional on `O_q(SU(2))` over any `[CommRing K]`. -/
noncomputable def haarState : OqSU2 K q →ₗ[K] K := zeroWeightFunctional q (haarMoment q)

theorem haarState_one : haarState q 1 = 1 := by
  simp [haarState, zeroWeightFunctional_one, haarMoment, qSqNum]

theorem haarState_beta_gamma :
    haarState q (β q * γ q) = -(q : K) * Ring.inverse (1 + (q : K) ^ 2) := by
  simp [haarState, zeroWeightFunctional_beta_gamma, haarMoment, qSqNum, Finset.sum_range_succ]

theorem haarState_torus (u v : Kˣ) (x : OqSU2 K q) :
    haarState q (torusScaleAlgHom q u v x) = haarState q x :=
  zeroWeightFunctional_torus q _ u v x

theorem haarState_rightTrans_diagChar (u : Kˣ) (x : OqSU2 K q) :
    haarState q (rightTrans q (diagCharAlgHom q u) x) = haarState q x :=
  zeroWeightFunctional_rightTrans_diagChar q _ u x

theorem haarState_leftTrans_diagChar (u : Kˣ) (x : OqSU2 K q) :
    haarState q (leftTrans q (diagCharAlgHom q u) x) = haarState q x :=
  zeroWeightFunctional_leftTrans_diagChar q _ u x

theorem haarState_modular (hq : ∀ k, IsUnit (qSqNum q k)) (x y : OqSU2 K q) :
    haarState q (x * y) = haarState q (y * modularAut q x) :=
  zeroWeightFunctional_modular q _ (haarMoment_modular q hq) x y

theorem haarState_rankOne (hq : IsUnit (1 + (q : K) ^ 2)) :
    (1 + (q : K) ^ 2) * haarState q (β q * γ q) = -(q : K) * haarState q 1 ∧
      (1 + (q : K) ^ 2) * haarState q (α q * δ q) = haarState q 1 ∧
      (1 + (q : K) ^ 2) * haarState q (δ q * α q) = (q : K) ^ 2 * haarState q 1 := by
  let u1 : Kˣ := hq.unit
  have h1 := haarStateRankOne_rankOne q u1 rfl
  have hone : haarStateRankOne q u1 1 = haarState q 1 := by rw [h1.1, haarState_one]
  have hbg : haarStateRankOne q u1 (β q * γ q) = haarState q (β q * γ q) := by
    have hi := Ring.inverse_unit hq.unit
    rw [IsUnit.unit_spec] at hi
    rw [haarState_beta_gamma, hi]
    simp [haarStateRankOne, zeroWeightFunctional_beta_gamma, u1]
  have had : haarStateRankOne q u1 (α q * δ q) = haarState q (α q * δ q) := by
    rw [det_left' q, map_add, map_add, map_smul, map_smul, hone, hbg]
  have hda : haarStateRankOne q u1 (δ q * α q) = haarState q (δ q * α q) := by
    have hd : δ q * α q = 1 + (((q⁻¹ : Kˣ) : K)) • (β q * γ q) := by
      rw [← rel_det_right q]; abel
    rw [hd, map_add, map_add, map_smul, map_smul, hone, hbg]
  rw [← hone, ← hbg, ← had, ← hda]
  exact h1.2

end RingSpecialization

end QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

namespace QOU.AlgebraicSubstrate.HaarKernel

open Finset QOU.AlgebraicSubstrate.PickSOS

/-- Haar moments `λ_k = (1 - q²) (-q)^k · (1 - q^(2(k+1)))⁻¹` (`Ring.inverse`). -/
noncomputable def lamQ (q : K) (k : ℕ) : K :=
  (1 - q ^ 2) * (-q) ^ k * Ring.inverse (1 - q ^ (2 * (k + 1)))

/-- `∏_{s < d} (1 - q^(2(s+1)))`. -/
def pochQ (q : K) (d : ℕ) : K := ∏ s ∈ range d, (1 - q ^ (2 * (s + 1)))

/-- `∏_{m < A} (1 - q^(2(k+1+m)))`. -/
def denQ (q : K) (A k : ℕ) : K := ∏ m ∈ range A, (1 - q ^ (2 * (k + 1 + m)))

/-- Moments twisted by `α^d δ^d`: `GV (d+1) k = GV d k + q^(2d+1) GV d (k+1)`. -/
noncomputable def GV (q : K) : ℕ → ℕ → K
  | 0, k => lamQ q k
  | d + 1, k => GV q d k + q ^ (2 * d + 1) * GV q d (k + 1)

/-- Moments twisted by `δ^a α^a`: `GW (a+1) k = GW a k + q^(-(2a+1)) GW a (k+1)`. -/
noncomputable def GW (q : K) : ℕ → ℕ → K
  | 0, k => lamQ q k
  | a + 1, k => GW q a k + Ring.inverse (q ^ (2 * a + 1)) * GW q a (k + 1)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem denQ_succ {q : K} (A k : ℕ) :
    denQ q (A + 1) k = denQ q A k * (1 - q ^ (2 * (k + 1 + A))) := prod_range_succ _ _

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem denQ_succ' {q : K} (A k : ℕ) :
    denQ q (A + 1) k = denQ q A (k + 1) * (1 - q ^ (2 * (k + 1))) := by
  rw [denQ, prod_range_succ', denQ]
  congr 1
  refine prod_congr rfl fun m _ => ?_
  ring_nf

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem pochQ_succ {q : K} (d : ℕ) :
    pochQ q (d + 1) = pochQ q d * (1 - q ^ (2 * (d + 1))) := prod_range_succ _ _

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem denQ_isUnit {q : K} (hu : ∀ e : ℕ, e ≠ 0 → IsUnit (1 - q ^ e)) (A k : ℕ) :
    IsUnit (denQ q A k) :=
  Finset.prod_induction _ IsUnit (fun _ _ ha hb => ha.mul hb) isUnit_one fun m _ =>
    hu (2 * (k + 1 + m)) (by omega)

section Pos

variable {q : K} (hq0 : 0 < q) (hq1 : q < 1)
include hq0 hq1

theorem pow_lt_one' {e : ℕ} (he : e ≠ 0) : q ^ e < 1 := pow_lt_one₀ hq0.le hq1 he

theorem one_sub_pow_pos {e : ℕ} (he : e ≠ 0) : 0 < 1 - q ^ e :=
  sub_pos.2 (pow_lt_one' hq0 hq1 he)

theorem denQ_pos (A k : ℕ) : 0 < denQ q A k :=
  prod_pos fun m _ => one_sub_pow_pos hq0 hq1 (by omega)

theorem pochQ_pos (d : ℕ) : 0 < pochQ q d :=
  prod_pos fun s _ => one_sub_pow_pos hq0 hq1 (by omega)

omit hq0 hq1 [LinearOrder K] [IsStrictOrderedRing K] in
theorem GV_closed (hu : ∀ e : ℕ, e ≠ 0 → IsUnit (1 - q ^ e)) (d k : ℕ) :
    GV q d k = (1 - q ^ 2) * pochQ q d * (-q) ^ k * Ring.inverse (denQ q (d + 1) k) := by
  induction d generalizing k with
  | zero => simp [GV, lamQ, pochQ, denQ]
  | succ d ih =>
    rw [GV, ih, ih, pochQ_succ]
    have hd1 : IsUnit (denQ q (d + 1) k) := denQ_isUnit hu (d + 1) k
    have hd2 : IsUnit (denQ q (d + 1) (k + 1)) := denQ_isUnit hu (d + 1) (k + 1)
    have hd3 : IsUnit (denQ q (d + 2) k) := denQ_isUnit hu (d + 2) k
    apply hd3.mul_left_cancel
    have e1 := denQ_succ (q := q) (d + 1) k
    have e2 := denQ_succ' (q := q) (d + 1) k
    have hL1 : denQ q (d + 2) k * Ring.inverse (denQ q (d + 1) k) =
        1 - q ^ (2 * (k + 1 + (d + 1))) := by
      rw [e1, mul_comm (denQ q (d + 1) k), mul_assoc, Ring.mul_inverse_cancel _ hd1, mul_one]
    have hL2 : denQ q (d + 2) k * Ring.inverse (denQ q (d + 1) (k + 1)) =
        1 - q ^ (2 * (k + 1)) := by
      rw [e2, mul_comm (denQ q (d + 1) (k + 1)), mul_assoc, Ring.mul_inverse_cancel _ hd2, mul_one]
    have hR : denQ q (d + 2) k * Ring.inverse (denQ q (d + 2) k) = 1 :=
      Ring.mul_inverse_cancel _ hd3
    have t1 : denQ q (d + 2) k *
        ((1 - q ^ 2) * pochQ q d * (-q) ^ k * Ring.inverse (denQ q (d + 1) k)) =
        (1 - q ^ 2) * pochQ q d * (-q) ^ k * (1 - q ^ (2 * (k + 1 + (d + 1)))) := by
      rw [← mul_assoc, mul_comm (denQ q (d + 2) k), mul_assoc, hL1]
    have t2 : denQ q (d + 2) k *
        (q ^ (2 * d + 1) * ((1 - q ^ 2) * pochQ q d * (-q) ^ (k + 1) *
          Ring.inverse (denQ q (d + 1) (k + 1)))) =
        q ^ (2 * d + 1) * ((1 - q ^ 2) * pochQ q d * (-q) ^ (k + 1)) *
          (1 - q ^ (2 * (k + 1))) := by
      calc denQ q (d + 2) k *
            (q ^ (2 * d + 1) * ((1 - q ^ 2) * pochQ q d * (-q) ^ (k + 1) *
              Ring.inverse (denQ q (d + 1) (k + 1))))
          = q ^ (2 * d + 1) * ((1 - q ^ 2) * pochQ q d * (-q) ^ (k + 1)) *
              (denQ q (d + 2) k * Ring.inverse (denQ q (d + 1) (k + 1))) := by ring
        _ = _ := by rw [hL2]
    have t3 : denQ q (d + 2) k *
        ((1 - q ^ 2) * (pochQ q d * (1 - q ^ (2 * (d + 1)))) * (-q) ^ k *
          Ring.inverse (denQ q (d + 2) k)) =
        (1 - q ^ 2) * (pochQ q d * (1 - q ^ (2 * (d + 1)))) * (-q) ^ k := by
      rw [← mul_assoc, mul_comm (denQ q (d + 2) k), mul_assoc, hR, mul_one]
    rw [mul_add, t1, t2, t3]
    have hpow : q ^ (2 * (k + 1 + (d + 1))) = q ^ (2 * (k + 1)) * q ^ (2 * (d + 1)) := by
      rw [← pow_add]; congr 1; omega
    have hpow2 : q ^ (2 * d + 1) * (-q) ^ (k + 1) = -((-q) ^ k * q ^ (2 * (d + 1))) := by
      rw [pow_succ]; ring
    rw [hpow]
    linear_combination (1 - q ^ 2) * pochQ q d * (1 - q ^ (2 * (k + 1))) * hpow2

omit hq0 hq1 [LinearOrder K] [IsStrictOrderedRing K] in
theorem GW_closed (hqU : IsUnit q) (hu : ∀ e : ℕ, e ≠ 0 → IsUnit (1 - q ^ e)) (a k : ℕ) :
    GW q a k = (1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ k * q ^ (2 * a * k) *
      Ring.inverse (denQ q (a + 1) k) := by
  induction a generalizing k with
  | zero => simp [GW, lamQ, pochQ, denQ]
  | succ a ih =>
    rw [GW, ih, ih, pochQ_succ]
    have hd1 : IsUnit (denQ q (a + 1) k) := denQ_isUnit hu (a + 1) k
    have hd2 : IsUnit (denQ q (a + 1) (k + 1)) := denQ_isUnit hu (a + 1) (k + 1)
    have hd3 : IsUnit (denQ q (a + 2) k) := denQ_isUnit hu (a + 2) k
    have hqp : IsUnit (q ^ (2 * a + 1)) := hqU.pow (2 * a + 1)
    apply (hd3.mul hqp).mul_left_cancel
    have e1 := denQ_succ (q := q) (a + 1) k
    have e2 := denQ_succ' (q := q) (a + 1) k
    have hL1 : denQ q (a + 2) k * Ring.inverse (denQ q (a + 1) k) =
        1 - q ^ (2 * (k + 1 + (a + 1))) := by
      rw [e1, mul_comm (denQ q (a + 1) k), mul_assoc, Ring.mul_inverse_cancel _ hd1, mul_one]
    have hL2 : denQ q (a + 2) k * Ring.inverse (denQ q (a + 1) (k + 1)) =
        1 - q ^ (2 * (k + 1)) := by
      rw [e2, mul_comm (denQ q (a + 1) (k + 1)), mul_assoc, Ring.mul_inverse_cancel _ hd2, mul_one]
    have hR : denQ q (a + 2) k * Ring.inverse (denQ q (a + 2) k) = 1 :=
      Ring.mul_inverse_cancel _ hd3
    have hQ : q ^ (2 * a + 1) * Ring.inverse (q ^ (2 * a + 1)) = 1 :=
      Ring.mul_inverse_cancel _ hqp
    have t1 : (denQ q (a + 2) k * q ^ (2 * a + 1)) *
        ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ k * q ^ (2 * a * k) *
          Ring.inverse (denQ q (a + 1) k)) =
        q ^ (2 * a + 1) * ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ k * q ^ (2 * a * k)) *
          (1 - q ^ (2 * (k + 1 + (a + 1)))) := by
      calc (denQ q (a + 2) k * q ^ (2 * a + 1)) *
            ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ k * q ^ (2 * a * k) *
              Ring.inverse (denQ q (a + 1) k))
          = q ^ (2 * a + 1) * ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ k *
              q ^ (2 * a * k)) * (denQ q (a + 2) k * Ring.inverse (denQ q (a + 1) k)) := by ring
        _ = _ := by rw [hL1]
    have t2 : (denQ q (a + 2) k * q ^ (2 * a + 1)) *
        (Ring.inverse (q ^ (2 * a + 1)) *
          ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ (k + 1) * q ^ (2 * a * (k + 1)) *
            Ring.inverse (denQ q (a + 1) (k + 1)))) =
        ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ (k + 1) * q ^ (2 * a * (k + 1))) *
          (1 - q ^ (2 * (k + 1))) := by
      calc (denQ q (a + 2) k * q ^ (2 * a + 1)) *
            (Ring.inverse (q ^ (2 * a + 1)) *
              ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ (k + 1) * q ^ (2 * a * (k + 1)) *
                Ring.inverse (denQ q (a + 1) (k + 1))))
          = ((1 - q ^ 2) * q ^ (2 * a) * pochQ q a * (-q) ^ (k + 1) * q ^ (2 * a * (k + 1))) *
              (q ^ (2 * a + 1) * Ring.inverse (q ^ (2 * a + 1))) *
              (denQ q (a + 2) k * Ring.inverse (denQ q (a + 1) (k + 1))) := by ring
        _ = _ := by rw [hQ, mul_one, hL2]
    have t3 : (denQ q (a + 2) k * q ^ (2 * a + 1)) *
        ((1 - q ^ 2) * q ^ (2 * (a + 1)) * (pochQ q a * (1 - q ^ (2 * (a + 1)))) * (-q) ^ k *
          q ^ (2 * (a + 1) * k) * Ring.inverse (denQ q (a + 2) k)) =
        q ^ (2 * a + 1) * ((1 - q ^ 2) * q ^ (2 * (a + 1)) *
          (pochQ q a * (1 - q ^ (2 * (a + 1)))) * (-q) ^ k * q ^ (2 * (a + 1) * k)) := by
      calc (denQ q (a + 2) k * q ^ (2 * a + 1)) *
            ((1 - q ^ 2) * q ^ (2 * (a + 1)) * (pochQ q a * (1 - q ^ (2 * (a + 1)))) * (-q) ^ k *
              q ^ (2 * (a + 1) * k) * Ring.inverse (denQ q (a + 2) k))
          = q ^ (2 * a + 1) * ((1 - q ^ 2) * q ^ (2 * (a + 1)) *
              (pochQ q a * (1 - q ^ (2 * (a + 1)))) * (-q) ^ k * q ^ (2 * (a + 1) * k)) *
              (denQ q (a + 2) k * Ring.inverse (denQ q (a + 2) k)) := by ring
        _ = _ := by rw [hR, mul_one]
    rw [mul_add, t1, t2, t3]
    have hpow1 : q ^ (2 * (k + 1 + (a + 1))) = q ^ (2 * (k + 1)) * q ^ (2 * (a + 1)) := by
      rw [← pow_add]; congr 1; omega
    have hpow2 : q ^ (2 * a * (k + 1)) = q ^ (2 * a * k) * q ^ (2 * a) := by
      rw [show 2 * a * (k + 1) = 2 * a * k + 2 * a by ring, pow_add]
    have hpow3 : q ^ (2 * (a + 1) * k) = q ^ (2 * a * k) * q ^ (2 * k) := by
      rw [show 2 * (a + 1) * k = 2 * a * k + 2 * k by ring, pow_add]
    have hpow4 : q ^ (2 * (a + 1)) = q ^ (2 * a) * q ^ 2 := by
      rw [show 2 * (a + 1) = 2 * a + 2 by omega, pow_add]
    have hpow5 : q ^ (2 * a + 1) = q ^ (2 * a) * q := pow_succ q (2 * a)
    have hpow6 : q ^ (2 * (k + 1)) = q ^ (2 * k) * q ^ 2 := by
      rw [show 2 * (k + 1) = 2 * k + 2 by omega, pow_add]
    rw [hpow1, hpow2, hpow3, hpow4, hpow5, hpow6, pow_succ (-q)]
    ring

/-- `c₀ ρ^(i+j) · (∏_{m<A} (1 - q^(2(i+j+n+1+m))))⁻¹` is a weighted sum of squares. -/
theorem isWSOS_qPick (hu : ∀ e : ℕ, e ≠ 0 → IsUnit (1 - q ^ e))
    (s : Finset ℕ) (A n : ℕ) (ρ : K) {c₀ : K} (hc₀ : 0 ≤ c₀) :
    IsWSOS s fun i j => c₀ * ρ ^ (i + j) * Ring.inverse (denQ q A (i + j + n)) := by
  have hP : IsWSOS s fun i j =>
      ∏ m ∈ range A, Ring.inverse (1 - q ^ (2 * (i + j + n + 1 + m))) := by
    refine IsWSOS.prod (range A) fun m _ => ?_
    refine isWSOS_pick_of_mul_eq_one (fun i => q ^ (n + m + 2 * i + 1))
      (fun i j => Ring.inverse (1 - q ^ (2 * (i + j + n + 1 + m)))) s ?_ ?_
    · intro i _
      rw [abs_of_pos (pow_pos hq0 _)]
      exact pow_lt_one₀ hq0.le hq1 (by omega)
    · intro i _ j _
      have he : q ^ (n + m + 2 * i + 1) * q ^ (n + m + 2 * j + 1) =
          q ^ (2 * (i + j + n + 1 + m)) := by
        rw [← pow_add]; congr 1; omega
      rw [he]
      exact Ring.mul_inverse_cancel _ (hu (2 * (i + j + n + 1 + m)) (by omega))
  refine ((hP.outer fun i => ρ ^ i).const_mul hc₀).congr_on fun i _ j _ => ?_
  have hprod : ∏ m ∈ range A, Ring.inverse (1 - q ^ (2 * (i + j + n + 1 + m)))
      = Ring.inverse (denQ q A (i + j + n)) := by
    have hden : denQ q A (i + j + n) =
        ∏ m ∈ range A, (1 - q ^ (2 * (i + j + n + 1 + m))) := rfl
    have huA : IsUnit (denQ q A (i + j + n)) := denQ_isUnit hu A (i + j + n)
    apply huA.mul_left_cancel
    rw [Ring.mul_inverse_cancel _ huA, hden, ← Finset.prod_mul_distrib]
    refine Finset.prod_eq_one fun m _ => ?_
    exact Ring.mul_inverse_cancel _ (hu (2 * (i + j + n + 1 + m)) (by omega))
  rw [hprod, pow_add]
  ring

/-- **Weight-zero positivity**: `∑ cᵢ cⱼ λ_{i+j} ≥ 0`. -/
theorem lamQ_quadForm_nonneg (hu : ∀ e : ℕ, e ≠ 0 → IsUnit (1 - q ^ e))
    (s : Finset ℕ) (c : ℕ → K) :
    0 ≤ ∑ i ∈ s, ∑ j ∈ s, c i * c j * lamQ q (i + j) := by
  have h := isWSOS_qPick hq0 hq1 hu s 1 0 (-q) (c₀ := 1 - q ^ 2)
    (one_sub_pow_pos hq0 hq1 (by norm_num)).le
  refine (h.congr_on fun i _ j _ => ?_).quadForm_nonneg c
  simp [lamQ, denQ]

end Pos

end QOU.AlgebraicSubstrate.HaarKernel
