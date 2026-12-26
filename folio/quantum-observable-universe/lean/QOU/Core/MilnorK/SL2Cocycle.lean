import QOU.Core.MilnorK.PluckerTameSymbol

/-!
# SL2Cocycle

`SL₂` over a commutative ring as a structure of four entries, its action on `k²` and the Matsumoto 2-cocycle `σ : SL₂(k) × SL₂(k) → K₂(k)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace QOU.Core.MilnorK
section Ring
variable {k : Type*} [CommRing k]

variable (k) in
/-- `SL₂(k)`, written out by its four entries -/
@[ext] structure SL2 where
  a : k
  b : k
  c : k
  d : k
  one_eq : a * d - b * c = 1

namespace SL2
instance : Mul (SL2 k) := ⟨fun g h => ⟨g.a * h.a + g.b * h.c, g.a * h.b + g.b * h.d, g.c * h.a + g.d * h.c, g.c * h.b + g.d * h.d,
  by linear_combination (h.a * h.d - h.b * h.c) * g.one_eq + h.one_eq⟩⟩
instance : One (SL2 k) := ⟨⟨1, 0, 0, 1, by ring⟩⟩
instance : Inv (SL2 k) := ⟨fun g => ⟨g.d, -g.b, -g.c, g.a, by linear_combination g.one_eq⟩⟩
@[simp] theorem mul_a (g h : SL2 k) : (g * h).a = g.a * h.a + g.b * h.c := rfl
@[simp] theorem mul_b (g h : SL2 k) : (g * h).b = g.a * h.b + g.b * h.d := rfl
@[simp] theorem mul_c (g h : SL2 k) : (g * h).c = g.c * h.a + g.d * h.c := rfl
@[simp] theorem mul_d (g h : SL2 k) : (g * h).d = g.c * h.b + g.d * h.d := rfl
@[simp] theorem one_a : (1 : SL2 k).a = 1 := rfl
@[simp] theorem one_b : (1 : SL2 k).b = 0 := rfl
@[simp] theorem one_c : (1 : SL2 k).c = 0 := rfl
@[simp] theorem one_d : (1 : SL2 k).d = 1 := rfl
@[simp] theorem inv_a (g : SL2 k) : g⁻¹.a = g.d := rfl
@[simp] theorem inv_b (g : SL2 k) : g⁻¹.b = -g.b := rfl
@[simp] theorem inv_c (g : SL2 k) : g⁻¹.c = -g.c := rfl
@[simp] theorem inv_d (g : SL2 k) : g⁻¹.d = g.a := rfl
instance : Group (SL2 k) where
  mul_assoc g h l := by ext <;> simp <;> ring
  one_mul g := by ext <;> simp
  mul_one g := by ext <;> simp
  inv_mul_cancel g := by ext <;> simp <;> first | ring1 | linear_combination g.one_eq

/-- the image under a ring homomorphism -/
def map {S : Type*} [CommRing S] (f : k →+* S) : SL2 k →* SL2 S where
  toFun g := ⟨f g.a, f g.b, f g.c, f g.d, by rw [← map_mul, ← map_mul, ← map_sub, g.one_eq, map_one]⟩
  map_one' := by ext <;> simp
  map_mul' g h := by ext <;> simp

@[simp] theorem map_a {S : Type*} [CommRing S] (f : k →+* S) (g : SL2 k) : (map f g).a = f g.a := rfl
@[simp] theorem map_c {S : Type*} [CommRing S] (f : k →+* S) (g : SL2 k) : (map f g).c = f g.c := rfl
end SL2
end Ring

variable {k : Type*} [Field k]
namespace SL2

/-- a matrix times a column vector -/
def act (g : SL2 k) (r : k × k) : k × k := (g.a * r.1 + g.b * r.2, g.c * r.1 + g.d * r.2)

theorem act_mul (g h : SL2 k) (r : k × k) : act g (act h r) = act (g * h) r := by
  simp only [act, mul_a, mul_b, mul_c, mul_d, Prod.mk.injEq]; constructor <;> ring
theorem act_one (r : k × k) : act 1 r = r := by simp [act]
theorem act_smul (s : k) (r : k × k) (g : SL2 k) : act g (s • r) = s • act g r := by
  simp only [act, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.smul_mk, Prod.mk.injEq]; constructor <;> ring
theorem det_act (p q : k × k) (g : SL2 k) : QOU.Core.MilnorK.det (act g p) (act g q) = QOU.Core.MilnorK.det p q := by
  simp only [QOU.Core.MilnorK.det, act]; linear_combination (p.1 * q.2 - p.2 * q.1) * g.one_eq
theorem act_ne_zero {r : k × k} (hr : r ≠ 0) (g : SL2 k) : act g r ≠ 0 := fun h => hr (by
  have := act_mul g⁻¹ g r
  rw [inv_mul_cancel, act_one, h] at this
  rw [← this]; simp [act])

variable [DecidableEq k]
theorem E_act {p q : k × k} (hp : p ≠ 0) (hq : q ≠ 0) (g : SL2 k) : E (act g p) (act g q) = E p q := by
  by_cases h : QOU.Core.MilnorK.det p q = 0
  · obtain ⟨t, rfl⟩ := exists_smul hp hq h
    rw [act_smul, E_same' (act_ne_zero hq g), E_same' hq]
  · unfold E; rw [det_act, if_neg h, if_neg h]

theorem tau_act {p0 p1 p2 : k × k} (h0 : p0 ≠ 0) (h1 : p1 ≠ 0) (h2 : p2 ≠ 0) (g : SL2 k) :
    tau (act g p0) (act g p1) (act g p2) = tau p0 p1 p2 := by
  unfold tau; rw [E_act h1 h0, E_act h2 h0, E_act h2 h1]
end SL2

open SL2
variable [DecidableEq k]

/-- the base vector `(1, 0)` -/
def w0 : k × k := (1, 0)
theorem w0_ne : (w0 : k × k) ≠ 0 := fun h => one_ne_zero (congrArg Prod.fst h)

/-- the cocycle of the central extension of `SL₂(k)` by `K₂(k)` -/
noncomputable def sigma (g h : SL2 k) : MilnorK2 k := tau w0 (act g w0) (act (g * h) w0)

theorem s2_one_left (y : k) : s2 1 y = 0 := by
  unfold s2; rw [dif_neg one_ne_zero]; split_ifs
  · rfl
  · rw [show Units.mk0 (1 : k) one_ne_zero = 1 from Units.ext rfl, sym2_one_left]
theorem s2_one_right (x : k) : s2 x 1 = 0 := by
  unfold s2; split_ifs
  · rfl
  · rfl
  · rw [show Units.mk0 (1 : k) one_ne_zero = 1 from Units.ext rfl, sym2_one_right]

theorem E_self {p : k × k} (hp : p ≠ 0) : E p p = 1 := by
  have := E_same' hp 1; rwa [Units.val_one, one_smul] at this

theorem sigma_one_left (h : SL2 k) : sigma 1 h = 0 := by
  unfold sigma tau; rw [act_one, one_mul, E_self w0_ne, ← s2_one_right (1 / E (act h w0) w0)]
  congr 1; exact div_self (E_ne_zero (act_ne_zero w0_ne h) w0_ne)
theorem sigma_one_right (g : SL2 k) : sigma g 1 = 0 := by
  unfold sigma tau; rw [mul_one, div_self (E_ne_zero (act_ne_zero w0_ne g) w0_ne), s2_one_left]

theorem sigma_cocycle (g h l : SL2 k) : sigma g h + sigma (g * h) l = sigma h l + sigma g (h * l) := by
  have e := T4_eq_zero w0_ne (act_ne_zero w0_ne g) (act_ne_zero w0_ne (g * h)) (act_ne_zero w0_ne (g * h * l))
  have i : tau (act g w0) (act (g * h) w0) (act (g * h * l) w0) = sigma h l := by
    rw [← act_mul g h, mul_assoc, ← act_mul g (h * l), tau_act w0_ne (act_ne_zero w0_ne h) (act_ne_zero w0_ne (h * l))]; rfl
  unfold T4 at e
  rw [i] at e
  have j : tau w0 (act g w0) (act (g * h * l) w0) = sigma g (h * l) := by rw [mul_assoc]; rfl
  have j' : tau w0 (act (g * h) w0) (act (g * h * l) w0) = sigma (g * h) l := rfl
  have j'' : tau w0 (act g w0) (act (g * h) w0) = sigma g h := rfl
  rw [j, j', j''] at e
  rw [← sub_eq_zero, ← e]; abel
end QOU.Core.MilnorK
