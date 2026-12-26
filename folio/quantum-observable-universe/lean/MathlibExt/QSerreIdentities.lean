/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Quantum Serre identities for root vectors

In any algebra over a commutative ring, with `[x, y]_q = x y − q y x` (`br`) and the quantum
Serre element `S(x, y) = q x²y − (q² + 1) xyx + q yx²` (`serre`, which is `q` times the usual
`x²y − [2] xyx + yx²`), for three elements `a, b, c` with `ac = ca`:

* `serre_br_left` (`L1`): `S(a, b) = 0 ⇒ [a,b]_q a = q a [a,b]_q`;
* `serre_br_right` (`L2`): `S(b, a) = 0 ⇒ b [a,b]_q = q [a,b]_q b`;
* `serre_br_comm` (`L3`): `S(a, b) = 0 ⇒ S(a, [b,c]_q) = 0`;
* `two_smul_comm_root` (`H1`): `S(b,a) = S(b,c) = 0 ⇒ (q²+1)·(b·[a,[b,c]_q]_q − [a,[b,c]_q]_q·b) = 0`;
* `two_smul_serre_root` (`H2`): `S(b,a) = S(b,c) = S(c,b) = 0 ⇒ (q²+1)·S([b,c]_q, a) = 0`.

`H1` and `H2` are the identities `[E₂, E₁₄] = 0` and `S(E₂₄, E₁) = 0` of `U_q⁺(sl₄)` in the
roles they play for column root vectors. They hold only after multiplication by `q² + 1`: at
`q = 1` the Serre relations give `2·[[b,a],[b,c]] = 0` and no more, so where `q + q⁻¹` is not a
unit the root-vector relations need not follow from the Serre presentation. The certificates
were found by linear algebra in the free algebra (multidegree components) and are checked here.
-/

set_option autoImplicit false

namespace QSerre

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (q : R)

/-- `[x, y]_q = x y − q y x`. -/
def br (x y : A) : A := x * y - q • (y * x)

/-- `q` times the quantum Serre element: `q x²y − (q² + 1) xyx + q yx²`. -/
def serre (x y : A) : A := q • (x * (x * y)) - (q ^ 2 + 1) • (x * (y * x)) + q • (y * (x * x))

variable {q}

theorem serre_br_left {a b : A} (hab : serre q a b = 0) :
    br q a b * a = q • (a * br q a b) := by
  have h := hab
  simp only [serre, br, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-1 : R) • h

theorem serre_br_right {a b : A} (hba : serre q b a = 0) :
    b * br q a b = q • (br q a b * b) := by
  have h := hba
  simp only [serre, br, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul] at h ⊢
  linear_combination (norm := module) (-1 : R) • h

theorem serre_br_comm {a b c : A} (hC : a * c - c * a = 0) (hab : serre q a b = 0) :
    serre q a (br q b c) = 0 := by
  have h0 : ((a * c - c * a)) * (a * b) = 0 := by rw [hC]; simp
  have h1 : a * ((a * c - c * a)) * (b) = 0 := by rw [hC]; simp
  have h2 : a * b * ((a * c - c * a)) = 0 := by rw [hC]; simp
  have h3 : ((a * c - c * a)) * (b * a) = 0 := by rw [hC]; simp
  have h4 : b * ((a * c - c * a)) * (a) = 0 := by rw [hC]; simp
  have h5 : b * a * ((a * c - c * a)) = 0 := by rw [hC]; simp
  have h6 : (serre q a b) * (c) = 0 := by rw [hab]; simp
  have h7 : c * (serre q a b) = 0 := by rw [hab]; simp
  simp only [serre, br, mul_sub, sub_mul, mul_add, add_mul, smul_mul_assoc, mul_smul_comm, mul_assoc,
    smul_sub, smul_smul] at *
  linear_combination (norm := module) (-q^2 : R) • h0 + (-q^2 : R) • h1 + (q^2 + 1 : R) • h2
    + (q^3 + q : R) • h3 + (-q : R) • h4 + (-q : R) • h5 + (1 : R) • h6 + (-q : R) • h7

