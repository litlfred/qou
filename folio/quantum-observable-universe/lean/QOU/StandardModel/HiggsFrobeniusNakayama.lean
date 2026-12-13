import Mathlib.Tactic

/-!
# Higgs field versus boson through Frobenius duality (rank-2 model)

Preregistered in `docs/audits/2026-12-13-higgs-braided-properties.md` (tests F1–F4).

`V ⊗ V* ≅ End(V)` is a Frobenius algebra: unit = cup (coevaluation), counit = cap (quantum
trace `τ(x) = tr(K x)`), multiplication = the middle cap (Kock 2004, ch. 2). With the pivotal
element `K = diag(q, qi)`, `q * qi = 1`, the Frobenius form is twisted by the Nakayama
automorphism `ν(y) = K⁻¹ y K`.

* `frobenius_twisted` (F1): `τ(x y) = τ(ν(y) x)`.
* `nakayama_01`, `nakayama_10`, `nakayama_00`, `nakayama_11` (F2): `ν` scales the charge
  `+1, -1, 0` entries by `qi², q², 1`, the weights of the Goldstone pieces.
* `nakayama_fixed_iff` (F3): for `q⁴ ≠ 1`, `ν(y) = y` iff `y` is diagonal (charge `0`).
* `nakayama_one`, `counit_nakayama` (F4): unit and counit are `ν`-invariant.

Reading (not a ruling): the Higgs field is the Frobenius structure (unit and counit), which
`ν` fixes; a boson is an excitation in the algebra, and only its charge-0 part is `ν`-fixed.
`counit_one`, `counit_neutral`, `diag_split`: the charge-0 part is the unit (counit value `[2]`)
plus one counit-traceless neutral direction `diag(qi, -q)`. No knot is assumed. Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsFrobeniusNakayama

open Matrix

variable {R : Type*} [CommRing R]

/-- The pivotal element `K = diag(q, qi)`. -/
def K (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, qi]

/-- The quantum trace (counit, the cap). -/
def tau (q qi : R) (x : Matrix (Fin 2) (Fin 2) R) : R := trace (K q qi * x)

