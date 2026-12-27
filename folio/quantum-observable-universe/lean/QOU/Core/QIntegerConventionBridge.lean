/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import MathlibExt.HomogeneousCoordinates
import HeckeTemperleyLieb.GroundRing
import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate
import QOU.Core.QGaussianMoments
import MathlibExt.QStep

/-!
# Unifying `[CommRing R]` Quantum-Integer Convention Bridge (`D1`–`D4`, Bean `qou-qint`)

Formalizes over **any commutative ring `[CommRing R]`** — with **zero `sorry`**, **zero custom
axioms**, **zero `Real.*`**, **zero `[Field]`**, and **zero `field_simp`** — the four independent
derivations (`D1`–`D4`) recorded in `docs/audits/2026-08-08-q-integer-convention-derived.md` that
distinguish and relate the corpus's two quantum-integer conventions:

* **`qIntGeo (q : R) (k : ℕ)`:** geometric bracket `[k]_q^geo = ∑_{m=0}^{k-1} q^m`
  (definitionally equal to `QOU.QInteger.qIntGeo q k`);
* **`qIntBalHom (q qi : R) (k : ℕ)`:** homogeneous 2-variable balanced bracket
  `∑_{m=0}^{k-1} q^{k - 1 - m} qi^m`;
* **`qIntBalUnit (q : Rˣ) (k : ℕ)`:** division-free balanced quantum integer over `Rˣ`, defined as
  the symmetric $\mathfrak{sl}_2$ weight sum `∑_{m=0}^{k-1} q^{k - 1 - 2m}`.

## Main Theorems (`[CommRing R]`)

1. **`D4` — Symmetric $\mathfrak{sl}_2$ Weight Sum & Division-Free Skein Quotient (`§1`):**
   - `qIntBalUnit_eq_qIntBalHom` & `qIntBalUnit_eq_qIntHom`: the symmetric $\mathfrak{sl}_2$ weight
     sum `∑_{m=0}^{k-1} q^{k - 1 - 2m}` coincides over any `[CommRing R]` with the homogeneous
     binary form `qIntSym (q : R) (↑q⁻¹ : R) k`.
   - `skein_mul_qIntBalUnit`: exact division-free quotient identity
     `((q : R) - (↑q⁻¹ : R)) * qIntBalUnit q k = (q : R) ^ k - (↑q⁻¹ : R) ^ k`.

2. **`D1` — Cleared Laurent Reparametrization (`§2`):**
   - `qIntBal_mul_pow_eq_qIntGeo_sq` & `pow_mul_qIntBal_eq_qIntGeo_sq`:
     `qIntBalUnit q k * (q : R) ^ (k - 1) = qIntGeo ((q : R) ^ 2) k`, proving over `[CommRing R]`
     that `[k]_Q^geo` agrees with `[k]_q^bal` (up to `q^{k-1}`) precisely when `Q = q^2`.
   - `qIntBal_eq_inv_pow_mul_qIntGeo_sq`: `qIntBalUnit q k = (↑q⁻¹ : R) ^ (k - 1) * qIntGeo ((q : R) ^ 2) k`.
   - `qIntBalHom_mul_pow_eq_qIntGeo_sq`: cleared 2-variable version for any `q qi : R` with `q * qi = 1`.

3. **`D2` — Bar-Even (`qIntBal`) vs Bar-Covariant (`qIntGeo`) Parity Separation (`§3`):**
   - `qIntBalUnit_bar_invariant`: `qIntBalUnit q⁻¹ k = qIntBalUnit q k` unconditionally.
   - `qIntGeo_bar_covariant` & `pow_mul_qIntGeo_inv`:
     `qIntGeo (↑q⁻¹ : R) k = (↑q⁻¹ : R) ^ (k - 1) * qIntGeo (q : R) k`.
   - `qIntGeo_bar_invariant_annihilates`: bar-invariance of `qIntGeo` forces
     `((q : R) ^ (k - 1) - 1) * qIntGeo (q : R) k = 0`.
   - `qIntGeo_never_bar_invariant`: over `[CommRing R] [NoZeroDivisors R]`, for `k ≥ 2`, whenever
     `(q : R) ^ (k - 1) ≠ 1` and `qIntGeo (q : R) k ≠ 0`, `qIntGeo (↑q⁻¹ : R) k ≠ qIntGeo (q : R) k`.

