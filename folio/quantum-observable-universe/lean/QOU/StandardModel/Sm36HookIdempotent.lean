import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Prod

/-!
# SM-36 rows 28-29: the (2,1)-hook idempotent of `H₃(q)`

Issue #14066. Over a commutative ring `S` with `qi * q = 1`, an `S`-algebra `A` with `a b` satisfying
the quadratic relation `x² = 1 + (q − qi) x` and the braid relation `a b a = b a b`.
Fraction-free (ring-first): the unnormalised symmetriser `Sym = Σ_w q^{ℓ(w)} s_w` and
antisymmetriser `Alt = Σ_w (−qi)^{ℓ(w)} s_w` satisfy `a·Sym = q·Sym` and `a·Alt = −qi·Alt`
(same for `b`), so both are central; with their normalisers `P = 1+2q²+2q⁴+q⁶` and
`P' = 1+2qi²+2qi⁴+qi⁶` the hook element `K = P P' − P' Sym − P Alt` satisfies
`K Sym = K Alt = 0` and `K² = P P' K`, i.e. `K/(P P')` is the central idempotent of the
two-dimensional block. Nothing here is measured or assumed beyond the relations.

Also proved: `K` commutes with both generators (central in `H₃(q)`), and `K ≠ 0`, exhibited on
the 2-dimensional representation on `S × S` given by the linear endomorphisms
`a (x, y) = (q x + y, −qi y)`, `b (x, y) = (−qi x, x + q y)` (`rep2`, a representation for
generic `q`, stated in `Module.End S (S × S)`), at `q = 2` over `ℚ`.

Scope: this is an element of `H₃(q)` only. Rows 28-29 (`higgsHook21 isMix`) are assigned the same
`K`: the table distinguishes them only by the operator built on the hook (second-Higgs kinetic and
mass versus reflection portal and equipartition), not by a different idempotent, so as elements of
`H₃(q)` they coincide; the `isMix` flag is not interpreted here.
The SM-36 rows 28-36 are a sample of dimension-6 classes, not a basis (one-generation
Hilbert-series count: 38 independent four-fermion operators against one row); a row wired here is
one operator and does not cover its class.
-/

namespace QOU.StandardModel.Sm36HookIdempotent

open QOU.StandardModel.StandardModelCompletenessAndObstructions

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- Hecke data of `H₃(q)`. -/
structure H3Data (S A : Type*) [CommRing S] [Ring A] [Algebra S A] where
  q : S
  qi : S
  a : A
  b : A
  inv : qi * q = 1
  rela : a * a = 1 + (q - qi) • a
  relb : b * b = 1 + (q - qi) • b
  braid : a * b * a = b * a * b

variable (D : H3Data S A)

/-- Unnormalised symmetriser. -/
def sym : A := 1 + D.q • (D.a + D.b) + (D.q ^ 2) • (D.a * D.b + D.b * D.a)
  + (D.q ^ 3) • (D.a * D.b * D.a)

/-- The same data with `q ↦ −qi`, `qi ↦ −q`: the quadratic relation is unchanged. -/
def H3Data.swap : H3Data S A where
  q := -D.qi
  qi := -D.q
  a := D.a
  b := D.b
  inv := by rw [neg_mul_neg, mul_comm]; exact D.inv
  rela := by rw [D.rela]; congr 2; ring
  relb := by rw [D.relb]; congr 2; ring
  braid := D.braid

/-- Unnormalised antisymmetriser (the symmetriser of the swapped data). -/
def alt : A := sym D.swap

theorem a_sym : D.a * sym D = D.q • sym D := by
  have h1 := D.rela; have h2 := D.relb; have hb := D.braid
  unfold sym
  have e1 : D.a * (D.a * D.b) = D.b + (D.q - D.qi) • (D.a * D.b) := by
    rw [← mul_assoc, h1]; simp [add_mul, smul_mul_assoc]
  have e2 : D.a * (D.b * D.a) = D.a * D.b * D.a := by rw [mul_assoc]
  have e3 : D.a * (D.a * D.b * D.a) = D.b * D.a + (D.q - D.qi) • (D.a * D.b * D.a) := by
    rw [← mul_assoc, ← mul_assoc, h1]; simp [add_mul, smul_mul_assoc, mul_assoc]
  simp only [mul_add, mul_smul_comm, mul_one, h1, e1, e2, e3, smul_add, smul_smul]
  match_scalars <;> first | ring1 | linear_combination (-1 : S) * D.inv | linear_combination (-D.q) * D.inv | linear_combination (-D.q ^ 2) * D.inv

