import QOU.MathlibExt.BringGenus.WeierstrassLocal

/-! # The point of the curve at a place

`HasPoint ν z P`: the coordinates `z`, divided by a common factor, have the values `P` at `ν`. The
point at a place is unique up to a scalar (`HasPoint.unique`), and for a point with two equal
coordinates it determines the values of `x` and `t` (`values_of_hasPoint`). -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

section near

variable {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν) {k : Type*} [Field k] [Algebra k F]
  (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0)

include h hk in
/-- The value of an inverse. -/
theorem Near.inv_value {f : F} {c : k} (hc : c ≠ 0) (hf : Near ν 1 (f - algebraMap k F c)) :
    Near ν 1 (f⁻¹ - algebraMap k F c⁻¹) := by
  obtain ⟨h0, h1⟩ := Near.ord_eq_zero h hk hc hf
  have hc' : algebraMap k F c ≠ 0 := (_root_.map_ne_zero _).2 hc
  have e : f⁻¹ - algebraMap k F c⁻¹ =
      algebraMap k F (-c⁻¹) * (f⁻¹ * (f - algebraMap k F c)) := by
    rw [map_neg, map_inv₀]
    linear_combination (algebraMap k F c)⁻¹ * mul_inv_cancel₀ h0 - f⁻¹ * mul_inv_cancel₀ hc'
  rw [e]
  exact Near.mul_left h (Near.const h hk _)
    (Near.mul_left h (.inr (by rw [h.inv h0, h1, neg_zero])) hf)

end near

section points

variable {k : Type*} [Field k]