theorem two_smul_comm_root {a b c : A} (hC : a * c - c * a = 0) (hba : serre q b a = 0)
    (hbc : serre q b c = 0) :
    (q ^ 2 + 1) • (b * br q a (br q b c) - br q a (br q b c) * b) = 0 := by
  have h0 : ((a * c - c * a)) * (b * b) = 0 := by rw [hC]; simp
  have h1 : b * ((a * c - c * a)) * (b) = 0 := by rw [hC]; simp
  have h2 : b * b * ((a * c - c * a)) = 0 := by rw [hC]; simp
  have h3 : (serre q b a) * (c) = 0 := by rw [hba]; simp
  have h4 : c * (serre q b a) = 0 := by rw [hba]; simp
  have h5 : (serre q b c) * (a) = 0 := by rw [hbc]; simp
  have h6 : a * (serre q b c) = 0 := by rw [hbc]; simp
  simp only [serre, br, mul_sub, sub_mul, mul_add, add_mul, smul_mul_assoc, mul_smul_comm, mul_assoc,
    smul_sub, smul_smul] at *
  linear_combination (norm := module) (q^3 : R) • h0 + (-q^3 - q : R) • h1 + (q : R) • h2
    + (-1 : R) • h3 + (q^2 : R) • h4 + (-q^2 : R) • h5 + (1 : R) • h6

theorem two_smul_serre_root {a b c : A} (hC : a * c - c * a = 0) (hba : serre q b a = 0)
    (hbc : serre q b c = 0) (hcb : serre q c b = 0) :
    (q ^ 2 + 1) • serre q (br q b c) a = 0 := by
  have h0 : ((a * c - c * a)) * (b * b * c) = 0 := by rw [hC]; simp
  have h1 : b * ((a * c - c * a)) * (b * c) = 0 := by rw [hC]; simp
  have h2 : b * b * ((a * c - c * a)) * (c) = 0 := by rw [hC]; simp
  have h3 : b * ((a * c - c * a)) * (c * b) = 0 := by rw [hC]; simp
  have h4 : b * c * ((a * c - c * a)) * (b) = 0 := by rw [hC]; simp
  have h5 : b * c * b * ((a * c - c * a)) = 0 := by rw [hC]; simp
  have h6 : ((a * c - c * a)) * (c * b * b) = 0 := by rw [hC]; simp
  have h7 : c * ((a * c - c * a)) * (b * b) = 0 := by rw [hC]; simp
  have h8 : c * b * ((a * c - c * a)) * (b) = 0 := by rw [hC]; simp
  have h9 : c * b * b * ((a * c - c * a)) = 0 := by rw [hC]; simp
  have h10 : (serre q b a) * (c * c) = 0 := by rw [hba]; simp
  have h11 : c * (serre q b a) * (c) = 0 := by rw [hba]; simp
  have h12 : c * c * (serre q b a) = 0 := by rw [hba]; simp
  have h13 : (serre q b c) * (a * c) = 0 := by rw [hbc]; simp
  have h14 : a * (serre q b c) * (c) = 0 := by rw [hbc]; simp
  have h15 : a * c * (serre q b c) = 0 := by rw [hbc]; simp
  have h16 : c * (serre q b c) * (a) = 0 := by rw [hbc]; simp
  have h17 : (serre q c b) * (a * b) = 0 := by rw [hcb]; simp
  have h18 : a * (serre q c b) * (b) = 0 := by rw [hcb]; simp
  have h19 : (serre q c b) * (b * a) = 0 := by rw [hcb]; simp
  have h20 : b * a * (serre q c b) = 0 := by rw [hcb]; simp
  simp only [serre, br, mul_sub, sub_mul, mul_add, add_mul, smul_mul_assoc, mul_smul_comm, mul_assoc,
    smul_sub, smul_add, smul_smul] at *
  linear_combination (norm := module) (-q^4 - q^2 : R) • h0 + (q^4 + 2*q^2 + 1 : R) • h1
    + (-q^2 : R) • h2 + (-q^3 - q : R) • h3 + (q^5 + q^3 : R) • h4 + (-q^3 - q : R) • h5
    + (q^4 : R) • h6 + (q^4 : R) • h7 + (-q^6 - 2*q^4 - q^2 : R) • h8 + (q^4 + 2*q^2 : R) • h9
    + (q : R) • h10 + (-q^3 - q : R) • h11 + (q^3 : R) • h12 + (-q : R) • h13 + (-q : R) • h14
    + (q : R) • h15 + (q : R) • h16 + (q^4 + q^2 : R) • h17 + (-q^3 - q : R) • h18
    + (-q^3 - q : R) • h19 + (q^2 + 1 : R) • h20

end QSerre

