/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.RingTheory.Adjoin.Polynomial.Basic
import QOU.LiftingDescent.UqSl2Center

/-!
# The normalised Casimir element of `U_q(sl₂)` and its uniqueness

`R` is a commutative ring in which `q` and `q − q⁻¹` are units, and `c = (q − q⁻¹)⁻¹`.

* `qCasimir_mem_center`: `C_q = F E + c² (q K + q⁻¹ K⁻¹ − (q + q⁻¹))` is central.
* `center_eq_qCasimir_iff`: the centre is `R[C_q]` if and only if no `q^{2n} − 1`, `n ≥ 1`, is a zero divisor.
* `casimirType_smul`: `F E + φ(K)` acts by `φ(u)` on every vector with `E v = 0`, `K v = u v`, in every module.
* `eq_of_value_iff`: a Laurent polynomial is determined by its values at `1, q, q², …` if and only if no
  `q^{2n} − 1` is a zero divisor. So `C_q` is the only element of the form `F E + φ(K)` with its values on
  highest-weight vectors (`eq_qCasimir_of_value`), and the only central one with value `0` at `1`
  (`eq_qCasimir_of_central`).
-/

set_option autoImplicit false

namespace QOU.UqSl2

open Polynomial
open LaurentPolynomial (T T_add T_zero)
open scoped LaurentPolynomial

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ### The normalised Casimir element -/

variable (c : R)

/-- `C_q = F E + c² (q K + q⁻¹ K⁻¹ − (q + q⁻¹))`; here `c = (q − q⁻¹)⁻¹`. -/
def qCasimir : Uq q c := casimirOf q c (c ^ 2) - algebraMap R _ (c ^ 2 * (q + ((q⁻¹ : Rˣ) : R)))

/-- `C_q` is the Casimir element of `QOU.LiftingDescent.UqSl2Bialgebra`. -/
theorem qCasimir_eq_casimir : qCasimir q c = casimir q c := by
  simp only [qCasimir, casimirOf, casimir, qz, zpow_one, zpow_neg_one, Algebra.algebraMap_eq_smul_one]
  module

variable {c}

/-- **`C_q` is central**, over every commutative ring in which `q` and `q − q⁻¹` are units. -/
theorem qCasimir_mem_center (hc : c * (q - ((q⁻¹ : Rˣ) : R)) = 1) :
    qCasimir q c ∈ Subalgebra.center R (Uq q c) :=
  sub_mem (casimirOf_mem_center q (by rw [pow_two, mul_assoc, hc, mul_one])) (Subalgebra.algebraMap_mem _ _)

/-- The Laurent polynomial of `C_q`. -/
def qShift (c : R) : R[T;T⁻¹] :=
  shift q (c ^ 2) - LaurentPolynomial.C (c ^ 2 * (q + ((q⁻¹ : Rˣ) : R)))

theorem qCasimir_eq : qCasimir q c = F q c * E q c + cartanK q c (qShift q c) := by
  rw [qCasimir, casimirOf_eq, map_add, cartan_X, cartan_C, qShift, map_sub, add_sub_assoc]
  congr 2
  exact ((cartanK q c).commutes _).symm

/-- `φ(u, u⁻¹)`. -/
def value (u : Rˣ) : R[T;T⁻¹] →+* R := LaurentPolynomial.eval₂ (RingHom.id R) u

theorem value_C (u : Rˣ) (a : R) : value u (LaurentPolynomial.C a) = a := LaurentPolynomial.eval₂_C _ _ _

theorem value_T (u : Rˣ) (m : ℤ) : value u (T m) = ((u ^ m : Rˣ) : R) := LaurentPolynomial.eval₂_T _ _ _

theorem value_smul (u : Rˣ) (a : R) (p : R[T;T⁻¹]) : value u (a • p) = a * value u p := by
  rw [LaurentPolynomial.smul_eq_C_mul, map_mul, value_C]

/-- The value of `C_q` at `u`. -/
theorem value_qShift (u : Rˣ) : value u (qShift q c) =
    c ^ 2 * (q * u + ((q⁻¹ : Rˣ) : R) * ((u⁻¹ : Rˣ) : R) - (q + ((q⁻¹ : Rˣ) : R))) := by
  rw [qShift, shift, map_sub, value_C, value_smul, map_add, value_smul, value_smul, value_T, value_T, zpow_one,
    zpow_neg_one, mul_sub]

