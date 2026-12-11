/-
Copyright (c) 2026 QOU contributors.
-/
import BraidKnotOctonion.QSchurMoves
import BraidKnotOctonion.QSchurUpperBound
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.MonoidAlgebra.NoZeroDivisors

/-!
# Lusztig's divided powers on tensor space, over any commutative ring

Let `M = move x y w` be the one-letter move `x ↦ y` with tail weight `w` on `V^{⊗n}`,
`V = R^d` (`QSchurMoves.lean`). Its powers have the closed form

  `M^k e_c = G_k · Σ_{S ⊆ c⁻¹(x), |S| = k} Θ_c(S) e_{c[S ↦ y]}`

(`QSchurMoves.move_pow_mulVec`). The **divided power** `M^{(k)}` is the operator given by the
sum alone (`dpMove`): it is defined over every commutative ring, with no division, and
`M^k = G_k • M^{(k)}` (`move_pow_eq_smul_dpMove`). For the Jimbo moves (`w = κ_i`, `y = x ± 1`)
`G_k` is the balanced q-factorial `[k]_q!`, so `dpMove` is the image of Lusztig's
`E_i^{(k)} = E_i^k / [k]_q!` (resp. `F_i^{(k)}`) on tensor space.

## Main result

* `strandBraid_commute_dpRaise`, `strandBraid_commute_dpLower` — over **any commutative ring**
  `R` with `q · qi = 1`, the divided powers `E_i^{(k)}`, `F_i^{(k)}` commute with every Jimbo
  braiding `T_a`.

## Method: the universal Laurent ring

Over `A = ℤ[T, T⁻¹]` (a domain) `M^k` commutes with `T_a` and `M^k = G_k • M^{(k)}` with
`G_k ≠ 0` (its value at `T = 1` is `k!`), so `G_k • [T_a, M^{(k)}] = 0` forces
`[T_a, M^{(k)}] = 0`. Every matrix here is given by the same formula in `q, qi` over every
ring, so the identity maps to `R` along `ℤ[T, T⁻¹] → R`, `T ↦ q`. No field, no fraction and no
factorial inverse enters (strangler milestone `qou-ifwe`).

-- Ref: J. Du, *A note on quantized Weyl reciprocity at roots of unity*, Algebra Colloq. 2
-- (1995) 363–372, §1.1 and §2 (library/du-1995-algebra-colloq-2-363): the divided powers
-- `E_{ij}^{(m)} = E_{ij}^m / [m]!` of the integral form.
-/

namespace QOU.SchurWeyl.QSchurDividedPower

open QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.QSchurMoves QOU.IwahoriHecke.TensorEmbedGL
open Matrix Finset

variable {R : Type*} [CommRing R] {d n : ℕ}

/-! ### The divided power of a one-letter move -/

/-- The divided power `M^{(k)}` of the move `x ↦ y` with tail weight `w`: column `c` is
`Σ_{S ⊆ c⁻¹(x), |S| = k} Θ_c(S) e_{c[S ↦ y]}`. -/
def dpMove (x y : Fin d) (w : Fin d → R) (k : ℕ) : Matrix (Fin n → Fin d) (Fin n → Fin d) R :=
  Matrix.of fun a c =>
    ∑ S ∈ (sitesOf c x).powersetCard k, if a = updS y c S then theta w c S else 0

theorem dpMove_mulVec_single (x y : Fin d) (w : Fin d → R) (k : ℕ) (c : Fin n → Fin d) :
    dpMove x y w k *ᵥ bv c
      = ∑ S ∈ (sitesOf c x).powersetCard k, theta w c S • bv (updS y c S) := by
  classical
  funext a
  have hl : (dpMove x y w k *ᵥ bv c) a = dpMove x y w k a c := by
    simp [bv, mulVec_single]
  rw [hl, Finset.sum_apply]
  simp only [dpMove, of_apply, Pi.smul_apply, smul_eq_mul, bv, Pi.single_apply]
  refine Finset.sum_congr rfl fun S _ => ?_
  by_cases h : a = updS y c S <;> simp [h]

/-- Two matrices agreeing on every basis column are equal. -/
theorem ext_of_mulVec_single {M N : Matrix (Fin n → Fin d) (Fin n → Fin d) R}
    (h : ∀ c, M *ᵥ bv c = N *ᵥ bv c) : M = N := by
  classical
  ext a c
  have := congrFun (h c) a
  simpa [bv, mulVec_single] using this

