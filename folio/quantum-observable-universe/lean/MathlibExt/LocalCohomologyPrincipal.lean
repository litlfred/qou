import Mathlib.Algebra.Field.Equiv
import Mathlib.Algebra.Module.Injective
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Tactic.LinearCombination

/-!
# First local cohomology at a non-zero-divisor

Let `A` be a commutative ring, `t ∈ A` not a zero divisor, and `Γ(M)` the submodule of elements of
`M` killed by a power of `t` (`powTorsion`). The first right derived functor of `Γ` at `A` is
computed from the first step of an injective resolution: embed `A` in an injective module `E`; then
`R¹Γ(A)` is the cokernel of `Γ(E) → Γ(E/A)` (`H1`). This file shows

* `h1Equiv`: for every such embedding, `R¹Γ(A) ≃ A[1/t]/A`. The class of `x ∈ E` with
  `t ^ n x = a` goes to `a/t ^ n`. In particular the result does not depend on `E`;
* `h1_nontrivial_iff`: `R¹Γ(A) ≠ 0` exactly when `t` is not a unit;
* `h1_not_finite`: in that case `R¹Γ(A)` is not finitely generated, so no single element generates
  it as an `A`-module;
* the points of `R[z, z⁻¹]` fixed by the antipode `z ↦ z⁻¹` are the `z = u` with `u² = 1`
  (`comap_invert_ker_eval₂_eq_iff`), so `z = 1` is not the only one when `−1 ≠ 1`;
* for the ring `R[z, z⁻¹]` over a commutative ring `R` and `t = z − 1`: the kernel of evaluation at
  `z = 1` is the ideal `(z − 1)` (`ker_evalOne`), it is maximal exactly when `R` is a field
  (`ker_evalOne_isMaximal_iff`), and the first local cohomology there is nonzero whenever
  `R ≠ 0` (`h1_laurent_nontrivial`).

Injectivity of `E` is used only through one consequence: `t` acts surjectively on `E`
(`smul_surjective_of_injective`).

LaTeX labels: `def:maximal-ideal-defect`, `def:local-cohomology-group`
-/

set_option autoImplicit false

namespace LocalCohomologyPrincipal

universe u

section General

variable {A : Type u} [CommRing A] (t : A)

/-- `Γ(M)`: the elements of `M` killed by a power of `t`. -/
def powTorsion (M : Type*) [AddCommGroup M] [Module A M] : Submodule A M where
  carrier := {x | ∃ n : ℕ, t ^ n • x = 0}
  zero_mem' := ⟨0, smul_zero _⟩
  add_mem' := by
    rintro x y ⟨m, hm⟩ ⟨n, hn⟩
    refine ⟨m + n, ?_⟩
    rw [smul_add, pow_add, mul_smul, mul_smul, hn, smul_zero, add_zero, smul_comm, hm, smul_zero]
  smul_mem' := by
    rintro a x ⟨n, hn⟩
    exact ⟨n, by rw [smul_comm, hn, smul_zero]⟩

variable {t} {E : Type u} [AddCommGroup E] [Module A E]

theorem mem_powTorsion {M : Type*} [AddCommGroup M] [Module A M] {x : M} :
    x ∈ powTorsion t M ↔ ∃ n : ℕ, t ^ n • x = 0 := Iff.rfl

/-- A linear map takes `Γ` to `Γ`. -/
theorem map_mem_powTorsion {M N : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N]
    [Module A N] (f : M →ₗ[A] N) {x : M} (hx : x ∈ powTorsion t M) : f x ∈ powTorsion t N := by
  obtain ⟨n, hn⟩ := hx
  exact ⟨n, by rw [← map_smul, hn, map_zero]⟩

