/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# The algebraic GNS construction over a linearly ordered commutative ring

Let `K` be a linearly ordered commutative ring, `A` a `K`-algebra, `s : A → A` a `K`-linear
anti-involution and `tr : A → K` linear with `0 ≤ tr (s a · a)`. An element `x` is *null* if
`tr (s x · x) = 0`.

* `null_polar`: if `x` is null then `tr (s x · y) + tr (s y · x) = 0` for every `y`.
* `null_add`, `null_mul_left`, `null_mul_right`: for a tracial `tr` the null elements form a
  two-sided ideal.
* `null_pair`, `form_congr`, `null_iff`: for a hermitian `tr`, the form `⟨x, y⟩ = tr (s x · y)` is
  well defined and definite modulo null elements.
* `act_adjoint`, `act_faithful`: left multiplication is a `*`-action, and `a` acts as zero modulo
  null elements exactly when `a` is null.

`CompactQuantumMetrics.AlgebraicGnsEmbedding` has the same statements for real `*`-algebras, where
the proof of `null_polar` divides by `tr (s y · y) + 1`. Here the two vectors are scaled instead, so
no division is needed.
-/

namespace QOU.MathlibExt.PositiveTraceGns

variable {K A : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Ring A] [Algebra K A]

/-- A `K`-linear anti-involution of `A`. -/
structure IsAntiInvolution (s : A →ₗ[K] A) : Prop where
  mul : ∀ x y, s (x * y) = s y * s x
  invol : ∀ x, s (s x) = x

/-- `tr` is positive for `s`, tracial and hermitian. -/
structure IsPositiveTrace (s : A →ₗ[K] A) (tr : A →ₗ[K] K) : Prop where
  nonneg : ∀ a, 0 ≤ tr (s a * a)
  cyclic : ∀ a b, tr (a * b) = tr (b * a)
  herm : ∀ a, tr (s a) = tr a

/-- `x` is null for the form `tr (s x · y)`. -/
def Null (s : A →ₗ[K] A) (tr : A →ₗ[K] K) (x : A) : Prop := tr (s x * x) = 0

variable {s : A →ₗ[K] A} {tr : A →ₗ[K] K}

