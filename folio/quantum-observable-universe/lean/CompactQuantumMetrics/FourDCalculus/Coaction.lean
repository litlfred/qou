import CompactQuantumMetrics.FourDCalculus.Commutant

set_option autoImplicit false

/-!
# The family `tau` consists of comodule maps

`cup` and `cap` are invariant under `O_q(SL_2)` by its defining relations, so every map built
from them is a comodule map.
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] {q : Rˣ}

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-! ### Closure properties -/

section Closure
variable {I J K : Type*} [Fintype I] [Fintype J] [Fintype K] [DecidableEq I] [DecidableEq J]
  {U : Corep q I} {W : Corep q J} {X : Corep q K}

theorem IsColin.comp {S : (J → R) →ₗ[R] (K → R)} {T : (I → R) →ₗ[R] (J → R)}
    (hS : IsColin q W X S) (hT : IsColin q U W T) : IsColin q U X (S ∘ₗ T) := by
  intro y x
  have e : ∀ x' y, (S ∘ₗ T) (sg x') y = ∑ z, T (sg x') z * S (sg z) y := fun x' y =>
    apply_sum S _ _
  simp only [e, Finset.sum_smul]
  rw [Finset.sum_comm]
  have h1 : ∀ z, ∑ x', (T (sg x') z * S (sg z) y) • U x' x =
      ∑ y', (T (sg x) y' * S (sg z) y) • W z y' := by
    intro z
    have := congrArg (S (sg z) y • ·) (hT z x)
    simp only [Finset.smul_sum, smul_smul] at this
    simpa only [mul_comm] using this
  simp only [h1]
  rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun z _ => ?_
  have := congrArg (T (sg x) z • ·) (hS y z)
  simpa only [Finset.smul_sum, smul_smul] using this

omit [DecidableEq J] in
theorem IsColin.add {S T : (I → R) →ₗ[R] (J → R)} (hS : IsColin q U W S)
    (hT : IsColin q U W T) : IsColin q U W (S + T) := by
  intro y x
  simp only [LinearMap.add_apply, Pi.add_apply, add_smul, Finset.sum_add_distrib, hS y x, hT y x]

omit [DecidableEq J] in
theorem IsColin.smul {T : (I → R) →ₗ[R] (J → R)} (c : R) (hT : IsColin q U W T) :
    IsColin q U W (c • T) := by
  intro y x
  simp only [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, mul_smul, ← Finset.smul_sum, hT y x]

theorem IsColin.id : IsColin q U U (LinearMap.id : (I → R) →ₗ[R] (I → R)) := by
  intro y x; simp [sg]

end Closure

/-! ### Invariance of `cup` and `cap` -/

theorem cup_inv (a b : E) :
    u q a 𝟎 * u q b 𝟏 - (q : R) • (u q a 𝟏 * u q b 𝟎) = cup q (a, b) • (1 : OqSU2 R q) := by
  cases a <;> cases b
  · simp only [u, cup, rel_ab, sub_self, zero_smul]
  · simp only [u, cup, rel_det_left, one_smul]
  · have h := rel_det_right (R := R) q
    simp only [u, cup, ← h, smul_sub, smul_smul, neg_mul, Units.mul_inv, neg_smul, one_smul, rel_bg]
    abel
  · simp only [u, cup, rel_gd, sub_self, zero_smul]

theorem cap_inv (a b : E) :
    u q 𝟏 a * u q 𝟎 b - p • (u q 𝟎 a * u q 𝟏 b) = cap q (sg (a, b)) • (1 : OqSU2 R q) := by
  cases a <;> cases b
  · simp [u, cap_apply, sg, rel_ag, smul_smul]
  · have h := rel_det_left (R := R) q
    simp only [u, cap_apply, sg, ← h, smul_sub, smul_smul, rel_bg]
    simp
    abel
  · have h := rel_det_right (R := R) q
    simp only [u, cap_apply, sg, ← h]
    simp
  · simp [u, cap_apply, sg, rel_bd, smul_smul]

