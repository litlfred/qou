import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Nahm's equation from an invariant integral over tiles

Everything is over a commutative ring `R`, and every tile has its own parameter `q a`, a unit.

* `IsTile q f`: one more charge divides the term of the series by `1 - q ^ k`. For invertible `1 - q ^ k` this is
  `f k = f 0 / ((1 - q) ⋯ (1 - q ^ k))` (`stdTile`). The terms of negative charge vanish (`IsTile.eq_zero`).
* `IsTile.mirror`: the mirror tile, with `q⁻¹`, is the tile with its terms multiplied by `(-1) ^ k q ^ (k (k + 1) / 2)`.
* `IsTwist b g`: `g` is the twist of a bundle of lines and `b i j` the full turn of line `i` about line `j`.
* `integral_eq`: an integral that is `0` on every line except the trivial one keeps the states of total charge `0`.
* `integral_step`: for a direction `m` of total charge `0` the integral satisfies a difference equation, exact in the
  `q a`. Nothing is asked about convergence: the integral is taken term by term.
* `nahm_exact`, `nahm_at_one`: with `b i j = q j ^ A i j` the two sides are polynomials in the units `z j = q j ^ n j`,
  and at `q = 1` they say `∏ (1 - z a) ^ m a = g(m) ∏ z j ^ (m A) j`. For `m` one tile this is Nahm's equation.
* `exponents_symm`, `exponents_eq_zero`: what the parameters of two tiles must satisfy to be linked by such an `A`.

-- Ref: [nahm2007] Nahm, Conformal field theory and torsion elements of the Bloch group (2007) 67-132.
-/

-- Ref: [cgz2017] Calegari, Garoufalidis, Zagier, Bloch groups, algebraic K-theory, units, and Nahm's conjecture, arXiv:1712.04887, Section 1.3: Nahm's equation.

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]

/-! ## One tile -/

/-- The series of a tile: the term of charge `k` times `1 - q ^ k` is the term of charge `k - 1`. -/
def IsTile (q : Rˣ) (f : ℤ → R) : Prop := ∀ k, (1 - ((q ^ k : Rˣ) : R)) * f k = f (k - 1)

/-- `∏_{j < m} (1 - q ^ (-j) z)`. -/
def fall (q : Rˣ) (m : ℕ) (z : Rˣ) : R := ∏ j ∈ range m, (1 - ((q ^ (-(j : ℤ)) * z : Rˣ) : R))

@[simp] theorem fall_zero (q z : Rˣ) : fall q 0 z = 1 := by simp [fall]

@[simp] theorem fall_one (q z : Rˣ) : fall q 1 z = 1 - z := by simp [fall]

theorem fall_at_one (m : ℕ) (z : Rˣ) : fall 1 m z = (1 - (z : R)) ^ m := by simp [fall]

variable {q : Rˣ} {f : ℤ → R}

/-- No state of a tile has a negative charge. -/
theorem IsTile.eq_zero (h : IsTile q f) {k : ℤ} (hk : k < 0) : f k = 0 := by
  have key : ∀ n : ℕ, f (-(n : ℤ) - 1) = 0 := by
    intro n
    induction n with
    | zero => simpa using (h 0).symm
    | succ n ih =>
      have e : -((n + 1 : ℕ) : ℤ) - 1 = (-(n : ℤ) - 1) - 1 := by push_cast; ring
      rw [e, ← h, ih, mul_zero]
  have e : k = -(((-k - 1).toNat : ℕ) : ℤ) - 1 := by omega
  rw [e]; exact key _

