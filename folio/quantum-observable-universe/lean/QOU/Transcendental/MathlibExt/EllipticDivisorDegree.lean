import Mathlib.Analysis.Meromorphic.Divisor
import Mathlib.Analysis.Meromorphic.Order
import QOU.Transcendental.Nuclear.MeromorphicSameOrder
import Mathlib.Analysis.Calculus.LogDeriv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Ring.Periodic
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Data.Fin.VecNotation

/-!
# The elliptic divisor-degree theorem — scaffold (PI-2, bean `qou-toqt`)

For a **nonconstant elliptic function** `f` (doubly-periodic meromorphic on `ℂ`,
with `ℝ`-independent periods `ω₁, ω₂`), the sum of the local orders over one
fundamental parallelogram is **zero**:

$$\sum_{p \in P} \operatorname{ord}_p f \;=\; 0
  \qquad\Longleftrightarrow\qquad \#\{\text{zeros}\} = \#\{\text{poles}\}
  \text{ (with multiplicity).}$$

This is **Liouville's third theorem** (the "degree-zero" theorem). It is the
missing analytic input in the `PentagonRigidity` Φ₁/Φ₂-entire leg
(`docs/audits/2026-07-20-pentagon-entire-leg.md`): the difference equations make
the divisor of the ratio `Ψ/Φ` doubly-periodic
(`QOU.QBeta.MeromorphicSameOrder.meromorphicOrderAt_orderDiff_periodic`), but
degree-zero + a sign input is what forces that periodic divisor to vanish
identically, killing the elliptic-freedom obstruction.

## What is proved here (sorry-free)

**Proved now (elementary bricks, Mathlib-only cone):**

* `periodic_deriv` / `periodic_logDeriv` — the derivative and **logarithmic
  derivative `f'/f` of a periodic function are periodic**. This is the
  *boundary-integral cancellation* ingredient: on opposite edges of the
  parallelogram (which differ by a period) the integrand `logDeriv f` agrees,
  while the orientations oppose, so the two edge contributions cancel.
* `isElliptic_logDeriv` — the logarithmic derivative of an elliptic function is
  itself elliptic (periodic under **both** `ω₁` and `ω₂`).
* `meromorphicOrderAt_translate` / `divisor_translate` — **the divisor is
  lattice-periodic**: `ord_p f` and hence `(divisor f).p` are invariant under
  each period, so the divisor is determined by its restriction to one cell. (The
  translation brick `meromorphicOrderAt_comp_add` is in
  `QOU.Transcendental.Nuclear.MeromorphicSameOrder`, whose imports are Mathlib only.)

**Proved elsewhere (the analytic core):** `elliptic_divisor_degree_zero`, the
degree-zero theorem itself, is proved sorry-free in `LiouvilleThird`.
Mathlib v4.24.0 has no argument principle, so the proof builds one on an annulus
(`ArgumentPrincipleAnnulus`, integer orders) and reaches it by pulling
`f` back along `w = exp (2πi z/ω₁)`: `ω₁`-periodicity makes the pull-back
single-valued on `ℂ*`, and `ω₂`-periodicity becomes invariance under `w ↦ p w`,
which forces the two circle integrals of the annulus argument principle to agree.
Nonconstancy of `f` is not needed.

-- Ref: [leitner2026] Liouville's third theorem (degree of an elliptic divisor is
--   zero); docs/audits/2026-07-20-pentagon-entire-leg.md (§"exact residual analytic fact").
-/

open Filter Topology Complex

namespace EllipticDivisorDegree

/-! ### Boundary-cancellation bricks: `f'/f` of a periodic function is periodic -/

/-- **The derivative of a periodic function is periodic.** If `f (·+c) = f`, then
`deriv f (·+c) = deriv f`. This is the pointwise statement that makes the two
horizontal (resp. vertical) edges of a fundamental parallelogram carry the same
`f'/f` integrand up to the period shift. -/
theorem periodic_deriv {f : ℂ → ℂ} {c : ℂ} (hf : Function.Periodic f c) :
    Function.Periodic (deriv f) c := by
  intro x
  have h1 : deriv (fun y => f (y + c)) x = deriv f (x + c) := deriv_comp_add_const f c x
  have h2 : (fun y => f (y + c)) = f := funext fun y => hf y
  rw [h2] at h1
  exact h1.symm

/-- **The logarithmic derivative `f'/f` of a periodic function is periodic.**
Since `logDeriv f = deriv f / f` and both `deriv f` and `f` are periodic, so is
their quotient. On the two edges of `∂P` that differ by the period `c`, the
`logDeriv f` integrand agrees; with opposite orientation the contributions cancel
— the boundary-integral cancellation that drives the degree-zero proof. -/
theorem periodic_logDeriv {f : ℂ → ℂ} {c : ℂ} (hf : Function.Periodic f c) :
    Function.Periodic (logDeriv f) c := by
  intro x
  simp only [logDeriv_apply]
  rw [periodic_deriv hf x, hf x]

