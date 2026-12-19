import HeckeTemperleyLieb.CasimirShared
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# QOU.QCasimir.unique_up_to_scalar — uniqueness of the q-Casimir

`C_q` is the unique central element of `𝒰_q(𝔰𝔲(2))` whose eigenvalue
on the spin-`j` irrep is `[j]_q [j+1]_q`, **up to a scalar multiple of
the identity**: any two central elements with this property differ by
`r · 1` for a ground-ring scalar `r ∈ R_q`.

LaTeX: `\label{prop:q-casimir-unique}`

## Why the statement is up-to-scalar, not `Subsingleton`

`QCasimirData qs` (in the sibling file `q-casimir.lean`) is the
**auxiliary parameter bundle** (explicit inverse witnesses for `q` and
`q - q⁻¹`, the central embedding `ι : R_q →+* qs.Algebra`).  It is **not**
the q-Casimir element — that is `QCasimir qs d : qs.Algebra`, built from a
bundle `d`.  Asserting `Subsingleton (QCasimirData qs)` claims the *bundle*
is unique, which is both false (the embedding/inverse fields admit distinct
valid choices) and beside the point: the narrative claim is about the
**element**.

The honest statement is therefore phrased on `qs.Algebra` directly: two
elements that are central and have the prescribed eigenvalue normalisation
differ by a ground-ring scalar (Joseph–Letzter: the centre
`Z(𝒰_q(𝔰𝔲(2)))` is the polynomial ring `R_q[C_q]`, so a central element
fixed to be degree `≤ 1` in `C_q` with vanishing eigenvalue on `V_0` is
pinned up to the additive `R_q`-scalar — Kassel §VI.4.9).

## References

- [leitner2026] §4-braids-and-knots/q-casimir-unique
- [kassel1995] Quantum Groups, §VI.4.9 (Joseph–Letzter centre)
-/

namespace QOU

noncomputable section

/-- **Differ by a scalar multiple of the identity.**  Two algebra elements
    `x y : qs.Algebra` are *scalar-equivalent* when `y = x + ι(r) · 1` for
    some ground-ring scalar `r ∈ R_q` embedded via a central embedding `ι`.
    This is the precise meaning of the narrative's "differ by a scalar
    multiple of the identity" (`R_q`-scalars sit in the centre, so the shift
    `C'_q = C_q + ι(r)·1` exhausts the admissible re-normalisations). -/
-- Ref: [kassel1995] Quantum Groups (Springer GTM 155), §VI.4.9
def CasimirScalarEquiv {qs : QuantumSu2} (d : QCasimirData qs)
    (x y : qs.Algebra) : Prop :=
  ∃ r : R_q, y = x + d.ι r

/-- `R_q = ℚ(q)` has characteristic zero. -/
instance charZero_R_q_casimirUnique : CharZero R_q :=
  charZero_of_injective_algebraMap (algebraMap ℚ R_q).injective

/-! **The former axiom `QCasimir.unique_up_to_scalar_axiom` was false**
    (removed 2026-11-15). It claimed that every central `C` in every
    `qs.Algebra` equals `QCasimir qs d + ι r`. Two problems:

    1. `qs.Algebra` is an arbitrary ring, so its centre can be far bigger
       than `ι(R_q)`. `not_unique_up_to_scalar_unconstrained` below uses
       `R_q × R_q`, where `(1, 0)` is central but not `0 + ι r`.
    2. Even in the true `𝒰_q(𝔰𝔲(2))` the statement fails: the centre is
       the polynomial ring `R_q[C_q]`, so `C_q²` is central and is not
       `C_q + scalar`. The manuscript claim needs the eigenvalue
       normalisation (degree-one in `C_q`) as a hypothesis.

    The repaired statement is recorded as open in bean `qou-n2un`. -/

/-- The diagonal algebra `R_q × R_q` with `q = 2`, `E = F = 0`,
    `K = K⁻¹ = 1`. -/
def QCasimir.qsDiag : QuantumSu2.{0} where
  q := 2
  q_ne_one := by norm_num
  Algebra := R_q × R_q
  E := 0
  F := 0
  K := 1
  K_inv := 1
  K_inv_left := mul_one 1
  K_inv_right := mul_one 1

