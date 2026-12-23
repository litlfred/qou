import BraidKnotOctonion.WenzlPath.OrthogonalForm
import BraidKnotOctonion.WenzlPath.AlcovePaths

/-!
# The weights on alcove paths (Wenzl 1988, Lemma 3.5 and Theorem 3.6(b))

Let `u` be a unit of `R` with `u^{2x} - 1` a unit for `0 < |x| < e` and `u^{2e} = 1`, and let
`1 ≤ k < e`. For `x : Fin k → ℤ` put `dim x = ∏_{r < s} (u^{x_r - x_s} - u^{x_s - x_r})`. For
`x_r = λ_r - r` this is the numerator of the quantum Weyl dimension of `λ`. It vanishes on the walls of
the alcove (`dim_eq_zero`), and inside

* `∑_r dim(x + δ_r) = [k] dim x` (`sum_dim`);
* `∑_r a_{d(r)} dim(x + δ_r) = u [k-1]/(1 + u²) dim x`, where `d(r)` is the distance from the box added
  last, in row `t`, to a new box in row `r` (`sum_coeff_dim`).

Both follow from `∑_r ∏_{s ≠ r} (q z_r - q⁻¹ z_s)/(z_r - z_s) = [k]` (`sum_prod_ratio`).
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.SchurWeyl.SemisimpleCriterion QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.HeckeSeparable

section PartialFractions

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι] (q qi : R) (z : ι → R)

/-- `∏_{s ∈ S, s ≠ r} (q z_r - q⁻¹ z_s)/(z_r - z_s)`. -/
noncomputable def ratio (S : Finset ι) (r : ι) : R :=
  ∏ s ∈ S.erase r, (q * z r - qi * z s) * Ring.inverse (z r - z s)

