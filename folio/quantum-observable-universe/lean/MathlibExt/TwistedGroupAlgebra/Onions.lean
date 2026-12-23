import MathlibExt.TwistedGroupAlgebra.CayleyDicksonAlgebra
import MathlibExt.TwistedGroupAlgebra.NormForm
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi

/-!
# Complex numbers, quaternions, octonions and beyond as twisted group algebras

Iterating the standard Cayley–Dickson process from the base ring `R` gives the twisted group algebra
of `(ℤ/2)ⁿ` for the cochain `(-1)^fₙ`, where `f₀ = 0` and
`fₙ₊₁((x, i), (y, j)) = fₙ(x, y)(1 - i) + fₙ(y, x) i + j fₙ(x, x) + i j`.

* `signCochain_double` : the exponent of the double (Corollary 4.3);
* `onionEquiv` : the algebra for `n + 1` is the Cayley–Dickson algebra of the one for `n`;
* `onionExp_one`, `onionExp_two`, `onionExp_three`, `onionExp_four` : the exponents of the complex
  numbers, the quaternions, the octonions and the 16-onions (Proposition 4.4). In the printed formula
  for the 16-onions the quartic sum over distinct `i, j, k, l` reads `xᵢxⱼyₖyₗ`; it has to be
  `xᵢxⱼxₖyₗ` (`onionExp_four_printed_ne`);
* `onion_isSimpleRing` : over a field with `2 ≠ 0` and `2ⁿ ≠ 2` all these algebras are simple.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 4
(arXiv:math/9802116).
-/

set_option autoImplicit false

open UnitCochain

namespace TwistedGroupAlgebra

variable {R : Type*} [CommRing R]

/-- Change of group: isomorphic groups with matching cochains have isomorphic algebras. -/
noncomputable def congrGroup {G H : Type*} [Monoid G] [Monoid H] (e : G ≃* H)
    (F : UnitCochain G R) (F' : UnitCochain H R) (h : ∀ x y, F' (e x) (e y) = F x y) :
    TwistedGroupAlgebra F ≃+* TwistedGroupAlgebra F' :=
  { (Finsupp.domCongr (M := R) e.toEquiv : (G →₀ R) ≃+ (H →₀ R)) with
    map_mul' := fun a b => by
      let f : TwistedGroupAlgebra F →+ TwistedGroupAlgebra F' :=
        (Finsupp.domCongr (M := R) e.toEquiv : (G →₀ R) ≃+ (H →₀ R)).toAddMonoidHom
      have f_of : ∀ x r, f (of F x r) = of F' (e x) r := fun x r =>
        Finsupp.equivMapDomain_single e.toEquiv x r
      change f (a * b) = f a * f b
      induction a using induction_linear with
      | zero => simp
      | add a c ha hc => rw [add_mul, map_add, map_add, ha, hc, add_mul]
      | of x r =>
      induction b using induction_linear with
      | zero => simp
      | add a c ha hc => rw [mul_add, map_add, map_add, ha, hc, mul_add]
      | of y s => rw [of_mul_of, f_of, f_of, f_of, of_mul_of, h, map_mul] }

theorem congrGroup_of {G H : Type*} [Monoid G] [Monoid H] (e : G ≃* H)
    (F : UnitCochain G R) (F' : UnitCochain H R) (h : ∀ x y, F' (e x) (e y) = F x y) (x : G) (r : R) :
    congrGroup e F F' h (of F x r) = of F' (e x) r :=
  Finsupp.equivMapDomain_single e.toEquiv x r

end TwistedGroupAlgebra

namespace UnitCochain

variable (R : Type*) [CommRing R]

/-- The sign `(-1)^a` for `a ∈ ℤ/2`. -/
def sgn (a : ZMod 2) : Rˣ := if a = 0 then 1 else -1

variable {R}

@[simp] theorem sgn_zero : sgn R 0 = 1 := if_pos rfl
@[simp] theorem sgn_one : sgn R 1 = -1 := if_neg (by decide)

theorem zmod2_cases (a : ZMod 2) : a = 0 ∨ a = 1 := by revert a; decide

theorem sgn_add (a b : ZMod 2) : sgn R (a + b) = sgn R a * sgn R b := by
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;>
    simp [show (1 + 1 : ZMod 2) = 0 by decide]

theorem sgn_sq (a : ZMod 2) : sgn R a ^ 2 = 1 := by
  rcases zmod2_cases a with rfl | rfl <;> simp

