import BraidKnotOctonion.KummerObstruction
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.LinearMap.Basic

/-!
# The trace obstruction of a tower of braidings and the Kummer obstruction (C-5a)

A tower of algebras `H 0 → H 1 → …` over a commutative ring `K` has embeddings `ℓ n` and traces
`tr n` with `tr (n + 1) ∘ ℓ n = tr n`. For elements `Rm n : H n` the trace obstruction is
`κ n = tr (n + 1) (Rm (n + 1) - ℓ n (Rm n))`. The Kummer obstruction of Bring's surface at level
`n` is `-6 mod n`, which vanishes exactly when `n ∣ 6`. Relation C-5a asked whether the two agree.

* `not_kummer_of_natural`: if each `Rm (n + 1)` is the image of `Rm n`, as for a braiding given by
  one word in the generators at every level, then `κ` vanishes at every level. The Kummer
  obstruction does not, so the two do not have the same zeros.
* `exists_trace_obstruction`: with no such condition `κ` can be any sequence. So agreement is a
  condition on the choice of the elements `Rm n`, and carries no information on the tower.

Both hold over every commutative ring `K`.
-/

namespace QOU.KummerObstruction

variable {K : Type*} [CommRing K] {H : ℕ → Type*} [∀ n, Ring (H n)] [∀ n, Algebra K (H n)]

/-- The trace obstruction at level `n`. -/
def traceObstruction (ℓ : ∀ n, H n →ₐ[K] H (n + 1)) (tr : ∀ n, H n →ₗ[K] K) (Rm : ∀ n, H n)
    (n : ℕ) : K := tr (n + 1) (Rm (n + 1) - ℓ n (Rm n))

/-- A braiding that is the same at every level has no trace obstruction. -/
theorem traceObstruction_eq_zero_of_natural (ℓ : ∀ n, H n →ₐ[K] H (n + 1))
    (tr : ∀ n, H n →ₗ[K] K) (Rm : ∀ n, H n) (h : ∀ n, Rm (n + 1) = ℓ n (Rm n)) (n : ℕ) :
    traceObstruction ℓ tr Rm n = 0 := by
  rw [traceObstruction, h, sub_self, map_zero]

/-- **For a braiding that is the same at every level, the trace obstruction does not have the
zeros of the Kummer obstruction of Bring's surface.** -/
theorem not_kummer_of_natural (ℓ : ∀ n, H n →ₐ[K] H (n + 1)) (tr : ∀ n, H n →ₗ[K] K)
    (Rm : ∀ n, H n) (h : ∀ n, Rm (n + 1) = ℓ n (Rm n)) :
    ¬ ∀ n, 1 ≤ n → (traceObstruction ℓ tr Rm n = 0 ↔ kummerObstruction (-6) n = 0) := by
  intro H'
  have h4 := (H' 4 (by decide)).1 (traceObstruction_eq_zero_of_natural ℓ tr Rm h 4)
  rw [bring_kummerObstruction_eq_zero_iff] at h4
  exact absurd h4 (by decide)

/-- **Without a compatibility condition every sequence is a trace obstruction.** -/
theorem exists_trace_obstruction (ℓ : ∀ n, H n →ₐ[K] H (n + 1)) (tr : ∀ n, H n →ₗ[K] K)
    (htr : ∀ n, tr n 1 = 1) (c : ℕ → K) :
    ∃ Rm : ∀ n, H n, ∀ n, traceObstruction ℓ tr Rm n = c n := by
  refine ⟨fun n => (∑ i ∈ Finset.range n, c i) • 1, fun n => ?_⟩
  rw [traceObstruction, map_smul, map_one, ← sub_smul, Finset.sum_range_succ, add_sub_cancel_left,
    map_smul, htr, smul_eq_mul, mul_one]

end QOU.KummerObstruction