theorem sum_sg {I : Type*} [Fintype I] [DecidableEq I] (c a : R)
    (y z : I) (F : I → OqSU2 R q) :
    ∑ x', (c * ((sg x' : I → R) y - a * (sg x' : I → R) z)) • F x' = c • (F y - a • F z) := by
  simp only [mul_smul, sub_smul, smul_sub, Finset.sum_sub_distrib, ← Finset.smul_sum]
  simp [sg]

theorem mid_zero_sg (x y : V × V) : mid q (0 : R) (sg x) y =
    cap q (sg (x.1.2, x.2.1)) * (cup q (y.1.2, y.2.1) * (sg x.1.1 y.1.1 * sg x.2.2 y.2.2)) := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := x; obtain ⟨⟨a', b'⟩, ⟨c', d'⟩⟩ := y
  simp only [mid_apply, cap_apply, sg, Prod.mk.injEq]
  by_cases h1 : a' = a <;> by_cases h2 : d' = d <;> simp [h1, h2] <;> ring

theorem sum_cup (c : R) (a d : E) (F : V × V → OqSU2 R q) :
    ∑ y : V × V, (c * (cup q (y.1.2, y.2.1) * (sg a y.1.1 * sg d y.2.2))) • F y =
      c • (F ((a, 𝟎), (𝟏, d)) - (q : R) • F ((a, 𝟏), (𝟎, d))) := by
  simp only [mul_smul, ← Finset.smul_sum]
  congr 1
  simp only [Fintype.sum_prod_type, Fintype.sum_bool]
  cases a <;> cases d <;> simp [sg, cup, sub_eq_add_neg, add_comm]

theorem colin_mid_zero : IsColin q (coVV q) (coVV q) (mid q (0 : R)) := by
  rintro ⟨⟨a, b⟩, ⟨c, d⟩⟩ ⟨⟨a', b'⟩, ⟨c', d'⟩⟩
  have hL : ∀ x', mid q (0 : R) (sg x') ((a, b), (c, d)) = cup q (b, c) *
      ((sg x' : V × V → R) ((a, 𝟏), (𝟎, d)) - p * (sg x' : V × V → R) ((a, 𝟎), (𝟏, d))) := by
    intro x'; simp [mid_apply]
  have h1 := congrArg (fun z => u q a a' * z * u q d d') (cap_inv (q := q) b' c')
  have h2 := congrArg (fun z => u q a a' * z * u q d d') (cup_inv (q := q) b c)
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one] at h1 h2
  simp only [hL, mid_zero_sg]
  rw [sum_sg, sum_cup]
  simp only [coVV, coT, coV, ← mul_assoc] at h1 h2 ⊢
  rw [h1, h2, smul_smul, smul_smul, mul_comm]

theorem colin_left : IsColin q (coVV q) (coVV q) (pairs q (0 : R) 1 0 0) := by
  rintro ⟨⟨a, b⟩, ⟨c, d⟩⟩ ⟨⟨a', b'⟩, ⟨c', d'⟩⟩
  have hL : ∀ x', pairs q (0 : R) 1 0 0 (sg x') ((a, b), (c, d)) = cup q (a, b) *
      ((sg x' : V × V → R) ((𝟏, 𝟎), (c, d)) - p * (sg x' : V × V → R) ((𝟎, 𝟏), (c, d))) := by
    intro x'; simp [pairs_apply]
  have hR : ∀ y : V × V, pairs q (0 : R) 1 0 0 (sg ((a', b'), (c', d'))) y =
      cap q (sg (a', b')) * (cup q y.1 * sg (c', d') y.2) := by
    rintro ⟨y1, y2⟩
    simp only [pairs_apply, cap_apply, sg, Prod.mk.injEq]
    by_cases h : y2 = (c', d') <;> simp [h, mul_comm]
  have hS : ∀ F : V × V → OqSU2 R q, ∑ y : V × V, (cap q (sg (a', b')) *
      (cup q y.1 * (sg (c', d') y.2 : R))) • F y = (cap q (sg (a', b')) : R) •
        (F ((𝟎, 𝟏), (c', d')) - (q : R) • F ((𝟏, 𝟎), (c', d'))) := by
    intro F
    simp only [mul_smul, ← Finset.smul_sum]
    congr 1
    simp only [Fintype.sum_prod_type, Fintype.sum_bool]
    cases c' <;> cases d' <;> simp [sg, cup, sub_eq_add_neg, add_comm]
  have h1 := congrArg (fun z => z * (u q c c' * u q d d')) (cap_inv (q := q) a' b')
  have h2 := congrArg (fun z => z * (u q c c' * u q d d')) (cup_inv (q := q) a b)
  simp only [sub_mul, smul_mul_assoc, one_mul] at h1 h2
  simp only [hL, hR]
  rw [sum_sg, hS]
  simp only [coVV, coT, coV] at h1 h2 ⊢
  rw [h1, h2, smul_smul, smul_smul, mul_comm]