variable {q}

/-- `F E + φ(K)` acts by `φ(u, u⁻¹)` on every vector `v` of every module with `E v = 0` and `K v = u v`. -/
theorem casimirType_smul {M : Type*} [AddCommGroup M] [Module R M] [Module (Uq q c) M]
    [IsScalarTower R (Uq q c) M] {v : M} {u : Rˣ} (hE : E q c • v = 0) (hK : K q c • v = (u : R) • v)
    (φ : R[T;T⁻¹]) : (F q c * E q c + cartanK q c φ) • v = value u φ • v := by
  have hS : IsScalarTower R (Uq q c) M := inferInstance
  have comm : ∀ (r : R) (x : Uq q c) (m : M), x • r • m = r • x • m := fun r x m => by
    rw [← algebraMap_smul (Uq q c) r m, ← algebraMap_smul (Uq q c) r (x • m), ← mul_smul, ← mul_smul,
      Algebra.commutes]
  have hKi : Kinv q c • v = ((u⁻¹ : Rˣ) : R) • v := by
    have h := congrArg (fun m => ((u⁻¹ : Rˣ) : R) • Kinv q c • m) hK
    change _ • Kinv q c • K q c • v = _ • Kinv q c • (u : R) • v at h
    rw [← mul_smul (Kinv q c), Kinv_K, one_smul, comm, smul_smul, Units.inv_mul, one_smul] at h
    exact h.symm
  have hT : ∀ m : ℤ, cartanK q c (T m) • v = ((u ^ m : Rˣ) : R) • v := fun m => by
    induction m using Int.induction_on with
    | zero => rw [T_zero, map_one, one_smul, zpow_zero, Units.val_one, one_smul]
    | succ n ih => rw [T_add, map_mul, cartanK_T_one, mul_smul, hK, comm, ih, smul_smul, ← Units.val_mul,
        zpow_add_one, mul_comm]
    | pred n ih => rw [sub_eq_add_neg, T_add, map_mul, cartanK_T_neg_one, mul_smul, hKi, comm, ih, smul_smul,
        ← Units.val_mul, zpow_add, zpow_neg_one, mul_comm]
  rw [add_smul, mul_smul, hE, smul_zero, zero_add]
  induction φ using LaurentPolynomial.induction_on' with
  | add p r hp hr => rw [map_add, map_add, add_smul, add_smul, hp, hr]
  | C_mul_T n a =>
    rw [← LaurentPolynomial.smul_eq_C_mul, map_smul, smul_assoc, hT, value_smul, value_T, smul_smul]

/-- If `q² ⁿ − 1` is no zero divisor, neither is `qⁿ − qᵐ`. -/
theorem NonTorsion.pow_sub (hq : NonTorsion q) {m n : ℕ} (h : m < n) {a : R}
    (ha : ((q : R) ^ n - (q : R) ^ m) * a = 0) : a = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt h
  have h1 : (q : R) ^ m * (((q : R) ^ (k + 1) - 1) * a) = 0 := by rw [← ha]; ring
  have h2 : ((q : R) ^ (k + 1) - 1) * a = 0 := (q.isUnit.pow m).mul_right_eq_zero.1 h1
  refine hq (k + 1) k.succ_pos a ?_
  linear_combination ((q : R) ^ (k + 1) + 1) * h2

/-- A polynomial that vanishes at `qᴺ, q^{N+1}, …` is zero. -/
theorem NonTorsion.poly_eq_zero (hq : NonTorsion q) : ∀ (d N : ℕ) (p : R[X]), p.natDegree ≤ d →
    (∀ n, N ≤ n → p.eval ((q : R) ^ n) = 0) → p = 0 := by
  intro d
  induction d with
  | zero =>
    intro N p hd h
    have h0 := h N le_rfl
    rw [Polynomial.eq_C_of_natDegree_le_zero hd, eval_C] at h0
    rw [Polynomial.eq_C_of_natDegree_le_zero hd, h0, C_0]
  | succ d ih =>
    intro N p hd h
    obtain ⟨g, hg⟩ := dvd_iff_isRoot.2 (h N le_rfl)
    have hg0 : g = 0 := by
      refine ih (N + 1) g ?_ fun n hn => ?_
      · rcases eq_or_ne g 0 with rfl | hne
        · rw [natDegree_zero]; exact Nat.zero_le _
        · have := (monic_X_sub_C ((q : R) ^ N)).natDegree_mul' hne
          rw [← hg] at this
          have h1 : (X - C ((q : R) ^ N)).natDegree ≤ 1 := natDegree_X_sub_C_le _
          rcases subsingleton_or_nontrivial R with _ | _
          · exact absurd (Subsingleton.elim g 0) hne
          · rw [natDegree_X_sub_C] at this; omega
      · have h1 := h n (by omega)
        rw [hg, eval_mul, eval_sub, eval_X, eval_C] at h1
        exact hq.pow_sub (by omega) h1
    rw [hg, hg0, mul_zero]