4. **`D3` — Iwahori–Hecke Structure Constant Selection over Noncommutative `R`-Algebras (`§4`):**
   - `hecke_balanced_iff_quadratic`: over any (possibly noncommutative) `[Ring A] [Algebra R A]`,
     `(σ - q)(σ + q⁻¹) = 0 ↔ σ² = (q - q⁻¹) σ + 1`, whose linear coefficient `q - q⁻¹` is the
     exact denominator of `skein_mul_qIntBalUnit` (`AGENTS.md` §7a).
   - `hecke_unbalanced_iff_quadratic`: `(T - Q)(T + 1) = 0 ↔ T² = (Q - 1) T + Q`, whose linear
     coefficient `Q - 1` is the geometric denominator.

5. **`[CommRing R]` Corpus Bridges (`§5`):**
   - Bridges `QOU.Archimedean.qInt` (`ℤ[q, q⁻¹]`) and `QOU.HeckeTemperleyLieb.TLRootOfUnity.qIntBal`
     directly to `qIntBalUnit` without `[Field]`.

-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995)
-- Ref: [lusztig1993] Lusztig, Introduction to Quantum Groups, Birkhäuser (1993)
-/

set_option autoImplicit false

namespace QOU.Core.QIntegerConventionBridge

open QStep (qIntSym)

open scoped BigOperators
open HomogeneousCoordinates

section CommRingCore

variable {R : Type*} [CommRing R]

/-- Geometric quantum integer `[k]_q^geo = ∑_{m=0}^{k-1} q^m` over any `[CommRing R]`
(definitionally equal to `QOU.QInteger.qIntGeo`). -/
def qIntGeo (q : R) (k : ℕ) : R :=
  ∑ m ∈ Finset.range k, q ^ m

/-- Homogeneous 2-variable balanced quantum integer `∑_{m=0}^{k-1} q^{k - 1 - m} qi^m` over any
`[CommRing R]`. -/
def qIntBalHom (q qi : R) (k : ℕ) : R :=
  ∑ m ∈ Finset.range k, q ^ (k - 1 - m) * qi ^ m

/-- **Balanced quantum integer (`D4` symmetric $\mathfrak{sl}_2$ weight sum) over `[CommRing R]`:**
`[k]_q^bal = ∑_{m=0}^{k-1} q^{k - 1 - 2m}` for any unit `q : Rˣ`. -/
def qIntBalUnit (q : Rˣ) (k : ℕ) : R :=
  ∑ m ∈ Finset.range k, ((q ^ ((k : ℤ) - 1 - 2 * (m : ℤ)) : Rˣ) : R)

/-! ## §1. `D4`: Symmetric $\mathfrak{sl}_2$ Weight Sum & Division-Free Skein Quotient -/

