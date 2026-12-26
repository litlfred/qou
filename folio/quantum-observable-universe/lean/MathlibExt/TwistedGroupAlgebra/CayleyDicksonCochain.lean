import MathlibExt.TwistedGroupAlgebra.Involution
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination

/-!
# The Cayley–Dickson process on cochains

Let `F` be a cochain on `G`, `s : G → Rˣ` with `s(1) = 1`, and `α : Rˣ`. The doubled cochain `F̄` on
`G × ℤ/2` is
`F̄(x, y) = F(x, y)`, `F̄(x, νy) = s(x) F(x, y)`, `F̄(νx, y) = F(y, x)`, `F̄(νx, νy) = α s(x) F(y, x)`.

* `double_standard` : the standard process (`s(x) = F(x, x)`, `α = -1`) keeps `F(x, x) = -1` for
  `x ≠ 1`, `F² = 1` and altercommutativity (Proposition 4.2);
* `assoc_double` : the eight values of the associativity cocycle of `F̄` (Proposition 4.5);
* `assoc_double_eq_one_iff` : it is trivial iff that of `F` is and `F` is symmetric (Corollary 4.6).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 4
(arXiv:math/9802116).
-/

set_option autoImplicit false

namespace UnitCochain

variable {G R : Type*} [CommRing R]

/-- The group with two elements, written multiplicatively. -/
abbrev C2 : Type := Multiplicative (ZMod 2)

/-- The generator of `C2`. -/
abbrev nu : C2 := Multiplicative.ofAdd 1

theorem nu_ne_one : nu ≠ 1 := by decide
@[simp] theorem nu_mul_nu : nu * nu = 1 := by decide
theorem C2.cases (i : C2) : i = 1 ∨ i = nu :=
  (by decide : ∀ i : ZMod 2, i = 0 ∨ i = 1) i

section Magma
variable [MulOneClass G]

/-- The doubled cochain of the Cayley–Dickson process. -/
def double (F : UnitCochain G R) (s : G → Rˣ) (hs : s 1 = 1) (α : Rˣ) :
    UnitCochain (G × C2) R where
  toFun x y :=
    if x.2 = 1 then (if y.2 = 1 then F x.1 y.1 else s x.1 * F x.1 y.1)
    else (if y.2 = 1 then F y.1 x.1 else α * s x.1 * F y.1 x.1)
  one_left' y := by simp [hs]
  one_right' x := by simp

/-- The doubled sign function `s̄(x) = s(x)`, `s̄(νx) = -1`. -/
def doubleSign (s : G → Rˣ) : G × C2 → Rˣ := fun x => if x.2 = 1 then s x.1 else -1

variable (F : UnitCochain G R) (s : G → Rˣ) (hs : s 1 = 1) (α : Rˣ)

@[simp] theorem double_one_one (x y : G) : F.double s hs α (x, 1) (y, 1) = F x y := by simp [double]
@[simp] theorem double_one_nu (x y : G) : F.double s hs α (x, 1) (y, nu) = s x * F x y := by
  simp [double]
@[simp] theorem double_nu_one (x y : G) : F.double s hs α (x, nu) (y, 1) = F y x := by simp [double]
@[simp] theorem double_nu_nu (x y : G) :
    F.double s hs α (x, nu) (y, nu) = α * s x * F y x := by simp [double]
omit [MulOneClass G] in
@[simp] theorem doubleSign_one (x : G) : doubleSign s (x, 1) = s x := by simp [doubleSign]
omit [MulOneClass G] in
@[simp] theorem doubleSign_nu (x : G) : doubleSign s (x, nu) = -1 := by simp [doubleSign]

/-- **Albuquerque–Majid, Proposition 4.2.** Let `F(x, x) = -1` for `x ≠ 1`. For the standard
Cayley–Dickson process, `s(x) = F(x, x)` and `α = -1`, the doubled cochain again has
`F̄(x, x) = -1` for `x ≠ 1`; the doubled sign is again `F̄(x, x)`; if `F² = 1` then `F̄² = 1`; and if
`F` is altercommutative then so is `F̄`.