/-- **A Laurent polynomial is determined by its values at `1, q, q², …` if and only if** no `q^{2n} − 1`, `n ≥ 1`,
is a zero divisor. -/
theorem eq_of_value_iff : (∀ φ ψ : R[T;T⁻¹], (∀ n : ℕ, value (q ^ n) φ = value (q ^ n) ψ) → φ = ψ) ↔
    NonTorsion q := by
  constructor
  · intro h n hn a ha
    have h1 := h (a • T (2 * n : ℕ)) (a • T 0) fun k => by
      rw [value_smul, value_smul, value_T, value_T, zpow_zero, Units.val_one, zpow_natCast, ← pow_mul,
        Units.val_pow_eq_pow_val]
      have h2 : (q : R) ^ (2 * n) - 1 ∣ (q : R) ^ (k * (2 * n)) - 1 := by
        rw [mul_comm k, pow_mul _ (2 * n) k]
        have h4 := sub_dvd_pow_sub_pow ((q : R) ^ (2 * n)) 1 k
        rwa [one_pow] at h4
      obtain ⟨b, hb⟩ := h2
      have h3 : a * ((q : R) ^ (k * (2 * n)) - 1) = 0 := by rw [hb, ← mul_assoc, ha, zero_mul]
      linear_combination h3
    have h2 := congrArg (fun p : R[T;T⁻¹] => p.coeff ((2 * n : ℕ) : ℤ)) h1
    change a • (T ((2 * n : ℕ) : ℤ) : R[T;T⁻¹]).coeff _ = a • (T 0 : R[T;T⁻¹]).coeff _ at h2
    rwa [LaurentPolynomial.T_apply, LaurentPolynomial.T_apply, if_pos rfl, if_neg (by omega), smul_eq_mul, mul_one,
      smul_zero] at h2
  · intro hq φ ψ h
    refine sub_eq_zero.1 ?_
    obtain ⟨N, p, hp⟩ := (φ - ψ).exists_T_pow
    have hp0 : p = 0 := hq.poly_eq_zero _ 0 p le_rfl fun n _ => by
      have h1 := congrArg (value (q ^ n)) hp
      rw [map_mul, map_sub, h n, sub_self, zero_mul] at h1
      have h2 := (LaurentPolynomial.eval₂_toLaurent (RingHom.id R) (q ^ n) p).symm.trans h1
      rwa [Units.val_pow_eq_pow_val] at h2
    rw [hp0, map_zero] at hp
    have h3 := congrArg (· * (T (-N : ℤ) : R[T;T⁻¹])) hp
    change 0 * _ = _ * _ * _ at h3
    rwa [zero_mul, mul_assoc, ← T_add, add_neg_cancel, T_zero, mul_one, eq_comm] at h3