/-- **`M^k = G_k • M^{(k)}`.** -/
theorem move_pow_eq_smul_dpMove (x y : Fin d) (hxy : x ≠ y) (w : Fin d → R) (k : ℕ) :
    (move (n := n) x y w) ^ k = gq (w x) (w y) k • dpMove x y w k := by
  refine ext_of_mulVec_single fun c => ?_
  rw [move_pow_mulVec x y hxy w c k, smul_mulVec, dpMove_mulVec_single]

/-! ### Base change -/

section Map

variable {S : Type*} [CommRing S] (f : R →+* S)

theorem theta_map (w : Fin d → R) (c : Fin n → Fin d) (T : Finset (Fin n)) :
    f (theta w c T) = theta (f ∘ w) c T := by
  simp [theta, map_prod]

theorem dpMove_map (x y : Fin d) (w : Fin d → R) (k : ℕ) :
    (dpMove (n := n) x y w k).map f = dpMove x y (f ∘ w) k := by
  ext a c
  simp only [Matrix.map_apply, dpMove, of_apply, map_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [apply_ite f, map_zero, theta_map]

theorem kap_map (q qi : R) (i j : Fin d) : f ∘ kap q qi i j = kap (f q) (f qi) i j := by
  funext x
  simp only [Function.comp, kap]
  split_ifs <;> simp

theorem strandBraid_map (q qi : R) {m : ℕ} (a : Fin m) :
    (strandBraid (d := d) q qi a).map f = strandBraid (f q) (f qi) a := by
  ext c b
  rw [Matrix.map_apply, QSchurUpperBound.strandBraid_apply, QSchurUpperBound.strandBraid_apply,
    rCheckN_apply, rCheckN_apply]
  split_ifs <;> simp

end Map

/-! ### The universal Laurent ring -/

section Universal

open LaurentPolynomial

/-- `ℤ[T, T⁻¹]`. -/
abbrev UL := LaurentPolynomial ℤ

/-- The universal parameter `T` and its inverse. -/
noncomputable abbrev uq : UL := T 1
noncomputable abbrev uqi : UL := T (-1)

theorem uq_mul_uqi : uq * uqi = 1 := by
  rw [uq, uqi, ← T_add]; simp

/-- Evaluation at `T = 1`. -/
noncomputable def evalOne : UL →+* ℤ := eval₂ (RingHom.id ℤ) 1

theorem evalOne_T (k : ℤ) : evalOne (T k) = 1 := by
  rw [evalOne, eval₂_T, one_zpow, Units.val_one]

theorem hq_evalOne_gen (a b : UL) (ha : evalOne a = 1) (hb : evalOne b = 1) (r : ℕ) :
    evalOne (hq a b r) = r := by
  rw [hq, map_sum]
  simp only [map_mul, map_pow, ha, hb, one_pow, mul_one, sum_const, card_range, nsmul_eq_mul]

theorem hq_evalOne (r : ℕ) : evalOne (hq uqi uq r) = r :=
  hq_evalOne_gen _ _ (evalOne_T _) (evalOne_T _) r

theorem gq_evalOne_gen (a b : UL) (ha : evalOne a = 1) (hb : evalOne b = 1) (k : ℕ) :
    evalOne (gq a b k) = (k.factorial : ℤ) := by
  induction k with
  | zero => simp [gq]
  | succ k ih =>
    rw [gq, prod_range_succ, map_mul, ← gq, ih, hq_evalOne_gen a b ha hb, Nat.factorial_succ]
    push_cast; ring

theorem gq_ne_zero_gen (a b : UL) (ha : evalOne a = 1) (hb : evalOne b = 1) (k : ℕ) :
    gq a b k ≠ 0 := by
  intro h
  have := gq_evalOne_gen a b ha hb k
  rw [h, map_zero] at this
  exact (Nat.factorial_ne_zero k) (by exact_mod_cast this.symm)

theorem gq_ne_zero (k : ℕ) : gq uqi uq k ≠ 0 :=
  gq_ne_zero_gen _ _ (evalOne_T _) (evalOne_T _) k

/-- A nonzero scalar over the domain `ℤ[T, T⁻¹]` cancels from a matrix equation. -/
theorem eq_of_smul_eq_smul {ι : Type*} {g : UL} (hg : g ≠ 0) {M N : Matrix ι ι UL}
    (h : g • M = g • N) : M = N := by
  refine Matrix.ext fun a b => ?_
  have := congrFun (congrFun h a) b
  simp only [Matrix.smul_apply, smul_eq_mul] at this
  exact mul_left_cancel₀ hg this

/-- The specialisation `ℤ[T, T⁻¹] → R`, `T ↦ q`, `T⁻¹ ↦ qi`. -/
noncomputable def spec (q qi : R) (hqi : q * qi = 1) : UL →+* R :=
  eval₂ (Int.castRingHom R) ⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩

theorem spec_uq (q qi : R) (hqi : q * qi = 1) : spec q qi hqi uq = q := by
  simp [spec, eval₂_T]

theorem spec_uqi (q qi : R) (hqi : q * qi = 1) : spec q qi hqi uqi = qi := by
  simp [spec, eval₂_T]

end Universal

/-! ### Divided powers commute with the Jimbo braiding -/

section Commute

/-- Over `ℤ[T, T⁻¹]`: the divided raising power commutes with `T_a`. -/
theorem strandBraid_commute_dpRaise_univ {m : ℕ} (a : Fin m) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (k : ℕ) :
    strandBraid uq uqi a * dpMove i j (kap uq uqi i j) k
      = dpMove i j (kap uq uqi i j) k * strandBraid uq uqi a := by
  have hne : i ≠ j := by intro h; subst h; omega
  have hc : Commute (strandBraid (d := d) uq uqi a) (raiseOp uq uqi i j) :=
    strandBraid_commute_raise uq_mul_uqi a hij
  have hk := (hc.pow_right k).eq
  rw [raiseOp, ← move, move_pow_eq_smul_dpMove i j hne] at hk
  have hwi : kap uq uqi i j i = uqi := by simp [kap, hne]
  have hwj : kap uq uqi i j j = uq := by simp [kap]
  rw [hwi, hwj, mul_smul_comm, smul_mul_assoc] at hk
  exact eq_of_smul_eq_smul (gq_ne_zero k) hk

/-- Over `ℤ[T, T⁻¹]`: the divided lowering power commutes with `T_a`. -/
theorem strandBraid_commute_dpLower_univ {m : ℕ} (a : Fin m) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (k : ℕ) :
    strandBraid uq uqi a * dpMove j i (kap uq uqi i j) k
      = dpMove j i (kap uq uqi i j) k * strandBraid uq uqi a := by
  have hne : j ≠ i := by intro h; subst h; omega
  have hc : Commute (strandBraid (d := d) uq uqi a) (lowerOp uq uqi i j) :=
    strandBraid_commute_lower uq_mul_uqi a hij
  have hk := (hc.pow_right k).eq
  rw [lowerOp, ← move, move_pow_eq_smul_dpMove j i hne] at hk
  have hwi : kap uq uqi i j i = uqi := by simp [kap, hne.symm]
  have hwj : kap uq uqi i j j = uq := by simp [kap]
  rw [hwi, hwj, mul_smul_comm, smul_mul_assoc] at hk
  have hg : gq uq uqi k ≠ 0 := gq_ne_zero_gen _ _ (evalOne_T _) (evalOne_T _) k
  exact eq_of_smul_eq_smul hg hk

variable (q qi : R)

/-- **`E_i^{(k)}` commutes with every Jimbo braiding, over any commutative ring.** -/
theorem strandBraid_commute_dpRaise (hqi : q * qi = 1) {m : ℕ} (a : Fin m) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (k : ℕ) :
    strandBraid q qi a * dpMove i j (kap q qi i j) k
      = dpMove i j (kap q qi i j) k * strandBraid q qi a := by
  have h := congrArg (Matrix.map · (spec q qi hqi)) (strandBraid_commute_dpRaise_univ a hij k)
  simp only [Matrix.map_mul, strandBraid_map, dpMove_map, kap_map, spec_uq, spec_uqi] at h
  exact h

/-- **`F_i^{(k)}` commutes with every Jimbo braiding, over any commutative ring.** -/
theorem strandBraid_commute_dpLower (hqi : q * qi = 1) {m : ℕ} (a : Fin m) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (k : ℕ) :
    strandBraid q qi a * dpMove j i (kap q qi i j) k
      = dpMove j i (kap q qi i j) k * strandBraid q qi a := by
  have h := congrArg (Matrix.map · (spec q qi hqi)) (strandBraid_commute_dpLower_univ a hij k)
  simp only [Matrix.map_mul, strandBraid_map, dpMove_map, kap_map, spec_uq, spec_uqi] at h
  exact h

end Commute

end QOU.SchurWeyl.QSchurDividedPower