/-! ### Elliptic functions and the fundamental parallelogram -/

/-- **An elliptic function**: meromorphic on all of `ℂ` and doubly periodic under
`ω₁, ω₂`. (`ℝ`-independence of the periods — so the lattice is genuinely
rank-2 — is carried as a separate hypothesis where needed, matching
`DoublyPeriodicLiouville`.) -/
structure IsElliptic (f : ℂ → ℂ) (ω₁ ω₂ : ℂ) : Prop where
  /-- `f` is meromorphic on the whole plane. -/
  meromorphic : MeromorphicOn f Set.univ
  /-- `f` is periodic under the first period. -/
  periodic₁ : Function.Periodic f ω₁
  /-- `f` is periodic under the second period. -/
  periodic₂ : Function.Periodic f ω₂

/-- **The logarithmic derivative of an elliptic function is elliptic** (periodic
under both periods). This is *exactly* the reason the contour integral of
`logDeriv f` over `∂P` vanishes: opposite edges of the parallelogram are period
translates, so the elliptic (= doubly-periodic) integrand cancels. It is the
formalizable half of the `Σ ord = (1/2πi)∮ f'/f = 0` route. -/
theorem isElliptic_logDeriv {f : ℂ → ℂ} {ω₁ ω₂ : ℂ} (hf : IsElliptic f ω₁ ω₂) :
    Function.Periodic (logDeriv f) ω₁ ∧ Function.Periodic (logDeriv f) ω₂ :=
  ⟨periodic_logDeriv hf.periodic₁, periodic_logDeriv hf.periodic₂⟩

/-- **The half-open fundamental parallelogram** `{ s·ω₁ + t·ω₂ : s, t ∈ [0,1) }`
of the lattice `⟨ω₁, ω₂⟩`. A single such cell contains exactly one representative
of each lattice coset (the `Int.fract` reduction of
`DoublyPeriodicLiouville.const_of_doublyPeriodic`), so summing a
lattice-periodic divisor over it is the "degree over a fundamental domain". -/
def fundamentalParallelogram (ω₁ ω₂ : ℂ) : Set ℂ :=
  {z | ∃ s t : ℝ, s ∈ Set.Ico (0 : ℝ) 1 ∧ t ∈ Set.Ico (0 : ℝ) 1 ∧ z = s • ω₁ + t • ω₂}

/-! ### The divisor is lattice-periodic (a provable structural brick)

`meromorphicOrderAt_comp_add` is the translation invariance of the meromorphic
order (`QOU.Transcendental.Nuclear.MeromorphicSameOrder`). -/

/-- **The meromorphic order is invariant under a period.** If `f` is periodic
under `c`, then `ord_{z+c} f = ord_z f`. Hence the order — the local
zero/pole multiplicity — is a lattice-periodic function of the base point. -/
theorem meromorphicOrderAt_translate {f : ℂ → ℂ} {c : ℂ}
    (hf : Function.Periodic f c) (z : ℂ) :
    meromorphicOrderAt f (z + c) = meromorphicOrderAt f z := by
  have hfun : (fun w => f (w + c)) = f := funext fun w => hf w
  calc meromorphicOrderAt f (z + c)
      = meromorphicOrderAt (fun w => f (w + c)) z := (meromorphicOrderAt_comp_add f z c).symm
    _ = meromorphicOrderAt f z := by rw [hfun]

/-- **The divisor is lattice-periodic.** For `f` meromorphic on `ℂ` and periodic
under `c`, `(divisor f).(z+c) = (divisor f).z`. So `Σ_cell ord` over any one
fundamental parallelogram is the full "degree over a fundamental domain", and the
degree-zero theorem below is a statement about a single cell. -/
theorem divisor_translate {f : ℂ → ℂ} {c : ℂ}
    (hf : MeromorphicOn f Set.univ) (hper : Function.Periodic f c) (z : ℂ) :
    (MeromorphicOn.divisor f Set.univ) (z + c) = (MeromorphicOn.divisor f Set.univ) z := by
  rw [MeromorphicOn.divisor_apply hf (Set.mem_univ _),
      MeromorphicOn.divisor_apply hf (Set.mem_univ _),
      meromorphicOrderAt_translate hper z]

/-! ### The degree-zero theorem — PROVED in `LiouvilleThird`

`elliptic_divisor_degree_zero` is stated and proved sorry-free in
`LiouvilleThird` (same namespace), which imports this file. It lives
there because its proof needs the annulus argument principle
(`ArgumentPrincipleAnnulus`) and the exponential pull-back
(`EllipticAnnulusDescent`, `EllipticAnnulusWinding`),
whose cones this file deliberately does not import. History: it was a class
projection (`HasArgumentPrinciple`, removed 2026-11-20 as self-assuming), then a
cited `sorry`, then proved (bean `qou-z4jb`). -/

end EllipticDivisorDegree
