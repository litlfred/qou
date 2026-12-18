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
plus one counit-traceless neutral direction `diag(qi, -q)`. No knot is assumed. Ring-first, no division, no `sorry`; elements of `End(V)` are written by
their four entries (`E2`), so no matrix type is used (strangler ratchet).
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsFrobeniusNakayama

variable {R : Type*} [CommRing R]

/-- An element of `End(V)`, `rank V = 2`, by its entries: `a` (charge 0), `b` (charge `+1`),
    `c` (charge `-1`), `e` (charge 0). -/
@[ext] structure E2 (R : Type*) where
  a : R
  b : R
  c : R
  e : R

namespace E2

/-- Composition in `End(V)`. -/
def mul (x y : E2 R) : E2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.e, x.c * y.a + x.e * y.c, x.c * y.b + x.e * y.e⟩

/-- The identity (the cup, the Frobenius unit). -/
def one : E2 R := ⟨1, 0, 0, 1⟩

/-- A diagonal element. -/
def diag (u v : R) : E2 R := ⟨u, 0, 0, v⟩

end E2

open E2

/-- The quantum trace (counit, the cap), `τ(x) = tr(K x)` with `K = diag(q, qi)`. -/
def tau (q qi : R) (x : E2 R) : R := q * x.a + qi * x.e

/-- The Nakayama automorphism `ν(y) = K⁻¹ y K`, `K = diag(q, qi)`, `K⁻¹ = diag(qi, q)`. -/
def nu (q qi : R) (y : E2 R) : E2 R :=
  E2.mul (E2.mul (E2.diag qi q) y) (E2.diag q qi)

/-- F1: the Frobenius form is twisted by `ν`. -/
theorem frobenius_twisted (q qi : R) (hq : q * qi = 1) (x y : E2 R) :
    tau q qi (E2.mul x y) = tau q qi (E2.mul (nu q qi y) x) := by
  simp only [tau, nu, E2.mul, E2.diag]
  linear_combination (-(q * x.a * y.a) - qi * x.e * y.e - q * x.b * y.c
    - qi * x.c * y.b) * hq

/-- F2: on the charge-`+1` entry, `ν` multiplies by `qi²`. -/
theorem nakayama_01 (q qi : R) (y : E2 R) : (nu q qi y).b = qi ^ 2 * y.b := by
  simp only [nu, E2.mul, E2.diag]; ring

/-- F2: on the charge-`-1` entry, `ν` multiplies by `q²`. -/
theorem nakayama_10 (q qi : R) (y : E2 R) : (nu q qi y).c = q ^ 2 * y.c := by
  simp only [nu, E2.mul, E2.diag]; ring

/-- F2: on the charge-`0` (diagonal) entries, `ν` is the identity. -/
theorem nakayama_00 (q qi : R) (hq : q * qi = 1) (y : E2 R) : (nu q qi y).a = y.a := by
  simp only [nu, E2.mul, E2.diag]; linear_combination y.a * hq

theorem nakayama_11 (q qi : R) (hq : q * qi = 1) (y : E2 R) : (nu q qi y).e = y.e := by
  simp only [nu, E2.mul, E2.diag]; linear_combination y.e * hq

/-- F3: for `q⁴ ≠ 1`, `ν` fixes `y` iff `y` is diagonal. -/
theorem nakayama_fixed_iff [IsDomain R] (q qi : R) (hq : q * qi = 1) (hgen : q ^ 4 ≠ 1)
    (y : E2 R) : nu q qi y = y ↔ y.b = 0 ∧ y.c = 0 := by
  have e01 := nakayama_01 q qi y
  have e10 := nakayama_10 q qi y
  have hq2 : q ^ 2 ≠ 1 := fun h => hgen (by rw [show q ^ 4 = (q ^ 2) ^ 2 by ring, h, one_pow])
  have hqi2 : qi ^ 2 ≠ 1 := fun h => hq2 (by
    calc q ^ 2 = q ^ 2 * (qi ^ 2) := by rw [h, mul_one]
      _ = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq, one_pow])
  constructor
  · intro h
    have h01 : (nu q qi y).b = y.b := by rw [h]
    have h10 : (nu q qi y).c = y.c := by rw [h]
    rw [e01] at h01; rw [e10] at h10
    refine ⟨?_, ?_⟩
    · have : (qi ^ 2 - 1) * y.b = 0 := by linear_combination h01
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hqi2)
    · have : (q ^ 2 - 1) * y.c = 0 := by linear_combination h10
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hq2)
  · rintro ⟨h01, h10⟩
    ext
    · exact nakayama_00 q qi hq y
    · rw [e01, h01, mul_zero]
    · rw [e10, h10, mul_zero]
    · exact nakayama_11 q qi hq y

/-- F4: the unit is `ν`-fixed. -/
theorem nakayama_one (q qi : R) (hq : q * qi = 1) : nu q qi E2.one = E2.one := by
  ext
  · exact nakayama_00 q qi hq _
  · rw [nakayama_01]; simp [E2.one]
  · rw [nakayama_10]; simp [E2.one]
  · exact nakayama_11 q qi hq _

/-- F4: the counit is `ν`-invariant. -/
theorem counit_nakayama (q qi : R) (hq : q * qi = 1) (y : E2 R) :
    tau q qi (nu q qi y) = tau q qi y := by
  simp only [tau, nu, E2.mul, E2.diag]
  linear_combination (q * y.a + qi * y.e) * hq

/-! ### The charge-0 part splits as unit plus a traceless direction -/

/-- The counit on the unit is the loop value `[2] = q + qi`. -/
theorem counit_one (q qi : R) : tau q qi E2.one = q + qi := by
  simp [tau, E2.one]

/-- The neutral adjoint direction `diag(qi, -q)` is counit-traceless. -/
theorem counit_neutral (q qi : R) : tau q qi (E2.diag qi (-q)) = 0 := by
  simp only [tau, E2.diag]; ring

/-- Every diagonal element is a combination of the unit and the neutral direction:
    `[2] · diag(a, b) = (q a + qi b) · 1 + (a - b) · diag(qi, -q)`, entrywise. -/
theorem diag_split (q qi : R) (u v : R) :
    (q + qi) * u = (q * u + qi * v) * 1 + (u - v) * qi ∧
    (q + qi) * v = (q * u + qi * v) * 1 + (u - v) * (-q) := by
  constructor <;> ring

end QOU.StandardModel.HiggsFrobeniusNakayama
