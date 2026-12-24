import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The cemetery filter: `ker τ` is not closed under continuation, the trace radical is

`conj:cemetery-group-emergence` asserts that once a prefix lies in `ker τ`, every continuation
does too. That needs `ker τ` to be a right ideal, which a trace is not:

* `kernel_not_closed`: in any algebra with `σ² = h σ + 1`, `τ 1 = 1`, `τ σ = z`, the element
  `x = σ − z` has `τ x = 0` but `τ (x σ) = 1 + h z − z²`.

The set the pruning actually needs is the **radical** of the trace form,
`rad τ = {x | ∀ y, τ (x y) = 0}`:

* `rad_mul_right`: it is closed under right multiplication (every continuation), and
* `rad_mul_left`: for a cyclic `τ`, under left multiplication too, so it is a two-sided ideal;
* `rad_sub_ker`: it lies inside `ker τ`, and anything in it has `τ (x w') = 0` for all `w'`.

Ring-first, over any commutative `R` and `R`-algebra `A`. No measured value.
-/

namespace QOU.Braiding.CemeteryTraceRadical

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The radical of the trace form `(x, y) ↦ τ (x y)`. -/
def rad (τ : A →ₗ[R] R) : Set A := {x | ∀ y, τ (x * y) = 0}

theorem rad_sub_ker (τ : A →ₗ[R] R) {x : A} (hx : x ∈ rad τ) : τ x = 0 := by
  simpa using hx 1

/-- Every continuation of a radical element stays in the radical. -/
theorem rad_mul_right (τ : A →ₗ[R] R) {x : A} (hx : x ∈ rad τ) (w : A) : x * w ∈ rad τ :=
  fun y => by rw [mul_assoc]; exact hx (w * y)

/-- So every continuation of a radical element has trace `0`: the corrected kill switch. -/
theorem rad_continuation_trace_zero (τ : A →ₗ[R] R) {x : A} (hx : x ∈ rad τ) (w : A) :
    τ (x * w) = 0 := hx w

/-- For a cyclic trace the radical is also a left ideal. -/
theorem rad_mul_left (τ : A →ₗ[R] R) (hcyc : ∀ a b, τ (a * b) = τ (b * a)) {x : A}
    (hx : x ∈ rad τ) (w : A) : w * x ∈ rad τ := fun y => by
  rw [mul_assoc, hcyc, mul_assoc]; exact hx (y * w)

/-- **`ker τ` is not closed under continuation.** With `σ² = h σ + 1`, `τ 1 = 1`,
`τ σ = z`: the element `σ − z` is in `ker τ`, and its continuation by `σ` has trace
`1 + h z − z²`, which is non-zero for generic `z`. -/
theorem kernel_not_closed (τ : A →ₗ[R] R) (σ : A) (h z : R)
    (hσ : σ * σ = algebraMap R A h * σ + 1) (h1 : τ 1 = 1) (hs : τ σ = z) :
    τ (σ - algebraMap R A z) = 0 ∧
      τ ((σ - algebraMap R A z) * σ) = 1 + h * z - z ^ 2 := by
  have hsm : ∀ r : R, τ (algebraMap R A r) = r := fun r => by
    rw [Algebra.algebraMap_eq_smul_one, LinearMap.map_smul, h1, smul_eq_mul, mul_one]
  have hsm' : ∀ r : R, τ (algebraMap R A r * σ) = r * z := fun r => by
    rw [← Algebra.smul_def, LinearMap.map_smul, hs, smul_eq_mul]
  refine ⟨by rw [map_sub, hs, hsm, sub_self], ?_⟩
  rw [sub_mul, hσ, map_sub, map_add, hsm', h1, hsm']
  ring

end QOU.Braiding.CemeteryTraceRadical
