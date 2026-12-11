import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# `QOU.Nuclear.SpinIsospinEdgeChannelSplit` — the like and pn edge classes split by spin–isospin channel

Bean `qou-8d6i`.  Owner card 2026-12-11 (verbatim): *"Derive spin–isospin channel split in Lean
(Recommended)"*.

## Setting

A nucleon pair carries a spin pair (`Fin 2 × Fin 2`) and an isospin pair.  Write `s` for the spin
exchange and `t` for the isospin exchange.  At contact the pair is in a spatially even state, so Pauli
antisymmetry puts it on the `st = −1` sector.  The two even channels are `(S, T) = (1, 0)` (`s = +1`,
`t = −1`) and `(0, 1)` (`s = −1`, `t = +1`), with strengths `V₁₀` and `V₀₁`.  Cleared of the `1/4` in
the projectors, the contact force is

    force4 = V₁₀ (1 + s)(1 − t) + V₀₁ (1 − s)(1 + t)          (four times the force).

## What is proved (commutative ring, no division)

* `force4_eq_su4_plus_split` (any `R`-algebra): `force4 = Σ·(1 − st) + Δ·(s − t)` with
  `Σ = V₁₀ + V₀₁` and `Δ = V₁₀ − V₀₁`.  The `Σ` part is the spin–isospin exchange `st`, whose pair sum
  gives the SU(4) Casimir (Wigner 1937).  The `Δ` part is spin exchange minus isospin exchange, whose
  pair sums give `S(S+1) − T(T+1)`.
* Edge classes, as explicit matrices.  A **pn** edge has isospin space `{pn, np}` with `t` the swap.
  A **like** edge (`pp` or `nn`) has a one-dimensional isospin space with `t = 1`.
  - `trace_force4_pn = 12 V₁₀ + 4 V₀₁` and `trace_phys_pn = 8`: four physical states, three triplet-even
    and one singlet-even;
  - `trace_force4_like = 4 V₀₁` and `trace_phys_like = 2`: one physical state, singlet-even.
* `channel_split`: if each edge weight is the mean of the force over its physical states, in cleared
  form `2 · tr(1 − st) · w = tr(force4)`, then
  `4 V₀₁ = 4 w_like`, `12 V₁₀ = 16 w_pn − 4 w_like`, and
  `12 Σ = 16 w_pn + 8 w_like` and `12 Δ = 16 (w_pn − w_like)`.

So the two edge classes determine both channel strengths, and with them the SU(4) coefficient `Σ`
and the spin–isospin split `Δ`.

## Readings (stated, not proved)

The edge weight is read as the **unpolarised mean over the physical contact states** of the edge
class.  The like class is read as pure isospin-symmetric (`t = 1`).  These are the readings under
which the bond network's two weights are pair potentials.  No measured value enters.

Refs: [wigner1937].
-/

namespace QOU.Nuclear.SpinIsospinEdgeChannelSplit

open Matrix
open scoped Kronecker

section Algebra

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Four times the even-channel contact force: `V₁₀ (1 + s)(1 − t) + V₀₁ (1 − s)(1 + t)`. -/
def force4 (V10 V01 : R) (s t : A) : A :=
  V10 • ((1 + s) * (1 - t)) + V01 • ((1 - s) * (1 + t))

/-- **SU(4) part plus spin–isospin split.**  `force4 = (V₁₀ + V₀₁)(1 − st) + (V₁₀ − V₀₁)(s − t)`. -/
theorem force4_eq_su4_plus_split (V10 V01 : R) (s t : A) :
    force4 V10 V01 s t = (V10 + V01) • (1 - s * t) + (V10 - V01) • (s - t) := by
  unfold force4
  simp only [mul_add, add_mul, mul_sub, sub_mul, one_mul, mul_one, add_smul, sub_smul,
    smul_add, smul_sub]
  abel

end Algebra

section Matrices

variable {R : Type*} [CommRing R]

/-- The spin exchange on a spin pair: `(a, b) ↦ (b, a)`. -/
def spinSwap : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  Matrix.of fun i j => if i = j.swap then 1 else 0

/-- The isospin exchange on a pn edge, basis `{pn, np}`. -/
def isoSwap : Matrix (Fin 2) (Fin 2) R :=
  Matrix.of fun i j => if i = j then 0 else 1

theorem trace_spinSwap : (spinSwap : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R).trace = 2 := by
  simp only [Matrix.trace, Matrix.diag, Fintype.sum_prod_type, Fin.sum_univ_two, spinSwap,
    Matrix.of_apply, Prod.swap_prod_mk, Prod.mk.injEq]
  norm_num

theorem trace_isoSwap : (isoSwap : Matrix (Fin 2) (Fin 2) R).trace = 0 := by
  rw [Matrix.trace]
  simp [isoSwap]

/-- Spin exchange on a pn edge. -/
def sPn : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R :=
  spinSwap ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) R)

/-- Isospin exchange on a pn edge. -/
def tPn : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R :=
  (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) ⊗ₖ isoSwap

