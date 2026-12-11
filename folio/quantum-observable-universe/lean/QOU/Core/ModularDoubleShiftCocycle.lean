/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring

/-!
# Modular-double index-shift cocycle: the finite part, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.QCalculus.ModularDoubleShiftCocycle`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old
name and namespace; the transcendental module imports this one and keeps the infinite-product
(`tprod`) shift.

* `oddShiftFactor q w k = 1 + q^{2k+1} w`, `evenShiftFactor q w k = 1 + q^{2k} w`;
  `evenShiftFactor_zero`, `evenShiftFactor_succ`.
* `finProd_evenShiftFactor_succ`: at every truncation cut `N`,
  `∏_{k < N + 1} (1 + q^{2k} w) = (1 + w) * ∏_{k < N} (1 + q^{2k+1} (q w))`.
* `oddShiftFactor_inv_mul`, `finProd_oddShiftFactor_shift`: the same with `q : Rˣ` and the
  argument shifted by `q⁻¹`.

No `sorry`, no axiom, no empirical input.

-- Ref: [faddeev1995] L. D. Faddeev, Lett. Math. Phys. 34 (1995) 249.
-/

namespace QOU.MathlibExt.ModularDoubleShiftCocycle

section CommRingCocycle

variable {R : Type*} [CommRing R]

/-- Odd-exponent multiplicative shift factor `1 + q^{2k+1} w` over `[CommRing R]`. -/
def oddShiftFactor (q w : R) (k : ℕ) : R :=
  1 + q ^ (2 * k + 1) * w

/-- Even-exponent multiplicative shift factor `1 + q^{2k} w` over `[CommRing R]`. -/
def evenShiftFactor (q w : R) (k : ℕ) : R :=
  1 + q ^ (2 * k) * w

@[simp]
theorem evenShiftFactor_zero (q w : R) :
    evenShiftFactor q w 0 = 1 + w := by
  unfold evenShiftFactor
  ring

theorem evenShiftFactor_succ (q w : R) (k : ℕ) :
    evenShiftFactor q w (k + 1) = oddShiftFactor q (q * w) k := by
  unfold evenShiftFactor oddShiftFactor
  ring

/-- **Division-Free Finite Shift Cocycle (`[CommRing R]`, Formal `AdicCut` Truncation):**
At every finite truncation cut `N : ℕ`,
`∏_{k < N + 1} (1 + q^{2k} w) = (1 + w) * ∏_{k < N} (1 + q^{2k+1} (q w))`. -/
theorem finProd_evenShiftFactor_succ (q w : R) (N : ℕ) :
    (∏ k ∈ Finset.range (N + 1), evenShiftFactor q w k) =
      (1 + w) * ∏ k ∈ Finset.range N, oddShiftFactor q (q * w) k := by
  rw [Finset.prod_range_succ', evenShiftFactor_zero, mul_comm]
  congr 1
  exact Finset.prod_congr rfl fun k _ => evenShiftFactor_succ q w k

end CommRingCocycle

section UnitCocycle

variable {R : Type*} [CommRing R]

theorem oddShiftFactor_inv_mul (q : Rˣ) (w : R) (k : ℕ) :
    oddShiftFactor (q : R) ((↑q⁻¹ : R) * w) k = evenShiftFactor (q : R) w k := by
  unfold oddShiftFactor evenShiftFactor
  rw [pow_succ, mul_assoc, Units.mul_inv_cancel_left]

/-- **Multiplicative Finite Shift Cocycle (`[CommRing R]`, `q : Rˣ`):**
`∏_{k < N + 1} (1 + q^{2k+1} (q⁻¹ w)) = (1 + w) * ∏_{k < N} (1 + q^{2k+1} (q w))`. -/
theorem finProd_oddShiftFactor_shift (q : Rˣ) (w : R) (N : ℕ) :
    (∏ k ∈ Finset.range (N + 1), oddShiftFactor (q : R) ((↑q⁻¹ : R) * w) k) =
      (1 + w) * ∏ k ∈ Finset.range N, oddShiftFactor (q : R) ((q : R) * w) k := by
  have hcongr : ∀ k ∈ Finset.range (N + 1),
      oddShiftFactor (q : R) ((↑q⁻¹ : R) * w) k = evenShiftFactor (q : R) w k :=
    fun k _ => oddShiftFactor_inv_mul q w k
  rw [Finset.prod_congr rfl hcongr, finProd_evenShiftFactor_succ]

end UnitCocycle

end QOU.MathlibExt.ModularDoubleShiftCocycle