/-- **Polarisation without division.** With `c` the sum and `d = tr (s y · y)`, positivity on
`(d + 1) x - c y` reads `0 ≤ -c²`. -/
theorem null_polar (hpos : ∀ a, 0 ≤ tr (s a * a)) {x : A} (hx : Null s tr x) (y : A) :
    tr (s x * y) + tr (s y * x) = 0 := by
  set c := tr (s x * y) + tr (s y * x) with hc
  set d := tr (s y * y) with hd
  have h := hpos ((d + 1) • x - c • y)
  have e : s ((d + 1) • x - c • y) * ((d + 1) • x - c • y)
      = ((d + 1) * (d + 1)) • (s x * x) - ((d + 1) * c) • (s x * y + s y * x)
        + (c * c) • (s y * y) := by
    simp only [map_sub, map_smul, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
    module
  have hx' : tr (s x * x) = 0 := hx
  rw [e, map_add, map_sub, map_smul, map_smul, map_smul, map_add, hx', ← hc, ← hd] at h
  simp only [smul_eq_mul] at h
  exact mul_self_eq_zero.mp (le_antisymm (by linarith) (mul_self_nonneg c))

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem null_zero : Null s tr 0 := by simp [Null]

theorem null_add (hpos : ∀ a, 0 ≤ tr (s a * a)) {x y : A} (hx : Null s tr x)
    (hy : Null s tr y) : Null s tr (x + y) := by
  have h := null_polar hpos hx y
  have hx' : tr (s x * x) = 0 := hx
  have hy' : tr (s y * y) = 0 := hy
  have e : s (x + y) * (x + y) = s x * x + (s x * y + s y * x) + s y * y := by
    simp only [map_add, add_mul, mul_add]; abel
  rw [Null, e, map_add, map_add, map_add, hx', hy']
  linarith

theorem null_mul_left (hs : IsAntiInvolution s) (hpos : ∀ a, 0 ≤ tr (s a * a)) (a : A) {x : A}
    (hx : Null s tr x) : Null s tr (a * x) := by
  have h := null_polar hpos hx (s a * a * x)
  have e1 : s x * (s a * a * x) = s (a * x) * (a * x) := by rw [hs.mul]; noncomm_ring
  have e2 : s (s a * a * x) * x = s (a * x) * (a * x) := by
    rw [hs.mul, hs.mul, hs.mul, hs.invol]; noncomm_ring
  rw [e1, e2] at h
  rw [Null]
  linarith

theorem null_mul_right (hs : IsAntiInvolution s) (ht : IsPositiveTrace s tr) {x : A}
    (hx : Null s tr x) (a : A) : Null s tr (x * a) := by
  have h := null_polar ht.nonneg hx (x * (a * s a))
  have e1 : tr (s (x * a) * (x * a)) = tr (s x * (x * (a * s a))) := by
    rw [hs.mul, mul_assoc, ht.cyclic]
    congr 1; noncomm_ring
  have e2 : tr (s (x * (a * s a)) * x) = tr (s x * (x * (a * s a))) := by
    rw [hs.mul, hs.mul, hs.invol, mul_assoc, ht.cyclic]
    congr 1; noncomm_ring
  rw [e2] at h
  rw [Null, e1]
  linarith

omit [IsStrictOrderedRing K] in
theorem form_symm (hs : IsAntiInvolution s) (ht : IsPositiveTrace s tr) (x y : A) :
    tr (s x * y) = tr (s y * x) := by
  rw [← ht.herm (s y * x), hs.mul, hs.invol]

/-- A null element pairs to zero with everything. -/
theorem null_pair (hs : IsAntiInvolution s) (ht : IsPositiveTrace s tr) {x : A}
    (hx : Null s tr x) (y : A) : tr (s x * y) = 0 := by
  have h := null_polar ht.nonneg hx y
  rw [← form_symm hs ht x y] at h
  linarith

/-- **The form is well defined modulo null elements.** -/
theorem form_congr (hs : IsAntiInvolution s) (ht : IsPositiveTrace s tr) {x x' y y' : A}
    (hx : Null s tr (x - x')) (hy : Null s tr (y - y')) : tr (s x * y) = tr (s x' * y') := by
  have h1 := null_pair hs ht hx y
  have h2 := null_pair hs ht hy x'
  rw [map_sub, sub_mul, map_sub] at h1
  rw [map_sub, sub_mul, map_sub, form_symm hs ht y, form_symm hs ht y'] at h2
  linear_combination h1 + h2

/-- **The form is definite modulo null elements.** -/
theorem null_iff (hs : IsAntiInvolution s) (ht : IsPositiveTrace s tr) (x : A) :
    Null s tr x ↔ ∀ y, tr (y * x) = 0 := by
  refine ⟨fun hx y => ?_, fun h => h (s x)⟩
  have h := null_pair hs ht hx (s y)
  rwa [form_symm hs ht, hs.invol] at h

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Left multiplication is a `*`-action.** -/
theorem act_adjoint (hs : IsAntiInvolution s) (a x y : A) :
    tr (s (a * x) * y) = tr (s x * (s a * y)) := by rw [hs.mul, mul_assoc]

/-- **The action is faithful modulo null elements.** -/
theorem act_faithful (hs : IsAntiInvolution s) (ht : IsPositiveTrace s tr) (a : A) :
    (∀ b, Null s tr (a * b)) ↔ Null s tr a :=
  ⟨fun h => by simpa using h 1, fun ha b => null_mul_right hs ht ha b⟩

end QOU.MathlibExt.PositiveTraceGns