/-- Spin exchange on a like edge (one isospin state). -/
def sLike : Matrix ((Fin 2 × Fin 2) × Unit) ((Fin 2 × Fin 2) × Unit) R :=
  spinSwap ⊗ₖ (1 : Matrix Unit Unit R)

/-- Isospin exchange on a like edge: the identity (`pp` and `nn` are isospin-symmetric). -/
def tLike : Matrix ((Fin 2 × Fin 2) × Unit) ((Fin 2 × Fin 2) × Unit) R := 1

theorem sPn_mul_tPn :
    (sPn : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R) * tPn
      = spinSwap ⊗ₖ isoSwap := by
  rw [sPn, tPn, ← mul_kronecker_mul, mul_one, one_mul]

theorem trace_sPn : (sPn : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R).trace = 4 := by
  rw [sPn, trace_kronecker, trace_spinSwap, trace_one]
  simp; norm_num

theorem trace_tPn : (tPn : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R).trace = 0 := by
  rw [tPn, trace_kronecker, trace_isoSwap, mul_zero]

theorem trace_sPn_tPn :
    ((sPn : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R) * tPn).trace = 0 := by
  rw [sPn_mul_tPn, trace_kronecker, trace_isoSwap, mul_zero]

theorem trace_one_pn :
    (1 : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R).trace = 8 := by
  rw [trace_one]; simp

theorem trace_sLike : (sLike : Matrix ((Fin 2 × Fin 2) × Unit) ((Fin 2 × Fin 2) × Unit) R).trace = 2 := by
  rw [sLike, trace_kronecker, trace_spinSwap, trace_one]; simp

theorem trace_one_like :
    (1 : Matrix ((Fin 2 × Fin 2) × Unit) ((Fin 2 × Fin 2) × Unit) R).trace = 4 := by
  rw [trace_one]; simp

/-- **pn edge, force.**  `tr(force4) = 12 V₁₀ + 4 V₀₁`: the four physical states are three
triplet-even and one singlet-even. -/
theorem trace_force4_pn (V10 V01 : R) : (force4 V10 V01 sPn tPn).trace = 12 * V10 + 4 * V01 := by
  rw [force4_eq_su4_plus_split]
  simp only [trace_add, trace_smul, trace_sub, trace_one_pn, trace_sPn_tPn, trace_sPn, trace_tPn,
    smul_eq_mul]
  ring

/-- **pn edge, physical states.**  `tr(1 − st) = 8`, twice the four physical states. -/
theorem trace_phys_pn :
    ((1 : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R) - sPn * tPn).trace = 8 := by
  rw [trace_sub, trace_one_pn, trace_sPn_tPn, sub_zero]

/-- **Like edge, force.**  `tr(force4) = 4 V₀₁`: the one physical state is singlet-even. -/
theorem trace_force4_like (V10 V01 : R) :
    (force4 V10 V01 sLike tLike).trace = 4 * V01 := by
  rw [force4_eq_su4_plus_split]
  simp only [tLike, mul_one, trace_add, trace_smul, trace_sub, trace_one_like, trace_sLike,
    smul_eq_mul]
  ring

/-- **Like edge, physical states.**  `tr(1 − st) = 2`, twice the one physical state. -/
theorem trace_phys_like :
    ((1 : Matrix ((Fin 2 × Fin 2) × Unit) ((Fin 2 × Fin 2) × Unit) R) - sLike * tLike).trace = 2 := by
  rw [tLike, mul_one, trace_sub, trace_one_like, trace_sLike]; norm_num

/-- **The channel split.**  If each edge weight is the mean of the contact force over its physical
states (cleared: `2 · tr(1 − st) · w = tr(force4)`), the like and pn weights determine both channel
strengths, the SU(4) strength `Σ = V₁₀ + V₀₁` and the split `Δ = V₁₀ − V₀₁`. -/
theorem channel_split (V10 V01 wLike wPn : R)
    (hLike : 2 * ((1 : Matrix ((Fin 2 × Fin 2) × Unit) ((Fin 2 × Fin 2) × Unit) R)
        - sLike * tLike).trace * wLike = (force4 V10 V01 sLike tLike).trace)
    (hPn : 2 * ((1 : Matrix ((Fin 2 × Fin 2) × Fin 2) ((Fin 2 × Fin 2) × Fin 2) R)
        - sPn * tPn).trace * wPn = (force4 V10 V01 sPn tPn).trace) :
    4 * V01 = 4 * wLike ∧
    12 * V10 = 16 * wPn - 4 * wLike ∧
    12 * (V10 + V01) = 16 * wPn + 8 * wLike ∧
    12 * (V10 - V01) = 16 * (wPn - wLike) := by
  rw [trace_phys_like, trace_force4_like] at hLike
  rw [trace_phys_pn, trace_force4_pn] at hPn
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination -hLike
  · linear_combination -hPn + hLike
  · linear_combination -hPn - 2 * hLike
  · linear_combination -hPn + 4 * hLike

end Matrices

end QOU.Nuclear.SpinIsospinEdgeChannelSplit