variable (R) in
/-- The cochain `(-1)^f` on an additive group `V`. -/
def signCochain {V : Type*} [AddZeroClass V] (f : V → V → ZMod 2) (h0 : ∀ y, f 0 y = 0)
    (h0' : ∀ x, f x 0 = 0) : UnitCochain (Multiplicative V) R where
  toFun x y := sgn R (f x.toAdd y.toAdd)
  one_left' y := by simp [h0]
  one_right' x := by simp [h0']

/-- The doubled exponent of Corollary 4.3. -/
def doubleExp {V : Type*} (f : V → V → ZMod 2) (x : V) (i : ZMod 2) (y : V) (j : ZMod 2) : ZMod 2 :=
  f x y * (1 - i) + f y x * i + j * f x x + i * j

/-- **Albuquerque–Majid, Corollary 4.3**, for any additive group `V`. The standard Cayley–Dickson
process takes the cochain `(-1)^f` on `V` to the cochain `(-1)^f̄` on `V × ℤ/2`, with
`f̄((x, i), (y, j)) = f(x, y)(1 - i) + f(y, x) i + j f(x, x) + i j`.

Cited result: arxiv-math-9802116v1#corollary:4.3 -/
theorem signCochain_double {V : Type*} [AddZeroClass V] (f : V → V → ZMod 2) (h0 : ∀ y, f 0 y = 0)
    (h0' : ∀ x, f x 0 = 0) (x y : Multiplicative V) (i j : C2) :
    let F := signCochain R f h0 h0'
    F.double (fun x => F x x) (F.one_left 1) (-1) (x, i) (y, j) =
      sgn R (doubleExp f x.toAdd i.toAdd y.toAdd j.toAdd) := by
  intro F
  rcases C2.cases i with rfl | rfl <;> rcases C2.cases j with rfl | rfl
  · simp [F, signCochain, doubleExp]
  · simp [F, signCochain, doubleExp, sgn_add, mul_comm]
  · simp [F, signCochain, doubleExp]
  · simp only [F, double_nu_nu, signCochain, doubleExp, toAdd_ofAdd, sub_self, mul_zero, zero_add,
      mul_one, one_mul, sgn_add, sgn_one]
    ac_rfl

/-- The exponent `fₙ` of the `n`-fold standard Cayley–Dickson process. -/
def onionExp : (n : ℕ) → (Fin n → ZMod 2) → (Fin n → ZMod 2) → ZMod 2
  | 0, _, _ => 0
  | n + 1, x, y => doubleExp (onionExp n) (Fin.init x) (x (Fin.last n)) (Fin.init y) (y (Fin.last n))

theorem onionExp_zero_left : ∀ (n : ℕ) (y : Fin n → ZMod 2), onionExp n 0 y = 0
  | 0, _ => rfl
  | n + 1, y => by
    have e : Fin.init (0 : Fin (n + 1) → ZMod 2) = 0 := rfl
    simp [onionExp, doubleExp, e, onionExp_zero_left n]

theorem onionExp_zero_right : ∀ (n : ℕ) (x : Fin n → ZMod 2), onionExp n x 0 = 0
  | 0, _ => rfl
  | n + 1, x => by
    have e : Fin.init (0 : Fin (n + 1) → ZMod 2) = 0 := rfl
    simp [onionExp, doubleExp, e, onionExp_zero_right n, onionExp_zero_left n]

variable (R) in
/-- The cochain `(-1)^fₙ` on `(ℤ/2)ⁿ`. -/
def onionCochain (n : ℕ) : UnitCochain (Multiplicative (Fin n → ZMod 2)) R :=
  signCochain R (onionExp n) (onionExp_zero_left n) (onionExp_zero_right n)

/-- `(ℤ/2)ⁿ⁺¹ = (ℤ/2)ⁿ × ℤ/2`, splitting off the last coordinate. -/
def snocEquiv (n : ℕ) :
    Multiplicative (Fin (n + 1) → ZMod 2) ≃* Multiplicative (Fin n → ZMod 2) × C2 where
  toFun x := (Multiplicative.ofAdd (Fin.init x.toAdd), Multiplicative.ofAdd (x.toAdd (Fin.last n)))
  invFun p := Multiplicative.ofAdd (Fin.snoc (α := fun _ => ZMod 2) p.1.toAdd p.2.toAdd)
  left_inv x := Fin.snoc_init_self (α := fun _ => ZMod 2) x.toAdd
  right_inv p := by
    refine Prod.ext ?_ ?_
    · exact Fin.init_snoc (α := fun _ => ZMod 2) (p := p.1.toAdd) (x := p.2.toAdd)
    · exact Fin.snoc_last (α := fun _ => ZMod 2) (p := p.1.toAdd) (x := p.2.toAdd)
  map_mul' _ _ := rfl

theorem onionCochain_succ (n : ℕ) (x y : Multiplicative (Fin (n + 1) → ZMod 2)) :
    (onionCochain R n).double (fun x => onionCochain R n x x) ((onionCochain R n).one_left 1) (-1)
      (snocEquiv n x) (snocEquiv n y) = onionCochain R (n + 1) x y :=
  signCochain_double (onionExp n) _ _ _ _ _ _

/-- The exponent of the complex numbers, `f(x, y) = x y`.

Cited result: arxiv-math-9802116v1#proposition:4.4 -/
theorem onionExp_one (x y : Fin 1 → ZMod 2) : onionExp 1 x y = x 0 * y 0 := by
  simp [onionExp, doubleExp]

/-- The exponent of the quaternions, `x₁y₁ + (x₁ + x₂)y₂`.

Cited result: arxiv-math-9802116v1#proposition:4.4 -/
theorem onionExp_two : ∀ x y : Fin 2 → ZMod 2,
    onionExp 2 x y = x 0 * y 0 + (x 0 + x 1) * y 1 := by decide +kernel

/-- The exponent of the octonions, `∑_{i ≤ j} xᵢyⱼ + y₁x₂x₃ + x₁y₂x₃ + x₁x₂y₃`.

Cited result: arxiv-math-9802116v1#proposition:4.4 -/
theorem onionExp_three : ∀ x y : Fin 3 → ZMod 2,
    onionExp 3 x y = (∑ i, ∑ j ∈ Finset.univ.filter (i ≤ ·), x i * y j) +
      y 0 * x 1 * x 2 + x 0 * y 1 * x 2 + x 0 * x 1 * y 2 := by decide +kernel

/-- The exponent of the 16-onions: the bilinear part `∑_{i ≤ j} xᵢyⱼ`, the cubic part
`∑ xᵢxⱼyₖ` over `i < j` and `k` different from both, and the quartic parts `∑ xᵢxⱼxₖyₗ` over
`i < j < k` and `l` different from them, and `∑ xᵢyⱼyₖx₄` over `{i, j, k} = {1, 2, 3}` with `j < k`.
The third sum corrects the printed `xᵢxⱼyₖyₗ`; see `onionExp_four_printed_ne`.

Cited result: arxiv-math-9802116v1#proposition:4.4 -/
theorem onionExp_four : ∀ x y : Fin 4 → ZMod 2,
    onionExp 4 x y = (∑ i, ∑ j ∈ Finset.univ.filter (i ≤ ·), x i * y j) +
      (∑ i, ∑ j, ∑ k, if i < j ∧ k ≠ i ∧ k ≠ j then x i * x j * y k else 0) +
      (∑ i, ∑ j, ∑ k, ∑ l,
        if i < j ∧ j < k ∧ l ≠ i ∧ l ≠ j ∧ l ≠ k then x i * x j * x k * y l else 0) +
      (x 0 * y 1 * y 2 + x 1 * y 0 * y 2 + x 2 * y 0 * y 1) * x 3 := by decide +kernel

/-- With the quartic sum as printed, `∑ xᵢxⱼyₖyₗ` over `i < j`, `k < l` all distinct, the formula for
the 16-onions fails at `x = (1, 1, 1, 0)`, `y = (0, 0, 0, 1)`. -/
theorem onionExp_four_printed_ne :
    let x : Fin 4 → ZMod 2 := ![1, 1, 1, 0]
    let y : Fin 4 → ZMod 2 := ![0, 0, 0, 1]
    onionExp 4 x y ≠ (∑ i, ∑ j ∈ Finset.univ.filter (i ≤ ·), x i * y j) +
      (∑ i, ∑ j, ∑ k, if i < j ∧ k ≠ i ∧ k ≠ j then x i * x j * y k else 0) +
      (∑ i, ∑ j, ∑ k, ∑ l,
        if i < j ∧ k < l ∧ k ≠ i ∧ k ≠ j ∧ l ≠ i ∧ l ≠ j then x i * x j * y k * y l else 0) +
      (x 0 * y 1 * y 2 + x 1 * y 0 * y 2 + x 2 * y 0 * y 1) * x 3 := by decide +kernel

instance : Subsingleton (Multiplicative (Fin 0 → ZMod 2)) :=
  inferInstanceAs (Subsingleton (Fin 0 → ZMod 2))

/-- All these cochains have square one, take the value `-1` on the diagonal away from the identity,
and are altercommutative. -/
theorem onionCochain_standard : ∀ n : ℕ,
    (∀ x, x ≠ 1 → onionCochain R n x x = -1) ∧ (∀ x y, onionCochain R n x y ^ 2 = 1) ∧
      (onionCochain R n).IsAltercommutative
  | 0 => ⟨fun x hx => (hx (Subsingleton.elim x 1)).elim,
      fun _ _ => sgn_sq _,
      fun x _ hx _ _ => (hx (Subsingleton.elim x 1)).elim⟩
  | n + 1 => by
    obtain ⟨h1, h2, h3⟩ := onionCochain_standard n
    obtain ⟨d1, -, -, d4⟩ := (onionCochain R n).double_standard h1
    refine ⟨fun x hx => ?_, fun x y => sgn_sq _, fun x y hx hy hxy => ?_⟩
    · rw [← onionCochain_succ]
      exact d1 _ ((map_ne_one_iff _ (snocEquiv n).injective).2 hx)
    · have := d4 h3 _ _ ((map_ne_one_iff _ (snocEquiv n).injective).2 hx)
        ((map_ne_one_iff _ (snocEquiv n).injective).2 hy) ((snocEquiv n).injective.ne hxy)
      rw [braid, onionCochain_succ, onionCochain_succ] at this
      exact this

end UnitCochain

namespace TwistedGroupAlgebra

variable (R : Type*) [CommRing R]

/-- The `2ⁿ`-onion algebra over `R`: `R`, complex numbers, quaternions, octonions, 16-onions, … -/
abbrev Onion (n : ℕ) := TwistedGroupAlgebra (onionCochain R n)

/-- **Albuquerque–Majid, Proposition 4.4.** The `2ⁿ⁺¹`-onions are the Cayley–Dickson algebra, with
`α = -1`, of the `2ⁿ`-onions with their conjugation `x ↦ F(x, x) x`.

Cited result: arxiv-math-9802116v1#proposition:4.4 -/
noncomputable def onionEquiv (n : ℕ) :
    Onion R (n + 1) ≃+* CayleyDickson
      (diag (onionCochain R n) fun x => (onionCochain R n x x : R)) ((-1 : Rˣ) : R) :=
  (congrGroup (snocEquiv n) _ _ (onionCochain_succ n)).trans
    (twistedDoubleEquiv (onionCochain R n) (fun x => onionCochain R n x x)
      ((onionCochain R n).one_left 1) (-1))

/-- The process starts from the base ring. -/
noncomputable def onionZeroEquiv : R ≃+* Onion R 0 where
  toFun r := of (onionCochain R 0) 1 r
  invFun a := a (1 : Multiplicative (Fin 0 → ZMod 2))
  left_inv r := of_self (F := onionCochain R 0) _ _
  right_inv a := by
    ext x
    rw [Subsingleton.elim x 1]
    exact of_self (F := onionCochain R 0) _ _
  map_mul' r s := by simp
  map_add' r s := of_add _ _ _

variable {R}

theorem onion_sq {n : ℕ} (x : Multiplicative (Fin n → ZMod 2)) : x * x = 1 :=
  funext fun i => (by decide : ∀ a : ZMod 2, a + a = 0) (x.toAdd i)

/-- The conjugation of the onions is a strong involution. -/
theorem onion_isStrongInvolution (n : ℕ) :
    IsStrongInvolution (diag (onionCochain R n) fun x => (onionCochain R n x x : R)) := by
  obtain ⟨h1, -, h3⟩ := onionCochain_standard (R := R) n
  exact isStrongInvolution_diag_of _ onion_sq (by simp) (fun x hx => by rw [h1 x hx]; simp) h3

/-- Over a commutative ring in which `2` and `2ⁿ - 2` are invertible, the two-sided ideals of the
`2ⁿ`-onions are the ideals of the ring, and the onions are simple if and only if it is a field. -/
theorem onion_isSimpleRing_iff [Nontrivial R] (h2 : IsUnit (2 : R)) (n : ℕ)
    (hn : IsUnit ((2 : R) ^ n - 2)) :
    Function.Bijective (coeffIdeal (onionCochain R n)) ∧
      (IsSimpleRing (Onion R n) ↔ IsField R) := by
  refine isSimpleRing_iff_of_isStrongInvolution _ (onion_isStrongInvolution n) h2 ?_
  have : Nat.card (Multiplicative (Fin n → ZMod 2)) = 2 ^ n := by
    change Nat.card (Fin n → ZMod 2) = 2 ^ n
    simp
  rw [this]
  push_cast
  exact hn

end TwistedGroupAlgebra