/-- The Nakayama automorphism `ν(y) = K⁻¹ y K`, with `K⁻¹ = diag(qi, q)`. -/
def nu (q qi : R) (y : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  K qi q * y * K q qi

/-- F1: the Frobenius form is twisted by `ν`. -/
theorem frobenius_twisted (q qi : R) (hq : q * qi = 1) (x y : Matrix (Fin 2) (Fin 2) R) :
    tau q qi (x * y) = tau q qi (nu q qi y * x) := by
  simp only [tau, nu, K, trace, diag, Fin.sum_univ_two, mul_apply, of_apply, cons_val',
    cons_val_zero, cons_val_one, empty_val', cons_val_fin_one]
  linear_combination (-(q * x 0 0 * y 0 0) - qi * x 1 1 * y 1 1 - q * x 0 1 * y 1 0
    - qi * x 1 0 * y 0 1) * hq

/-- F2: on the charge-`+1` entry, `ν` multiplies by `qi²`. -/
theorem nakayama_01 (q qi : R) (y : Matrix (Fin 2) (Fin 2) R) :
    (nu q qi y) 0 1 = qi ^ 2 * y 0 1 := by
  simp only [nu, K, mul_apply, Fin.sum_univ_two, of_apply, cons_val', cons_val_zero,
    cons_val_one, empty_val', cons_val_fin_one, one_apply]; ring

/-- F2: on the charge-`-1` entry, `ν` multiplies by `q²`. -/
theorem nakayama_10 (q qi : R) (y : Matrix (Fin 2) (Fin 2) R) :
    (nu q qi y) 1 0 = q ^ 2 * y 1 0 := by
  simp only [nu, K, mul_apply, Fin.sum_univ_two, of_apply, cons_val', cons_val_zero,
    cons_val_one, empty_val', cons_val_fin_one, one_apply]; ring

/-- F2: on the charge-`0` (diagonal) entries, `ν` is the identity. -/
theorem nakayama_00 (q qi : R) (hq : q * qi = 1) (y : Matrix (Fin 2) (Fin 2) R) :
    (nu q qi y) 0 0 = y 0 0 := by
  simp only [nu, K, mul_apply, Fin.sum_univ_two, of_apply, cons_val', cons_val_zero,
    cons_val_one, empty_val', cons_val_fin_one, one_apply]; linear_combination y 0 0 * hq

theorem nakayama_11 (q qi : R) (hq : q * qi = 1) (y : Matrix (Fin 2) (Fin 2) R) :
    (nu q qi y) 1 1 = y 1 1 := by
  simp only [nu, K, mul_apply, Fin.sum_univ_two, of_apply, cons_val', cons_val_zero,
    cons_val_one, empty_val', cons_val_fin_one, one_apply]; linear_combination y 1 1 * hq

/-- F3: for `q⁴ ≠ 1`, `ν` fixes `y` iff `y` is diagonal. -/
theorem nakayama_fixed_iff [IsDomain R] (q qi : R) (hq : q * qi = 1) (hgen : q ^ 4 ≠ 1)
    (y : Matrix (Fin 2) (Fin 2) R) : nu q qi y = y ↔ y 0 1 = 0 ∧ y 1 0 = 0 := by
  have e01 := nakayama_01 q qi y
  have e10 := nakayama_10 q qi y
  have e00 := nakayama_00 q qi hq y
  have e11 := nakayama_11 q qi hq y
  have hq2 : q ^ 2 ≠ 1 := fun h => hgen (by rw [show q ^ 4 = (q ^ 2) ^ 2 by ring, h, one_pow])
  have hqi2 : qi ^ 2 ≠ 1 := fun h => hq2 (by
    calc q ^ 2 = q ^ 2 * (qi ^ 2) := by rw [h, mul_one]
      _ = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq, one_pow])
  constructor
  · intro h
    have h01 := congrFun (congrFun h 0) 1
    have h10 := congrFun (congrFun h 1) 0
    rw [e01] at h01; rw [e10] at h10
    refine ⟨?_, ?_⟩
    · have : (qi ^ 2 - 1) * y 0 1 = 0 := by linear_combination h01
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hqi2)
    · have : (q ^ 2 - 1) * y 1 0 = 0 := by linear_combination h10
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hq2)
  · rintro ⟨h01, h10⟩
    ext i j; fin_cases i <;> fin_cases j
    · exact e00
    · simp only [Fin.zero_eta, Fin.mk_one]; rw [e01, h01, mul_zero]
    · simp only [Fin.zero_eta, Fin.mk_one]; rw [e10, h10, mul_zero]
    · exact e11

/-- F4: the unit is `ν`-fixed. -/
theorem nakayama_one (q qi : R) (hq : q * qi = 1) : nu q qi 1 = 1 := by
  ext i j; fin_cases i <;> fin_cases j
  · exact nakayama_00 q qi hq 1
  · simp only [Fin.zero_eta, Fin.mk_one]; rw [nakayama_01]; simp
  · simp only [Fin.zero_eta, Fin.mk_one]; rw [nakayama_10]; simp
  · exact nakayama_11 q qi hq 1

/-- F4: the counit is `ν`-invariant. -/
theorem counit_nakayama (q qi : R) (hq : q * qi = 1) (y : Matrix (Fin 2) (Fin 2) R) :
    tau q qi (nu q qi y) = tau q qi y := by
  simp only [tau, nu, K, trace, diag, Fin.sum_univ_two, mul_apply, of_apply, cons_val',
    cons_val_zero, cons_val_one, empty_val', cons_val_fin_one]
  linear_combination (q * y 0 0 + qi * y 1 1) * hq

/-! ### The charge-0 part splits as unit plus a traceless direction -/

/-- The counit on the unit is the loop value `[2] = q + qi`. -/
theorem counit_one (q qi : R) : tau q qi 1 = q + qi := by
  simp [tau, K, trace, Fin.sum_univ_two]

/-- The neutral adjoint direction `diag(qi, -q)` is counit-traceless. -/
theorem counit_neutral (q qi : R) : tau q qi !![qi, 0; 0, -q] = 0 := by
  simp [tau, K, trace, Fin.sum_univ_two, mul_apply]; ring

/-- Every diagonal matrix is a combination of the unit and the neutral direction, when `[2]`
    is invertible: `[2] • diag(a, b) = (q a + qi b) • 1 + (a - b) • diag(qi, -q)`. -/
theorem diag_split (q qi : R) (a b : R) :
    (q + qi) • !![a, 0; 0, b] = (q * a + qi * b) • (1 : Matrix (Fin 2) (Fin 2) R)
      + (a - b) • !![qi, 0; 0, -q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring

end QOU.StandardModel.HiggsFrobeniusNakayama
