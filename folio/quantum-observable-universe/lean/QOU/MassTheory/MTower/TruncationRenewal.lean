import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# The `k_λ` cut of the brane tower is a renewal depth

Bean `qou-9f4h`; preregistration `docs/audits/2026-12-07-klambda-renewal-prereg.md`.
Pure algebra over a commutative ring; no measured value, no `q₀`, no `ε`, no limit.

The brane-tower factor cut at depth `k` is `Φ^{[≤k]}(z) = (poch qi z k)⁻¹`, with
`poch qi z k = ∏_{j=1}^{k} (1 − qi^j z)` and `qi = q⁻¹`. The fitted selector `λ ↦ k_λ` chooses
this `k` per Wedderburn block.

* `poch_renewal` (H1): `poch(z, N + k) = poch(z, N) · poch(qiᴺ z, k)`. The depth beyond `N` is
  the same factor at the argument rescaled by `q^{−N}`: the multiplicative form of
  `LocalityRenewal.slot_renewal`.
* `qdiff_iterate` (H2): any `Ψ` with the `q`-difference equation `Ψ z = (1 − qi z) Ψ(qi z)` of
  the infinite product satisfies `Ψ z = poch(z, k) · Ψ(qiᵏ z)` for every `k`. So the
  infinite-depth value is fixed exactly, with no selector. That the infinite product satisfies
  the equation is the one limit step, in
  `QOU/Transcendental/MassTheory/MTower/TruncationRenewal.lean`.
* `cut_eq_iff` (H3): when `poch(z, k)` is a unit, the depth-`k` cut equals the infinite-depth
  value (`poch(z, k) = Ψ z`) iff `Ψ(qiᵏ z) = 1`. A cut is the infinite value divided by its own
  shifted copy; renewal supplies no finite `k`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.TruncationRenewal

open Finset

variable {R : Type*} [CommRing R]

/-- The `q`-Pochhammer factor to depth `k`: `∏_{j=1}^{k} (1 − qi^j z)`. Its inverse is the
brane-tower factor cut at depth `k`. -/
def poch (qi z : R) (k : ℕ) : R := ∏ j ∈ range k, (1 - qi ^ (j + 1) * z)

@[simp] theorem poch_zero (qi z : R) : poch qi z 0 = 1 := by simp [poch]

/-- **H1, exact renewal of the cut.** -/
theorem poch_renewal (qi z : R) (N k : ℕ) :
    poch qi z (N + k) = poch qi z N * poch qi (qi ^ N * z) k := by
  unfold poch
  rw [prod_range_add]
  congr 1
  refine prod_congr rfl fun j _ => ?_
  rw [show N + j + 1 = N + (j + 1) by ring, pow_add]
  ring

/-- The one-step case. -/
theorem poch_succ_left (qi z : R) (k : ℕ) :
    poch qi z (k + 1) = (1 - qi * z) * poch qi (qi * z) k := by
  rw [add_comm, poch_renewal]
  simp [poch]

/-- **H2, the infinite-depth value, exactly.** Iterating the `q`-difference equation. -/
theorem qdiff_iterate (qi : R) (Ψ : R → R) (hΨ : ∀ z, Ψ z = (1 - qi * z) * Ψ (qi * z))
    (z : R) (k : ℕ) : Ψ z = poch qi z k * Ψ (qi ^ k * z) := by
  induction k generalizing z with
  | zero => simp
  | succ k ih =>
    have e : qi * (qi ^ k * z) = qi ^ (k + 1) * z := by ring
    have p1 : poch qi (qi ^ k * z) 1 = 1 - qi * (qi ^ k * z) := by simp [poch]
    rw [ih z, hΨ (qi ^ k * z), poch_renewal qi z k 1, p1, e]
    ring

/-- **H3, a finite cut reproduces the infinite value only at a fixed point.** -/
theorem cut_eq_iff (qi : R) (Ψ : R → R) (hΨ : ∀ z, Ψ z = (1 - qi * z) * Ψ (qi * z))
    (z : R) (k : ℕ) (hu : IsUnit (poch qi z k)) :
    poch qi z k = Ψ z ↔ Ψ (qi ^ k * z) = 1 := by
  rw [qdiff_iterate qi Ψ hΨ z k]
  constructor
  · intro h
    exact hu.mul_left_cancel ((mul_one _).trans h).symm
  · intro h
    rw [h, mul_one]

end QOU.MassTheory.MTower.TruncationRenewal