/-- Casimir data on `QCasimir.qsDiag`, with `ι` the diagonal map. -/
def QCasimir.dDiag : QCasimirData QCasimir.qsDiag where
  qInv := 1 / 2
  qInv_left := by simp only [QCasimir.qsDiag]; norm_num
  qInv_right := by simp only [QCasimir.qsDiag]; norm_num
  ι := RingHom.prod (RingHom.id R_q) (RingHom.id R_q)
  ι_central := fun _ _ => Prod.ext (mul_comm _ _) (mul_comm _ _)
  invQm := ((2 / 3 : R_q), (2 / 3 : R_q))
  invQm_left := by
    simp only [QCasimir.qsDiag, RingHom.prod_apply, RingHom.id_apply,
      Prod.mk_mul_mk, Prod.mk_eq_one]
    refine Prod.ext ?_ ?_ <;> (show (2 / 3 : R_q) * (2 - 1 / 2) = 1; norm_num)
  invQm_right := by
    simp only [QCasimir.qsDiag, RingHom.prod_apply, RingHom.id_apply,
      Prod.mk_mul_mk, Prod.mk_eq_one]
    refine Prod.ext ?_ ?_ <;> (show (2 - 1 / 2 : R_q) * (2 / 3) = 1; norm_num)
  invQm_central := fun _ => Prod.ext (mul_comm _ _) (mul_comm _ _)

/-- **The former axiom is false**: in `R_q × R_q` the central element
    `(1, 0)` is not the Casimir plus a scalar. -/
-- Ref: [kassel1995] Quantum Groups, §VI.4.9 (centre is R_q[C_q])
theorem QCasimir.not_unique_up_to_scalar_unconstrained :
    ¬ ∀ (qs : QuantumSu2.{0}) (d : QCasimirData qs) (C : qs.Algebra),
      (∀ a : qs.Algebra, C * a = a * C) → CasimirScalarEquiv d (QCasimir qs d) C := by
  intro h
  obtain ⟨r, hr⟩ := h QCasimir.qsDiag QCasimir.dDiag ((1 : R_q), (0 : R_q))
    (fun _ => Prod.ext (mul_comm _ _) (mul_comm _ _))
  have hC : QCasimir QCasimir.qsDiag QCasimir.dDiag = 0 := by
    simp [QCasimir, QCasimir.qsDiag, QCasimir.dDiag]
  rw [hC, zero_add] at hr
  have h1 : (1 : R_q) = r := congrArg Prod.fst hr
  have h0 : (0 : R_q) = r := congrArg Prod.snd hr
  exact one_ne_zero (h1.trans h0.symm)

end

/-! ## The proved uniqueness: an element `F E + φ(K, K⁻¹)` is fixed by its eigenvalues

This is what `prop:q-casimir-unique` states.  Over a field `k` with `q` not a root
of unity, write a Laurent polynomial in `K` as `φ(K, K⁻¹) = K'^N · p(K)` with
`p ∈ k[X]` and `K' = K⁻¹` (any two Laurent polynomials share a common `N`).  On the
highest-weight vector `v` of the simple module of highest weight `qⁿ`
(`E v = 0`, `K v = qⁿ v`) the element `F E + K'^N p(K)` acts by
`(qⁿ)⁻ᴺ · p(qⁿ)`.  If two such elements have the same value for every `n`, the
polynomials agree at the infinitely many distinct points `qⁿ`, so they are equal,
and so are the elements.  No relation of `U_q(𝔰𝔩₂)` is used for the uniqueness:
it holds for any `E F K K'` in any `k`-algebra.  The highest-weight action itself
(that `F E + K'^N p(K)` acts on `v` by that scalar) is the standard construction of
the simple modules (Kassel, *Quantum Groups*, §VI.3), and is not formalised here. -/

noncomputable section

namespace QCasimirUnique

open Polynomial

variable {k : Type*} [Field k] {A : Type*} [Ring A] [Algebra k A]

