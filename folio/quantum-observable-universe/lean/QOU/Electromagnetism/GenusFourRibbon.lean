import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Fin.VecNotation
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# Between the two torus knots of genus four

Finite and algebraic parts only; no topology and no measured value.

* `torus_three_five_conj`, `one_letter_less`: in every group with `a b a = b a b`, the word `(a b)^5` is
  conjugate to `a b a² b a⁴ b`, and without its second `b` this is conjugate to `a⁸ b`.
* `form_restricts`, `mem_image_iff`, `tree_unimodular`: the form `A8` is the unimodular form `E8` on the vectors whose last coordinate
  is divisible by three.
* `char_zero_iff`: the character of the `n`-dimensional representation of `SU(2)`, as a sum of powers,
  vanishes at `z` with `z² ≠ 1` exactly when `z^(2n) = 1`.
* `icosahedral_rule`, `cyclic_nine_rule`: so one rule gives 9 for `Z_9` and 30 for the orders of the
  binary icosahedral group.
* `semidirectEquivProd`: a semidirect product whose action is by inner automorphisms, through a
  homomorphism, is the direct product.
-/

namespace QOU.Electromagnetism.GenusFourRibbon

section Braid
variable {G : Type*} [Group G] {a b : G}

/-- Conjugation by `a` carries `(a b)^5` to `a b a² b a⁴ b`. -/
theorem torus_three_five_conj (h : a * b * a = b * a * b) :
    a * (a * b) ^ 5 * a⁻¹ = a * b * a ^ 2 * b * a ^ 4 * b := by
  have e2 : a * (a * b * a) = a * b * a * b := by
    simpa only [mul_assoc] using congrArg (a * ·) h
  have e3 : b * (a * b * a) = a * b * a * a := by
    simpa only [mul_assoc] using congrArg (· * a) h.symm
  have c : a * (a * b * a * (a * b * a)) = a * b * a * (a * b * a) * a := by
    calc a * (a * b * a * (a * b * a)) = a * (a * b * a) * (a * b * a) := by simp only [mul_assoc]
      _ = a * b * a * (b * (a * b * a)) := by rw [e2]; simp only [mul_assoc]
      _ = a * b * a * (a * b * a) * a := by rw [e3]; simp only [mul_assoc]
  have e1 : (a * b) ^ 5 = a * b * a * (a * b * a) * (a * (a * b * a)) := by
    rw [e2]
    calc (a * b) ^ 5 = a * b * a * (b * a * b) * (a * b * a * b) := by
          simp only [pow_succ, pow_zero, one_mul, mul_assoc]
      _ = _ := by rw [← h]
  calc a * (a * b) ^ 5 * a⁻¹
      = a * (a * b * a * (a * b * a)) * (a * (a * b * a)) * a⁻¹ := by rw [e1]; simp only [mul_assoc]
    _ = a * b * a * (a * b * a) * a * (a * (a * b * a)) * a⁻¹ := by rw [c]
    _ = a * b * a ^ 2 * b * a ^ 4 * b := by
        simp only [pow_succ, pow_zero, one_mul, mul_assoc, mul_inv_cancel, mul_one]

/-- Without the second `b` the word is conjugate to `a⁸ b`. -/
theorem one_letter_less (h : a * b * a = b * a * b) :
    (a ^ 7 * b) * (a * b * a ^ 2 * a ^ 4 * b) * (a ^ 7 * b)⁻¹ = a ^ 8 * b := by
  have e : b * (a * b) = a * (b * a) := by simpa only [mul_assoc] using h.symm
  rw [mul_inv_eq_iff_eq_mul]
  calc a ^ 7 * b * (a * b * a ^ 2 * a ^ 4 * b) = a ^ 7 * (b * (a * b)) * (a ^ 6 * b) := by
        simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    _ = a ^ 8 * b * (a ^ 7 * b) := by
        rw [e]; simp only [pow_succ, pow_zero, one_mul, mul_assoc]

end Braid

section Forms

/-- The form of the chain `0 - 1 - … - 7`: two on the diagonal, `-1` for neighbours. -/
def chainForm (x y : Fin 8 → ℤ) : ℤ :=
  2 * (x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3 + x 4 * y 4 + x 5 * y 5 + x 6 * y 6 + x 7 * y 7)
    - (x 0 * y 1 + x 1 * y 0) - (x 1 * y 2 + x 2 * y 1) - (x 2 * y 3 + x 3 * y 2)
    - (x 3 * y 4 + x 4 * y 3) - (x 4 * y 5 + x 5 * y 4) - (x 5 * y 6 + x 6 * y 5)
    - (x 6 * y 7 + x 7 * y 6)

