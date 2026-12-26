import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.LambRealStateSum.SecondOrderJet — expansions to second order in a small vector

An electron has the small momentum `2t(a, b)`, with `t³ = 0`. The scalars in the sum over states depend
on it through `b t` (the part along the photon) and `a² t²` only. `Jet R` is the commutative ring of
such expansions, `c₀ + c₁ bt + (c_a a² + c_b b²) t²`, and `Jet.ev` its evaluation, a ring map.

No division, no limit, no measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

/-- The expansion `c₀ + c₁ bt + (c_a a² + c_b b²) t²`. -/
@[ext] structure Jet (R : Type*) where
  /-- order zero -/
  c0 : R
  /-- coefficient of `bt` -/
  c1 : R
  /-- coefficient of `a²t²` -/
  ca : R
  /-- coefficient of `b²t²` -/
  cb : R

namespace Jet

variable {R : Type*} [CommRing R]

instance : Zero (Jet R) := ⟨⟨0, 0, 0, 0⟩⟩
instance : One (Jet R) := ⟨⟨1, 0, 0, 0⟩⟩
instance : Add (Jet R) := ⟨fun f g => ⟨f.c0 + g.c0, f.c1 + g.c1, f.ca + g.ca, f.cb + g.cb⟩⟩
instance : Neg (Jet R) := ⟨fun f => ⟨-f.c0, -f.c1, -f.ca, -f.cb⟩⟩
instance : Sub (Jet R) := ⟨fun f g => ⟨f.c0 - g.c0, f.c1 - g.c1, f.ca - g.ca, f.cb - g.cb⟩⟩
instance : Mul (Jet R) := ⟨fun f g => ⟨f.c0 * g.c0, f.c0 * g.c1 + f.c1 * g.c0,
  f.c0 * g.ca + f.ca * g.c0, f.c0 * g.cb + f.cb * g.c0 + f.c1 * g.c1⟩⟩
instance : NatCast (Jet R) := ⟨fun n => ⟨n, 0, 0, 0⟩⟩

theorem zero_c0 : (0 : Jet R).c0 = 0 := rfl
theorem zero_c1 : (0 : Jet R).c1 = 0 := rfl
theorem zero_ca : (0 : Jet R).ca = 0 := rfl
theorem zero_cb : (0 : Jet R).cb = 0 := rfl
theorem one_c0 : (1 : Jet R).c0 = 1 := rfl
theorem one_c1 : (1 : Jet R).c1 = 0 := rfl
theorem one_ca : (1 : Jet R).ca = 0 := rfl
theorem one_cb : (1 : Jet R).cb = 0 := rfl
theorem add_c0 (f g : Jet R) : (f + g).c0 = f.c0 + g.c0 := rfl
theorem add_c1 (f g : Jet R) : (f + g).c1 = f.c1 + g.c1 := rfl
theorem add_ca (f g : Jet R) : (f + g).ca = f.ca + g.ca := rfl
theorem add_cb (f g : Jet R) : (f + g).cb = f.cb + g.cb := rfl
theorem sub_c0 (f g : Jet R) : (f - g).c0 = f.c0 - g.c0 := rfl
theorem sub_c1 (f g : Jet R) : (f - g).c1 = f.c1 - g.c1 := rfl
theorem sub_ca (f g : Jet R) : (f - g).ca = f.ca - g.ca := rfl
theorem sub_cb (f g : Jet R) : (f - g).cb = f.cb - g.cb := rfl
theorem neg_c0 (f : Jet R) : (-f).c0 = -f.c0 := rfl
theorem neg_c1 (f : Jet R) : (-f).c1 = -f.c1 := rfl
theorem neg_ca (f : Jet R) : (-f).ca = -f.ca := rfl
theorem neg_cb (f : Jet R) : (-f).cb = -f.cb := rfl
theorem mul_c0 (f g : Jet R) : (f * g).c0 = f.c0 * g.c0 := rfl
theorem mul_c1 (f g : Jet R) : (f * g).c1 = f.c0 * g.c1 + f.c1 * g.c0 := rfl
theorem mul_ca (f g : Jet R) : (f * g).ca = f.c0 * g.ca + f.ca * g.c0 := rfl
theorem mul_cb (f g : Jet R) : (f * g).cb = f.c0 * g.cb + f.cb * g.c0 + f.c1 * g.c1 := rfl
theorem natCast_c0 (n : ℕ) : (n : Jet R).c0 = n := rfl
theorem natCast_c1 (n : ℕ) : (n : Jet R).c1 = 0 := rfl
theorem natCast_ca (n : ℕ) : (n : Jet R).ca = 0 := rfl
theorem natCast_cb (n : ℕ) : (n : Jet R).cb = 0 := rfl

