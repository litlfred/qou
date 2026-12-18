/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Group.Finsupp
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.RingTheory.Noetherian.Defs

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The skew Hilbert basis theorem for Ore extensions `A[y; σ]`

Let `A` be a (possibly noncommutative) ring and `σ : A ≃+* A` a ring automorphism. The
**Ore extension** (skew polynomial ring) `A[y; σ]` has elements `∑ aᵢ yⁱ` (unique coefficients
`aᵢ ∈ A`, written on the left) and multiplication determined by `y a = σ(a) y`.

**Theorem (skew Hilbert basis theorem).**
* If `A` is left Noetherian, then so is `A[y; σ]` (`OreExtension.isNoetherianRing`).
* If `A` is right Noetherian, then so is `A[y; σ]` (`OreExtension.isNoetherianRing_op`); here
  the inverse of `σ` is used.

References: Goodearl–Warfield, *An Introduction to Noncommutative Noetherian Rings*, 2nd ed.
(2004), Thm. 2.6; McConnell–Robson, *Noncommutative Noetherian Rings* (1987), Thm. 1.2.9.

**Model.** Mathlib has no skew polynomial ring, so we build one. On the additive group
`M = ℕ →₀ A` of coefficient sequences let `L a` be left multiplication by `a` in each coordinate
and `Y` the twisted shift `(Y f)(m + 1) = σ (f m)`, `(Y f) 0 = 0`. Then `Y L_b = L_{σ b} Y`, and
the additive map `Φ c = ∑ L_{cᵢ} Yⁱ` from `M` to `AddMonoid.End M` satisfies
`Φ c * Φ d = Φ (Φ c d)` and `Φ c (e₀) = c` with `e₀ = single 0 1`. So the range of `Φ` is a
subring of `AddMonoid.End M` (`oreSubring`); `OreExtension A σ` is that subring, and its ring
axioms come for free. `coeff T = T e₀` is an injective additive map to `M`, and every element is
`∑ C (coeff T i) * y ^ i` (`sum_C_mul_y_pow`).

**Proof (leading coefficients).** For a left ideal `I` and `n : ℕ`, the *twisted leading
ideal* `lcIdeal I n` is the set of `c ∈ A` such that `σⁿ c` is the `yⁿ`-coefficient of an
element of `I` of degree `≤ n`; it is a left ideal of `A` (left multiplication by `C a` acts
coefficientwise) and `lcIdeal I n ≤ lcIdeal I (n + 1)` (multiply by `y`). Leading ideals see
everything (`le_of_leading`): if `I ≤ J` with the same leading ideals then `J ≤ I`; this is
where surjectivity of `σ` enters. Finally a doubly monotone family of left ideals of a left
Noetherian ring stabilises uniformly along a chain (`stabilizes_of_leading`, a diagonal
argument replacing the commutative polynomial trick), which gives the ascending chain
condition. The right-handed statement runs the same argument on right ideals, where the
untwisted leading ideals are right ideals of `A` because `σ` is surjective.

Ring-first: no field, no `classical` tactic, no measured value.
-/

set_option autoImplicit false

namespace OreExtension

noncomputable section

open Finsupp

variable {A : Type*} [Ring A]

/-! ## Iterates of the automorphism -/

/-- The `n`-th iterate `σⁿ` of a ring automorphism, as a ring automorphism. -/
def twist (σ : A ≃+* A) : ℕ → A ≃+* A
  | 0 => RingEquiv.refl A
  | n + 1 => (twist σ n).trans σ

@[simp] theorem twist_zero_apply (σ : A ≃+* A) (a : A) : twist σ 0 a = a := rfl

theorem twist_succ_apply (σ : A ≃+* A) (n : ℕ) (a : A) :
    twist σ (n + 1) a = σ (twist σ n a) := rfl

/-! ## The operator model on `ℕ →₀ A` -/

section Model

variable (σ : A ≃+* A)

/-- Coordinatewise left multiplication by `a` on coefficient sequences. -/
def lmul (a : A) : AddMonoid.End (ℕ →₀ A) :=
  Finsupp.mapRange.addMonoidHom (AddMonoidHom.mulLeft a)

