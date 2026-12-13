import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import MathlibExt.PivotalDuality

/-!
# QOU.MassTheory.MTower.MixedCableCovariance

**When a mixed-shape cable glues multiplicatively** (2026-12-13).

Two pieces glued along a cable whose object is a sum of simple channels `i ∈ ι`, with cable weights
`w i`, give the glued trace `∑ w i * a i * b i`, where `a i`, `b i` are the pieces' traces in channel
`i`. The pieces alone give `∑ w i * a i` and `∑ w i * b i`. Extensivity on the glued pair asks for

  `(∑ w) * (∑ w a b) = (∑ w a) * (∑ w b)`

(the unnormalised form of `τ(glued) = τ(A) τ(B)`).

* `two_mul_defect_eq` (any commutative ring): twice the defect is the weighted covariance
  `∑ i j, w i w j (a i − a j)(b i − b j)` (the Lagrange / Chebyshev identity).
* `glued_mul_of_const`: if one piece is constant across the channels the gluing is multiplicative.
  A simple cable (one channel) is the case `ι = Unit`.
* `two_channel_counterexample` (over `ℤ`): two channels, `a = b = (1, 0)`, equal weights: the gluing
  is not multiplicative, so mixed-cable additivity is not a consequence of the trace.
* `glued_ge_of_similarly_ordered` (ordered ring): with nonnegative weights and similarly ordered
  profiles, `(∑ w)(∑ w a b) ≥ (∑ w a)(∑ w b)` (Chebyshev's sum inequality), so the log cost is
  superadditive across such a cable, never subadditive.

* `cat_two_mul_defect_eq`, `cat_glued_mul_of_const`: the same statements in any preadditive
  monoidal category, with weights and channel values the closed diagrams `End (𝟙_ C)` (the
  categorical dimensions of the channels and the pieces' closed values in each channel). No braiding
  is needed: the scalars commute by Eckmann–Hilton (`MathlibExt.endUnitCommRing`), so the statement
  holds in every braided monoidal category a fortiori.

Literature: Chebyshev's sum inequality (Hardy–Littlewood–Pólya, *Inequalities*, §2.17); the
identity is Lagrange's. No `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

open Finset

namespace QOU.MTower.MixedCableCovariance

section Ring

variable {R : Type*} [CommRing R] {ι : Type*} (s : Finset ι) (w a b : ι → R)

/-- The gluing defect: zero exactly when the glued trace is multiplicative. -/
def defect : R :=
  (∑ i ∈ s, w i) * (∑ i ∈ s, w i * a i * b i) - (∑ i ∈ s, w i * a i) * (∑ i ∈ s, w i * b i)

/-- **Lagrange–Chebyshev identity**: twice the gluing defect is the weighted covariance. -/
theorem two_mul_defect_eq :
    2 * defect s w a b =
      ∑ i ∈ s, ∑ j ∈ s, w i * w j * (a i - a j) * (b i - b j) := by
  unfold defect
  have e : ∀ i j, w i * w j * (a i - a j) * (b i - b j) =
      (w i * (w j * a j * b j) + w j * (w i * a i * b i))
        - (w i * a i * (w j * b j) + w j * a j * (w i * b i)) := by intro i j; ring
  simp_rw [e, sum_sub_distrib, sum_add_distrib, ← mul_sum, ← sum_mul]
  simp only [← mul_sum]
  ring

/-- Multiplicativity is the vanishing of the covariance (when `2` is not a zero divisor). -/
theorem defect_eq_zero_iff [IsDomain R] (h2 : (2 : R) ≠ 0) :
    defect s w a b = 0 ↔ ∑ i ∈ s, ∑ j ∈ s, w i * w j * (a i - a j) * (b i - b j) = 0 := by
  rw [← two_mul_defect_eq]
  constructor
  · intro h; rw [h, mul_zero]
  · intro h; exact (mul_eq_zero.1 h).resolve_left h2

/-- **A piece constant across the channels glues multiplicatively** (the simple cable is the
one-channel case). -/
theorem glued_mul_of_const (c : R) (ha : ∀ i ∈ s, a i = c) :
    (∑ i ∈ s, w i) * (∑ i ∈ s, w i * a i * b i) = (∑ i ∈ s, w i * a i) * (∑ i ∈ s, w i * b i) := by
  have h1 : ∑ i ∈ s, w i * a i * b i = c * ∑ i ∈ s, w i * b i := by
    rw [mul_sum]; exact sum_congr rfl fun i hi => by rw [ha i hi]; ring
  have h2 : ∑ i ∈ s, w i * a i = c * ∑ i ∈ s, w i := by
    rw [mul_sum]; exact sum_congr rfl fun i hi => by rw [ha i hi]; ring
  rw [h1, h2]; ring

end Ring

/-- **Mixed-cable additivity fails**: two channels, equal weights, `a = b = (1, 0)`. The glued
trace is `1` and the pieces' product over the total weight is `1/2`. -/
theorem two_channel_counterexample :
    (∑ _i : Fin 2, (1 : ℤ)) * (∑ i : Fin 2, 1 * (if i = 0 then 1 else 0) * (if i = 0 then 1 else 0))
      ≠ (∑ i : Fin 2, 1 * (if i = 0 then (1 : ℤ) else 0)) *
        (∑ i : Fin 2, 1 * (if i = 0 then (1 : ℤ) else 0)) := by
  decide

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {ι : Type*}
  (s : Finset ι) (w a b : ι → R)

/-- **Chebyshev**: nonnegative weights and similarly ordered profiles give a glued trace at least
the product, so the log cost is superadditive across the cable. -/
theorem glued_ge_of_similarly_ordered (hw : ∀ i ∈ s, 0 ≤ w i)
    (hab : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ (a i - a j) * (b i - b j)) :
    (∑ i ∈ s, w i * a i) * (∑ i ∈ s, w i * b i) ≤
      (∑ i ∈ s, w i) * (∑ i ∈ s, w i * a i * b i) := by
  have h := two_mul_defect_eq s w a b
  have hnn : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, w i * w j * (a i - a j) * (b i - b j) :=
    sum_nonneg fun i hi => sum_nonneg fun j hj => by
      rw [mul_assoc]; exact mul_nonneg (mul_nonneg (hw i hi) (hw j hj)) (hab i hi j hj)
  have : 0 ≤ defect s w a b := by
    have h2 : (0 : R) < 2 := two_pos
    nlinarith
  unfold defect at this
  linarith

end Ordered

section Categorical

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
  {ι : Type*} (s : Finset ι) (w a b : ι → End (𝟙_ C))

/-- **The gluing identity in a monoidal category.** For channel weights `w i` (the categorical
dimensions of the simple summands of the cable) and the closed values `a i`, `b i` of the two
pieces in channel `i`, all closed diagrams in `End (𝟙_ C)`, twice the gluing defect is the weighted
covariance. The scalars commute by Eckmann–Hilton, so no braiding is used. -/
theorem cat_two_mul_defect_eq :
    2 * defect s w a b = ∑ i ∈ s, ∑ j ∈ s, w i * w j * (a i - a j) * (b i - b j) :=
  two_mul_defect_eq s w a b

/-- In a monoidal category, a piece whose closed value is the same in every channel glues
multiplicatively across the cable. -/
theorem cat_glued_mul_of_const (c : End (𝟙_ C)) (ha : ∀ i ∈ s, a i = c) :
    (∑ i ∈ s, w i) * (∑ i ∈ s, w i * a i * b i) = (∑ i ∈ s, w i * a i) * (∑ i ∈ s, w i * b i) :=
  glued_mul_of_const s w a b c ha

end Categorical

end QOU.MTower.MixedCableCovariance