/-- The form of the tree with arms 1, 2 and 4: the chain `0 - … - 6`, and the node `7` at `4`. -/
def treeForm (x y : Fin 8 → ℤ) : ℤ :=
  2 * (x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3 + x 4 * y 4 + x 5 * y 5 + x 6 * y 6 + x 7 * y 7)
    - (x 0 * y 1 + x 1 * y 0) - (x 1 * y 2 + x 2 * y 1) - (x 2 * y 3 + x 3 * y 2)
    - (x 3 * y 4 + x 4 * y 3) - (x 4 * y 5 + x 5 * y 4) - (x 5 * y 6 + x 6 * y 5)
    - (x 4 * y 7 + x 7 * y 4)

/-- The chain inside the tree: the first node goes to minus the highest root, the others to the nodes
`0, …, 6`. -/
def embed (y : Fin 8 → ℤ) : Fin 8 → ℤ :=
  ![y 1 - 2 * y 0, y 2 - 3 * y 0, y 3 - 4 * y 0, y 4 - 5 * y 0, y 5 - 6 * y 0, y 6 - 4 * y 0,
    y 7 - 2 * y 0, -(3 * y 0)]

theorem form_restricts (x y : Fin 8 → ℤ) : treeForm (embed x) (embed y) = chainForm x y := by
  have e0 (z : Fin 8 → ℤ) : embed z 0 = z 1 - 2 * z 0 := rfl
  have e1 (z : Fin 8 → ℤ) : embed z 1 = z 2 - 3 * z 0 := rfl
  have e2 (z : Fin 8 → ℤ) : embed z 2 = z 3 - 4 * z 0 := rfl
  have e3 (z : Fin 8 → ℤ) : embed z 3 = z 4 - 5 * z 0 := rfl
  have e4 (z : Fin 8 → ℤ) : embed z 4 = z 5 - 6 * z 0 := rfl
  have e5 (z : Fin 8 → ℤ) : embed z 5 = z 6 - 4 * z 0 := rfl
  have e6 (z : Fin 8 → ℤ) : embed z 6 = z 7 - 2 * z 0 := rfl
  have e7 (z : Fin 8 → ℤ) : embed z 7 = -(3 * z 0) := rfl
  simp only [treeForm, chainForm, e0, e1, e2, e3, e4, e5, e6, e7]
  ring

/-- The chain fills exactly the vectors whose last coordinate is divisible by three: index three. -/
theorem mem_image_iff (x : Fin 8 → ℤ) : (∃ y, embed y = x) ↔ 3 ∣ x 7 := by
  constructor
  · rintro ⟨y, rfl⟩
    exact ⟨-y 0, by simp [embed]⟩
  · rintro ⟨k, hk⟩
    refine ⟨![-k, x 0 - 2 * k, x 1 - 3 * k, x 2 - 4 * k, x 3 - 5 * k, x 4 - 6 * k, x 5 - 4 * k,
      x 6 - 2 * k], ?_⟩
    funext i
    fin_cases i <;> simp [embed]
    omega

/-- The form of the tree is unimodular: every linear function with whole coefficients is the product
with a vector. -/
theorem tree_unimodular (c : Fin 8 → ℤ) : ∃ x, ∀ y, treeForm x y =
    c 0 * y 0 + c 1 * y 1 + c 2 * y 2 + c 3 * y 3 + c 4 * y 4 + c 5 * y 5 + c 6 * y 6 + c 7 * y 7 := by
  refine ⟨![
    2*c 0 + 3*c 1 + 4*c 2 + 5*c 3 + 6*c 4 + 4*c 5 + 2*c 6 + 3*c 7,
    3*c 0 + 6*c 1 + 8*c 2 + 10*c 3 + 12*c 4 + 8*c 5 + 4*c 6 + 6*c 7,
    4*c 0 + 8*c 1 + 12*c 2 + 15*c 3 + 18*c 4 + 12*c 5 + 6*c 6 + 9*c 7,
    5*c 0 + 10*c 1 + 15*c 2 + 20*c 3 + 24*c 4 + 16*c 5 + 8*c 6 + 12*c 7,
    6*c 0 + 12*c 1 + 18*c 2 + 24*c 3 + 30*c 4 + 20*c 5 + 10*c 6 + 15*c 7,
    4*c 0 + 8*c 1 + 12*c 2 + 16*c 3 + 20*c 4 + 14*c 5 + 7*c 6 + 10*c 7,
    2*c 0 + 4*c 1 + 6*c 2 + 8*c 3 + 10*c 4 + 7*c 5 + 4*c 6 + 5*c 7,
    3*c 0 + 6*c 1 + 9*c 2 + 12*c 3 + 15*c 4 + 10*c 5 + 5*c 6 + 8*c 7], fun y => ?_⟩
  simp [treeForm]
  ring