/-- **Uniqueness of `C_q`**: the only `F E + φ(K)` with the values of `C_q` at `1, q, q², …`. -/
theorem eq_qCasimir_of_value (hq : NonTorsion q) {φ : R[T;T⁻¹]} (h : ∀ n : ℕ, value (q ^ n) φ =
    c ^ 2 * (q * (q : R) ^ n + ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) ^ n - (q + ((q⁻¹ : Rˣ) : R)))) :
    φ = qShift q c ∧ F q c * E q c + cartanK q c φ = qCasimir q c := by
  have h1 : φ = qShift q c := eq_of_value_iff.2 hq _ _ fun n => by
    rw [h, value_qShift, ← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  exact ⟨h1, by rw [h1, qCasimir_eq]⟩

/-- **The centre is `R[C_q]` if and only if** no `q^{2n} − 1`, `n ≥ 1`, is a zero divisor. -/
theorem center_eq_qCasimir_iff (hc : c * (q - ((q⁻¹ : Rˣ) : R)) = 1) :
    Subalgebra.center R (Uq q c) = (aeval (R := R) (qCasimir q c)).range ↔ NonTorsion q := by
  have hc' : c = c ^ 2 * (q - ((q⁻¹ : Rˣ) : R)) := by rw [pow_two, mul_assoc, hc, mul_one]
  rw [← center_eq_iff hc']
  have : (aeval (R := R) (qCasimir q c)).range = (aeval (R := R) (casimirOf q c (c ^ 2))).range := by
    rw [← Algebra.adjoin_singleton_eq_range_aeval, ← Algebra.adjoin_singleton_eq_range_aeval]
    refine le_antisymm (Algebra.adjoin_le ?_) (Algebra.adjoin_le ?_) <;> rintro _ rfl
    · exact sub_mem (Algebra.subset_adjoin rfl) (Subalgebra.algebraMap_mem _ _)
    · have h := add_mem (Algebra.subset_adjoin (R := R) (Set.mem_singleton (qCasimir q c)))
        (Subalgebra.algebraMap_mem _ (c ^ 2 * (q + ((q⁻¹ : Rˣ) : R))))
      rwa [qCasimir, sub_add_cancel] at h
  rw [this]

/-- `C_q` satisfies no polynomial equation. -/
theorem aeval_qCasimir_injective : Function.Injective (aeval (R := R) (qCasimir q c)) := by
  set r := c ^ 2 * (q + ((q⁻¹ : Rˣ) : R)) with hr
  have h : aeval (R := R) (qCasimir q c) = (aeval (casimirOf q c (c ^ 2))).comp (algEquivAevalXAddC (-r)).toAlgHom := by
    refine Polynomial.algHom_ext ?_
    rw [aeval_X]
    change _ = aeval _ (aeval (X + C (-r)) X)
    rw [aeval_X, map_add, aeval_X, aeval_C, map_neg, ← sub_eq_add_neg, qCasimir]
  rw [h]
  exact (aeval_casimirOf_injective q).comp (algEquivAevalXAddC (-r)).injective

/-- **The centre is the polynomial ring** in `C_q`. -/
def qCenterEquiv (hc : c * (q - ((q⁻¹ : Rˣ) : R)) = 1) (hq : NonTorsion q) :
    R[X] ≃ₐ[R] Subalgebra.center R (Uq q c) :=
  (AlgEquiv.ofInjective _ aeval_qCasimir_injective).trans
    (Subalgebra.equivOfEq _ _ ((center_eq_qCasimir_iff hc).2 hq).symm)

/-- The central elements `F E + φ(K)` are the `C_q + r`, `r ∈ R`. -/
theorem casimirType_central_iff (hc : c * (q - ((q⁻¹ : Rˣ) : R)) = 1) (hq : NonTorsion q) (φ : R[T;T⁻¹]) :
    F q c * E q c + cartanK q c φ ∈ Subalgebra.center R (Uq q c) ↔
      ∃ r : R, φ = qShift q c + LaurentPolynomial.C r := by
  have hc' : c = c ^ 2 * (q - ((q⁻¹ : Rˣ) : R)) := by rw [pow_two, mul_assoc, hc, mul_one]
  have hinj : Function.Injective (cartanK q c) := fun x y h =>
    C_injective (cartan_injective q c (by rwa [cartan_C, cartan_C]))
  have ha : ∀ r : R, cartanK q c (LaurentPolynomial.C r) = algebraMap R _ r := fun r => (cartanK q c).commutes r
  rw [casimirType_mem_center_iff hc' hq]
  constructor
  · rintro ⟨r, hr⟩
    refine ⟨r + c ^ 2 * (q + ((q⁻¹ : Rˣ) : R)), hinj ?_⟩
    rw [casimirOf_eq, map_add, cartan_X, cartan_C, add_assoc, add_right_inj] at hr
    rw [hr, map_add, ha, qShift, map_sub, ha, map_add]
    abel
  · rintro ⟨r, rfl⟩
    refine ⟨r - c ^ 2 * (q + ((q⁻¹ : Rˣ) : R)), ?_⟩
    rw [casimirOf_eq, map_add (cartan q c), cartan_X, cartan_C, map_add, ha, qShift, map_sub, ha, map_sub]
    abel

/-- **`C_q` is the only central `F E + φ(K)` with value `0` at `1`**, that is, on the trivial module. -/
theorem eq_qCasimir_of_central (hc : c * (q - ((q⁻¹ : Rˣ) : R)) = 1) (hq : NonTorsion q) {φ : R[T;T⁻¹]}
    (h : F q c * E q c + cartanK q c φ ∈ Subalgebra.center R (Uq q c)) (h1 : value 1 φ = 0) :
    F q c * E q c + cartanK q c φ = qCasimir q c := by
  obtain ⟨r, rfl⟩ := (casimirType_central_iff hc hq φ).1 h
  rw [map_add, value_C, value_qShift, inv_one, Units.val_one, mul_one, mul_one, sub_self, mul_zero, zero_add] at h1
  rw [h1, map_zero, add_zero, qCasimir_eq]

/-! ### Summaries -/

/-- **The `q`-Casimir element among the `F E + φ(K)`.** If no `q^{2n} − 1`, `n ≥ 1`, is a zero divisor, two elements
`F E + φ(K)` with the same highest-weight values are equal, with equal `φ`, and `C_q` is the only one with its
values. If some `q^{2n} − 1` is a zero divisor, two different `φ` have the same values. -/
theorem casimirType_unique (c : R) :
    (NonTorsion q → ∀ φ ψ : R[T;T⁻¹], (∀ n : ℕ, value (q ^ n) φ = value (q ^ n) ψ) →
      φ = ψ ∧ F q c * E q c + cartanK q c φ = F q c * E q c + cartanK q c ψ) ∧
    (NonTorsion q → ∀ φ : R[T;T⁻¹], (∀ n : ℕ, value (q ^ n) φ =
      c ^ 2 * (q * (q : R) ^ n + ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) ^ n - (q + ((q⁻¹ : Rˣ) : R)))) →
      F q c * E q c + cartanK q c φ = qCasimir q c) ∧
    (¬ NonTorsion q → ∃ φ ψ : R[T;T⁻¹], φ ≠ ψ ∧ ∀ n : ℕ, value (q ^ n) φ = value (q ^ n) ψ) := by
  refine ⟨fun hq φ ψ h => ?_, fun hq φ h => (eq_qCasimir_of_value hq h).2, fun hq => ?_⟩
  · have h1 := eq_of_value_iff.2 hq φ ψ h
    exact ⟨h1, by rw [h1]⟩
  · have h := mt eq_of_value_iff.1 hq
    push_neg at h
    obtain ⟨φ, ψ, h1, h2⟩ := h
    exact ⟨φ, ψ, h2, h1⟩

/-- **The centre of `U_q(sl₂)`**, if `c = (q − q⁻¹)⁻¹`: `C_q` satisfies no polynomial equation; the centre is
`R[C_q]` if and only if no `q^{2n} − 1`, `n ≥ 1`, is a zero divisor; and then the central `F E + φ(K)` are the
`C_q + r`, of which only `C_q` has value `0` at `1`. -/
theorem center_qCasimir (hc : c * (q - ((q⁻¹ : Rˣ) : R)) = 1) :
    Function.Injective (aeval (R := R) (qCasimir q c)) ∧
    (Subalgebra.center R (Uq q c) = (aeval (R := R) (qCasimir q c)).range ↔ NonTorsion q) ∧
    (NonTorsion q → ∀ φ : R[T;T⁻¹], F q c * E q c + cartanK q c φ ∈ Subalgebra.center R (Uq q c) ↔
      ∃ r : R, F q c * E q c + cartanK q c φ = qCasimir q c + algebraMap R _ r) ∧
    (NonTorsion q → ∀ φ : R[T;T⁻¹], F q c * E q c + cartanK q c φ ∈ Subalgebra.center R (Uq q c) →
      value 1 φ = 0 → F q c * E q c + cartanK q c φ = qCasimir q c) := by
  refine ⟨aeval_qCasimir_injective, center_eq_qCasimir_iff hc, fun hq φ => ⟨fun h => ?_, ?_⟩,
    fun hq φ h h1 => eq_qCasimir_of_central hc hq h h1⟩
  · obtain ⟨r, rfl⟩ := (casimirType_central_iff hc hq φ).1 h
    refine ⟨r, ?_⟩
    rw [qCasimir_eq, map_add, ← add_assoc]
    exact congrArg _ ((cartanK q c).commutes r)
  · rintro ⟨r, hr⟩
    rw [hr]
    exact add_mem (qCasimir_mem_center q hc) (Subalgebra.algebraMap_mem _ r)

end

end QOU.UqSl2