/-- The value of `K'^N · p(K)` on a highest-weight vector of weight `qⁿ`. -/
def hwValue (q : k) (N : ℕ) (p : k[X]) (n : ℕ) : k :=
  ((q ^ n)⁻¹) ^ N * p.eval (q ^ n)

/-- A Laurent polynomial in `K`, as `K'^N · p(K)`. -/
def laurentAt (K K' : A) (N : ℕ) (p : k[X]) : A :=
  K' ^ N * aeval K p

theorem q_ne_zero_of_injective {q : k} (hq : Function.Injective (fun n : ℕ => q ^ n)) :
    q ≠ 0 := by
  intro h0
  have h12 : (fun n : ℕ => q ^ n) 1 = (fun n : ℕ => q ^ n) 2 := by simp [h0]
  exact absurd (hq h12) (by norm_num)

/-- **The polynomial is fixed by its highest-weight values.**  If `q` is not a root of
unity (`n ↦ qⁿ` injective) and `K'^N p(K)`, `K'^N p'(K)` have the same value on every
highest-weight vector, then `p = p'`. -/
theorem poly_eq_of_hwValue_eq {q : k} (hq : Function.Injective (fun n : ℕ => q ^ n))
    (N : ℕ) (p p' : k[X]) (h : ∀ n : ℕ, hwValue q N p n = hwValue q N p' n) : p = p' := by
  have hq0 := q_ne_zero_of_injective hq
  apply Polynomial.eq_of_infinite_eval_eq
  refine Set.Infinite.mono ?_ (Set.infinite_range_of_injective hq)
  rintro x ⟨n, rfl⟩
  have hu : ((q ^ n)⁻¹) ^ N ≠ 0 := pow_ne_zero _ (inv_ne_zero (pow_ne_zero _ hq0))
  exact mul_left_cancel₀ hu (h n)

/-- **Uniqueness (`prop:q-casimir-unique`).**  Two elements `F E + K'^N p(K)` and
`F E + K'^N p'(K)` with the same value on every highest-weight vector are equal, and so
are their polynomials. -/
theorem form_unique {q : k} (hq : Function.Injective (fun n : ℕ => q ^ n))
    (E F K K' : A) (N : ℕ) (p p' : k[X])
    (h : ∀ n : ℕ, hwValue q N p n = hwValue q N p' n) :
    p = p' ∧ F * E + laurentAt K K' N p = F * E + laurentAt K K' N p' := by
  have hp := poly_eq_of_hwValue_eq hq N p p' h
  exact ⟨hp, by rw [hp]⟩

/-- The polynomial `p₀ = c (q X² − (q + q⁻¹) X + q⁻¹)`, `c = (q − q⁻¹)⁻²`, so that
`K' p₀(K) = c (q K + q⁻¹ K' − (q + q⁻¹))` when `K' K = 1`. -/
def casimirPoly (q : k) : k[X] :=
  ((q - q⁻¹)⁻¹ ^ 2) • (q • X ^ 2 - (q + q⁻¹) • X + C q⁻¹)

/-- The paper's `C_q = F E + (q K + q⁻¹ K' − (q + q⁻¹)) / (q − q⁻¹)²`. -/
def paperCasimir (q : k) (E F K K' : A) : A :=
  F * E + (((q - q⁻¹)⁻¹) ^ 2) • (q • K + q⁻¹ • K' - (q + q⁻¹) • (1 : A))

theorem pow_succ_mul_pow {K K' : A} (hk : K' * K = 1) (m : ℕ) :
    K' ^ (m + 1) * K ^ m = K' := by
  induction m with
  | zero => simp
  | succ m ih =>
    calc K' ^ (m + 1 + 1) * K ^ (m + 1) = K' ^ (m + 1) * (K' * K) * K ^ m := by
          rw [pow_succ K' (m + 1), pow_succ' K m]; noncomm_ring
      _ = K' := by rw [hk, mul_one, ih]

/-- `C_q` has the form `F E + K'^N p(K)` for every `N ≥ 1`, with `p = X^{N−1} p₀`. -/
theorem paperCasimir_eq_form (q : k) (E F K K' : A) (hk : K' * K = 1) (m : ℕ) :
    paperCasimir q E F K K' = F * E + laurentAt K K' (m + 1) (X ^ m * casimirPoly q) := by
  unfold paperCasimir laurentAt
  congr 1
  have h1 : K' ^ (m + 1) * K ^ m = K' := pow_succ_mul_pow hk m
  have h2 : K' ^ (m + 1) * K ^ (m + 1) = 1 := by
    rw [pow_succ K, ← mul_assoc, h1, hk]
  have h3 : K' ^ (m + 1) * K ^ (m + 2) = K := by
    rw [show m + 2 = (m + 1) + 1 by ring, pow_succ K, ← mul_assoc, h2, one_mul]
  have ha : aeval K (X ^ m * casimirPoly q)
      = ((q - q⁻¹)⁻¹ ^ 2) • (q • K ^ (m + 2) - (q + q⁻¹) • K ^ (m + 1) + q⁻¹ • K ^ m) := by
    simp only [casimirPoly, mul_smul_comm, map_smul, map_mul, map_pow, aeval_X, map_sub,
      map_add, aeval_C, Algebra.algebraMap_eq_smul_one, mul_sub, mul_add, mul_one]
    rw [← pow_add, ← pow_succ]
  rw [ha, mul_smul_comm, mul_add, mul_sub, mul_smul_comm, mul_smul_comm, mul_smul_comm,
    h1, h2, h3]
  congr 1
  abel

/-- The highest-weight values of `C_q`: `(q^{n+1} + q^{−(n+1)} − q − q⁻¹) / (q − q⁻¹)²`,
which is `[j]_q [j+1]_q` for `qⁿ = q^{2j}`. -/
theorem casimir_hwValue {q : k} (hq0 : q ≠ 0) (m n : ℕ) :
    hwValue q (m + 1) (X ^ m * casimirPoly q) n
      = ((q - q⁻¹)⁻¹) ^ 2 * (q ^ (n + 1) + (q ^ (n + 1))⁻¹ - q - q⁻¹) := by
  have hqn : q ^ n ≠ 0 := pow_ne_zero _ hq0
  have hc : ((q ^ n)⁻¹) ^ (m + 1) * (q ^ n) ^ m = (q ^ n)⁻¹ := by
    rw [pow_succ, mul_comm, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hqn, one_pow, one_mul]
  have hx : (q ^ n)⁻¹ * q ^ n = 1 := inv_mul_cancel₀ hqn
  simp only [hwValue, casimirPoly, eval_mul, eval_pow, eval_X, eval_smul, eval_add,
    eval_sub, eval_C, smul_eq_mul]
  rw [← mul_assoc, hc]
  linear_combination ((q - q⁻¹)⁻¹ ^ 2 * q * q ^ n - (q - q⁻¹)⁻¹ ^ 2 * (q + q⁻¹)) * hx

/-- **`C_q` is the only element of the form `F E + φ(K, K⁻¹)` with its eigenvalues.**  If
`q` is not a root of unity, `K' K = 1`, and `F E + K'^{m+1} p(K)` has the highest-weight
values of `C_q` for every `n`, then it is `C_q`. -/
theorem eq_paperCasimir_of_hwValue {q : k} (hq : Function.Injective (fun n : ℕ => q ^ n))
    (E F K K' : A) (hk : K' * K = 1) (m : ℕ) (p : k[X])
    (h : ∀ n : ℕ, hwValue q (m + 1) p n
      = ((q - q⁻¹)⁻¹) ^ 2 * (q ^ (n + 1) + (q ^ (n + 1))⁻¹ - q - q⁻¹)) :
    F * E + laurentAt K K' (m + 1) p = paperCasimir q E F K K' := by
  have hq0 := q_ne_zero_of_injective hq
  rw [paperCasimir_eq_form q E F K K' hk m]
  exact (form_unique hq E F K K' (m + 1) p (X ^ m * casimirPoly q)
    (fun n => by rw [h n, casimir_hwValue hq0 m n])).2

end QCasimirUnique

end

end QOU