/-- Every point of the plane `Σ xₖ = 0` has eigen-coordinates. -/
theorem exists_eigen {ζ : k} (hs : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (h5 : (5 : k) ≠ 0)
    {P : Fin 5 → k} (hP : ∑ i, P i = 0) :
    P = bl ζ fun j => 5⁻¹ * ∑ i, cf ζ j i * P i := by
  set e : Fin 4 → k := fun j => 5⁻¹ * ∑ i, cf ζ j i * P i with he
  have hz : ∀ j, ∑ i, (P i - bl ζ e i) * cf ζ j i = 0 := fun j => by
    have h1 : ∑ i, (P i - bl ζ e i) * cf ζ j i =
        ∑ i, cf ζ j i * P i - ∑ i, cf ζ j i * bl ζ e i := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ => by ring
    rw [h1, sum_cf hs, he, mul_inv_cancel_left₀ h5, sub_self]
  have h3 : ∑ i, (P i - bl ζ e i) * ζ ^ (3 * (i : ℕ)) = 0 := by
    have := hz 1
    simp only [cf, Matrix.cons_val_one, Matrix.cons_val_zero, mul_neg, Finset.sum_neg_distrib,
      neg_eq_zero] at this
    exact this
  obtain ⟨m, hm⟩ := const_of_fourier (l := fun i => P i - bl ζ e i) hs h5 (hz 3) (hz 2) h3 (hz 0)
  have h0 : ∑ i, (P i - bl ζ e i) = 0 := by
    rw [Finset.sum_sub_distrib, hP, sum_bl_eq_zero hs, sub_zero]
  rw [Finset.sum_congr rfl fun i _ => hm i, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul] at h0
  have hm0 := (mul_eq_zero.1 h0).resolve_left (by exact_mod_cast h5)
  exact funext fun i => sub_eq_zero.1 ((hm i).trans hm0)

/-- The model coordinates of a point of the curve with two equal coordinates. -/
theorem point_data {ζ : k} (hζ : IsPrimitiveRoot ζ 5) (h30 : (30 : k) ≠ 0) {P : Fin 5 → k}
    (hB : OnBring P) (hP : P ≠ 0) (hij : ∃ i j, i ≠ j ∧ P i = P j) :
    ∃ c b d : k, c ≠ 0 ∧ c ≠ 1 ∧ c ≠ -1 ∧ b ≠ 0 ∧ d ≠ 0 ∧
      b ^ 5 * (c ^ 2 * (c - 1)) = -(c + 1) ∧ (∀ i, P i = d * bl ζ (eig c b) i) ∧
      ∀ j, 5⁻¹ * ∑ i, cf ζ j i * P i = d * eig c b j := by
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have he := exists_eigen (cyclo_five hζ) h5 hB.1
  set e : Fin 4 → k := fun j => 5⁻¹ * ∑ i, cf ζ j i * P i with hedef
  obtain ⟨i, j, hne, h⟩ := hij
  have he0 : e ≠ 0 := fun h0 => hP (by
    rw [he, h0]; funext i; simp [bl])
  rw [he] at hB h
  have hall := eigen_ne_zero hζ h30 hB he0 hne h
  obtain ⟨c, b, hc0, hc1, hc2, hb0, hb, hcb⟩ := model_point hζ h30 hB (hall 0).isUnit (hall 1).isUnit (hall 2)
  refine ⟨c, b, e 0, hc0, hc1, hc2, hb0, hall 0, hb, fun i => ?_, hcb⟩
  rw [congrFun he i]
  simp only [bl]
  rw [hcb 1, hcb 2, hcb 3]
  simp only [eig, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

end points

/-- `P` is the point of the curve at the place `ν`: the values of the coordinates, after division by
a common factor. -/
def HasPoint {F : Type*} [Field F] {k : Type*} [CommRing k] [IsDomain k] [Algebra k F] (ν : F → ℤ)
    (z : Fin 5 → F)
    (P : Fin 5 → k) : Prop :=
  ∃ y : F, y ≠ 0 ∧ ∀ i, Near ν 1 (z i / y - algebraMap k F (P i))

section unique

variable {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν) {k : Type*} [Field k] [Algebra k F]
  (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0)

include h hk in
/-- The point at a place is unique up to a scalar. -/
theorem HasPoint.unique {z : Fin 5 → F} {P Q : Fin 5 → k} (hP : HasPoint ν z P)
    (hQ : HasPoint ν z Q) (hP0 : P ≠ 0) (hQ0 : Q ≠ 0) : ∃ c : k, c ≠ 0 ∧ ∀ i, Q i = c * P i := by
  obtain ⟨y, hy, hyP⟩ := hP
  obtain ⟨w, hw, hwQ⟩ := hQ
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hP0
  -- cross products of the values agree
  have hcross : ∀ a b, P a * Q b = P b * Q a := fun a b => by
    refine Near.value_unique h hk (Near.mul_value h hk (hyP a) (hwQ b)) ?_
    have := Near.mul_value h hk (hyP b) (hwQ a)
    rwa [show z b / y * (z a / w) = z a / y * (z b / w) by ring] at this
  have hQi : Q i ≠ 0 := fun h0 => hQ0 (funext fun j => by
    have := hcross i j
    rw [h0, mul_zero] at this
    exact (mul_eq_zero.1 this).resolve_left hi)
  refine ⟨Q i * (P i)⁻¹, mul_ne_zero hQi (inv_ne_zero hi), fun j => ?_⟩
  have := hcross i j
  have hi' : P i ≠ 0 := hi
  first
    | linear_combination (P i)⁻¹ * this - Q j * mul_inv_cancel₀ hi'
    | linear_combination -(P i)⁻¹ * this + Q j * mul_inv_cancel₀ hi'

include h in
/-- A scalar multiple of the point is the same point. -/
theorem HasPoint.smul {z : Fin 5 → F} {P Q : Fin 5 → k} (hP : HasPoint ν z P) {c : k} (hc : c ≠ 0)
    (hQ : ∀ i, Q i = c * P i) (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0) :
    HasPoint ν z Q := by
  obtain ⟨y, hy, hyP⟩ := hP
  have hc' : algebraMap k F c ≠ 0 := (_root_.map_ne_zero _).2 hc
  refine ⟨y / algebraMap k F c, div_ne_zero hy hc', fun i => ?_⟩
  have e : z i / (y / algebraMap k F c) - algebraMap k F (Q i) =
      algebraMap k F c * (z i / y - algebraMap k F (P i)) := by
    rw [hQ, map_mul]; simp only [div_eq_mul_inv, mul_inv, inv_inv]; ring
  rw [e]
  exact Near.mul_left h (Near.const h hk c) (hyP i)

end unique

section places

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] {ν : F → ℤ} (h : IsNormVal ν)
  (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0) {ζ : k} {x t l : F} (hl : l ≠ 0) {z : Fin 5 → F}
  (hz : ∀ i, z i = l * bringLin (algebraMap k F ζ) x t i)

include h hk hl hz in
/-- The point over `(c, b)`. -/
theorem hasPoint_of_values {c b : k} (hx : Near ν 1 (x - algebraMap k F c))
    (ht : Near ν 1 (t - algebraMap k F b)) : HasPoint ν z (bl ζ (eig c b)) := by
  refine ⟨l, hl, fun i => ?_⟩
  rw [hz, mul_div_cancel_left₀ _ hl, bringLin_eq]
  exact Near.bl_value h hk (Near.eig_value h hk hx ht) i

include h hk hl hz in
/-- The values of `x` and `t` from the point. -/
theorem values_of_hasPoint (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (h5 : (5 : k) ≠ 0)
    (hx0 : x ≠ 0) (ht0 : t ≠ 0) {P : Fin 5 → k}
    (hP : HasPoint ν z P) {c b d : k} (hb : b ≠ 0) (hd : d ≠ 0)
    (hv : ∀ j, 5⁻¹ * ∑ i, cf ζ j i * P i = d * eig c b j) :
    Near ν 1 (x - algebraMap k F c) ∧ Near ν 1 (t - algebraMap k F b) := by
  obtain ⟨y, hy, hyP⟩ := hP
  have hcf : ∀ j i, algebraMap k F (cf ζ j i) = cf (algebraMap k F ζ) j i := fun j i => by
    fin_cases j <;> simp [cf]
  have h5F : algebraMap k F 5⁻¹ * 5 = 1 := by
    rw [← map_ofNat (algebraMap k F) 5, ← map_mul, inv_mul_cancel₀ h5, map_one]
  have hval : ∀ j, Near ν 1 (eig x t j * (l / y) - algebraMap k F (d * eig c b j)) := fun j => by
    have e : eig x t j * (l / y) - algebraMap k F (d * eig c b j) = algebraMap k F 5⁻¹ *
        ∑ i, algebraMap k F (cf ζ j i) * (z i / y - algebraMap k F (P i)) := by
      have e1 : ∑ i, algebraMap k F (cf ζ j i) * (z i / y - algebraMap k F (P i)) =
          (l / y) * ∑ i, cf (algebraMap k F ζ) j i * bl (algebraMap k F ζ) (eig x t) i -
            ∑ i, algebraMap k F (cf ζ j i * P i) := by
        rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [hz, bringLin_eq, hcf, map_mul, hcf]; ring
      rw [e1, sum_cf (cyclo_map hζ), ← hv j, map_mul, map_sum]
      linear_combination -(eig x t j * (l / y)) * h5F
    rw [e]
    exact Near.mul_left h (Near.const h hk _)
      (Near.sum h _ _ fun i _ => Near.mul_left h (Near.const h hk _) (hyP i))
  have h0 : Near ν 1 (l / y - algebraMap k F d) := by
    simpa only [eig, Matrix.cons_val_zero, one_mul, mul_one] using hval 0
  have hinv := Near.inv_value h hk hd h0
  have hval' : ∀ j, Near ν 1 (eig x t j - algebraMap k F (eig c b j)) := fun j => by
    have := Near.mul_value h hk (hval j) hinv
    rwa [mul_assoc, mul_inv_cancel₀ (div_ne_zero hl hy), mul_one,
      show d * eig c b j * d⁻¹ = eig c b j by rw [mul_right_comm, mul_inv_cancel₀ hd, one_mul]] at this
  have ht : Near ν 1 (t - algebraMap k F b) := hval' 1
  refine ⟨?_, ht⟩
  have hti := Near.inv_value h hk hb ht
  have h2 : Near ν 1 (x * t ^ 2 - algebraMap k F (c * b ^ 2)) := hval' 2
  have := Near.mul_value h hk (Near.mul_value h hk h2 hti) hti
  rwa [show x * t ^ 2 * t⁻¹ * t⁻¹ = x by
      linear_combination x * (t * t⁻¹ + 1) * mul_inv_cancel₀ ht0,
    show c * b ^ 2 * b⁻¹ * b⁻¹ = c by
      linear_combination c * (b * b⁻¹ + 1) * mul_inv_cancel₀ hb] at this

end places

end RiemannRoch