/-- Each $\mathfrak{sl}_2$ weight `q^{k - 1 - 2m}` (`m < k`) factors over `Rˣ` as
`q^{k - 1 - m} · (q⁻¹)^m`. -/
theorem unit_zpow_weight_eq_mul_pow (q : Rˣ) {k m : ℕ} (hm : m < k) :
    ((q ^ ((k : ℤ) - 1 - 2 * (m : ℤ)) : Rˣ) : R) =
      (q : R) ^ (k - 1 - m) * (↑q⁻¹ : R) ^ m := by
  have hexp : (k : ℤ) - 1 - 2 * (m : ℤ) = ((k - 1 - m : ℕ) : ℤ) + -(m : ℤ) := by omega
  rw [hexp, zpow_add, zpow_natCast, zpow_neg, ← inv_zpow, zpow_natCast,
    Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

/-- **`D4` (`sl₂` symmetric weight sum = homogeneous balanced sum):**
`∑_{m=0}^{k-1} q^{k - 1 - 2m} = ∑_{m=0}^{k-1} q^{k - 1 - m} (q⁻¹)^m`. -/
theorem qIntBalUnit_eq_qIntBalHom (q : Rˣ) (k : ℕ) :
    qIntBalUnit q k = qIntBalHom (q : R) (↑q⁻¹ : R) k := by
  unfold qIntBalUnit qIntBalHom
  refine Finset.sum_congr rfl fun m hm => ?_
  exact unit_zpow_weight_eq_mul_pow q (Finset.mem_range.mp hm)

/-- `qIntBalHom` coincides with `QStep.qIntSym`. -/
theorem qIntBalHom_eq_qIntHom (q qi : R) (k : ℕ) :
    qIntBalHom q qi k = qIntSym q qi k := by
  rw [qIntHom_symm]
  unfold qIntBalHom qIntSym
  refine Finset.sum_congr rfl fun m _ => mul_comm _ _

/-- `qIntBalUnit` coincides with `qIntSym (q : R) (↑q⁻¹ : R) k`. -/
theorem qIntBalUnit_eq_qIntHom (q : Rˣ) (k : ℕ) :
    qIntBalUnit q k = qIntSym (q : R) (↑q⁻¹ : R) k := by
  rw [qIntBalUnit_eq_qIntBalHom, qIntBalHom_eq_qIntHom]

/-- `qIntGeo` coincides with the `w = 1` affine chart `qIntSym q 1 k`. -/
theorem qIntGeo_eq_qIntHom (q : R) (k : ℕ) :
    qIntGeo q k = qIntSym q 1 k := by
  rw [qIntHom_one]
  rfl

/-- Two-variable telescoping identity `(q - qi) * qIntBalHom q qi k = q^k - qi^k`. -/
theorem skein_mul_qIntBalHom (q qi : R) (k : ℕ) :
    (q - qi) * qIntBalHom q qi k = q ^ k - qi ^ k := by
  rw [qIntBalHom_eq_qIntHom, sub_mul_qIntHom]

/-- **Division-free balanced quotient (`[CommRing R]`):**
`(q - q⁻¹) · [k]_q^bal = q^k - (q⁻¹)^k` for every `q : Rˣ` and `k : ℕ`. -/
theorem skein_mul_qIntBalUnit (q : Rˣ) (k : ℕ) :
    ((q : R) - (↑q⁻¹ : R)) * qIntBalUnit q k = (q : R) ^ k - (↑q⁻¹ : R) ^ k := by
  rw [qIntBalUnit_eq_qIntHom, sub_mul_qIntHom]

/-- Geometric telescoping `(q - 1) · [k]_q^geo = q^k - 1`. -/
theorem sub_one_mul_qIntGeo (q : R) (k : ℕ) :
    (q - 1) * qIntGeo q k = q ^ k - 1 := by
  unfold qIntGeo
  rw [mul_comm, geom_sum_mul]

@[simp] theorem qIntGeo_zero (q : R) : qIntGeo q 0 = 0 := by simp [qIntGeo]
@[simp] theorem qIntGeo_one (q : R) : qIntGeo q 1 = 1 := by simp [qIntGeo]
theorem qIntGeo_two (q : R) : qIntGeo q 2 = 1 + q := by
  simp [qIntGeo, Finset.sum_range_succ]

@[simp] theorem qIntBalUnit_zero (q : Rˣ) : qIntBalUnit q 0 = 0 := by simp [qIntBalUnit]
@[simp] theorem qIntBalUnit_one (q : Rˣ) : qIntBalUnit q 1 = 1 := by simp [qIntBalUnit]

theorem qIntBalUnit_two (q : Rˣ) : qIntBalUnit q 2 = (q : R) + (↑q⁻¹ : R) := by
  rw [qIntBalUnit_eq_qIntBalHom]
  simp [qIntBalHom, Finset.sum_range_succ]

theorem qIntBalUnit_three (q : Rˣ) :
    qIntBalUnit q 3 = (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2 := by
  rw [qIntBalUnit_eq_qIntBalHom]
  simp only [qIntBalHom, Finset.sum_range_succ, Finset.sum_range_zero]
  have h1 : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  linear_combination h1

/-- Classical limit `q = 1`: both conventions evaluate to `(k : R)`. -/
theorem classical_limit_both_eq_natCast (k : ℕ) :
    qIntBalUnit (1 : Rˣ) k = (k : R) ∧ qIntGeo (1 : R) k = (k : R) := by
  refine ⟨?_, by simp [qIntGeo]⟩
  rw [qIntBalUnit_eq_qIntBalHom]
  simp [qIntBalHom]

/-! ## §2. `D1`: Cleared & Unit Laurent Reparametrization over `[CommRing R]` -/

/-- **`D1` (Unit-inverse form over `[CommRing R]`):**
`[k]_q^bal = (q⁻¹)^{k-1} · [k]_{q²}^geo`. -/
theorem qIntBal_eq_inv_pow_mul_qIntGeo_sq (q : Rˣ) (k : ℕ) :
    qIntBalUnit q k = (↑q⁻¹ : R) ^ (k - 1) * qIntGeo ((q : R) ^ 2) k := by
  rw [qIntBalUnit_eq_qIntHom, qIntGeo_eq_qIntHom, qIntHom_twist]

/-- **`D1` (`qIntBal_mul_pow_eq_qIntGeo_sq` — Cleared `[CommRing R]` Bridge):**
`[k]_q^bal · q^{k-1} = [k]_{q²}^geo` over any commutative ring `R`. -/
theorem qIntBal_mul_pow_eq_qIntGeo_sq (q : Rˣ) (k : ℕ) :
    qIntBalUnit q k * (q : R) ^ (k - 1) = qIntGeo ((q : R) ^ 2) k := by
  rw [qIntBal_eq_inv_pow_mul_qIntGeo_sq, mul_comm, ← mul_assoc, ← mul_pow,
    Units.mul_inv, one_pow, one_mul]

/-- Left-multiplied companion `q^{k-1} · [k]_q^bal = [k]_{q²}^geo`. -/
theorem pow_mul_qIntBal_eq_qIntGeo_sq (q : Rˣ) (k : ℕ) :
    (q : R) ^ (k - 1) * qIntBalUnit q k = qIntGeo ((q : R) ^ 2) k := by
  rw [mul_comm, qIntBal_mul_pow_eq_qIntGeo_sq]

/-- Cleared 2-variable `D1` bridge for any `q qi : R` satisfying `q * qi = 1` (no `Rˣ` needed):
`qIntBalHom q qi k * q^{k-1} = qIntGeo (q^2) k`. -/
theorem qIntBalHom_mul_pow_eq_qIntGeo_sq {q qi : R} (hinv : q * qi = 1) (k : ℕ) :
    qIntBalHom q qi k * q ^ (k - 1) = qIntGeo (q ^ 2) k := by
  unfold qIntBalHom qIntGeo
  rw [Finset.sum_mul]
  conv_rhs => rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun m hm => ?_
  have hmk : m < k := Finset.mem_range.mp hm
  have hsplit : q ^ (k - 1) = q ^ m * q ^ (k - 1 - m) := by
    rw [← pow_add]; congr 1; omega
  have hcancel : qi ^ m * q ^ m = 1 := by
    rw [← mul_pow, mul_comm, hinv, one_pow]
  calc
    q ^ (k - 1 - m) * qi ^ m * q ^ (k - 1)
        = q ^ (k - 1 - m) * (qi ^ m * q ^ m) * q ^ (k - 1 - m) := by
          rw [hsplit]; ring
    _ = (q ^ 2) ^ (k - 1 - m) := by
          rw [hcancel, mul_one, ← pow_add, ← two_mul, pow_mul]

/-! ## §3. `D2`: Bar-Invariance of `qIntBal` vs Bar-Covariance of `qIntGeo` over `[CommRing R]` -/

/-- Two-variable bar symmetry: swapping `q ↔ qi` leaves `qIntBalHom` invariant. -/
theorem qIntBalHom_bar_invariant (q qi : R) (k : ℕ) :
    qIntBalHom qi q k = qIntBalHom q qi k := by
  rw [qIntBalHom_eq_qIntHom, qIntBalHom_eq_qIntHom, qIntHom_symm]

/-- **`D2` Part 1 (`qIntBal` is unconditionally bar-invariant over `[CommRing R]`):**
`[k]_{q⁻¹}^bal = [k]_q^bal`. -/
theorem qIntBalUnit_bar_invariant (q : Rˣ) (k : ℕ) :
    qIntBalUnit q⁻¹ k = qIntBalUnit q k := by
  rw [qIntBalUnit_eq_qIntHom, qIntBalUnit_eq_qIntHom, inv_inv, qIntHom_symm]

/-- **`D2` Part 2 (`qIntGeo` is bar-covariant with factor `(q⁻¹)^{k-1}` over `[CommRing R]`):**
`[k]_{q⁻¹}^geo = (q⁻¹)^{k-1} · [k]_q^geo`. -/
theorem qIntGeo_bar_covariant (q : Rˣ) (k : ℕ) :
    qIntGeo (↑q⁻¹ : R) k = (↑q⁻¹ : R) ^ (k - 1) * qIntGeo (q : R) k := by
  rw [qIntGeo_eq_qIntHom, qIntGeo_eq_qIntHom]
  have h1 : (1 : R) = (↑q⁻¹ : R) * (q : R) := (Units.inv_mul q).symm
  conv_lhs => rw [show (↑q⁻¹ : R) = (↑q⁻¹ : R) * 1 by ring, h1]
  rw [qIntHom_smul, qIntHom_symm, ← h1]

/-- Cleared bar-covariance of `qIntGeo`: `q^{k-1} · [k]_{q⁻¹}^geo = [k]_q^geo`. -/
theorem pow_mul_qIntGeo_inv (q : Rˣ) (k : ℕ) :
    (q : R) ^ (k - 1) * qIntGeo (↑q⁻¹ : R) k = qIntGeo (q : R) k := by
  rw [qIntGeo_bar_covariant, ← mul_assoc, ← mul_pow, Units.mul_inv, one_pow, one_mul]

/-- **`D2` Part 3 (Bar-invariance of `qIntGeo` annihilates `(q^{k-1} - 1) · [k]_q^geo`):**
Over any `[CommRing R]`, if `qIntGeo (↑q⁻¹ : R) k = qIntGeo (q : R) k`, then
`((q : R) ^ (k - 1) - 1) * qIntGeo (q : R) k = 0`. -/
theorem qIntGeo_bar_invariant_annihilates (q : Rˣ) (k : ℕ)
    (hbar : qIntGeo (↑q⁻¹ : R) k = qIntGeo (q : R) k) :
    ((q : R) ^ (k - 1) - 1) * qIntGeo (q : R) k = 0 := by
  have h := pow_mul_qIntGeo_inv q k
  rw [hbar] at h
  rw [sub_mul, one_mul, h, sub_self]

/-- **`D2` Part 4 (`qIntGeo` is NEVER bar-invariant in non-degenerate `[NoZeroDivisors R]` regimes):**
For `k ≥ 2` (or any `k`), whenever `(q : R) ^ (k - 1) ≠ 1` and `qIntGeo (q : R) k ≠ 0` in a
commutative ring without zero divisors, `qIntGeo (↑q⁻¹ : R) k ≠ qIntGeo (q : R) k`. -/
theorem qIntGeo_never_bar_invariant [NoZeroDivisors R] (q : Rˣ) {k : ℕ} (_hk : 2 ≤ k)
    (hqpow : (q : R) ^ (k - 1) ≠ 1) (hne : qIntGeo (q : R) k ≠ 0) :
    qIntGeo (↑q⁻¹ : R) k ≠ qIntGeo (q : R) k := by
  intro hbar
  rcases mul_eq_zero.mp (qIntGeo_bar_invariant_annihilates q k hbar) with hpow0 | hz
  · exact hqpow (sub_eq_zero.mp hpow0)
  · exact hne hz

/-- Concrete `k = 2` separation witness over `[CommRing R] [NoZeroDivisors R]`:
`[2]_q^bal` is fixed by `q ↦ q⁻¹` while `[2]_q^geo = 1 + q` is NOT fixed whenever `q ≠ ±1`. -/
theorem bar_distinguishes_at_two [NoZeroDivisors R] (q : Rˣ)
    (hq1 : (q : R) ≠ 1) (hq_neg1 : (q : R) + 1 ≠ 0) :
    qIntBalUnit q⁻¹ 2 = qIntBalUnit q 2 ∧ qIntGeo (↑q⁻¹ : R) 2 ≠ qIntGeo (q : R) 2 := by
  refine ⟨qIntBalUnit_bar_invariant q 2, ?_⟩
  apply qIntGeo_never_bar_invariant q (by norm_num)
  · simpa using hq1
  · rw [qIntGeo_two, add_comm]
    exact hq_neg1

end CommRingCore

/-! ## §4. `D3`: Iwahori–Hecke Quadratic Relation Structure Constant over Noncommutative Algebras -/

section HeckeStructureConstant

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **`D3` Balanced Iwahori–Hecke Expansion (`AGENTS.md` §7a):**
In any (possibly noncommutative) `R`-algebra `A`,
`(σ - q)(σ + q⁻¹) = σ² - (q - q⁻¹) σ - 1`, exposing `q - q⁻¹` as the unique linear structure
constant. -/
theorem hecke_balanced_factor_sub (q : Rˣ) (σ : A) :
    (σ - algebraMap R A (q : R)) * (σ + algebraMap R A (↑q⁻¹ : R)) =
      σ ^ 2 - algebraMap R A ((q : R) - (↑q⁻¹ : R)) * σ - 1 := by
  have hcomm_qi : σ * algebraMap R A (↑q⁻¹ : R) = algebraMap R A (↑q⁻¹ : R) * σ :=
    (Algebra.commutes (↑q⁻¹ : R) σ).symm
  have hprod : algebraMap R A (q : R) * algebraMap R A (↑q⁻¹ : R) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  rw [mul_add, sub_mul, sub_mul, sq, hcomm_qi, hprod, map_sub, sub_mul]
  abel

/-- **`D3` Balanced Hecke Quadratic Equivalence:**
`(σ - q)(σ + q⁻¹) = 0 ↔ σ² = (q - q⁻¹) σ + 1`. -/
theorem hecke_balanced_iff_quadratic (q : Rˣ) (σ : A) :
    (σ - algebraMap R A (q : R)) * (σ + algebraMap R A (↑q⁻¹ : R)) = 0 ↔
      σ ^ 2 = algebraMap R A ((q : R) - (↑q⁻¹ : R)) * σ + 1 := by
  rw [hecke_balanced_factor_sub, sub_eq_zero, sub_eq_iff_eq_add, add_comm]

/-- **`D3` Unbalanced Iwahori–Hecke Companion:**
`(T - Q)(T + 1) = 0 ↔ T² = (Q - 1) T + Q`, whose linear coefficient `Q - 1` is the geometric
denominator (`sub_one_mul_qIntGeo`). -/
theorem hecke_unbalanced_iff_quadratic (Q : R) (T : A) :
    (T - algebraMap R A Q) * (T + 1) = 0 ↔
      T ^ 2 = algebraMap R A (Q - 1) * T + algebraMap R A Q := by
  have hexp :
      (T - algebraMap R A Q) * (T + 1) =
        T ^ 2 - algebraMap R A (Q - 1) * T - algebraMap R A Q := by
    rw [mul_add, sub_mul, sub_mul, mul_one, mul_one, sq, map_sub, map_one, sub_mul, one_mul]
    abel
  rw [hexp, sub_eq_zero, sub_eq_iff_eq_add, add_comm]

end HeckeStructureConstant

/-! ## §5. `[CommRing R]` Bridges to `GroundRing` (`ℤ[q, q⁻¹]`) and `TLRootOfUnity` -/

section CorpusBridges

/-- Step recursion for `qIntBalUnit` matching `TLRootOfUnity`'s division-free recurrence:
`[n + 1]_q^bal = q^n + q⁻¹ · [n]_q^bal`. -/
theorem qIntBalUnit_succ {R : Type*} [CommRing R] (q : Rˣ) (n : ℕ) :
    qIntBalUnit q (n + 1) =
      ((q ^ (n : ℤ) : Rˣ) : R) + (↑q⁻¹ : R) * qIntBalUnit q n := by
  rw [qIntBalUnit_eq_qIntBalHom, qIntBalUnit_eq_qIntBalHom]
  unfold qIntBalHom
  rw [Finset.sum_range_succ', Finset.mul_sum, zpow_natCast, Units.val_pow_eq_pow_val]
  simp only [Nat.sub_zero, pow_zero, mul_one, add_comm]
  congr 1
  refine Finset.sum_congr rfl fun m hm => ?_
  have hmn : m < n := Finset.mem_range.mp hm
  have hexp : n + 1 - 1 - (m + 1) = n - 1 - m := by omega
  rw [hexp, pow_succ]
  ring

/-- **Exact `[CommRing R]` Bridge to `TLRootOfUnity.qIntBal`:**
The root-of-unity division-free recurrence in `TLRootOfUnitySMatrixNondegenerate` is
identically `qIntBalUnit`. -/
theorem tlRootOfUnity_qIntBal_eq_qIntBalUnit {R : Type*} [CommRing R] (ζ : Rˣ) :
    ∀ n : ℕ, QOU.HeckeTemperleyLieb.TLRootOfUnity.qIntBal ζ n = qIntBalUnit ζ n
  | 0 => rfl
  | n + 1 => by
    rw [QOU.HeckeTemperleyLieb.TLRootOfUnity.qIntBal,
      tlRootOfUnity_qIntBal_eq_qIntBalUnit ζ n, qIntBalUnit_succ]

/-- Canonical unit `T(1) ∈ (ℤ[q, q⁻¹])ˣ` in `QOU.Archimedean.R_q`. -/
noncomputable def archimedeanQUnit : QOU.Archimedean.R_qˣ where
  val := LaurentPolynomial.T 1
  inv := LaurentPolynomial.T (-1)
  val_inv := by rw [← LaurentPolynomial.T_add]; simp
  inv_val := by rw [← LaurentPolynomial.T_add]; simp

theorem val_archimedeanQUnit_zpow (m : ℤ) :
    ((archimedeanQUnit ^ m : QOU.Archimedean.R_qˣ) : QOU.Archimedean.R_q) =
      LaurentPolynomial.T m := by
  induction m using Int.induction_on with
  | zero => simp [archimedeanQUnit]
  | succ i ih =>
    rw [zpow_add_one, Units.val_mul, ih]
    change LaurentPolynomial.T (i : ℤ) * LaurentPolynomial.T 1 = _
    rw [← LaurentPolynomial.T_add]
  | pred i ih =>
    have hsub : -(i : ℤ) - 1 = -(i : ℤ) + (-1) := by ring
    rw [hsub, zpow_add, Units.val_mul, ih, zpow_neg_one]
    change LaurentPolynomial.T (-(i : ℤ)) * LaurentPolynomial.T (-1) = _
    rw [← LaurentPolynomial.T_add]

/-- **Exact `ℤ[q, q⁻¹]` Bridge to `QOU.Archimedean.qInt`:**
On non-negative indices `k : ℕ`, `QOU.Archimedean.qInt (k : ℤ)` is identically
`qIntBalUnit archimedeanQUnit k`. -/
theorem groundRing_qInt_eq_qIntBalUnit (k : ℕ) :
    QOU.Archimedean.qInt (k : ℤ) = qIntBalUnit archimedeanQUnit k := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp [QOU.Archimedean.qInt]
  · have hkZ : (0 : ℤ) < (k : ℤ) := Int.natCast_pos.mpr hk
    have hk0 : (k : ℤ) ≠ 0 := ne_of_gt hkZ
    rw [QOU.Archimedean.qInt, if_neg hk0, if_pos hkZ, Int.toNat_natCast]
    unfold qIntBalUnit
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [val_archimedeanQUnit_zpow]

/-- **Exact `ℤ[X]` Bridge to `QOU.Core.QGaussianMoments.qIntGeo`:**
The Touchard–Riordan / Flajolet $q$-Hermite crossing weight polynomial in `ℤ[X]` is identically
`qIntGeo Polynomial.X`. -/
theorem qGaussianMoments_qIntGeo_eq_qIntGeo :
    ∀ n : ℕ, QOU.Core.QGaussianMoments.qIntGeo n = qIntGeo (Polynomial.X : Polynomial ℤ) n
  | 0 => by simp [QOU.Core.QGaussianMoments.qIntGeo]
  | n + 1 => by
    rw [QOU.Core.QGaussianMoments.qIntGeo, qGaussianMoments_qIntGeo_eq_qIntGeo n]
    simp [qIntGeo, Finset.sum_range_succ]

end CorpusBridges

end QOU.Core.QIntegerConventionBridge