theorem b_sym : D.b * sym D = D.q • sym D := by
  have h1 := D.rela; have h2 := D.relb; have hb := D.braid
  unfold sym
  have e1 : D.b * (D.a * D.b) = D.a * D.b * D.a := by rw [← mul_assoc, ← hb]
  have e2 : D.b * (D.b * D.a) = D.a + (D.q - D.qi) • (D.b * D.a) := by
    rw [← mul_assoc, h2]; simp [add_mul]
  have e3 : D.b * (D.a * D.b * D.a) = D.a * D.b + (D.q - D.qi) • (D.a * D.b * D.a) := by
    rw [hb, ← mul_assoc, ← mul_assoc, h2]; simp [add_mul, mul_assoc]
  have e4 : D.b * D.b = 1 + (D.q - D.qi) • D.b := h2
  simp only [mul_add, mul_smul_comm, mul_one, e1, e2, e3, e4, smul_add, smul_smul]
  match_scalars <;> first | ring1 | linear_combination (-1 : S) * D.inv | linear_combination (-D.q) * D.inv | linear_combination (-D.q ^ 2) * D.inv

theorem sym_a : sym D * D.a = D.q • sym D := by
  have h1 := D.rela
  unfold sym
  have e1 : D.b * D.a * D.a = D.b + (D.q - D.qi) • (D.b * D.a) := by
    rw [mul_assoc, h1]; simp [mul_add]
  have e2 : D.a * D.b * D.a * D.a = D.a * D.b + (D.q - D.qi) • (D.a * D.b * D.a) := by
    rw [mul_assoc _ D.a D.a, h1]; simp [mul_add, mul_assoc]
  simp only [add_mul, smul_mul_assoc, one_mul, h1, e1, e2, smul_add, smul_smul]
  match_scalars <;> first | ring1 | linear_combination (-1 : S) * D.inv | linear_combination (-D.q) * D.inv | linear_combination (-D.q ^ 2) * D.inv

theorem sym_b : sym D * D.b = D.q • sym D := by
  have h2 := D.relb; have hb := D.braid
  unfold sym
  have e1 : D.a * D.b * D.b = D.a + (D.q - D.qi) • (D.a * D.b) := by
    rw [mul_assoc, h2]; simp [mul_add]
  have e2 : D.b * D.a * D.b = D.a * D.b * D.a := hb.symm
  have e3 : D.a * D.b * D.a * D.b = D.b * D.a + (D.q - D.qi) • (D.a * D.b * D.a) := by
    rw [hb, mul_assoc _ D.b D.b, h2]; simp [mul_add, mul_assoc, hb]
  simp only [add_mul, smul_mul_assoc, one_mul, h2, e1, e2, e3, smul_add, smul_smul]
  match_scalars <;> first | ring1 | linear_combination (-1 : S) * D.inv | linear_combination (-D.q) * D.inv | linear_combination (-D.q ^ 2) * D.inv

theorem a_alt : D.a * alt D = (-D.qi) • alt D := a_sym D.swap
theorem b_alt : D.b * alt D = (-D.qi) • alt D := b_sym D.swap