/-- The partial fractions of `∏_s (q X - q⁻¹ z_s)/(X - z_s)`. -/
theorem prod_eq_partial_fractions (S : Finset ι)
    (hz : ∀ r ∈ S, ∀ s ∈ S, r ≠ s → IsUnit (z r - z s)) :
    ∀ X : R, (∀ s ∈ S, IsUnit (X - z s)) →
      ∏ s ∈ S, (q * X - qi * z s) * Ring.inverse (X - z s)
        = q ^ S.card + (q - qi) * ∑ r ∈ S, z r * Ring.inverse (X - z r) * ratio q qi z S r := by
  induction S using Finset.induction_on with
  | empty => intro X _; simp
  | insert t S ht ih =>
    intro X hX
    have hz' : ∀ r ∈ S, ∀ s ∈ S, r ≠ s → IsUnit (z r - z s) := fun r hr s hs =>
      hz r (mem_insert_of_mem hr) s (mem_insert_of_mem hs)
    have hne : ∀ r ∈ S, r ≠ t := fun r hr h => ht (h ▸ hr)
    have hzt : ∀ s ∈ S, IsUnit (z t - z s) := fun s hs =>
      hz t (mem_insert_self t S) s (mem_insert_of_mem hs) (hne s hs).symm
    have i1 := ih hz' X fun s hs => hX s (mem_insert_of_mem hs)
    have i2 := ih hz' (z t) hzt
    have r1 : ratio q qi z (insert t S) t
        = ∏ s ∈ S, (q * z t - qi * z s) * Ring.inverse (z t - z s) := by
      rw [ratio, erase_insert ht]
    have r2 : ∀ r ∈ S, ratio q qi z (insert t S) r
        = (q * z r - qi * z t) * Ring.inverse (z r - z t) * ratio q qi z S r := fun r hr => by
      rw [ratio, ratio, erase_insert_of_ne (hne r hr).symm,
        prod_insert fun h => ht (mem_of_mem_erase h)]
    rw [prod_insert ht, sum_insert ht, card_insert_of_notMem ht, i1, r1, i2]
    have ey := Ring.mul_inverse_cancel _ (hX t (mem_insert_self t S))
    have key : ∑ r ∈ S, z r * Ring.inverse (X - z r) * ratio q qi z (insert t S) r
        = q * ∑ r ∈ S, z r * Ring.inverse (X - z r) * ratio q qi z S r
          + (q - qi) * z t * Ring.inverse (X - z t)
            * (∑ r ∈ S, z r * Ring.inverse (X - z r) * ratio q qi z S r
              - ∑ r ∈ S, z r * Ring.inverse (z t - z r) * ratio q qi z S r) := by
      rw [← sum_sub_distrib, mul_sum, mul_sum, ← sum_add_distrib]
      refine sum_congr rfl fun r hr => ?_
      rw [r2 r hr]
      have eg := Ring.mul_inverse_cancel _ (hX r (mem_insert_of_mem hr))
      have eh := Ring.mul_inverse_cancel _ (hzt r hr)
      have eh' : Ring.inverse (z r - z t) = -Ring.inverse (z t - z r) := by
        have h1 := Ring.mul_inverse_cancel _
          (hz r (mem_insert_of_mem hr) t (mem_insert_self t S) (hne r hr))
        linear_combination (-Ring.inverse (z t - z r)) * h1 - Ring.inverse (z r - z t) * eh
      rw [eh']
      generalize ratio q qi z S r = T
      generalize Ring.inverse (X - z r) = g at *
      generalize Ring.inverse (z t - z r) = h at *
      generalize Ring.inverse (X - z t) = y at *
      have e1 : y * g - y * h + g * h = 0 := by
        linear_combination (-(y * g)) * eh + (y * h) * eg - (g * h) * ey
      linear_combination (z r * g * T * q) * eh - (q - qi) * z t * z r * T * e1
    rw [key, pow_succ]
    set A := ∑ r ∈ S, z r * Ring.inverse (X - z r) * ratio q qi z S r
    linear_combination (q * (q ^ S.card + (q - qi) * A)) * ey

/-- **`(q - q⁻¹) ∑_r ∏_{s ≠ r} (q z_r - q⁻¹ z_s)/(z_r - z_s) = q^k - q^{-k}`.** -/
theorem sum_prod_ratio (hq : q * qi = 1) (S : Finset ι) (hu : ∀ s ∈ S, IsUnit (z s))
    (hz : ∀ r ∈ S, ∀ s ∈ S, r ≠ s → IsUnit (z r - z s)) :
    (q - qi) * ∑ r ∈ S, ratio q qi z S r = q ^ S.card - qi ^ S.card := by
  have h := prod_eq_partial_fractions q qi z S hz 0 fun s hs => by
    rw [zero_sub]; exact (hu s hs).neg
  have h1 : ∀ s ∈ S, z s * Ring.inverse (0 - z s) = -1 := fun s hs => by
    have := Ring.mul_inverse_cancel (0 - z s) (by rw [zero_sub]; exact (hu s hs).neg)
    linear_combination -this
  have h2 : ∏ s ∈ S, (q * 0 - qi * z s) * Ring.inverse (0 - z s) = qi ^ S.card := by
    rw [← prod_const]
    exact prod_congr rfl fun s hs => by linear_combination (-qi) * h1 s hs
  have h3 : ∑ r ∈ S, z r * Ring.inverse (0 - z r) * ratio q qi z S r
      = -∑ r ∈ S, ratio q qi z S r := by
    rw [← sum_neg_distrib]
    exact sum_congr rfl fun r hr => by rw [h1 r hr]; ring
  rw [h2, h3] at h
  linear_combination h

end PartialFractions

/-! ## Dimensions -/

section Dim

variable {R : Type*} [CommRing R] (u : Rˣ) {k e : ℕ}

/-- `u^d - u^{-d}`. -/
def br (d : ℤ) : R := ((u ^ d : Rˣ) : R) - ((u ^ (-d) : Rˣ) : R)

theorem br_neg (d : ℤ) : br u (-d) = -br u d := by rw [br, br, neg_neg]; ring

theorem br_zero : br u 0 = 0 := by simp [br]

theorem br_eq (d : ℤ) : br u d = ((u ^ (-d) : Rˣ) : R) * (qpow2 u d - 1) := by
  rw [br, qpow2, mul_sub, mul_one, ← Units.val_mul, ← zpow_add]
  congr 3; ring

variable {u}

theorem isUnit_br {N : ℕ} (h : SeparatedUpTo u N) {d : ℤ} (hd : d ≠ 0) (hb : d.natAbs ≤ N) :
    IsUnit (br u d) := by
  rw [br_eq]; exact (Units.isUnit _).mul (h d hd hb)

variable (u) in
/-- `∏_{r < s} (u^{x_r - x_s} - u^{x_s - x_r})`. -/
def dim (x : Fin k → ℤ) : R := ∏ r, ∏ s, if r < s then br u (x r - x s) else 1

theorem dim_eq_zero {x : Fin k → ℤ} {r s : Fin k} (hrs : r < s) (h : br u (x r - x s) = 0) :
    dim u x = 0 :=
  prod_eq_zero (mem_univ r) (prod_eq_zero (mem_univ s) (by rw [if_pos hrs, h]))

/-- The interior of the alcove. -/
def Inside (e : ℕ) (x : Fin k → ℤ) : Prop := ∀ r s : Fin k, r < s → 0 < x r - x s ∧ x r - x s < e

theorem Inside.ne {x : Fin k → ℤ} (h : Inside e x) {r s : Fin k} (hrs : r ≠ s) :
    x r - x s ≠ 0 ∧ (x r - x s).natAbs ≤ e - 1 := by
  rcases lt_or_gt_of_ne hrs with h1 | h1
  · have := h r s h1; omega
  · have := h s r h1; omega

instance (e : ℕ) (x : Fin k → ℤ) : Decidable (Inside e x) :=
  inferInstanceAs (Decidable (∀ r s : Fin k, r < s → 0 < x r - x s ∧ x r - x s < e))

/-- Add a box in row `r`. -/
def add (x : Fin k → ℤ) (r : Fin k) : Fin k → ℤ := fun s => x s + if r = s then 1 else 0

variable (hsep : SeparatedUpTo u (e - 1))

include hsep in
theorem isUnit_dim {x : Fin k → ℤ} (hx : Inside e x) : IsUnit (dim u x) := by
  refine IsUnit.prod_univ_iff.2 fun r => IsUnit.prod_univ_iff.2 fun s => ?_
  split_ifs with h
  · have := hx.ne h.ne
    exact isUnit_br hsep this.1 this.2
  · exact isUnit_one

/-- If a box can not be added then the new weight is zero. -/
theorem dim_add_eq_zero (he : qpow2 u e = 1) {x : Fin k → ℤ} (hx : Inside e x) {r : Fin k}
    (h : ¬Inside e (add x r)) : dim u (add x r) = 0 := by
  unfold Inside at h
  push_neg at h
  obtain ⟨a, b, hab, h⟩ := h
  have h1 := hx a b hab
  have h2 : add x r a - add x r b = 0 ∨ add x r a - add x r b = e := by
    simp only [add] at h ⊢
    by_cases ha : r = a
    · have hb : r ≠ b := fun h => hab.ne (ha.symm.trans h)
      rw [if_pos ha, if_neg hb] at h ⊢
      right
      have := h (by omega); omega
    · by_cases hb : r = b
      · rw [if_neg ha, if_pos hb] at h ⊢
        left
        by_contra h3
        have := h (by omega); omega
      · rw [if_neg ha, if_neg hb] at h ⊢
        have := h (by omega); omega
  refine dim_eq_zero hab ?_
  rcases h2 with h2 | h2 <;> rw [h2]
  · exact br_zero u
  · rw [br_eq, he, sub_self, mul_zero]

/-- `z_r = u^{2 x_r}`. -/
def node (u : Rˣ) (x : Fin k → ℤ) (r : Fin k) : R := qpow2 u (x r)

theorem node_sub (x : Fin k → ℤ) (r s : Fin k) (c : ℤ) :
    ((u ^ c : Rˣ) : R) * node u x r - ((u ^ (-c) : Rˣ) : R) * node u x s
      = ((u ^ (x r + x s) : Rˣ) : R) * br u (x r - x s + c) := by
  simp only [node, qpow2, br, mul_sub, ← Units.val_mul, ← zpow_add]
  congr 3 <;> ring

include hsep in
theorem isUnit_node_sub {x : Fin k → ℤ} (hx : Inside e x) {r s : Fin k} (h : r ≠ s) :
    IsUnit (node u x r - node u x s) := by
  have h1 := node_sub (u := u) x r s 0
  simp only [neg_zero, zpow_zero, Units.val_one, one_mul, add_zero] at h1
  rw [h1]
  have := hx.ne h
  exact (Units.isUnit _).mul (isUnit_br hsep this.1 this.2)

include hsep in
theorem dim_add {x : Fin k → ℤ} (hx : Inside e x) (r : Fin k) :
    dim u (add x r) = dim u x * ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) univ r := by
  let f : Fin k → R := fun s => ((u : R) * node u x r - ((u⁻¹ : Rˣ) : R) * node u x s)
    * Ring.inverse (node u x r - node u x s)
  have hf : ∀ s, r ≠ s → br u (x r - x s) * f s = br u (x r - x s + 1) := fun s hs => by
    have h0 := node_sub (u := u) x r s 0
    have h1 := node_sub (u := u) x r s 1
    simp only [neg_zero, zpow_zero, Units.val_one, one_mul, add_zero, zpow_one, zpow_neg_one] at h0 h1
    have h2 := Ring.mul_inverse_cancel _ (isUnit_node_sub hsep hx hs)
    simp only [f]
    rw [h1]
    linear_combination (br u (x r - x s + 1)) * h2
      - br u (x r - x s + 1) * Ring.inverse (node u x r - node u x s) * h0
  have key : ∀ a b : Fin k, (if a < b then br u (add x r a - add x r b) else 1)
      = (if a < b then br u (x a - x b) else 1)
        * ((if a = r then (if r < b then f b else 1) else 1)
          * (if b = r then (if a < r then f a else 1) else 1)) := fun a b => by
    by_cases hab : a < b
    · rw [if_pos hab, if_pos hab]
      by_cases ha : a = r
      · subst ha
        rw [if_pos rfl, if_pos hab, if_neg hab.ne', mul_one, hf b hab.ne, add, add, if_pos rfl,
          if_neg hab.ne, add_zero]
        congr 1; ring
      · by_cases hb : b = r
        · subst hb
          have := hf a hab.ne'
          rw [if_neg ha, if_pos rfl, if_pos hab, one_mul, add, add, if_neg hab.ne', if_pos rfl,
            show x a + 0 - (x b + 1) = -(x b - x a + 1) by ring, br_neg, ← this,
            show x a - x b = -(x b - x a) by ring, br_neg]
          ring
        · rw [if_neg ha, if_neg hb, add, add, if_neg (Ne.symm ha), if_neg (Ne.symm hb)]
          simp
    · rw [if_neg hab, if_neg hab, one_mul]
      by_cases ha : a = r
      · subst ha
        rw [if_pos rfl, if_neg hab]
        by_cases hb : b = a
        · subst hb; simp
        · simp [hb]
      · rw [if_neg ha, one_mul]
        by_cases hb : b = r
        · subst hb; rw [if_pos rfl, if_neg hab]
        · rw [if_neg hb]
  unfold dim
  simp only [key, prod_mul_distrib]
  congr 1
  have e1 : ∏ a : Fin k, ∏ b : Fin k, (if a = r then (if r < b then f b else 1) else 1)
      = ∏ b, if r < b then f b else 1 := by
    rw [prod_comm]
    exact prod_congr rfl fun b _ => by rw [prod_ite_eq' univ r, if_pos (mem_univ r)]
  have e2 : ∏ a : Fin k, ∏ b : Fin k, (if b = r then (if a < r then f a else 1) else 1)
      = ∏ a, if a < r then f a else 1 :=
    prod_congr rfl fun a _ => by rw [prod_ite_eq' univ r, if_pos (mem_univ r)]
  rw [e1, e2, ← prod_mul_distrib, ratio, ← mul_prod_erase univ _ (mem_univ r)]
  simp only [lt_irrefl, if_false, mul_one, one_mul]
  refine prod_congr rfl fun s hs => ?_
  rcases lt_or_gt_of_ne (ne_of_mem_erase hs) with h | h
  · rw [if_neg h.asymm, if_pos h, one_mul]
  · rw [if_pos h, if_neg h.asymm, mul_one]

include hsep in
/-- `∑_r (u - u⁻¹) dim(x + δ_r) = (u^k - u^{-k}) dim x`. -/
theorem sum_dim {x : Fin k → ℤ} (hx : Inside e x) :
    br u 1 * ∑ r, dim u (add x r) = br u k * dim u x := by
  have h := sum_prod_ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) u.mul_inv univ
    (fun s _ => Units.isUnit _) fun r _ s _ h => isUnit_node_sub hsep hx h
  simp only [dim_add hsep hx, ← mul_sum]
  have h1 : br u 1 = (u : R) - ((u⁻¹ : Rˣ) : R) := by simp [br]
  have h2 : br u k = (u : R) ^ k - ((u⁻¹ : Rˣ) : R) ^ k := by
    rw [br, zpow_natCast, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val,
      Units.val_pow_eq_pow_val]
  rw [card_univ, Fintype.card_fin] at h
  rw [h1, h2, ← h]; ring

include hsep in
/-- `∑_r a_{d(r)} (u - u⁻¹) dim(x + δ_r) = u (u^{k-1} - u^{1-k})/(1 + u²) dim x`, for
`d(r) = x_t - 1 - x_r`, if `x = y + δ_t` with `y` in the alcove. -/
theorem sum_coeff_dim (h2 : IsUnit (1 + (u : R) ^ 2)) (he : qpow2 u e = 1) (h3 : 3 ≤ e)
    {x : Fin k → ℤ} (hx : Inside e x) (t : Fin k)
    {y : Fin k → ℤ} (hy : Inside e y) (hxy : x = add y t) :
    (1 + (u : R) ^ 2) * br u 1 * ∑ r, (if Inside e (add x r) then
        coeff (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r) * dim u (add x r) else 0)
      = u * br u (k - 1) * dim u x := by
  have hk : 0 < k := lt_of_le_of_lt (Nat.zero_le _) t.isLt
  have hz : ∀ r ∈ univ.erase t, ∀ s ∈ univ.erase t, r ≠ s →
      IsUnit (node u x r - node u x s) := fun r _ s _ h => isUnit_node_sub hsep hx h
  have h := sum_prod_ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) u.mul_inv (univ.erase t)
    (fun s _ => Units.isUnit _) hz
  have hreg : ∀ d : ℤ, d ≠ 0 → d.natAbs ≤ e - 1 → IsUnit (num (u : R) ((u⁻¹ : Rˣ) : R) d) :=
    fun d hd hb => by
      have h5 := sub_mul_num u d
      have h6 := hsep d hd hb
      change _ = qpow2 u d - 1 at h5
      rw [← h5] at h6
      exact isUnit_of_mul_isUnit_right h6
  have term : ∀ r, (1 + (u : R) ^ 2) * (if Inside e (add x r) then
        coeff (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r) * dim u (add x r) else 0)
      = if r = t then 0 else u * dim u x * ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) (univ.erase t) r := by
    intro r
    by_cases hr : r = t
    · subst hr
      rw [if_pos rfl, show x r - 1 - x r = -1 by ring, coeff, neg_add_cancel, num_zero, zero_mul,
        mul_zero, zero_mul, ite_self, mul_zero]
    rw [if_neg hr]
    have hratio : ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) univ r
        = ((u : R) * node u x r - ((u⁻¹ : Rˣ) : R) * node u x t)
          * Ring.inverse (node u x r - node u x t)
          * ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) (univ.erase t) r := by
      rw [ratio, ratio, erase_right_comm, mul_prod_erase _ (fun s =>
        ((u : R) * node u x r - ((u⁻¹ : Rˣ) : R) * node u x s)
          * Ring.inverse (node u x r - node u x s)) (mem_erase.2 ⟨Ne.symm hr, mem_univ t⟩)]
    have hrt := hx.ne hr
    have hb : (x t - 1 - x r).natAbs ≤ e - 1 ∧ x t - 1 - x r ≠ 0 := by
      have h5 := hy.ne hr
      subst hxy
      simp only [add, if_true, if_neg (Ne.symm hr)]
      omega
    · have hd := hreg _ hb.2 hb.1
      have hin : (if Inside e (add x r) then
          coeff (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r) * dim u (add x r) else 0)
          = coeff (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r) * dim u (add x r) := by
        split_ifs with h4
        · rfl
        · rw [dim_add_eq_zero he hx h4, mul_zero]
      rw [hin, dim_add hsep hx, hratio]
      have hU : (u : R) * node u x r - ((u⁻¹ : Rˣ) : R) * node u x t
          = -(((u⁻¹ : Rˣ) : R) * node u x r * (u : R) ^ 2) * (qpow2 u (x t - 1 - x r) - 1) := by
        have e1 : node u x t = qpow2 u (x t - 1 - x r) * node u x r * (u : R) ^ 2 := by
          simp only [node, qpow2, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast,
            ← zpow_add]
          congr 2; push_cast; ring
        rw [e1]
        linear_combination (-(u : R) * node u x r) * u.mul_inv
      have hT : node u x r - node u x t = -(((u⁻¹ : Rˣ) : R) * node u x r * (u : R))
          * (((u : R) - ((u⁻¹ : Rˣ) : R)) * num (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r + 1)) := by
        rw [sub_mul_num]
        have e1 : node u x t = ((u ^ (2 * (x t - 1 - x r + 1)) : Rˣ) : R) * node u x r := by
          simp only [node, qpow2, ← Units.val_mul, ← zpow_add]
          congr 2; ring
        rw [e1]
        linear_combination (node u x r * (((u ^ (2 * (x t - 1 - x r + 1)) : Rˣ) : R) - 1)) * u.mul_inv
      have i1 := Ring.mul_inverse_cancel _ (isUnit_node_sub hsep hx hr)
      have i2 := Ring.mul_inverse_cancel _ h2
      have i3 := Ring.mul_inverse_cancel _ hd
      have s1 := sub_mul_num u (x t - 1 - x r)
      change _ = qpow2 u (x t - 1 - x r) - 1 at s1
      rw [← s1] at hU
      rw [coeff, hU]
      set W := Ring.inverse (1 + (u : R) ^ 2)
      set I := Ring.inverse (node u x r - node u x t)
      set N := num (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r)
      set N' := num (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r + 1)
      set J := Ring.inverse N
      set P := ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) (univ.erase t) r
      set y := (u : R) - ((u⁻¹ : Rˣ) : R)
      set z := node u x r
      rw [hT] at i1
      linear_combination (N' * J * dim u x * (-(((u⁻¹ : Rˣ) : R) * z * (u : R) ^ 2) * (y * N) * I * P)) * i2
        + (N' * dim u x * (-(((u⁻¹ : Rˣ) : R) * z * (u : R) ^ 2) * y * I * P)) * i3
        + ((u : R) * dim u x * P) * i1
  have hsum : (1 + (u : R) ^ 2) * ∑ r, (if Inside e (add x r) then
        coeff (u : R) ((u⁻¹ : Rˣ) : R) (x t - 1 - x r) * dim u (add x r) else 0)
      = u * dim u x * ∑ r ∈ univ.erase t,
          ratio (u : R) ((u⁻¹ : Rˣ) : R) (node u x) (univ.erase t) r := by
    rw [mul_sum, mul_sum, sum_congr rfl fun r _ => term r, ← sum_erase_add univ _ (mem_univ t),
      if_pos rfl, add_zero]
    exact sum_congr rfl fun r hr => if_neg (ne_of_mem_erase hr)
  have h1 : br u 1 = (u : R) - ((u⁻¹ : Rˣ) : R) := by simp [br]
  have h2 : br u (k - 1) = (u : R) ^ (k - 1) - ((u⁻¹ : Rˣ) : R) ^ (k - 1) := by
    rw [show ((k : ℤ) - 1) = ((k - 1 : ℕ) : ℤ) by omega, br, zpow_natCast, zpow_neg, zpow_natCast,
      ← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  rw [card_erase_of_mem (mem_univ t), card_univ, Fintype.card_fin] at h
  rw [h1, h2, ← h]
  linear_combination ((u : R) - ((u⁻¹ : Rˣ) : R)) * hsum

end Dim

end QOU.WenzlPath.Alcove