/-- The twisted shift `(Y f)(m + 1) = σ (f m)`, `(Y f) 0 = 0`. -/
def shift : AddMonoid.End (ℕ →₀ A) :=
  (Finsupp.mapDomain.addMonoidHom Nat.succ).comp
    (Finsupp.mapRange.addMonoidHom σ.toAddMonoidHom)

theorem lmul_apply (a : A) (f : ℕ →₀ A) (m : ℕ) : lmul a f m = a * f m := rfl

theorem shift_apply_succ (f : ℕ →₀ A) (m : ℕ) : shift σ f (m + 1) = σ (f m) := by
  change Finsupp.mapDomain Nat.succ (Finsupp.mapRange σ (map_zero σ) f) (Nat.succ m) = _
  rw [Finsupp.mapDomain_apply_of_injective Nat.succ_injective, Finsupp.mapRange_apply]

theorem shift_apply_zero (f : ℕ →₀ A) : shift σ f 0 = 0 := by
  change Finsupp.mapDomain Nat.succ (Finsupp.mapRange σ (map_zero σ) f) 0 = 0
  exact Finsupp.mapDomain_notin_range _ _ (by simp)

theorem end_mul_apply (S T : AddMonoid.End (ℕ →₀ A)) (f : ℕ →₀ A) : (S * T) f = S (T f) := rfl

theorem lmul_mul (a b : A) : lmul a * lmul b = lmul (a * b) := by
  refine AddMonoidHom.ext fun f => Finsupp.ext fun m => ?_
  rw [end_mul_apply, lmul_apply, lmul_apply, lmul_apply, mul_assoc]

theorem lmul_one : lmul (1 : A) = 1 := by
  refine AddMonoidHom.ext fun f => Finsupp.ext fun m => ?_
  rw [lmul_apply, one_mul]; rfl

theorem shift_mul_lmul (b : A) : shift σ * lmul b = lmul (σ b) * shift σ := by
  refine AddMonoidHom.ext fun f => Finsupp.ext fun m => ?_
  rw [end_mul_apply, end_mul_apply]
  cases m with
  | zero => rw [shift_apply_zero, lmul_apply, shift_apply_zero, mul_zero]
  | succ m => rw [shift_apply_succ, lmul_apply, lmul_apply, shift_apply_succ, map_mul]