/-- Left multiplication of the symmetriser on a common eigenvector. -/
theorem sym_mul_eig (X : A) (c : S) (ha : D.a * X = c • X) (hb : D.b * X = c • X) :
    sym D * X = (1 + 2 * D.q * c + 2 * D.q ^ 2 * c ^ 2 + D.q ^ 3 * c ^ 3) • X := by
  unfold sym
  have hab : D.a * D.b * X = (c ^ 2) • X := by
    rw [mul_assoc, hb, mul_smul_comm, ha, smul_smul, sq]
  have hba : D.b * D.a * X = (c ^ 2) • X := by
    rw [mul_assoc, ha, mul_smul_comm, hb, smul_smul, sq]
  have haba : D.a * D.b * D.a * X = (c ^ 3) • X := by
    rw [mul_assoc (D.a * D.b), ha, mul_smul_comm, hab, smul_smul]
    congr 1; ring
  simp only [add_mul, smul_mul_assoc, one_mul, ha, hb, hab, hba, haba, smul_add, smul_smul]
  match_scalars <;> ring

theorem sym_sym : sym D * sym D = (1 + 2 * D.q ^ 2 + 2 * D.q ^ 4 + D.q ^ 6) • sym D := by
  rw [sym_mul_eig D (sym D) D.q (a_sym D) (b_sym D)]
  congr 1; ring

theorem alt_alt : alt D * alt D
    = (1 + 2 * D.qi ^ 2 + 2 * D.qi ^ 4 + D.qi ^ 6) • alt D := by
  have := sym_sym D.swap
  unfold alt
  rw [this]; simp only [H3Data.swap]; congr 1; ring

theorem alt_sym : alt D * sym D = 0 := by
  have := sym_mul_eig D.swap (sym D) D.q (a_sym D) (b_sym D)
  unfold alt
  rw [this]
  simp only [H3Data.swap]
  have : (1 + 2 * -D.qi * D.q + 2 * (-D.qi) ^ 2 * D.q ^ 2 + (-D.qi) ^ 3 * D.q ^ 3 : S) = 0 := by
    linear_combination (-(1 - D.qi * D.q + (D.qi * D.q) ^ 2)) * D.inv
  rw [this, zero_smul]

theorem sym_alt : sym D * alt D = 0 := by
  rw [sym_mul_eig D (alt D) (-D.qi) (a_alt D) (b_alt D)]
  have : (1 + 2 * D.q * -D.qi + 2 * D.q ^ 2 * (-D.qi) ^ 2 + D.q ^ 3 * (-D.qi) ^ 3 : S) = 0 := by
    linear_combination (-(1 - D.qi * D.q + (D.qi * D.q) ^ 2)) * D.inv
  rw [this, zero_smul]

/-- Normaliser of the symmetriser. -/
def pSym : S := 1 + 2 * D.q ^ 2 + 2 * D.q ^ 4 + D.q ^ 6
/-- Normaliser of the antisymmetriser. -/
def pAlt : S := 1 + 2 * D.qi ^ 2 + 2 * D.qi ^ 4 + D.qi ^ 6

/-- The unnormalised hook element `P P' − P' Sym − P Alt`. -/
def hook : A := (pSym D * pAlt D) • (1 : A) - pAlt D • sym D - pSym D • alt D

theorem hook_mul_sym : hook D * sym D = 0 := by
  unfold hook
  rw [sub_mul, sub_mul, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, one_mul, sym_sym,
    alt_sym, smul_zero, sub_zero, smul_smul, mul_comm (pAlt D)]
  simp [pSym]

theorem hook_mul_alt : hook D * alt D = 0 := by
  unfold hook
  rw [sub_mul, sub_mul, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, one_mul, sym_alt,
    alt_alt, smul_zero, smul_smul]
  simp only [pAlt, pSym]
  module

/-- `hook / (P P')` is idempotent: `hook² = P P' · hook`. -/
theorem hook_sq : hook D * hook D = (pSym D * pAlt D) • hook D := by
  have h1 := hook_mul_sym D
  have h2 := hook_mul_alt D
  have e : hook D * hook D = hook D * ((pSym D * pAlt D) • (1 : A) - pAlt D • sym D
      - pSym D • alt D) := rfl
  rw [e, mul_sub, mul_sub, mul_smul_comm, mul_smul_comm, mul_smul_comm, h1, h2, mul_one]
  simp

theorem alt_a : alt D * D.a = (-D.qi) • alt D := sym_a D.swap
theorem alt_b : alt D * D.b = (-D.qi) • alt D := sym_b D.swap

