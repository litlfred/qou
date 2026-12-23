import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic

/-!
# Kohno, Theorem 1.2.8: the operator `T(q)`, basis-free

Kohno's `T(q)` of eq. (1.2.9) acts on `V ⊗ V` for `V` with a totally ordered basis `ι`
(`ι = Fin d` for `sl(d)`), here `R^{ι × ι}` over any commutative ring `R`:

  `(T v)(a, b) = v(a, b)` if `a = b`, `(T v)(a, b) = q v(b, a) + [b < a] (1 − q²) v(a, b)` else.

* `kohnoTEnd`, `K0End`–`K2End`, `kohnoTEnd_lin`: `T(q) = K₀ + q K₁ + (1 − q²) K₂`.
* `kohnoTEnd_sq`: the Hecke relation `T² = (1 − q²) T + q²`, for **every** `q` in every
  commutative ring (no `q ≠ 0`, no field): on the diagonal `T` is the identity, and on each
  off-diagonal pair `{(a, b), (b, a)}` it is the `2 × 2` block `[[1 − q², q], [q, 0]]` (for
  `b < a`), whose characteristic polynomial is `x² − (1 − q²) x − q²`.
* `kohnoTEnd_one`: `T(1)` is the flip `v(a, b) ↦ v(b, a)`.

The coordinate tables (`kohnoT` and the site embeddings used by the KZ holonomy) are the
standard-basis form of these operators and sit with their analytic consumers in
`QOU.Transcendental.MassTheory.KohnoThm128` (`toLin'_kohnoT`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoThm128

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι]

local notation "π" => LinearMap.proj (R := R) (φ := fun _ : ι × ι => R)

/-- Kohno's `T(q)` (eq. 1.2.9) on `R^{ι × ι}`:
`(T v)(a, b) = v(a, b)` if `a = b`, else `q v(b, a) + [b < a] (1 − q²) v(a, b)`. -/
def kohnoTEnd (q : R) : Module.End R (ι × ι → R) :=
  LinearMap.pi fun a => if a.1 = a.2 then π a else
    q • π (a.2, a.1) + if a.2 < a.1 then (1 - q ^ 2) • π a else 0

/-- The flip `(P v)(a, b) = v(b, a)`. -/
def flipEnd : Module.End R (ι × ι → R) := LinearMap.pi fun a => π (a.2, a.1)

def K0End : Module.End R (ι × ι → R) := LinearMap.pi fun a => if a.1 = a.2 then π a else 0
def K1End : Module.End R (ι × ι → R) :=
  LinearMap.pi fun a => if a.1 = a.2 then 0 else π (a.2, a.1)
def K2End : Module.End R (ι × ι → R) := LinearMap.pi fun a => if a.2 < a.1 then π a else 0

theorem kohnoTEnd_apply (q : R) (v : ι × ι → R) (a : ι × ι) :
    kohnoTEnd q v a = if a.1 = a.2 then v a else
      q * v (a.2, a.1) + if a.2 < a.1 then (1 - q ^ 2) * v a else 0 := by
  simp only [kohnoTEnd, LinearMap.pi_apply]
  split_ifs <;> simp

theorem kohnoTEnd_lin (q : R) :
    kohnoTEnd (ι := ι) q = K0End + q • K1End + (1 - q ^ 2) • K2End := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [kohnoTEnd_apply]
  simp only [K0End, K1End, K2End, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply,
    Pi.smul_apply, LinearMap.pi_apply, smul_eq_mul]
  rcases lt_trichotomy a.1 a.2 with h | h | h
  · simp [h.ne, not_lt.mpr h.le]
  · simp [h]
  · simp [h.ne', h]

/-- **The Hecke relation** `T(q)² = (1 − q²) T(q) + q²`, for every `q` in every commutative
ring. -/
theorem kohnoTEnd_sq (q : R) :
    kohnoTEnd (ι := ι) q * kohnoTEnd q = (1 - q ^ 2) • kohnoTEnd q + q ^ 2 • 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  obtain ⟨x, y⟩ := a
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply,
    Pi.smul_apply, Module.End.one_apply, smul_eq_mul, kohnoTEnd_apply]
  rcases lt_trichotomy x y with h | rfl | h
  · simp [h.ne, h.ne', not_lt.mpr h.le, h]; ring
  · simp; ring
  · simp [h.ne, h.ne', not_lt.mpr h.le, h]; ring

/-- `T(1)` is the flip. -/
theorem kohnoTEnd_one : kohnoTEnd (R := R) (ι := ι) 1 = flipEnd := by
  refine LinearMap.ext fun v => funext fun a => ?_
  obtain ⟨x, y⟩ := a
  rw [kohnoTEnd_apply]
  simp only [flipEnd, LinearMap.pi_apply, LinearMap.proj_apply]
  split_ifs with h1 h2
  · simp only at h1; subst h1; rfl
  · ring
  · simp

end QOU.Mass.KohnoThm128