theorem IsTile.fall_mul (h : IsTile q f) (m : ℕ) (k : ℤ) : fall q m (q ^ k) * f k = f (k - m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have e : q ^ (-(m : ℤ)) * q ^ k = q ^ (k - m) := by rw [← zpow_add]; congr 1; ring
    have e' : k - ((m + 1 : ℕ) : ℤ) = (k - m) - 1 := by push_cast; ring
    rw [fall, prod_range_succ, ← fall, mul_right_comm, ih, e, e', ← h, mul_comm]

/-- The change of a tile by any integer number of charges, without a division. -/
theorem IsTile.step (h : IsTile q f) (m k : ℤ) :
    fall q m.toNat (q ^ k) * f k = fall q (-m).toNat (q ^ (k - m)) * f (k - m) := by
  rw [h.fall_mul, h.fall_mul]
  congr 1; omega

/-- The sign and the power of `q` between a tile and its mirror. -/
def mirrorUnit (q : Rˣ) (k : ℤ) : Rˣ := (-1) ^ k * q ^ (k * (k + 1) / 2)

theorem mirrorUnit_step (q : Rˣ) (k : ℤ) : mirrorUnit q k = -q ^ k * mirrorUnit q (k - 1) := by
  have e : k * (k + 1) / 2 = (k - 1) * (k - 1 + 1) / 2 + k := by
    rw [show k * (k + 1) = (k - 1) * (k - 1 + 1) + k * 2 by ring, Int.add_mul_ediv_right _ _ two_ne_zero]
  rw [mirrorUnit, mirrorUnit, e, zpow_add, show (-1 : Rˣ) ^ k = (-1) ^ (k - 1) * (-1) by
    rw [← zpow_add_one]; congr 1; ring]
  rw [show (-1 : Rˣ) ^ (k - 1) * -1 = -((-1) ^ (k - 1)) by rw [mul_neg, mul_one], neg_mul, neg_mul]
  congr 1
  exact Units.ext (by push_cast; ring)

/-- **The mirror tile.** -/
theorem IsTile.mirror (h : IsTile q f) : IsTile q⁻¹ fun k => (mirrorUnit q k : R) * f k := by
  intro k
  have hq : (((q ^ k)⁻¹ : Rˣ) : R) * ((q ^ k : Rˣ) : R) = 1 := Units.inv_mul _
  have e := congrArg (Units.val (α := R)) (mirrorUnit_step q k)
  push_cast [Units.val_neg] at e
  simp only [inv_zpow']
  rw [← h k, zpow_neg, e]
  linear_combination (mirrorUnit q (k - 1) : R) * f k * hq

/-- The series `1 / ((1 - q) ⋯ (1 - q ^ k))`. -/
noncomputable def stdTile (q : Rˣ) (k : ℤ) : R :=
  if k < 0 then 0 else ∏ j ∈ range k.toNat, Ring.inverse (1 - ((q ^ ((j : ℤ) + 1) : Rˣ) : R))

theorem stdTile_zero (q : Rˣ) : stdTile q 0 = (1 : R) := by simp [stdTile]

theorem isTile_stdTile (hq : ∀ j : ℕ, IsUnit (1 - ((q ^ ((j : ℤ) + 1) : Rˣ) : R))) : IsTile q (stdTile q) := by
  intro k
  rcases lt_trichotomy k 0 with hk | rfl | hk
  · simp [stdTile, hk, show k - 1 < 0 by omega]
  · simp [stdTile]
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, k = (n : ℤ) + 1 := ⟨(k - 1).toNat, by omega⟩
    have h1 : ¬ ((n : ℤ) + 1 < 0) := by omega
    have h2 : ¬ ((n : ℤ) + 1 - 1 < 0) := by omega
    rw [stdTile, stdTile, ite_eq_right h1, ite_eq_right h2, show ((n : ℤ) + 1).toNat = n + 1 by omega,
      show ((n : ℤ) + 1 - 1).toNat = n by omega, prod_range_succ, mul_left_comm, Ring.mul_inverse_cancel _ (hq n), mul_one]

/-! ## Lines: twist and full turn -/

variable {ι : Type*} [Fintype ι]

/-- The full turn of the bundle `n` about the bundle `m`. -/
def turn (b : ι → ι → Rˣ) (n m : ι → ℤ) : Rˣ := ∏ i, ∏ j, b i j ^ (n i * m j)

/-- `g n` is the twist of the bundle with `n i` lines of kind `i`: twisting two bundles together twists each and turns
one fully about the other. -/
def IsTwist (b : ι → ι → Rˣ) (g : (ι → ℤ) → Rˣ) : Prop := ∀ n m, g (n + m) = g n * g m * turn b n m

theorem isTwist_one : IsTwist (fun _ _ : ι => (1 : Rˣ)) fun _ => 1 := fun _ _ => by simp [turn]

theorem IsTwist.turn_comm {b : ι → ι → Rˣ} {g : (ι → ℤ) → Rˣ} (h : IsTwist b g) (n m : ι → ℤ) :
    turn b n m = turn b m n := by
  have h1 := h n m
  rw [add_comm, h m n, mul_comm (g m)] at h1
  exact (mul_left_cancel h1).symm

theorem turn_single [DecidableEq ι] (b : ι → ι → Rˣ) (i j : ι) : turn b (Pi.single i 1) (Pi.single j 1) = b i j := by
  rw [turn, prod_eq_single i, prod_eq_single j]
  · simp
  · intro k _ hk; simp [hk]
  · simp
  · intro k _ hk; simp [hk]
  · simp

/-- The full turn of `i` about `j` is the full turn of `j` about `i`. -/
theorem IsTwist.symm [DecidableEq ι] {b : ι → ι → Rˣ} {g : (ι → ℤ) → Rˣ} (h : IsTwist b g) (i j : ι) :
    b i j = b j i := by
  rw [← turn_single b i j, h.turn_comm, turn_single]

/-! ## The integral -/

/-- The state with `n a` charges on tile `a`, before the integral. -/
def state (f : ι → ℤ → R) (g : (ι → ℤ) → Rˣ) (n : ι → ℤ) : R := g n * ∏ a, f a (n a)

theorem state_step {q : ι → Rˣ} {f : ι → ℤ → R} (hf : ∀ a, IsTile (q a) (f a)) {b : ι → ι → Rˣ}
    {g : (ι → ℤ) → Rˣ} (hg : IsTwist b g) (m n : ι → ℤ) :
    (∏ a, fall (q a) (m a).toNat (q a ^ n a)) * state f g n =
      (∏ a, fall (q a) (-m a).toNat (q a ^ (n a - m a))) * ((g m * turn b m (n - m) : Rˣ) : R) *
        state f g (n - m) := by
  have h1 : (∏ a, fall (q a) (m a).toNat (q a ^ n a)) * ∏ a, f a (n a) =
      (∏ a, fall (q a) (-m a).toNat (q a ^ (n a - m a))) * ∏ a, f a ((n - m) a) := by
    rw [← prod_mul_distrib, ← prod_mul_distrib]
    exact prod_congr rfl fun a _ => (hf a).step _ _
  have h2 : g n = g m * g (n - m) * turn b m (n - m) := by rw [← hg, add_sub_cancel]
  rw [state, state, h2]
  push_cast
  linear_combination ((g m : R) * (g (n - m) : R) * (turn b m (n - m) : R)) * h1

section Integral

variable {E H : Type*} [AddCommGroup E] [DecidableEq E] [AddCommGroup H] [Module R H]

/-- The integral of the state `n` over the phases of the lines: the state carries the line of its total charge `ℓ n`. -/
def integral (h : H →ₗ[R] R) (line : E → H) (ℓ : (ι → ℤ) →+ E) (f : ι → ℤ → R) (g : (ι → ℤ) → Rˣ) (n : ι → ℤ) : R :=
  h (state f g n • line (ℓ n))

variable {h : H →ₗ[R] R} {line : E → H} (hl : ∀ e, h (line e) = if e = 0 then 1 else 0) (ℓ : (ι → ℤ) →+ E)

include hl in
/-- **The integral keeps the neutral states.** -/
theorem integral_eq (f : ι → ℤ → R) (g : (ι → ℤ) → Rˣ) (n : ι → ℤ) :
    integral h line ℓ f g n = if ℓ n = 0 then state f g n else 0 := by
  rw [integral, map_smul, hl]; split_ifs <;> simp

include hl in
/-- **The difference equation of the integral**, in every neutral direction. -/
theorem integral_step {q : ι → Rˣ} {f : ι → ℤ → R} (hf : ∀ a, IsTile (q a) (f a)) {b : ι → ι → Rˣ}
    {g : (ι → ℤ) → Rˣ} (hg : IsTwist b g) {m : ι → ℤ} (hm : ℓ m = 0) (n : ι → ℤ) :
    (∏ a, fall (q a) (m a).toNat (q a ^ n a)) * integral h line ℓ f g n =
      (∏ a, fall (q a) (-m a).toNat (q a ^ (n a - m a))) * ((g m * turn b m (n - m) : Rˣ) : R) *
        integral h line ℓ f g (n - m) := by
  rw [integral_eq hl, integral_eq hl, map_sub, hm, sub_zero]
  split_ifs
  · exact state_step hf hg m n
  · simp

end Integral

/-! ## The symbol: Nahm's equation -/

/-- Left side, as a polynomial in the units `z a`. -/
def lhs (q : ι → Rˣ) (m : ι → ℤ) (z : ι → Rˣ) : R := ∏ a, fall (q a) (m a).toNat (z a)

/-- Right side: `c` is the twist of `m`, and `A i j` says that line `i` about line `j` gives `q j ^ A i j`. -/
def rhs (q : ι → Rˣ) (c : Rˣ) (A : ι → ι → ℤ) (m : ι → ℤ) (z : ι → Rˣ) : R :=
  (∏ a, fall (q a) (-m a).toNat (q a ^ (-m a) * z a)) *
    ((c * ∏ j, (q j ^ (-m j) * z j) ^ (∑ i, m i * A i j) : Rˣ) : R)

theorem turn_eq {q : ι → Rˣ} {b : ι → ι → Rˣ} {A : ι → ι → ℤ} (hb : ∀ i j, b i j = q j ^ A i j) (m k : ι → ℤ) :
    turn b m k = ∏ j, (q j ^ k j) ^ (∑ i, m i * A i j) := by
  rw [turn, prod_comm]
  refine prod_congr rfl fun j _ => ?_
  have key : ∀ S : Finset ι, ∏ i ∈ S, b i j ^ (m i * k j) = (q j ^ k j) ^ (∑ i ∈ S, m i * A i j) := by
    intro S
    induction S using Finset.cons_induction with
    | empty => simp
    | cons a S ha ih =>
      rw [prod_cons ha, sum_cons ha, zpow_add, ih, hb, ← zpow_mul, ← zpow_mul, ← zpow_mul,
        show A a j * (m a * k j) = k j * (m a * A a j) by ring]
  exact key univ

section

variable {E H : Type*} [AddCommGroup E] [DecidableEq E] [AddCommGroup H] [Module R H]
  {h : H →ₗ[R] R} {line : E → H} (hl : ∀ e, h (line e) = if e = 0 then 1 else 0) (ℓ : (ι → ℤ) →+ E)

include hl in
/-- **Nahm's equation, exact in the parameters.** The two sides are evaluated at `z a = q a ^ n a`. -/
theorem nahm_exact {q : ι → Rˣ} {f : ι → ℤ → R} (hf : ∀ a, IsTile (q a) (f a)) {b : ι → ι → Rˣ}
    {g : (ι → ℤ) → Rˣ} (hg : IsTwist b g) {A : ι → ι → ℤ} (hb : ∀ i j, b i j = q j ^ A i j) {m : ι → ℤ}
    (hm : ℓ m = 0) (n : ι → ℤ) :
    lhs q m (fun a => q a ^ n a) * integral h line ℓ f g n =
      rhs q (g m) A m (fun a => q a ^ n a) * integral h line ℓ f g (n - m) := by
  have e : ∀ a, q a ^ (-m a) * q a ^ n a = q a ^ (n a - m a) := fun a => by rw [← zpow_add]; congr 1; ring
  rw [lhs, rhs, integral_step hl ℓ hf hg hm n, turn_eq hb]
  simp only [e, Pi.sub_apply]

end

/-- **At `q = 1`** the two sides agree exactly when `∏ (1 - z a) ^ m a = c ∏ z j ^ (m A) j`, with the negative powers
of `1 - z a` moved to the other side. -/
theorem nahm_at_one (c : Rˣ) (A : ι → ι → ℤ) (m : ι → ℤ) (z : ι → Rˣ) :
    lhs 1 m z = rhs 1 c A m z ↔ ∏ a, (1 - (z a : R)) ^ (m a).toNat =
      (∏ a, (1 - (z a : R)) ^ (-m a).toNat) * ((c * ∏ j, z j ^ (∑ i, m i * A i j) : Rˣ) : R) := by
  simp [lhs, rhs, fall_at_one]

/-- **Nahm's equation**: the direction of one tile. -/
theorem nahm_at_one_single [DecidableEq ι] (c : Rˣ) (A : ι → ι → ℤ) (i : ι) (z : ι → Rˣ) :
    lhs 1 (Pi.single i 1) z = rhs 1 c A (Pi.single i 1) z ↔ 1 - (z i : R) = ((c * ∏ j, z j ^ A i j : Rˣ) : R) := by
  have e : ∀ j, ∑ k, (Pi.single i (1 : ℤ) : ι → ℤ) k * A k j = A i j := fun j => by simp [Pi.single_apply]
  rw [nahm_at_one]
  simp only [e]
  rw [prod_eq_single i, prod_eq_one]
  · simp
  · intro a _; by_cases ha : a = i
    · subst ha; simp
    · simp [ha]
  · intro a _ ha; simp [ha]
  · simp

/-! ## Two tiles with different parameters -/

section Parameters

variable [DecidableEq ι] {q : ι → Rˣ} {b : ι → ι → Rˣ} {g : (ι → ℤ) → Rˣ} (hg : IsTwist b g) {A : ι → ι → ℤ}
  (hb : ∀ i j, b i j = q j ^ A i j)

include hg hb in
theorem exponents_symm (i j : ι) : q j ^ A i j = q i ^ A j i := by rw [← hb, hg.symm, hb]

include hg hb in
/-- If all parameters are powers of one unit of infinite order, then `d j * A i j = d i * A j i`. For equal `d` the
matrix is symmetric. -/
theorem exponents_symm_of_zpow {t : Rˣ} (ht : ∀ k : ℤ, t ^ k = 1 → k = 0) {d : ι → ℤ} (hd : ∀ i, q i = t ^ d i)
    (i j : ι) : d j * A i j = d i * A j i := by
  have h1 := exponents_symm hg hb i j
  rw [hd, hd, ← zpow_mul, ← zpow_mul] at h1
  exact sub_eq_zero.1 (ht _ (by rw [zpow_sub, h1, mul_inv_cancel]))

include hg hb in
/-- **Independent parameters do not link.** If no powers of `q i` and `q j` agree except the zeroth, the two tiles are
not coupled. -/
theorem exponents_eq_zero {i j : ι} (h : ∀ a c : ℤ, q j ^ a = q i ^ c → a = 0 ∧ c = 0) : A i j = 0 ∧ A j i = 0 :=
  h _ _ (exponents_symm hg hb i j)

end Parameters

end MathlibExt.TileIntegral