theorem colin_right : IsColin q (coVV q) (coVV q) (pairs q (0 : R) 0 1 0) := by
  rintro ⟨⟨a, b⟩, ⟨c, d⟩⟩ ⟨⟨a', b'⟩, ⟨c', d'⟩⟩
  have hL : ∀ x', pairs q (0 : R) 0 1 0 (sg x') ((a, b), (c, d)) = cup q (c, d) *
      ((sg x' : V × V → R) ((a, b), (𝟏, 𝟎)) - p * (sg x' : V × V → R) ((a, b), (𝟎, 𝟏))) := by
    intro x'; simp [pairs_apply]
  have hR : ∀ y : V × V, pairs q (0 : R) 0 1 0 (sg ((a', b'), (c', d'))) y =
      cap q (sg (c', d')) * (cup q y.2 * sg (a', b') y.1) := by
    rintro ⟨y1, y2⟩
    simp only [pairs_apply, cap_apply, sg, Prod.mk.injEq]
    by_cases h : y1 = (a', b') <;> simp [h, mul_comm]
  have hS : ∀ F : V × V → OqSU2 R q, ∑ y : V × V, (cap q (sg (c', d')) *
      (cup q y.2 * (sg (a', b') y.1 : R))) • F y = (cap q (sg (c', d')) : R) •
        (F ((a', b'), (𝟎, 𝟏)) - (q : R) • F ((a', b'), (𝟏, 𝟎))) := by
    intro F
    simp only [mul_smul, ← Finset.smul_sum]
    congr 1
    simp only [Fintype.sum_prod_type, Fintype.sum_bool]
    cases a' <;> cases b' <;> simp [sg, cup, sub_eq_add_neg, add_comm]
  have h1 := congrArg (fun z => u q a a' * u q b b' * z) (cap_inv (q := q) c' d')
  have h2 := congrArg (fun z => u q a a' * u q b b' * z) (cup_inv (q := q) c d)
  simp only [mul_sub, mul_smul_comm, mul_one] at h1 h2
  simp only [hL, hR]
  rw [sum_sg, hS]
  simp only [coVV, coT, coV] at h1 h2 ⊢
  rw [h1, h2, smul_smul, smul_smul, mul_comm]

theorem colin_mid (a : R) : IsColin q (coVV q) (coVV q) (mid q a) := by
  have h : mid q a = a • LinearMap.id + mid q (0 : R) := by
    refine LinearMap.ext fun t => funext fun x => ?_
    simp [mid_apply]
  rw [h]; exact (IsColin.id.smul a).add colin_mid_zero

theorem colin_pairs (A B C D : R) : IsColin q (coVV q) (coVV q) (pairs q A B C D) := by
  have h : pairs q A B C D = (A • LinearMap.id + B • pairs q (0 : R) 1 0 0) +
      (C • pairs q (0 : R) 0 1 0 + D • (pairs q (0 : R) 1 0 0 ∘ₗ pairs q (0 : R) 0 1 0)) := by
    refine LinearMap.ext fun t => funext fun x => ?_
    simp [pairs_apply, cup]; ring
  rw [h]
  exact ((IsColin.id.smul A).add (colin_left.smul B)).add
    ((colin_right.smul C).add ((colin_left.comp colin_right).smul D))

theorem colin_tau (A B C D : R) : IsColin q (coVV q) (coVV q) (tau q A B C D) :=
  (colin_mid _).comp ((colin_pairs A B C D).comp (colin_mid _))

end QOU.FourDCalculus