/-- `hook` commutes with both generators, hence is central in `H₃(q)`. -/
theorem hook_comm_a : D.a * hook D = hook D * D.a := by
  unfold hook
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, a_sym, a_alt,
    sym_a, alt_a]

theorem hook_comm_b : D.b * hook D = hook D * D.b := by
  unfold hook
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, b_sym, b_alt,
    sym_b, alt_b]

/-- Rows 28-29: both `higgsHook21` rows are assigned the hook element (the `isMix` flag is
not interpreted). -/
def rowHook (c : QouOperatorClass) : Option A :=
  match operatorMultiIndex c with
  | .higgsHook21 _ => some (hook D)
  | _ => none

theorem row28_hook : rowHook D .typeBSecondHiggsKineticAndMass = some (hook D) := rfl
theorem row29_hook : rowHook D .typeBReflectionPortalAndEquipartition = some (hook D) := rfl


/-! ## Non-vanishing: the two-dimensional (2,1) representation -/

section TwoDim

variable (q qi : S) (hinv : qi * q = 1)

/-- The generator `a (x, y) = (q x + y, −qi y)` on `S × S`. -/
def endA : Module.End S (S × S) :=
  (q • LinearMap.fst S S S + LinearMap.snd S S S).prod ((-qi) • LinearMap.snd S S S)

/-- The generator `b (x, y) = (−qi x, x + q y)` on `S × S`. -/
def endB : Module.End S (S × S) :=
  ((-qi) • LinearMap.fst S S S).prod (LinearMap.fst S S S + q • LinearMap.snd S S S)

@[simp] theorem endA_apply (v : S × S) : endA q qi v = (q * v.1 + v.2, -qi * v.2) := rfl
@[simp] theorem endB_apply (v : S × S) : endB q qi v = (-qi * v.1, v.1 + q * v.2) := rfl

/-- The two-dimensional representation of `H₃(q)` on `S × S`, as linear endomorphisms:
`a (x, y) = (q x + y, −qi y)`, `b (x, y) = (−qi x, x + q y)`. -/
def rep2 : H3Data S (Module.End S (S × S)) where
  q := q
  qi := qi
  a := endA q qi
  b := endB q qi
  inv := hinv
  rela := by
    refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
      simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
        Module.End.one_apply, endA_apply, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
        Prod.smul_snd, smul_eq_mul] <;>
      first
        | linear_combination v.1 * hinv
        | linear_combination v.2 * hinv
        | linear_combination (-v.1) * hinv
        | linear_combination (-v.2) * hinv
  relb := by
    refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
      simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
        Module.End.one_apply, endB_apply, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
        Prod.smul_snd, smul_eq_mul] <;>
      first
        | linear_combination v.1 * hinv
        | linear_combination v.2 * hinv
        | linear_combination (-v.1) * hinv
        | linear_combination (-v.2) * hinv
  braid := by
    refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
      simp only [Module.End.mul_apply, endA_apply, endB_apply] <;>
      first
        | linear_combination (-(q * v.1 + qi * v.1 + v.2)) * hinv
        | linear_combination (q * v.1 + qi * v.1 + v.2) * hinv
        | linear_combination (v.1 + (q + qi) * v.2) * hinv
        | linear_combination (-(v.1 + (q + qi) * v.2)) * hinv

/-- In the 2-dimensional representation at `q = 2`, `qi = 1/2` over `ℚ`, `Sym` and `Alt` vanish
and the hook element is the nonzero scalar `(105 · 105/64) · 1`: `K ≠ 0`. -/
theorem hook_two_dim_ne_zero :
    hook (rep2 (2 : ℚ) (1 / 2) (by norm_num)) ≠ 0 := by
  intro h
  have h00 := congrArg (fun f : Module.End ℚ (ℚ × ℚ) => (f (1, 0)).1) h
  simp [hook, sym, alt, H3Data.swap, pSym, pAlt, rep2, LinearMap.sub_apply,
    LinearMap.smul_apply, Module.End.mul_apply] at h00
  norm_num at h00

end TwoDim

end QOU.StandardModel.Sm36HookIdempotent