end Forms

section Characters
variable {R : Type*} [CommRing R]

/-- The character of the `n`-dimensional representation at `z`, times `z^(n-1)`. -/
def char (n : ℕ) (z : R) : R := ∑ i ∈ Finset.range n, (z ^ 2) ^ i

theorem char_zero_iff [IsDomain R] (n : ℕ) {z : R} (hz : z ^ 2 ≠ 1) :
    char n z = 0 ↔ (z ^ 2) ^ n = 1 := by
  have h : char n z * (z ^ 2 - 1) = (z ^ 2) ^ n - 1 := geom_sum_mul _ _
  constructor
  · intro h0
    rw [h0, zero_mul] at h
    exact (sub_eq_zero.mp h.symm)
  · intro h1
    rw [h1, sub_self] at h
    exact (mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr hz)

/-- In terms of the order of `z²`. -/
theorem char_zero_iff_dvd [IsDomain R] (n : ℕ) {z : R} (hz : z ^ 2 ≠ 1) :
    char n z = 0 ↔ orderOf (z ^ 2) ∣ n := by
  rw [char_zero_iff n hz, orderOf_dvd_iff_pow_eq_one]

/-- At a central element the character is not zero, so a representation of one dimension `n` is never
the regular one for a group that contains `-1`. -/
theorem char_central (n : ℕ) {z : R} (hz : z ^ 2 = 1) : char n z = n := by
  simp [char, hz]

/-- The elements of the binary icosahedral group other than `1, -1` have squares of order 2, 3 and 5. -/
theorem icosahedral_rule (n : ℕ) : (2 ∣ n ∧ 3 ∣ n ∧ 5 ∣ n) ↔ 30 ∣ n := by omega

/-- The elements of `Z_9` other than `1` have squares of order 3 and 9. -/
theorem cyclic_nine_rule (n : ℕ) : (3 ∣ n ∧ 9 ∣ n) ↔ 9 ∣ n := by omega

/-- Nine states on `Z_9`: each character once. -/
theorem nine_on_cyclic_nine : Function.Bijective fun i : Fin 9 => (8 - 2 * (i : ℕ) : ZMod 9) := by
  decide

/-- Ten states on `Z_10`: each odd character twice, no even one. -/
theorem ten_on_cyclic_ten : ∀ c : ZMod 10,
    (Finset.univ.filter fun i : Fin 10 => (9 - 2 * (i : ℕ) : ZMod 10) = c).card
      = if c.val % 2 = 1 then 2 else 0 := by decide

end Characters

section Products
variable {N H : Type*} [Group N] [Group H]

/-- If `H` acts on `N` by conjugation through a homomorphism `f : H → N`, the semidirect product is the
direct product. -/
def semidirectEquivProd (f : H →* N) : N ⋊[MulAut.conj.comp f] H ≃* N × H where
  toFun x := (x.left * f x.right, x.right)
  invFun x := ⟨x.1 * (f x.2)⁻¹, x.2⟩
  left_inv x := by ext <;> simp
  right_inv x := by ext <;> simp
  map_mul' x y := by ext <;> simp [mul_assoc]

/-- A group generated by commutators acts trivially through every commutative group. -/
theorem perfect_acts_trivially {A : Type*} [CommGroup A] (hH : commutator H = ⊤) (f : H →* A) :
    f = 1 := by
  ext x
  have hx : x ∈ commutator H := hH ▸ Subgroup.mem_top x
  exact (Subgroup.commutator_le.mpr fun x _ y _ => by
    rw [MonoidHom.mem_ker, map_commutatorElement, commutatorElement_eq_one_iff_mul_comm, mul_comm] :
    ⁅(⊤ : Subgroup H), ⊤⁆ ≤ f.ker) hx

end Products

end QOU.Electromagnetism.GenusFourRibbon