theorem shift_pow_mul_lmul (i : ℕ) (b : A) :
    shift σ ^ i * lmul b = lmul (twist σ i b) * shift σ ^ i := by
  induction i with
  | zero => simp [twist]
  | succ i ih =>
    rw [pow_succ', mul_assoc, ih, ← mul_assoc, shift_mul_lmul, mul_assoc]
    rfl

theorem lmul_single (a : A) (j : ℕ) (b : A) : lmul a (single j b) = single j (a * b) := by
  refine Finsupp.ext fun m => ?_
  rw [lmul_apply, Finsupp.single_apply, Finsupp.single_apply]
  split_ifs
  · rfl
  · exact mul_zero a

theorem shift_pow_single (i j : ℕ) (b : A) :
    (shift σ ^ i) (single j b) = single (j + i) (twist σ i b) := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [pow_succ', end_mul_apply, ih]
    refine Finsupp.ext fun m => ?_
    cases m with
    | zero =>
      rw [shift_apply_zero, Finsupp.single_apply, if_neg (by omega)]
    | succ m =>
      rw [shift_apply_succ, Finsupp.single_apply, Finsupp.single_apply, twist_succ_apply]
      by_cases h : j + i = m
      · rw [if_pos h, if_pos (by omega)]
      · rw [if_neg h, if_neg (by omega), map_zero]

/-- `a ↦ lmul a` as an additive map. -/
def lmulHom : A →+ AddMonoid.End (ℕ →₀ A) where
  toFun := lmul
  map_zero' := by
    refine AddMonoidHom.ext fun f => Finsupp.ext fun m => ?_
    rw [lmul_apply, zero_mul]; rfl
  map_add' a b := by
    refine AddMonoidHom.ext fun f => Finsupp.ext fun m => ?_
    rw [lmul_apply, add_mul]; rfl

/-- The operator `Φ c = ∑ L_{cᵢ} Yⁱ` of a coefficient sequence `c`. -/
def toEnd : (ℕ →₀ A) →+ AddMonoid.End (ℕ →₀ A) :=
  Finsupp.liftAddHom fun i => (AddMonoidHom.mulRight (shift σ ^ i)).comp lmulHom

theorem toEnd_single (i : ℕ) (a : A) : toEnd σ (single i a) = lmul a * shift σ ^ i := by
  rw [toEnd, Finsupp.liftAddHom_apply_single]; rfl

/-- `Φ c` sends the unit sequence `e₀ = single 0 1` to `c`. -/
theorem toEnd_apply_e (c : ℕ →₀ A) : toEnd σ c (single 0 1) = c := by
  induction c using Finsupp.induction_linear with
  | zero => rw [map_zero]; rfl
  | add c d hc hd => rw [map_add, AddMonoidHom.add_apply, hc, hd]
  | single i a =>
    rw [toEnd_single, end_mul_apply, shift_pow_single, map_one, lmul_single, mul_one, zero_add]

/-- The product rule `Φ c * Φ d = Φ (Φ c d)`. -/
theorem toEnd_mul (c d : ℕ →₀ A) : toEnd σ c * toEnd σ d = toEnd σ (toEnd σ c d) := by
  induction c using Finsupp.induction_linear with
  | zero => rw [map_zero, zero_mul, AddMonoidHom.zero_apply, map_zero]
  | add c c' hc hc' => rw [map_add, add_mul, hc, hc', AddMonoidHom.add_apply, map_add]
  | single i a =>
    induction d using Finsupp.induction_linear with
    | zero => rw [map_zero, mul_zero, map_zero, map_zero]
    | add d d' hd hd' => rw [map_add, mul_add, hd, hd', map_add, map_add]
    | single j b =>
      rw [toEnd_single, toEnd_single, end_mul_apply, shift_pow_single, lmul_single,
        toEnd_single, mul_assoc, ← mul_assoc (shift σ ^ i), shift_pow_mul_lmul, mul_assoc,
        ← pow_add, ← mul_assoc, lmul_mul, add_comm i j]

/-- Coefficients of `Φ c` applied to `single j b`: `(Φ c (single j b)) (m + j) = c m · σᵐ b`. -/
theorem toEnd_single_apply_add (c : ℕ →₀ A) (j : ℕ) (b : A) (m : ℕ) :
    toEnd σ c (single j b) (m + j) = c m * twist σ m b := by
  induction c using Finsupp.induction_linear with
  | zero => rw [map_zero, Finsupp.zero_apply, zero_mul]; rfl
  | add c d hc hd =>
    rw [(toEnd σ).map_add c d, AddMonoidHom.add_apply, Finsupp.add_apply, hc, hd,
      Finsupp.add_apply, add_mul]
  | single i a =>
    rw [toEnd_single, end_mul_apply, shift_pow_single, lmul_single, Finsupp.single_apply,
      Finsupp.single_apply]
    by_cases h : i = m
    · subst h; rw [if_pos (by omega), if_pos rfl]
    · rw [if_neg (by omega), if_neg h, zero_mul]

theorem toEnd_single_apply_lt (c : ℕ →₀ A) (j : ℕ) (b : A) (m : ℕ) (hm : m < j) :
    toEnd σ c (single j b) m = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => rw [map_zero]; rfl
  | add c d hc hd =>
    rw [(toEnd σ).map_add c d, AddMonoidHom.add_apply, Finsupp.add_apply, hc, hd, add_zero]
  | single i a =>
    rw [toEnd_single, end_mul_apply, shift_pow_single, lmul_single, Finsupp.single_apply,
      if_neg (by omega)]

/-- The range of `Φ`: the subring of `AddMonoid.End (ℕ →₀ A)` underlying `A[y; σ]`. -/
def oreSubring : Subring (AddMonoid.End (ℕ →₀ A)) where
  carrier := Set.range (toEnd σ)
  mul_mem' := by
    rintro _ _ ⟨c, rfl⟩ ⟨d, rfl⟩
    exact ⟨toEnd σ c d, (toEnd_mul σ c d).symm⟩
  one_mem' := ⟨single 0 1, by rw [toEnd_single, lmul_one, pow_zero, mul_one]⟩
  add_mem' := by
    rintro _ _ ⟨c, rfl⟩ ⟨d, rfl⟩
    exact ⟨c + d, map_add _ _ _⟩
  zero_mem' := ⟨0, map_zero _⟩
  neg_mem' := by
    rintro _ ⟨c, rfl⟩
    exact ⟨-c, map_neg _ _⟩

end Model

end

end OreExtension

/-- The **Ore extension** (skew polynomial ring) `A[y; σ]` of a ring `A` by a ring automorphism
`σ`: elements `∑ aᵢ yⁱ` with `y a = σ(a) y`. Realised as the ring of left multiplication
operators on the coefficient module `ℕ →₀ A`. -/
def OreExtension (A : Type*) [Ring A] (σ : A ≃+* A) : Type _ :=
  OreExtension.oreSubring σ

namespace OreExtension

noncomputable section

open Finsupp

variable {A : Type*} [Ring A] (σ : A ≃+* A)

instance : Ring (OreExtension A σ) := inferInstanceAs (Ring (oreSubring σ))

/-- The underlying operator of an element of `A[y; σ]`. -/
def oper (T : OreExtension A σ) : AddMonoid.End (ℕ →₀ A) := Subtype.val (p := (· ∈ oreSubring σ)) T

theorem oper_mem (T : OreExtension A σ) : oper σ T ∈ oreSubring σ := T.2

theorem oper_injective : Function.Injective (oper σ) := Subtype.val_injective

@[simp] theorem oper_add (T U : OreExtension A σ) : oper σ (T + U) = oper σ T + oper σ U := rfl
@[simp] theorem oper_mul (T U : OreExtension A σ) : oper σ (T * U) = oper σ T * oper σ U := rfl
@[simp] theorem oper_zero : oper σ (0 : OreExtension A σ) = 0 := rfl
@[simp] theorem oper_one : oper σ (1 : OreExtension A σ) = 1 := rfl
@[simp] theorem oper_sub (T U : OreExtension A σ) : oper σ (T - U) = oper σ T - oper σ U := rfl

/-- The coefficient sequence `(aᵢ)` of `∑ aᵢ yⁱ`. -/
def coeff : OreExtension A σ →+ (ℕ →₀ A) where
  toFun T := oper σ T (single 0 1)
  map_zero' := rfl
  map_add' _ _ := rfl

theorem oper_eq_toEnd_coeff (T : OreExtension A σ) : oper σ T = toEnd σ (coeff σ T) := by
  obtain ⟨c, hc⟩ := oper_mem σ T
  change oper σ T = toEnd σ (oper σ T (single 0 1))
  rw [← hc, toEnd_apply_e]

theorem coeff_injective : Function.Injective (coeff σ) := by
  intro T U h
  apply oper_injective σ
  rw [oper_eq_toEnd_coeff, oper_eq_toEnd_coeff, h]

/-- The element with prescribed coefficients. -/
def ofCoeff (c : ℕ →₀ A) : OreExtension A σ := ⟨toEnd σ c, c, rfl⟩

@[simp] theorem coeff_ofCoeff (c : ℕ →₀ A) : coeff σ (ofCoeff σ c) = c := by
  change toEnd σ c (single 0 1) = c
  exact toEnd_apply_e σ c

@[simp] theorem ofCoeff_coeff (T : OreExtension A σ) : ofCoeff σ (coeff σ T) = T :=
  oper_injective σ (oper_eq_toEnd_coeff σ T).symm

/-- The coefficients of `A[y; σ]` identify it additively with `ℕ →₀ A`. -/
def coeffEquiv : OreExtension A σ ≃+ (ℕ →₀ A) :=
  { coeff σ with
    invFun := ofCoeff σ
    left_inv := ofCoeff_coeff σ
    right_inv := coeff_ofCoeff σ }

/-- The constant embedding `C : A →+* A[y; σ]`. -/
def C : A →+* OreExtension A σ where
  toFun a := ⟨lmul a, single 0 a, by rw [toEnd_single, pow_zero, mul_one]⟩
  map_one' := oper_injective σ (lmul_one)
  map_mul' a b := oper_injective σ (lmul_mul a b).symm
  map_zero' := oper_injective σ (map_zero (lmulHom (A := A)))
  map_add' a b := oper_injective σ (map_add (lmulHom (A := A)) a b)

/-- The generator `y` of `A[y; σ]`. -/
def y : OreExtension A σ := ⟨shift σ, single 1 1, by rw [toEnd_single, lmul_one, pow_one, one_mul]⟩

@[simp] theorem oper_C (a : A) : oper σ (C σ a) = lmul a := rfl
@[simp] theorem oper_y : oper σ (y σ) = shift σ := rfl

/-- **The Ore commutation relation** `y a = σ(a) y`. -/
theorem y_mul_C (a : A) : y σ * C σ a = C σ (σ a) * y σ :=
  oper_injective σ (shift_mul_lmul σ a)

theorem oper_y_pow (n : ℕ) : oper σ (y σ ^ n) = shift σ ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ, oper_mul, ih, oper_y, pow_succ]

theorem coeff_C_mul_y_pow (a : A) (n : ℕ) : coeff σ (C σ a * y σ ^ n) = single n a := by
  change oper σ (C σ a * y σ ^ n) (single 0 1) = single n a
  rw [oper_mul, oper_C, oper_y_pow, end_mul_apply, shift_pow_single, map_one, lmul_single, mul_one,
    zero_add]

/-- Every element of `A[y; σ]` is `∑ C (aᵢ) yⁱ` with `aᵢ = coeff T i`. -/
theorem sum_C_mul_y_pow (T : OreExtension A σ) :
    ((coeff σ T).sum fun i a => C σ a * y σ ^ i) = T := by
  apply coeff_injective σ
  rw [map_finsuppSum]
  simp_rw [coeff_C_mul_y_pow]
  exact Finsupp.sum_single _

/-! ## Coefficients of products with `C a` and `y` -/

theorem coeff_mul (T U : OreExtension A σ) : coeff σ (T * U) = oper σ T (coeff σ U) := rfl

theorem coeff_C_mul_apply (a : A) (T : OreExtension A σ) (m : ℕ) :
    coeff σ (C σ a * T) m = a * coeff σ T m := by
  rw [coeff_mul, oper_C, lmul_apply]

theorem coeff_y_mul_succ (T : OreExtension A σ) (m : ℕ) :
    coeff σ (y σ * T) (m + 1) = σ (coeff σ T m) := by
  rw [coeff_mul, oper_y, shift_apply_succ]

theorem coeff_y_mul_zero (T : OreExtension A σ) : coeff σ (y σ * T) 0 = 0 := by
  rw [coeff_mul, oper_y, shift_apply_zero]

theorem coeff_C (a : A) : coeff σ (C σ a) = single 0 a := by
  change lmul a (single 0 1) = single 0 a
  rw [lmul_single, mul_one]

theorem coeff_y : coeff σ (y σ) = single 1 1 := by
  simpa using coeff_C_mul_y_pow σ 1 1

theorem coeff_mul_C_apply (T : OreExtension A σ) (a : A) (m : ℕ) :
    coeff σ (T * C σ a) m = coeff σ T m * twist σ m a := by
  rw [coeff_mul, coeff_C, oper_eq_toEnd_coeff, ← toEnd_single_apply_add σ _ 0 a m]
  rfl

theorem coeff_mul_y_succ (T : OreExtension A σ) (m : ℕ) :
    coeff σ (T * y σ) (m + 1) = coeff σ T m := by
  rw [coeff_mul, coeff_y, oper_eq_toEnd_coeff, toEnd_single_apply_add, map_one, mul_one]

theorem coeff_mul_y_zero (T : OreExtension A σ) : coeff σ (T * y σ) 0 = 0 := by
  rw [coeff_mul, coeff_y, oper_eq_toEnd_coeff, toEnd_single_apply_lt σ _ 1 1 0 Nat.zero_lt_one]

end

/-! ## Leading coefficients: the abstract argument -/

section Abstract

/-- **Leading coefficients see everything.** Let `cf : S →+ (ℕ →₀ A)` be injective and
`P ≤ Q` additive subgroups of `S`. If every `T ∈ Q` of degree `≤ n` has the same `n`-th
coefficient as some `U ∈ P` of degree `≤ n`, then `Q ≤ P`. -/
theorem le_of_leading {A S : Type*} [Ring A] [AddCommGroup S] (cf : S →+ (ℕ →₀ A))
    (hinj : Function.Injective cf) {P Q : AddSubgroup S} (hPQ : P ≤ Q)
    (h : ∀ n, ∀ T ∈ Q, (∀ m, n < m → cf T m = 0) →
      ∃ U ∈ P, cf U n = cf T n ∧ ∀ m, n < m → cf U m = 0) : Q ≤ P := by
  have key : ∀ n, ∀ T ∈ Q, (∀ m, n ≤ m → cf T m = 0) → T ∈ P := by
    intro n
    induction n with
    | zero =>
      intro T _ hT
      have h0 : T = 0 := hinj (by rw [map_zero]; exact Finsupp.ext fun m => hT m (Nat.zero_le m))
      rw [h0]; exact P.zero_mem
    | succ n ih =>
      intro T hT hv
      obtain ⟨U, hU, hUn, hUv⟩ := h n T hT fun m hm => hv m hm
      have hTU : T - U ∈ P := ih _ (Q.sub_mem hT (hPQ hU)) fun m hm => by
        rw [map_sub, Finsupp.sub_apply]
        rcases hm.eq_or_lt with rfl | hlt
        · rw [hUn, sub_self]
        · rw [hv m hlt, hUv m hlt, sub_self]
      simpa using P.add_mem hTU hU
  intro T hT
  refine key ((cf T).support.sup id + 1) T hT fun m hm => ?_
  by_contra hne
  have hle : id m ≤ (cf T).support.sup id := Finset.le_sup (Finsupp.mem_support_iff.mpr hne)
  simp only [id] at hle
  omega

/-- **Uniform stabilisation.** Let `B` be left Noetherian and `L P n` left ideals of `B`
indexed by `P` in a partial order and `n : ℕ`, monotone in both arguments, such that leading
ideals see everything. Then every ascending chain in the partial order stabilises. -/
theorem stabilizes_of_leading {B X : Type*} [Ring B] [IsNoetherianRing B] [PartialOrder X]
    (L : X → ℕ → Submodule B B) (hn : ∀ P n, L P n ≤ L P (n + 1))
    (hP : ∀ P Q, P ≤ Q → ∀ n, L P n ≤ L Q n)
    (hsee : ∀ P Q, P ≤ Q → (∀ n, L Q n ≤ L P n) → Q ≤ P) (f : ℕ →o X) :
    ∃ K, ∀ k, K ≤ k → f K = f k := by
  have hnm : ∀ P, Monotone (L P) := fun P => monotone_nat_of_le_succ (hn P)
  have hB : IsNoetherian B B := inferInstance
  let D : ℕ →o Submodule B B :=
    ⟨fun m => L (f m) m, fun a b hab => (hP _ _ (f.monotone hab) a).trans (hnm _ hab)⟩
  obtain ⟨m0, hm0⟩ := monotone_stabilizes_iff_noetherian.mpr hB D
  have hcol : ∀ n, ∃ K, ∀ k, K ≤ k → L (f K) n = L (f k) n := fun n =>
    monotone_stabilizes_iff_noetherian.mpr hB
      ⟨fun k => L (f k) n, fun a b hab => hP _ _ (f.monotone hab) n⟩
  choose Kc hKc using hcol
  refine ⟨m0 + ∑ n ∈ Finset.range m0, Kc n, fun k hk =>
    le_antisymm (f.monotone hk) (hsee _ _ (f.monotone hk) fun n => ?_)⟩
  set K := m0 + ∑ n ∈ Finset.range m0, Kc n
  by_cases hn0 : n < m0
  · have hK : Kc n ≤ K := le_trans
      (Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_range.mpr hn0))
      (Nat.le_add_left _ _)
    rw [← hKc n K hK, ← hKc n k (hK.trans hk)]
  · have hn0' : m0 ≤ n := Nat.le_of_not_lt hn0
    have hD : L (f m0) m0 = L (f (max k n)) (max k n) :=
      hm0 _ (le_trans hn0' (le_max_right _ _))
    calc L (f k) n ≤ L (f (max k n)) (max k n) :=
          (hP _ _ (f.monotone (le_max_left _ _)) n).trans (hnm _ (le_max_right _ _))
      _ = L (f m0) m0 := hD.symm
      _ ≤ L (f m0) n := hnm _ hn0'
      _ ≤ L (f K) n := hP _ _ (f.monotone (Nat.le_add_right _ _)) n

end Abstract

/-! ## The left Noetherian theorem -/

section Left

variable {A : Type*} [Ring A] (σ : A ≃+* A)

/-- The **twisted leading ideal** of a left ideal `I` of `A[y; σ]` in degree `n`: the `c ∈ A`
such that `σⁿ c` is the `yⁿ`-coefficient of an element of `I` of degree `≤ n`. -/
def lcIdeal (I : Submodule (OreExtension A σ) (OreExtension A σ)) (n : ℕ) : Submodule A A where
  carrier := {c | ∃ T ∈ I, coeff σ T n = twist σ n c ∧ ∀ m, n < m → coeff σ T m = 0}
  add_mem' := by
    rintro _ _ ⟨T, hT, hTn, hTv⟩ ⟨U, hU, hUn, hUv⟩
    refine ⟨T + U, I.add_mem hT hU, ?_, fun m hm => ?_⟩
    · rw [map_add, Finsupp.add_apply, hTn, hUn, map_add]
    · rw [map_add, Finsupp.add_apply, hTv m hm, hUv m hm, add_zero]
  zero_mem' := ⟨0, I.zero_mem, by rw [map_zero, map_zero]; rfl, fun m _ => by rw [map_zero]; rfl⟩
  smul_mem' := by
    rintro a _ ⟨T, hT, hTn, hTv⟩
    refine ⟨C σ (twist σ n a) * T, I.smul_mem _ hT, ?_, fun m hm => ?_⟩
    · rw [coeff_C_mul_apply, hTn, smul_eq_mul, map_mul]
    · rw [coeff_C_mul_apply, hTv m hm, mul_zero]

theorem lcIdeal_succ (I : Submodule (OreExtension A σ) (OreExtension A σ)) (n : ℕ) :
    lcIdeal σ I n ≤ lcIdeal σ I (n + 1) := by
  rintro c ⟨T, hT, hTn, hTv⟩
  refine ⟨y σ * T, I.smul_mem _ hT, ?_, fun m hm => ?_⟩
  · rw [coeff_y_mul_succ, hTn, twist_succ_apply]
  · cases m with
    | zero => omega
    | succ m => rw [coeff_y_mul_succ, hTv m (by omega), map_zero]

theorem lcIdeal_mono {I J : Submodule (OreExtension A σ) (OreExtension A σ)} (h : I ≤ J)
    (n : ℕ) : lcIdeal σ I n ≤ lcIdeal σ J n := by
  rintro c ⟨T, hT, hTn, hTv⟩
  exact ⟨T, h hT, hTn, hTv⟩

/-- Left ideals with the same twisted leading ideals coincide (uses `σ` surjective). -/
theorem le_of_lcIdeal_le {I J : Submodule (OreExtension A σ) (OreExtension A σ)} (hIJ : I ≤ J)
    (h : ∀ n, lcIdeal σ J n ≤ lcIdeal σ I n) : J ≤ I := by
  rw [← Submodule.toAddSubgroup_le]
  refine le_of_leading (coeff σ) (coeff_injective σ) ((Submodule.toAddSubgroup_le _ _).mpr hIJ)
    fun n T hT hv => ?_
  obtain ⟨U, hU, hUn, hUv⟩ :=
    h n ⟨T, hT, ((twist σ n).apply_symm_apply (coeff σ T n)).symm, hv⟩
  exact ⟨U, hU, by rw [hUn, RingEquiv.apply_symm_apply], hUv⟩

/-- **Skew Hilbert basis theorem (left; Goodearl–Warfield Thm. 2.6).** If `A` is left
Noetherian and `σ` is a ring automorphism of `A`, then the Ore extension `A[y; σ]` is left
Noetherian. -/
theorem isNoetherianRing [IsNoetherianRing A] : IsNoetherianRing (OreExtension A σ) := by
  rw [IsNoetherianRing, ← monotone_stabilizes_iff_noetherian]
  exact stabilizes_of_leading (lcIdeal σ) (lcIdeal_succ σ) (fun _ _ h n => lcIdeal_mono σ h n)
    fun _ _ h h' => le_of_lcIdeal_le σ h h'

end Left

/-! ## The right Noetherian theorem -/

section Right

open MulOpposite

variable {A : Type*} [Ring A] (σ : A ≃+* A)

/-- The **leading ideal** of a right ideal `I` of `A[y; σ]` (a left ideal of the opposite ring)
in degree `n`: the `yⁿ`-coefficients of elements of `I` of degree `≤ n`, a right ideal of `A`. -/
def rcIdeal (I : Submodule (OreExtension A σ)ᵐᵒᵖ (OreExtension A σ)ᵐᵒᵖ) (n : ℕ) :
    Submodule Aᵐᵒᵖ Aᵐᵒᵖ where
  carrier := {c | ∃ T ∈ I, coeff σ T.unop n = c.unop ∧ ∀ m, n < m → coeff σ T.unop m = 0}
  add_mem' := by
    rintro _ _ ⟨T, hT, hTn, hTv⟩ ⟨U, hU, hUn, hUv⟩
    refine ⟨T + U, I.add_mem hT hU, ?_, fun m hm => ?_⟩
    · rw [unop_add, map_add, Finsupp.add_apply, hTn, hUn, unop_add]
    · rw [unop_add, map_add, Finsupp.add_apply, hTv m hm, hUv m hm, add_zero]
  zero_mem' := ⟨0, I.zero_mem, by rw [unop_zero, map_zero, unop_zero]; rfl,
    fun m _ => by rw [unop_zero, map_zero]; rfl⟩
  smul_mem' := by
    rintro a _ ⟨T, hT, hTn, hTv⟩
    refine ⟨MulOpposite.op (C σ ((twist σ n).symm a.unop)) * T, I.smul_mem _ hT, ?_,
      fun m hm => ?_⟩
    · rw [unop_mul, unop_op, coeff_mul_C_apply, hTn, RingEquiv.apply_symm_apply, smul_eq_mul,
        unop_mul]
    · rw [unop_mul, unop_op, coeff_mul_C_apply, hTv m hm, zero_mul]

theorem rcIdeal_succ (I : Submodule (OreExtension A σ)ᵐᵒᵖ (OreExtension A σ)ᵐᵒᵖ) (n : ℕ) :
    rcIdeal σ I n ≤ rcIdeal σ I (n + 1) := by
  rintro c ⟨T, hT, hTn, hTv⟩
  refine ⟨MulOpposite.op (y σ) * T, I.smul_mem _ hT, ?_, fun m hm => ?_⟩
  · rw [unop_mul, unop_op, coeff_mul_y_succ, hTn]
  · cases m with
    | zero => omega
    | succ m => rw [unop_mul, unop_op, coeff_mul_y_succ, hTv m (by omega)]

theorem rcIdeal_mono {I J : Submodule (OreExtension A σ)ᵐᵒᵖ (OreExtension A σ)ᵐᵒᵖ} (h : I ≤ J)
    (n : ℕ) : rcIdeal σ I n ≤ rcIdeal σ J n := by
  rintro c ⟨T, hT, hTn, hTv⟩
  exact ⟨T, h hT, hTn, hTv⟩

theorem le_of_rcIdeal_le {I J : Submodule (OreExtension A σ)ᵐᵒᵖ (OreExtension A σ)ᵐᵒᵖ}
    (hIJ : I ≤ J) (h : ∀ n, rcIdeal σ J n ≤ rcIdeal σ I n) : J ≤ I := by
  rw [← Submodule.toAddSubgroup_le]
  refine le_of_leading
    ((coeff σ).comp (MulOpposite.opAddEquiv (α := OreExtension A σ)).symm.toAddMonoidHom)
    (fun _ _ hab => MulOpposite.unop_injective (coeff_injective σ hab))
    ((Submodule.toAddSubgroup_le _ _).mpr hIJ) fun n T hT hv => ?_
  obtain ⟨U, hU, hUn, hUv⟩ := h n ⟨T, hT, (unop_op (coeff σ T.unop n)).symm, hv⟩
  exact ⟨U, hU, hUn, hUv⟩

/-- **Skew Hilbert basis theorem (right; Goodearl–Warfield Thm. 2.6).** If `A` is right
Noetherian and `σ` is a ring automorphism of `A`, then the Ore extension `A[y; σ]` is right
Noetherian. -/
theorem isNoetherianRing_op [IsNoetherianRing Aᵐᵒᵖ] :
    IsNoetherianRing (OreExtension A σ)ᵐᵒᵖ := by
  rw [IsNoetherianRing, ← monotone_stabilizes_iff_noetherian]
  exact stabilizes_of_leading (rcIdeal σ) (rcIdeal_succ σ) (fun _ _ h n => rcIdeal_mono σ h n)
    fun _ _ h h' => le_of_rcIdeal_le σ h h'

end Right

end OreExtension