instance : CommRing (Jet R) where
  add_assoc _ _ _ := by ext <;> simp only [add_c0, add_c1, add_ca, add_cb] <;> ring
  zero_add _ := by ext <;> simp only [add_c0, add_c1, add_ca, add_cb, zero_c0, zero_c1, zero_ca, zero_cb] <;> ring
  add_zero _ := by ext <;> simp only [add_c0, add_c1, add_ca, add_cb, zero_c0, zero_c1, zero_ca, zero_cb] <;> ring
  add_comm _ _ := by ext <;> simp only [add_c0, add_c1, add_ca, add_cb] <;> ring
  neg_add_cancel _ := by
    ext <;> simp only [add_c0, add_c1, add_ca, add_cb, neg_c0, neg_c1, neg_ca, neg_cb, zero_c0, zero_c1, zero_ca, zero_cb] <;> ring
  sub_eq_add_neg _ _ := by
    ext <;> simp only [add_c0, add_c1, add_ca, add_cb, neg_c0, neg_c1, neg_ca, neg_cb, sub_c0, sub_c1, sub_ca, sub_cb] <;> ring
  mul_assoc _ _ _ := by ext <;> simp only [mul_c0, mul_c1, mul_ca, mul_cb] <;> ring
  mul_comm _ _ := by ext <;> simp only [mul_c0, mul_c1, mul_ca, mul_cb] <;> ring
  one_mul _ := by ext <;> simp only [mul_c0, mul_c1, mul_ca, mul_cb, one_c0, one_c1, one_ca, one_cb] <;> ring
  mul_one _ := by ext <;> simp only [mul_c0, mul_c1, mul_ca, mul_cb, one_c0, one_c1, one_ca, one_cb] <;> ring
  left_distrib _ _ _ := by ext <;> simp only [add_c0, add_c1, add_ca, add_cb, mul_c0, mul_c1, mul_ca, mul_cb] <;> ring
  right_distrib _ _ _ := by ext <;> simp only [add_c0, add_c1, add_ca, add_cb, mul_c0, mul_c1, mul_ca, mul_cb] <;> ring
  zero_mul _ := by ext <;> simp only [mul_c0, mul_c1, mul_ca, mul_cb, zero_c0, zero_c1, zero_ca, zero_cb] <;> ring
  mul_zero _ := by ext <;> simp only [mul_c0, mul_c1, mul_ca, mul_cb, zero_c0, zero_c1, zero_ca, zero_cb] <;> ring
  nsmul := nsmulRec
  zsmul := zsmulRec
  natCast_zero := by ext <;> simp only [natCast_c0, natCast_c1, natCast_ca, natCast_cb, zero_c0, zero_c1, zero_ca, zero_cb, Nat.cast_zero]
  natCast_succ _ := by
    ext <;> simp only [natCast_c0, natCast_c1, natCast_ca, natCast_cb, one_c0, one_c1, one_ca, one_cb, add_c0, add_c1, add_ca, add_cb, Nat.cast_succ] <;> ring

theorem ofNat_c0 (n : ℕ) [n.AtLeastTwo] : (ofNat(n) : Jet R).c0 = ofNat(n) := rfl
theorem ofNat_c1 (n : ℕ) [n.AtLeastTwo] : (ofNat(n) : Jet R).c1 = 0 := rfl
theorem ofNat_ca (n : ℕ) [n.AtLeastTwo] : (ofNat(n) : Jet R).ca = 0 := rfl
theorem ofNat_cb (n : ℕ) [n.AtLeastTwo] : (ofNat(n) : Jet R).cb = 0 := rfl

/-- The part `bt` along the photon. -/
def ta : Jet R := ⟨0, 1, 0, 0⟩
/-- `a²t²`. -/
def al : Jet R := ⟨0, 0, 1, 0⟩
/-- `b²t²`. -/
def bt : Jet R := ⟨0, 0, 0, 1⟩
/-- The same expansion for the opposite momentum. -/
def flip (f : Jet R) : Jet R := ⟨f.c0, -f.c1, f.ca, f.cb⟩

/-- Evaluation at a momentum with `t³ = 0`. -/
def ev {t : R} (ht : t ^ 3 = 0) (a b : R) : Jet R →+* R where
  toFun f := f.c0 + f.c1 * (b * t) + (f.ca * a ^ 2 + f.cb * b ^ 2) * t ^ 2
  map_one' := by simp only [one_c0, one_c1, one_ca, one_cb]; ring
  map_zero' := by simp only [zero_c0, zero_c1, zero_ca, zero_cb]; ring
  map_add' f g := by simp only [add_c0, add_c1, add_ca, add_cb]; ring
  map_mul' f g := by
    simp only [mul_c0, mul_c1, mul_ca, mul_cb]
    linear_combination (-(f.c1 * b * (g.ca * a ^ 2 + g.cb * b ^ 2)
      + g.c1 * b * (f.ca * a ^ 2 + f.cb * b ^ 2)
      + t * (f.ca * a ^ 2 + f.cb * b ^ 2) * (g.ca * a ^ 2 + g.cb * b ^ 2))) * ht

theorem ev_apply {t : R} (ht : t ^ 3 = 0) (a b : R) (f : Jet R) :
    ev ht a b f = f.c0 + f.c1 * (b * t) + (f.ca * a ^ 2 + f.cb * b ^ 2) * t ^ 2 := rfl

theorem ev_flip {t : R} (ht : t ^ 3 = 0) (a b : R) (f : Jet R) :
    ev ht a b f.flip = ev ht (-a) (-b) f := by
  simp only [ev_apply, flip]; ring

end Jet

/-- Reduce a component of a jet expression to a ring expression. -/
macro "jet_simp" : tactic => `(tactic| simp only [Jet.zero_c0, Jet.zero_c1, Jet.zero_ca, Jet.zero_cb, Jet.add_c0, Jet.add_c1,
    Jet.add_ca, Jet.add_cb, Jet.sub_c0, Jet.sub_c1, Jet.sub_ca, Jet.sub_cb,
    Jet.neg_c0, Jet.neg_c1, Jet.neg_ca, Jet.neg_cb, Jet.mul_c0, Jet.mul_c1,
    Jet.mul_ca, Jet.mul_cb, Jet.one_c0, Jet.one_c1, Jet.one_ca, Jet.one_cb,
    Jet.ofNat_c0, Jet.ofNat_c1, Jet.ofNat_ca, Jet.ofNat_cb, Jet.ta, Jet.al,
    Jet.bt, Jet.flip, sq, pow_three])

end QOU.Observations.LambRealStateSum
