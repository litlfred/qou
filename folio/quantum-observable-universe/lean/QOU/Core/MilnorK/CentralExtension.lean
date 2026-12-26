import QOU.Core.MilnorK.SL2Cocycle

/-!
# CentralExtension

The central extension of `SL₂(k)` by `K₂(k)` from the cocycle `σ`, and `2 {l, m} = 0` for commuting upper triangular matrices with diagonal entries `l, m` that lift to commuting elements.
-/

set_option autoImplicit false
namespace QOU.Core.MilnorK
variable {k : Type*} [Field k] [DecidableEq k]
open SL2

theorem sigma_inv_comm (g : SL2 k) : sigma g⁻¹ g = sigma g g⁻¹ := by
  have := sigma_cocycle g g⁻¹ g
  rw [mul_inv_cancel, inv_mul_cancel, sigma_one_left, sigma_one_right, add_zero, add_zero] at this
  exact this.symm

variable (k) in
/-- the central extension of `SL₂(k)` by `K₂(k)` defined by `sigma` -/
@[ext] structure Ext where
  z : MilnorK2 k
  g : SL2 k

namespace Ext
noncomputable section
instance : Mul (Ext k) := ⟨fun x y => ⟨x.z + y.z + sigma x.g y.g, x.g * y.g⟩⟩
instance : One (Ext k) := ⟨⟨0, 1⟩⟩
instance : Inv (Ext k) := ⟨fun x => ⟨-x.z - sigma x.g x.g⁻¹, x.g⁻¹⟩⟩
@[simp] theorem mul_z (x y : Ext k) : (x * y).z = x.z + y.z + sigma x.g y.g := rfl
@[simp] theorem mul_g (x y : Ext k) : (x * y).g = x.g * y.g := rfl
@[simp] theorem one_z : (1 : Ext k).z = 0 := rfl
@[simp] theorem one_g : (1 : Ext k).g = 1 := rfl
@[simp] theorem inv_z (x : Ext k) : x⁻¹.z = -x.z - sigma x.g x.g⁻¹ := rfl
@[simp] theorem inv_g (x : Ext k) : x⁻¹.g = x.g⁻¹ := rfl

instance : Group (Ext k) where
  mul_assoc x y w := by
    refine Ext.ext ?_ ?_
    · simp only [mul_z, mul_g]
      have := sigma_cocycle x.g y.g w.g
      rw [← sub_eq_zero] at this ⊢; rw [← this]; abel
    · simp only [mul_g, mul_assoc]
  one_mul x := Ext.ext (by simp [sigma_one_left]) (by simp)
  mul_one x := Ext.ext (by simp [sigma_one_right]) (by simp)
  inv_mul_cancel x := by
    refine Ext.ext ?_ ?_
    · simp only [mul_z, inv_z, inv_g, one_z, sigma_inv_comm]; abel
    · simp

/-- the projection to `SL₂(k)` -/
def proj : Ext k →* SL2 k where
  toFun x := x.g
  map_one' := rfl
  map_mul' _ _ := rfl

/-- the central subgroup -/
def central (a : MilnorK2 k) : Ext k := ⟨a, 1⟩

theorem central_mul (a : MilnorK2 k) (x : Ext k) : central a * x = ⟨a + x.z, x.g⟩ := by
  refine Ext.ext ?_ ?_
  · change a + x.z + sigma 1 x.g = _; rw [sigma_one_left, add_zero]
  · exact one_mul (x.g)
end
end Ext

theorem upper_act {g : SL2 k} (hg : g.c = 0) (r : k) : act g (r • w0) = (g.a * r) • w0 := by
  simp only [act, w0, hg, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; constructor <;> ring

theorem upper_a_ne {g : SL2 k} (hg : g.c = 0) : g.a ≠ 0 := fun h => by
  have := g.one_eq; rw [h, hg] at this; simp at this

/-- `sigma` on two upper triangular matrices -/
theorem sigma_upper {g h : SL2 k} (hg : g.c = 0) (hh : h.c = 0) :
    sigma g h = sym2 (Units.mk0 h.a (upper_a_ne hh)) (Units.mk0 g.a (upper_a_ne hg)) := by
  set l := Units.mk0 g.a (upper_a_ne hg); set m := Units.mk0 h.a (upper_a_ne hh)
  have e1 : act g w0 = ((l : k)) • (w0 : k × k) := by
    have := upper_act hg 1; rwa [one_smul, mul_one] at this
  have e2 : act (g * h) w0 = ((l * m : kˣ) : k) • (w0 : k × k) := by
    rw [← act_mul, ← one_smul k (w0 : k × k), upper_act hh, upper_act hg, mul_one, one_smul]; rfl
  unfold sigma tau
  rw [e1, e2, E_same' w0_ne, E_same' w0_ne, E_same w0_ne, ← Units.val_div_eq_div_val, ← Units.val_div_eq_div_val, s2_coe]
  have a1 : l / (l * m) = m⁻¹ := by
    rw [div_eq_mul_inv, mul_inv, ← mul_assoc, mul_inv_cancel, one_mul]
  have a2 : l * m / l / (l * m) = l⁻¹ := by
    rw [div_eq_mul_inv, div_eq_mul_inv, mul_inv, mul_comm l m, mul_assoc m l l⁻¹, mul_inv_cancel,
      mul_one, mul_left_comm, mul_inv_cancel, mul_one]
  rw [a1, a2, sym2_inv_left, sym2_inv_right, neg_neg]

/-- **commuting lifts of commuting upper triangular matrices**: if lifts of `g` and `h` to the central
extension commute, then `2 {l, m} = 0` for their diagonal entries `l` and `m`. -/
theorem two_sym2_eq_zero_of_commute {X Y : Ext k} (hX : X.g.c = 0) (hY : Y.g.c = 0) (hc : X * Y = Y * X) :
    2 • sym2 (Units.mk0 X.g.a (upper_a_ne hX)) (Units.mk0 Y.g.a (upper_a_ne hY)) = 0 := by
  have hz := congrArg Ext.z hc
  simp only [Ext.mul_z, sigma_upper hX hY, sigma_upper hY hX] at hz
  have : sym2 (Units.mk0 Y.g.a (upper_a_ne hY)) (Units.mk0 X.g.a (upper_a_ne hX)) =
      sym2 (Units.mk0 X.g.a (upper_a_ne hX)) (Units.mk0 Y.g.a (upper_a_ne hY)) := by
    rw [add_comm Y.z X.z] at hz; exact add_left_cancel hz
  rw [sym2_skew] at this
  rw [two_smul]; nth_rewrite 1 [← neg_neg (sym2 _ _), this]; abel
end QOU.Core.MilnorK
