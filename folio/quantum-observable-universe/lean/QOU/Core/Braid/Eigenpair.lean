/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.Braid.StokesBoundary
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.RingTheory.AdjoinRoot

/-!
# The eigenphase of a determinant-one 2×2 block, algebraically

The Transcendental file `nonabelian_stokes_surface_boundary_stokes.lean` writes the eigenvalues
of the figure-eight operator `M = (σ₁ σ₂⁻¹)²` on `V_(2,1)` as `e^{±iθ}` with `2 cos θ = tr M`.
Everything in that statement except the choice of the angle is algebra, and this file proves it
over any commutative ring `R`. It is the spectral-coordinate reading (PRs 11644, 11673): the
eigenvalues are a pair `z, w` with `z + w = tr M` and `z w = det M = 1`, and every power trace
is a Chebyshev value of the trace.

* `Mat2.trace_mul_mul` (Cayley–Hamilton): `tr (N M M) = tr M · tr (N M) − det M · tr N`.
* `Mat2.trace_pow`: if `det M = 1` then `tr (Mⁿ) = Cₙ(tr M)`, where `Cₙ` is the dilated
  Chebyshev (Vieta–Lucas) polynomial `Polynomial.Chebyshev.C`, so `Cₙ(2 cos θ) = 2 cos nθ`.
* `eigenpair_pow_add`: if `z + w = t` and `z w = 1` then `zⁿ + wⁿ = Cₙ(t)`.
* `Mat2.trace_pow_eq_eigenpair`: so `tr (Mⁿ) = zⁿ + wⁿ` for any such pair: `z, w` are the
  eigenvalues in the sense of every power trace.
* `eigenpair_root`: the pair exists, as `z = root` and `w = t − root` in
  `R[z] / (z² − t z + 1)`.
* `figureEightOp_trace_pow`: the figure-eight operator has `tr (Mⁿ) = Cₙ(tr M)`.

The angle itself (`z = e^{iθ}` on the unit circle when `R = ℝ` and `|tr M| ≤ 2`) is the one
archimedean step; it stays in the Transcendental file as `eigenphase_exists`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.StokesSurfaceBoundary

open Polynomial

namespace Mat2

variable {R : Type*} [CommRing R]

/-- The identity block. -/
def one : Mat2 R := { a := 1, b := 0, c := 0, d := 1 }

/-- Powers of a block: `pow M 0 = 1`, `pow M (n + 1) = pow M n · M`. -/
def pow (M : Mat2 R) : ℕ → Mat2 R
  | 0 => one
  | n + 1 => (pow M n).mul M

@[simp] lemma pow_zero (M : Mat2 R) : M.pow 0 = one := rfl
@[simp] lemma pow_succ (M : Mat2 R) (n : ℕ) : M.pow (n + 1) = (M.pow n).mul M := rfl

@[simp] lemma trace_one : (one : Mat2 R).trace = 2 := by
  simp only [one, trace]; norm_num

lemma one_mul (M : Mat2 R) : one.mul M = M := by
  cases M; simp only [one, mul, mk.injEq]; ring_nf; simp

/-- **Cayley–Hamilton on traces.** `tr (N M M) = tr M · tr (N M) − det M · tr N`. -/
theorem trace_mul_mul (N M : Mat2 R) :
    ((N.mul M).mul M).trace = M.trace * (N.mul M).trace - M.det * N.trace := by
  simp only [trace, det, mul]; ring

/-- **Power traces are Chebyshev values of the trace.** For `det M = 1`,
`tr (Mⁿ) = Cₙ(tr M)`. -/
theorem trace_pow (M : Mat2 R) (hdet : M.det = 1) (n : ℕ) :
    (M.pow n).trace = (Chebyshev.C R n).eval M.trace := by
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one => simp [one_mul]
  | more n ih0 ih1 =>
    have h := Chebyshev.C_add_two R (n : ℤ)
    push_cast at ih0 ih1 ⊢
    rw [show (n : ℤ) + 2 = (n : ℤ) + 2 from rfl, h, pow_succ, pow_succ, trace_mul_mul, hdet,
      ← pow_succ, ih1, ih0]
    simp only [eval_sub, eval_mul, eval_X]
    ring

end Mat2

variable {S : Type*} [CommRing S]

/-- **The eigenpair recursion.** If `z + w = t` and `z w = 1`, then `zⁿ + wⁿ = Cₙ(t)`. -/
theorem eigenpair_pow_add {z w t : S} (hsum : z + w = t) (hprod : z * w = 1) (n : ℕ) :
    z ^ n + w ^ n = (Chebyshev.C S n).eval t := by
  induction n using Nat.twoStepInduction with
  | zero => simp; norm_num
  | one => simp [hsum]
  | more n ih0 ih1 =>
    have h := Chebyshev.C_add_two S (n : ℤ)
    push_cast at ih0 ih1 ⊢
    rw [h]
    simp only [eval_sub, eval_mul, eval_X]
    rw [← ih0, ← ih1, ← hsum]
    linear_combination -(z ^ n + w ^ n) * hprod

/-- **The pair `z, w` are the eigenvalues of `M`**, in the sense of every power trace: for
`det M = 1` and any `z + w = tr M`, `z w = 1` in an `R`-algebra, `tr (Mⁿ) = zⁿ + wⁿ`. -/
theorem Mat2.trace_pow_eq_eigenpair {R : Type*} [CommRing R] [Algebra R S] (M : Mat2 R)
    (hdet : M.det = 1) {z w : S} (hsum : z + w = algebraMap R S M.trace) (hprod : z * w = 1)
    (n : ℕ) : algebraMap R S (M.pow n).trace = z ^ n + w ^ n := by
  rw [M.trace_pow hdet, eigenpair_pow_add hsum hprod, ← Chebyshev.map_C (algebraMap R S),
    Polynomial.eval_map, Polynomial.eval₂_at_apply]

/-- **The eigenpair exists.** In `R[z] / (z² − t z + 1)`, `z = root` and `w = t − root` have
`z + w = t` and `z w = 1`. -/
theorem eigenpair_root {R : Type*} [CommRing R] (t : R) :
    let z := AdjoinRoot.root (X ^ 2 - C t * X + 1 : R[X])
    z + (AdjoinRoot.of _ t - z) = AdjoinRoot.of _ t ∧ z * (AdjoinRoot.of _ t - z) = 1 := by
  intro z
  refine ⟨by ring, ?_⟩
  have h := AdjoinRoot.eval₂_root (X ^ 2 - C t * X + 1 : R[X])
  simp only [eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one] at h
  linear_combination -h

/-- **The figure-eight operator's power traces are Chebyshev values of its trace.** -/
theorem figureEightOp_trace_pow {R : Type*} [CommRing R] (σ₁ σ₂ : HoefsmitGen R) (n : ℕ) :
    ((figureEightOp σ₁ σ₂).pow n).trace = (Chebyshev.C R n).eval (figureEightOp σ₁ σ₂).trace :=
  Mat2.trace_pow _ (figureEightOp_det_one σ₁ σ₂) n

end QOU.BraidKnot.StokesSurfaceBoundary