/-- `Γ(f) : Γ(M) → Γ(N)`. -/
def powTorsionMap {M N : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
    (f : M →ₗ[A] N) : powTorsion t M →ₗ[A] powTorsion t N :=
  f.restrict fun _ hx => map_mem_powTorsion f hx

variable (t) in
/-- `R¹Γ(A)` computed from an embedding `i : A → E`: the cokernel of `Γ(E) → Γ(E/A)`. -/
abbrev H1 (i : A →ₗ[A] E) : Type u :=
  powTorsion t (E ⧸ LinearMap.range i) ⧸
    LinearMap.range (powTorsionMap (t := t) (LinearMap.range i).mkQ)

/-- A non-zero-divisor acts surjectively on an injective module. -/
theorem smul_surjective_of_injective (ht : t ∈ nonZeroDivisors A) [Module.Injective A E] (x : E) :
    ∃ y : E, t • y = x := by
  obtain ⟨h, hh⟩ := Module.Injective.out (R := A) (Q := E) (LinearMap.mulLeft A t)
    (fun a b hab => (mul_cancel_left_mem_nonZeroDivisors ht).1 hab)
    (LinearMap.toSpanSingleton A E x)
  refine ⟨h 1, ?_⟩
  have := hh 1
  rwa [LinearMap.mulLeft_apply, mul_one, LinearMap.toSpanSingleton_apply, one_smul,
    ← mul_one t, ← smul_eq_mul, map_smul] at this

theorem pow_smul_surjective (hE : ∀ x : E, ∃ y : E, t • y = x) (n : ℕ) (x : E) :
    ∃ y : E, t ^ n • y = x := by
  induction n generalizing x with
  | zero => exact ⟨x, by rw [pow_zero, one_smul]⟩
  | succ n ih =>
    obtain ⟨y, hy⟩ := ih x
    obtain ⟨z, hz⟩ := hE y
    exact ⟨z, by rw [pow_succ, mul_smul, hz, hy]⟩

variable (t) in
/-- `A[1/t]/A`. -/
abbrev AwayQuot : Type u :=
  Localization.Away t ⧸ LinearMap.range (Algebra.linearMap A (Localization.Away t))

variable (t) in
/-- The class of `a/t ^ n` in `A[1/t]/A`. -/
noncomputable def frac (n : ℕ) (a : A) : AwayQuot t :=
  Submodule.Quotient.mk (Localization.mk a ⟨t ^ n, n, rfl⟩)

theorem frac_eq_zero_iff (ht : t ∈ nonZeroDivisors A) (n : ℕ) (a : A) :
    frac t n a = 0 ↔ ∃ b, a = t ^ n * b := by
  rw [frac, Submodule.Quotient.mk_eq_zero]
  constructor
  · rintro ⟨b, hb⟩
    rw [Algebra.linearMap_apply, ← Localization.mk_one_eq_algebraMap, Localization.mk_eq_mk_iff,
      Localization.r_iff_exists] at hb
    obtain ⟨⟨c, m, rfl⟩, hc⟩ := hb
    refine ⟨b, ((mul_cancel_left_mem_nonZeroDivisors (pow_mem ht m)).1 ?_).symm⟩
    simpa using hc
  · rintro ⟨b, rfl⟩
    refine ⟨b, ?_⟩
    rw [Algebra.linearMap_apply, ← Localization.mk_one_eq_algebraMap, Localization.mk_eq_mk_iff,
      Localization.r_iff_exists]
    exact ⟨1, by simp⟩

theorem frac_add (m n : ℕ) (a b : A) :
    frac t m a + frac t n b = frac t (m + n) (t ^ n * a + t ^ m * b) := by
  rw [frac, frac, frac, ← Submodule.Quotient.mk_add, Localization.add_mk]
  congr 1
  rw [Localization.mk_eq_mk_iff, Localization.r_iff_exists]
  exact ⟨1, by simp [pow_add]; ring⟩

theorem smul_frac (c : A) (n : ℕ) (a : A) : c • frac t n a = frac t n (c * a) := by
  rw [frac, frac, ← Submodule.Quotient.mk_smul, Localization.smul_mk, smul_eq_mul]

theorem frac_surjective (y : AwayQuot t) : ∃ n a, frac t n a = y := by
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ y
  induction y using Localization.induction_on with
  | H p =>
    obtain ⟨a, ⟨_, n, rfl⟩⟩ := p
    exact ⟨n, a, rfl⟩

theorem exists_rep (i : A →ₗ[A] E) (x : powTorsion t (E ⧸ LinearMap.range i)) :
    ∃ (e : E) (n : ℕ) (a : A), (LinearMap.range i).mkQ e = x.1 ∧ t ^ n • e = i a := by
  obtain ⟨x, n, hn⟩ := x
  obtain ⟨e, rfl⟩ := Submodule.mkQ_surjective _ x
  rw [← map_smul, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at hn
  obtain ⟨a, ha⟩ := hn
  exact ⟨e, n, a, rfl, ha.symm⟩

/-- `a/t ^ n` depends only on the class of `e`, where `t ^ n e = a`. -/
theorem frac_eq_of_rep (ht : t ∈ nonZeroDivisors A) {i : A →ₗ[A] E} (hi : Function.Injective i)
    {e e' : E} {m n : ℕ} {a b : A} (h : (LinearMap.range i).mkQ e = (LinearMap.range i).mkQ e')
    (ha : t ^ m • e = i a) (hb : t ^ n • e' = i b) : frac t m a = frac t n b := by
  rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq] at h
  obtain ⟨c, hc⟩ := h
  have hneg : frac t n b = -frac t n (-b) := by
    rw [← neg_one_mul b, ← smul_frac, neg_one_smul, neg_neg]
  rw [hneg, ← sub_eq_zero, sub_neg_eq_add, frac_add, frac_eq_zero_iff ht]
  refine ⟨c, hi ?_⟩
  rw [map_add, ← smul_eq_mul, ← smul_eq_mul, ← smul_eq_mul, map_smul, map_smul, map_smul, map_neg,
    ← ha, ← hb, hc, smul_neg, smul_smul, smul_smul, smul_sub, pow_add, mul_comm (t ^ n),
    sub_eq_add_neg]

/-- The value `a/t ^ n` at the class of an `e` with `t ^ n e = a`. -/
noncomputable def toAwayFun (i : A →ₗ[A] E) (x : powTorsion t (E ⧸ LinearMap.range i)) :
    AwayQuot t :=
  frac t (exists_rep i x).choose_spec.choose (exists_rep i x).choose_spec.choose_spec.choose

theorem toAwayFun_eq (ht : t ∈ nonZeroDivisors A) {i : A →ₗ[A] E} (hi : Function.Injective i)
    {x : powTorsion t (E ⧸ LinearMap.range i)} {e : E} {n : ℕ} {a : A}
    (hx : (LinearMap.range i).mkQ e = x.1) (ha : t ^ n • e = i a) :
    toAwayFun i x = frac t n a := by
  obtain ⟨h, h'⟩ := (exists_rep i x).choose_spec.choose_spec.choose_spec
  exact frac_eq_of_rep ht hi (h.trans hx.symm) h' ha

/-- `Γ(E/A) → A[1/t]/A`: the class of `e` with `t ^ n e = a` goes to `a/t ^ n`. -/
noncomputable def toAway (ht : t ∈ nonZeroDivisors A) {i : A →ₗ[A] E}
    (hi : Function.Injective i) : powTorsion t (E ⧸ LinearMap.range i) →ₗ[A] AwayQuot t where
  toFun := toAwayFun i
  map_add' x y := by
    obtain ⟨e, m, a, he, ha⟩ := exists_rep i x
    obtain ⟨e', n, b, he', hb⟩ := exists_rep i y
    rw [toAwayFun_eq ht hi he ha, toAwayFun_eq ht hi he' hb, frac_add]
    refine toAwayFun_eq ht hi (e := e + e') ?_ ?_
    · rw [map_add, he, he']; rfl
    · rw [map_add, ← smul_eq_mul, ← smul_eq_mul, map_smul, map_smul, ← ha, ← hb, smul_smul,
        smul_smul, smul_add, pow_add, mul_comm (t ^ n)]
  map_smul' c x := by
    obtain ⟨e, n, a, he, ha⟩ := exists_rep i x
    rw [RingHom.id_apply, toAwayFun_eq ht hi he ha, smul_frac]
    refine toAwayFun_eq ht hi (e := c • e) ?_ ?_
    · rw [map_smul, he]; rfl
    · rw [← smul_eq_mul, map_smul, ← ha, smul_comm]

theorem toAway_eq (ht : t ∈ nonZeroDivisors A) {i : A →ₗ[A] E} (hi : Function.Injective i)
    {x : powTorsion t (E ⧸ LinearMap.range i)} {e : E} {n : ℕ} {a : A}
    (hx : (LinearMap.range i).mkQ e = x.1) (ha : t ^ n • e = i a) :
    toAway ht hi x = frac t n a := toAwayFun_eq ht hi hx ha

theorem toAway_surjective (ht : t ∈ nonZeroDivisors A) {i : A →ₗ[A] E}
    (hi : Function.Injective i) (hE : ∀ x : E, ∃ y : E, t • y = x) :
    Function.Surjective (toAway ht hi) := fun y => by
  obtain ⟨n, a, rfl⟩ := frac_surjective y
  obtain ⟨e, he⟩ := pow_smul_surjective hE n (i a)
  refine ⟨⟨(LinearMap.range i).mkQ e, n, ?_⟩, toAway_eq ht hi rfl he⟩
  rw [← map_smul, he, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  exact ⟨a, rfl⟩

theorem ker_toAway (ht : t ∈ nonZeroDivisors A) {i : A →ₗ[A] E} (hi : Function.Injective i) :
    LinearMap.ker (toAway ht hi) =
      LinearMap.range (powTorsionMap (t := t) (LinearMap.range i).mkQ) := by
  ext x
  rw [LinearMap.mem_ker]
  constructor
  · intro hx
    obtain ⟨e, n, a, he, ha⟩ := exists_rep i x
    rw [toAway_eq ht hi he ha, frac_eq_zero_iff ht] at hx
    obtain ⟨b, rfl⟩ := hx
    refine ⟨⟨e - i b, n, ?_⟩, Subtype.ext ?_⟩
    · rw [smul_sub, ha, ← map_smul, smul_eq_mul, sub_self]
    · change (LinearMap.range i).mkQ (e - i b) = x.1
      rw [map_sub, he, sub_eq_self, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact ⟨b, rfl⟩
  · rintro ⟨⟨e, n, hn⟩, rfl⟩
    rw [toAway_eq ht hi (e := e) (n := n) (a := 0) rfl (by rw [hn, map_zero]), frac_eq_zero_iff ht]
    exact ⟨0, (mul_zero _).symm⟩

/-- **`R¹Γ(A) ≃ A[1/t]/A`**, for every embedding of `A` in an injective module. -/
noncomputable def h1Equiv (ht : t ∈ nonZeroDivisors A) [Module.Injective A E] {i : A →ₗ[A] E}
    (hi : Function.Injective i) : H1 t i ≃ₗ[A] AwayQuot t :=
  (Submodule.quotEquivOfEq _ _ (ker_toAway ht hi).symm).trans
    (LinearMap.quotKerEquivOfSurjective (toAway ht hi)
      (toAway_surjective ht hi (smul_surjective_of_injective ht)))

/-- `A[1/t]/A ≠ 0` exactly when `t` is not a unit. -/
theorem awayQuot_nontrivial_iff (ht : t ∈ nonZeroDivisors A) :
    Nontrivial (AwayQuot t) ↔ ¬ IsUnit t := by
  rw [← not_iff_not, not_not, not_nontrivial_iff_subsingleton]
  constructor
  · intro h
    obtain ⟨b, hb⟩ := (frac_eq_zero_iff ht 1 1).1 (Subsingleton.elim _ _)
    exact isUnit_iff_exists_inv.2 ⟨b, by rw [← pow_one t, ← hb]⟩
  · rintro ⟨s, rfl⟩
    refine ⟨fun x y => ?_⟩
    have h0 : ∀ z : AwayQuot (s : A), z = 0 := fun z => by
      obtain ⟨n, a, rfl⟩ := frac_surjective z
      refine (frac_eq_zero_iff ht n a).2 ⟨((s⁻¹ : Aˣ) : A) ^ n * a, ?_⟩
      rw [← mul_assoc, ← mul_pow, s.mul_inv, one_pow, one_mul]
    rw [h0 x, h0 y]

/-- **Nonvanishing**: `R¹Γ(A) ≠ 0` exactly when `t` is not a unit. -/
theorem h1_nontrivial_iff (ht : t ∈ nonZeroDivisors A) [Module.Injective A E] {i : A →ₗ[A] E}
    (hi : Function.Injective i) : Nontrivial (H1 t i) ↔ ¬ IsUnit t :=
  (h1Equiv ht hi).toEquiv.nontrivial_congr.trans (awayQuot_nontrivial_iff ht)

/-- Finitely many elements of `A[1/t]/A` are killed by one power of `t`. -/
theorem exists_pow_smul_eq_zero (ht : t ∈ nonZeroDivisors A) (S : Submodule A (AwayQuot t)) (hS : S.FG) :
    ∃ n : ℕ, ∀ y ∈ S, t ^ n • y = 0 := by
  refine Submodule.fg_induction (motive := fun S _ => ∃ n : ℕ, ∀ y ∈ S, t ^ n • y = 0) (fun x => ?_)
    (fun S T _ _ hS hT => ?_) S hS
  · obtain ⟨n, a, rfl⟩ := frac_surjective x
    refine ⟨n, fun y hy => ?_⟩
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hy
    rw [smul_frac, smul_frac, frac_eq_zero_iff ht]
    exact ⟨c * a, rfl⟩
  · obtain ⟨m, hm⟩ := hS
    obtain ⟨n, hn⟩ := hT
    refine ⟨m + n, fun y hy => ?_⟩
    obtain ⟨u, hu, v, hv, rfl⟩ := Submodule.mem_sup.1 hy
    rw [smul_add, pow_add, mul_smul, mul_smul, hn v hv, smul_zero, add_zero, smul_comm, hm u hu,
      smul_zero]

/-- **`R¹Γ(A)` is not finitely generated** when `t` is not a unit. In particular no single element
generates it as an `A`-module. -/
theorem h1_not_finite (ht : t ∈ nonZeroDivisors A) (hu : ¬ IsUnit t) [Module.Injective A E]
    {i : A →ₗ[A] E} (hi : Function.Injective i) : ¬ Module.Finite A (H1 t i) := fun h => by
  have h' : Module.Finite A (AwayQuot t) := Module.Finite.equiv (h1Equiv ht hi)
  obtain ⟨n, hn⟩ := exists_pow_smul_eq_zero ht (⊤ : Submodule A (AwayQuot t)) h'.fg_top
  have h1 := hn (frac t (n + 1) 1) trivial
  rw [smul_frac, mul_one, frac_eq_zero_iff ht] at h1
  obtain ⟨b, hb⟩ := h1
  refine hu (isUnit_iff_exists_inv.2 ⟨b, ?_⟩)
  refine (mul_cancel_left_mem_nonZeroDivisors (pow_mem ht n)).1 ?_
  rw [mul_one, ← mul_assoc, ← pow_succ]
  exact hb.symm

end General

/-! ## The point `z = 1` of `R[z, z⁻¹]` -/

section Laurent

open LaurentPolynomial

variable (R : Type u) [CommRing R]

/-- Evaluation at `z = 1`. -/
noncomputable def evalOne : R[T;T⁻¹] →+* R := LaurentPolynomial.eval₂ (RingHom.id R) 1

theorem evalOne_T (n : ℤ) : evalOne R (T n) = 1 := by simp [evalOne]

theorem evalOne_C (a : R) : evalOne R (C a) = a := by simp [evalOne]

/-- Every Laurent polynomial agrees with its value at `1` modulo `z − 1`. -/
theorem sub_C_evalOne_mem (f : R[T;T⁻¹]) :
    f - C (evalOne R f) ∈ Ideal.span {(T 1 - 1 : R[T;T⁻¹])} := by
  have hT : ∀ n : ℤ, (T n - 1 : R[T;T⁻¹]) ∈ Ideal.span {(T 1 - 1 : R[T;T⁻¹])} := by
    have h1 := Ideal.mem_span_singleton_self (T 1 - 1 : R[T;T⁻¹])
    intro n
    induction n using Int.induction_on with
    | zero => rw [T_zero, sub_self]; exact zero_mem _
    | succ n ih =>
      have := add_mem (Ideal.mul_mem_left _ (T n) h1) ih
      rwa [mul_sub, ← T_add, mul_one, sub_add_sub_cancel] at this
    | pred n ih =>
      have := sub_mem ih (Ideal.mul_mem_left _ (T (-n - 1)) h1)
      rwa [mul_sub, ← T_add, mul_one, sub_add_cancel, sub_sub_sub_cancel_left] at this
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    have := add_mem hp hq
    rwa [← add_sub_add_comm, ← map_add, ← map_add] at this
  | C_mul_T n a =>
    have := Ideal.mul_mem_left _ (C a) (hT n)
    rwa [show evalOne R (C a * T n) = a by rw [map_mul, evalOne_C, evalOne_T, mul_one],
      ← mul_one (C a), mul_assoc, one_mul, ← mul_sub]

/-- The kernel of evaluation at `z = 1` is `(z − 1)`. -/
theorem ker_evalOne : RingHom.ker (evalOne R) = Ideal.span {(T 1 - 1 : R[T;T⁻¹])} := by
  refine le_antisymm (fun f hf => ?_) ?_
  · have := sub_C_evalOne_mem R f
    rwa [(RingHom.mem_ker).1 hf, map_zero, sub_zero] at this
  · rw [Ideal.span_singleton_le_iff_mem, RingHom.mem_ker, map_sub, evalOne_T, map_one, sub_self]

/-- It is maximal exactly when `R` is a field. -/
theorem ker_evalOne_isMaximal_iff : (RingHom.ker (evalOne R)).IsMaximal ↔ IsField R := by
  rw [Ideal.Quotient.maximal_ideal_iff_isField_quotient]
  let e := RingHom.quotientKerEquivOfSurjective
    (fun a => ⟨C a, evalOne_C R a⟩ : Function.Surjective (evalOne R))
  exact ⟨fun h => MulEquiv.isField h e.symm.toMulEquiv, fun h => MulEquiv.isField h e.toMulEquiv⟩

/-- The antipode `z ↦ z⁻¹` takes the point `z = u` to the point `z = u⁻¹`. -/
theorem comap_invert_ker_eval₂ (u : Rˣ) :
    (RingHom.ker (LaurentPolynomial.eval₂ (RingHom.id R) u)).comap
      (LaurentPolynomial.invert (R := R)) =
      RingHom.ker (LaurentPolynomial.eval₂ (RingHom.id R) u⁻¹) := by
  have h : (LaurentPolynomial.eval₂ (RingHom.id R) u).comp
      (LaurentPolynomial.invert (R := R) : R[T;T⁻¹] →+* R[T;T⁻¹]) =
      LaurentPolynomial.eval₂ (RingHom.id R) u⁻¹ := by
    refine RingHom.ext fun f => ?_
    induction f using LaurentPolynomial.induction_on' with
    | add p q hp hq => rw [map_add, map_add, hp, hq]
    | C_mul_T n a => simp
  rw [← h]
  rfl

/-- **The fixed points of the antipode** are the points `z = u` with `u² = 1`. So `z = 1` is a
fixed point, and `z = −1` is another one as soon as `−1 ≠ 1` in `R`. -/
theorem comap_invert_ker_eval₂_eq_iff (u : Rˣ) :
    (RingHom.ker (LaurentPolynomial.eval₂ (RingHom.id R) u)).comap
      (LaurentPolynomial.invert (R := R)) =
      RingHom.ker (LaurentPolynomial.eval₂ (RingHom.id R) u) ↔ u * u = 1 := by
  rw [comap_invert_ker_eval₂]
  constructor
  · intro h
    have h1 : (T 1 - C (u : R) : R[T;T⁻¹]) ∈
        RingHom.ker (LaurentPolynomial.eval₂ (RingHom.id R) u⁻¹) := by
      rw [h, RingHom.mem_ker]; simp
    rw [RingHom.mem_ker] at h1
    have h2 : ((u⁻¹ : Rˣ) : R) = u := by simpa [sub_eq_zero] using h1
    nth_rewrite 1 [← Units.ext h2]
    exact inv_mul_cancel u
  · intro h
    rw [inv_eq_of_mul_eq_one_left h]

theorem T_sub_one_mem_nonZeroDivisors : (T 1 - 1 : R[T;T⁻¹]) ∈ nonZeroDivisors R[T;T⁻¹] := by
  have h := IsLocalization.map_nonZeroDivisors_le (Submonoid.powers (Polynomial.X : Polynomial R))
    R[T;T⁻¹] (Submonoid.mem_map_of_mem _
      (Polynomial.monic_X_sub_C (1 : R)).mem_nonZeroDivisors)
  simpa using h

theorem not_isUnit_T_sub_one [Nontrivial R] : ¬ IsUnit (T 1 - 1 : R[T;T⁻¹]) := fun h => by
  have := h.map (evalOne R)
  rw [map_sub, evalOne_T, map_one, sub_self] at this
  exact not_isUnit_zero this

/-- **The first local cohomology of `R[z, z⁻¹]` at `z = 1` is not zero**, for every nonzero
commutative ring `R`. -/
theorem h1_laurent_nontrivial [Nontrivial R] {E : Type u} [AddCommGroup E] [Module R[T;T⁻¹] E]
    [Module.Injective R[T;T⁻¹] E] {i : R[T;T⁻¹] →ₗ[R[T;T⁻¹]] E} (hi : Function.Injective i) :
    Nontrivial (H1 (T 1 - 1 : R[T;T⁻¹]) i) :=
  (h1_nontrivial_iff (T_sub_one_mem_nonZeroDivisors R) hi).2 (not_isUnit_T_sub_one R)

end Laurent

end LocalCohomologyPrincipal