Cited result: arxiv-math-9802116v1#proposition:4.2 -/
theorem double_standard (hd : ∀ x, x ≠ 1 → F x x = -1) :
    let D := F.double (fun x => F x x) (F.one_left 1) (-1)
    (∀ x, x ≠ 1 → D x x = -1) ∧ (∀ x, doubleSign (fun x => F x x) x = D x x) ∧
      ((∀ x y, F x y ^ 2 = 1) → ∀ x y, D x y ^ 2 = 1) ∧
      (F.IsAltercommutative → D.IsAltercommutative) := by
  have sq : ∀ x, F x x * F x x = 1 := by
    intro x
    rcases eq_or_ne x 1 with rfl | hx
    · simp
    · rw [hd x hx]; simp
  have dn : ∀ x, F.double (fun x => F x x) (F.one_left 1) (-1) (x, nu) (x, nu) = -1 := by
    intro x
    rw [double_nu_nu, mul_assoc, sq, mul_one]
  intro D
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro ⟨x, i⟩ h
    rcases C2.cases i with rfl | rfl
    · have hx : x ≠ 1 := fun e => h (by rw [e]; rfl)
      simpa [D] using hd x hx
    · exact dn x
  · rintro ⟨x, i⟩
    rcases C2.cases i with rfl | rfl
    · simp [D]
    · rw [doubleSign_nu]; exact (dn x).symm
  · rintro F2 ⟨x, i⟩ ⟨y, j⟩
    rcases C2.cases i with rfl | rfl <;> rcases C2.cases j with rfl | rfl <;>
      simp [D, F2, mul_pow]
  · intro hF
    have hF' : ∀ x y : G, x ≠ 1 → y ≠ 1 → x ≠ y → F x y = -F y x := by
      intro x y hx hy hxy
      have := hF x y hx hy hxy
      rw [braid, div_eq_iff_eq_mul] at this
      simpa using this
    rintro ⟨x, i⟩ ⟨y, j⟩ hx hy hxy
    rw [braid, div_eq_iff_eq_mul, neg_one_mul]
    rcases C2.cases i with rfl | rfl <;> rcases C2.cases j with rfl | rfl
    · have hx' : x ≠ 1 := fun e => hx (by rw [e]; rfl)
      have hy' : y ≠ 1 := fun e => hy (by rw [e]; rfl)
      simpa [D] using hF' x y hx' hy' fun e => hxy (by rw [e])
    · have hx' : x ≠ 1 := fun e => hx (by rw [e]; rfl)
      simp [D, hd x hx']
    · have hy' : y ≠ 1 := fun e => hy (by rw [e]; rfl)
      simp [D, hd y hy']
    · have hxy' : x ≠ y := fun e => hxy (by rw [e])
      simp only [D, double_nu_nu]
      rcases eq_or_ne x 1 with rfl | hx'
      · simp [hd y hxy'.symm]
      rcases eq_or_ne y 1 with rfl | hy'
      · simp [hd x hxy']
      rw [hd x hx', hd y hy', hF' y x hy' hx' hxy'.symm]; simp

end Magma

section Comm
variable [CommMonoid G] (F : UnitCochain G R) (s : G → Rˣ) (hs : s 1 = 1) (α : Rˣ)

/-- **Albuquerque–Majid, Proposition 4.5.** Let the diagonal map `x ↦ s(x) x` be an involution, that
is `s² = 1` and `R(x, y) = s(x) s(y) / s(xy)`. The associativity cocycle of the Cayley–Dickson double
is given by the following eight values.

Cited result: arxiv-math-9802116v1#proposition:4.5 -/
theorem assoc_double (h2 : ∀ x, s x * s x = 1)
    (h : ∀ x y, F.braid x y = s x * s y / s (x * y)) (x y z : G) :
    let D := F.double s hs α
    D.assoc (x, 1) (y, 1) (z, 1) = F.assoc x y z ∧
    D.assoc (x, nu) (y, 1) (z, 1) = F.braid y z * F.assoc x y z ∧
    D.assoc (x, 1) (y, nu) (z, 1) = F.braid y z * F.braid (x * y) z * F.assoc x y z ∧
    D.assoc (x, 1) (y, 1) (z, nu) = F.braid x y * F.assoc x y z ∧
    D.assoc (x, nu) (y, nu) (z, 1) = F.braid (x * y) z * F.assoc x y z ∧
    D.assoc (x, nu) (y, 1) (z, nu) = F.braid y z * F.braid x y * F.assoc x y z ∧
    D.assoc (x, 1) (y, nu) (z, nu) = F.braid x (y * z) * F.assoc x y z ∧
    D.assoc (x, nu) (y, nu) (z, nu) = F.braid (x * y) z * F.braid x y * F.assoc x y z := by
  intro D
  -- work in the additive group of units
  obtain ⟨f, f0⟩ : ∃ f : G → G → Additive Rˣ, ∀ a b, Additive.ofMul (F a b) = f a b :=
    ⟨_, fun _ _ => rfl⟩
  obtain ⟨t, t0⟩ : ∃ t : G → Additive Rˣ, ∀ a, Additive.ofMul (s a) = t a := ⟨_, fun _ => rfl⟩
  have t2 : ∀ a, (2 : ℤ) • t a = 0 := fun a => by
    rw [two_zsmul, ← t0, ← ofMul_mul, h2, ofMul_one]
  have t2' : ∀ a, (-2 : ℤ) • t a = 0 := fun a => by rw [neg_zsmul, t2, neg_zero]
  have t4 : ∀ a, (-4 : ℤ) • t a = 0 := fun a => by
    rw [show (-4 : ℤ) = -2 * 2 by norm_num, mul_zsmul, t2, zsmul_zero]
  have hf : ∀ a b, f a b - f b a = t a + t b - t (a * b) := fun a b => by
    have := congrArg Additive.ofMul (h a b)
    simpa only [braid, ofMul_mul, ofMul_div, f0, t0] using this
  have sw : ∀ a b, f b a = f a b - t a - t b + t (a * b) := fun a b => by
    rw [← sub_sub_cancel (f a b) (f b a), hf]; abel
  have e1 : f y x = f x y - t x - t y + t (x * y) := sw x y
  have e2 : f z y = f y z - t y - t z + t (y * z) := sw y z
  have e3 : f z (x * y) = f (x * y) z - t (x * y) - t z + t (x * y * z) :=
    sw (x * y) z
  have e4 : f (y * z) x = f x (y * z) - t x - t (y * z) + t (x * y * z) := by
    rw [mul_assoc]; exact sw x (y * z)
  have a1 : ∀ a b : G, (a, (1 : C2)) * (b, 1) = (a * b, 1) := fun _ _ => rfl
  have a2 : ∀ a b : G, (a, nu) * (b, 1) = (a * b, nu) := fun _ _ => rfl
  have a3 : ∀ a b : G, (a, (1 : C2)) * (b, nu) = (a * b, nu) := fun _ _ => rfl
  have a4 : ∀ a b : G, (a, nu) * (b, nu) = (a * b, 1) := fun a b =>
    Prod.ext rfl nu_mul_nu
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [D, assoc, braid, a1, a2, a3, a4, double_one_one, double_one_nu, double_nu_one,
      double_nu_nu] <;>
    apply Additive.ofMul.injective <;>
    simp only [ofMul_mul, ofMul_div] <;>
    simp only [f0, t0, e1, e2, e3, e4] <;>
    rw [← sub_eq_zero] <;> abel_nf <;> simp only [t2, t2', t4, add_zero]

/-- **Albuquerque–Majid, Corollary 4.6**, on cochains. Under the same hypotheses the associativity
cocycle of the double is trivial if and only if that of `F` is and `F` is symmetric. -/
theorem assoc_double_eq_one_iff (h2 : ∀ x, s x * s x = 1)
    (h : ∀ x y, F.braid x y = s x * s y / s (x * y)) :
    (∀ x y z, (F.double s hs α).assoc x y z = 1) ↔
      (∀ x y z, F.assoc x y z = 1) ∧ ∀ x y, F x y = F y x := by
  constructor
  · intro H
    have a : ∀ x y z, F.assoc x y z = 1 := fun x y z =>
      (F.assoc_double s hs α h2 h x y z).1.symm.trans (H _ _ _)
    refine ⟨a, fun x y => (F.braid_eq_one_iff x y).1 ?_⟩
    have := (F.assoc_double s hs α h2 h x y 1).2.2.2.1
    rwa [H, a, mul_one, eq_comm] at this
  · rintro ⟨a, b⟩ ⟨x, i⟩ ⟨y, j⟩ ⟨z, k⟩
    have r : ∀ x y, F.braid x y = 1 := fun x y => (F.braid_eq_one_iff x y).2 (b x y)
    have := F.assoc_double s hs α h2 h x y z
    simp only [r, a, mul_one] at this
    obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := this
    rcases C2.cases i with rfl | rfl <;> rcases C2.cases j with rfl | rfl <;>
      rcases C2.cases k with rfl | rfl <;> assumption

end Comm

end UnitCochain
