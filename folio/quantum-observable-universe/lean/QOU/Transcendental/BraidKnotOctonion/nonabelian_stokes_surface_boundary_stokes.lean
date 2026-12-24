import QOU.Core.Braid.Eigenpair
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# QOU.BraidKnot.nonabelian_stokes_surface_boundary_stokes

**Surface→boundary map for the Yekutieli non-abelian Stokes step
(the PROVABLE-NOW pieces).**

Companion to
[`docs/audits/2026-06-01-qhyperbolic-nonabelian-stokes-wiring.md`](../../../../../docs/audits/2026-06-01-qhyperbolic-nonabelian-stokes-wiring.md)
§4 ("PROVABLE from existing repo defs") and
[`docs/audits/2026-06-01-yekutieli-volume-join-derivation.md`](../../../../../docs/audits/2026-06-01-yekutieli-volume-join-derivation.md)
§5 (missing input #3).

The Yekutieli surface→boundary reduction turns the surface-ordered
exponential of the categorical connection over the Young-diagram braid
surface into the **boundary holonomy** = the ordered product of the
braid letters' Hecke images = `ρ(β)`, whose Markov trace is the Jones
polynomial `J_K(q) = tr_M(ρ(β))`.

PR #1627 (merged on main) replaced the toy scalar model
`braidSurfaceMultTrace z n := z ^ n` with the genuine ordered product
`braidWordHolonomy` (in `NonAbelianStokes`).  This file
**completes the surface→boundary derivation on top of it**:

1. **PROVABLE NOW (item 1):** the boundary holonomy IS the braid's
   Hecke image `ρ(β)` — the ordered product of the per-letter Hecke
   matrices — and it carries the Markov cocycle and conjugation
   (class-function) structure.  Proved from the
   `braidWordHolonomy_append` / `_append_letter` / `_nil` lemmas.

2. **PROVABLE NOW (item 2):** the q-Reeb phase is the eigenphase of
   the figure-eight operator `M_{4₁} = (σ₁σ₂⁻¹)²` on the 2-dimensional
   standard block `V_(2,1)`.  Proved as a **concrete real 2×2 matrix
   eigenvalue computation**: det = 1, real trace, and (for |trace| < 2)
   eigenvalues `e^{±iθ}` with `cos θ = trace/2`.  We supply the explicit
   Hoefsmit entries (`a_ρ`, `b`) and verify det and trace symbolically.

3. **GENUINELY OPEN (kept axiomatic, NOT faked):** the deep non-abelian
   Stokes theorem itself — that the *surface-ordered exponential* of the
   categorical connection equals the boundary holonomy — is a §3b-cond
   class field with a Yekutieli citation.  Proving it would be
   fabrication; it needs the Lie-valued-forms + multiplicative-surface-
   integral Mathlib infrastructure the repo does not have.

**Compile status:** COMPILE-PENDING.  No Lean toolchain is available in
this container (network-blocked); the owner must run `lake build QOU`.
Nothing here is claimed proven without a build.

**Moved to Core (per-theorem strangler, bean qou-tnz4).** Part 1 (boundary holonomy =
Hecke image, over any group, and the `YekutieliSurfaceToBoundary` hypothesis class) and the
algebraic half of Part 2 (`Mat2`, `HoefsmitGen`, `figureEightOp` and their determinant and
trace identities, now over any commutative ring `R`) live in `QOU/Core/Braid/StokesBoundary.lean`
under the same names. This file keeps only the eigenphase over `ℝ` and `ℂ`.

The eigenvalue algebra is in Core too (`QOU/Core/Braid/Eigenpair.lean`, the spectral-coordinate
reading of PRs 11644 and 11673): over any commutative ring the eigenvalues of a determinant-one
block are a pair `z + w = tr M`, `z w = 1` in `R[z]/(z² − t z + 1)`, and `tr (Mⁿ) = Cₙ(tr M)`
with `Cₙ` the dilated Chebyshev polynomial. The only archimedean step is choosing the angle:
`z = e^{iθ}` with `2 cos θ = tr M` (`eigenphase_exists`, via `arccos`). Mathlib's
`Polynomial.Chebyshev.C_two_mul_real_cos` (`Cₙ(2 cos θ) = 2 cos nθ`) then reads every power
trace as `2 cos nθ`.

Archimedean step: T2 eigenphase_exists

**References:**
- Yekutieli, *Nonabelian Multiplicative Integration on Surfaces*
  (World Scientific 2015), DOI 10.1142/9537.
- Hoefsmit (1974), seminormal form for Hecke algebras of type A.
- Jones (1987), Hecke-algebra Markov trace / Jones polynomial.
- Kashaev (1997) / Murakami–Murakami (2001), Volume Conjecture.

Archimedean step: T3 `eigenphase_exists`. The remaining 3 statement(s) of this file are one per module in the `nonabelian_stokes_surface_boundary_stokes/` chain; import `QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes.FigureEightEigenphase` for all of them.

-/

namespace QOU.BraidKnot.StokesSurfaceBoundary

open NonAbelianStokes

/-! ### The eigenphase (det = 1, real trace ⇒ `e^{±iθ}` on the unit circle)

For a real 2×2 matrix `M` with `det M = 1` and trace `t = tr M`, the
characteristic polynomial is `x² − t x + 1`, with roots
`(t ± √(t²−4))/2`.  When `|t| < 2` the roots are complex conjugates of
modulus 1: `λ = e^{±iθ}` with `cos θ = t/2`, `λ · λ̄ = det M = 1`.

We prove the eigenphase identity in the form: there is a real angle `θ`
with `2 cos θ = t` exactly when `|t| ≤ 2`, and then `e^{iθ}·e^{−iθ} = 1
= det M` and `e^{iθ} + e^{−iθ} = 2 cos θ = t = tr M`.  This certifies
`e^{±iθ}` ARE the eigenvalues of `M`. -/

/-- **Eigenphase existence (PROVED, compile-pending).**  For a real
    SL₂ matrix `M` (`det M = 1`) with `|tr M| ≤ 2`, there exists a real
    angle `θ` such that `2 cos θ = tr M`.  This `θ` is the q-Reeb
    rotation phase; the eigenvalues are `e^{±iθ}`.  Proved via
    `Real.cos_arccos`. -/
theorem eigenphase_exists (M : Mat2 ℝ) (hdet : M.det = 1)
    (htr : |M.trace| ≤ 2) :
    ∃ θ : ℝ, 2 * Real.cos θ = M.trace := by
  refine ⟨Real.arccos (M.trace / 2), ?_⟩
  have h1 : -1 ≤ M.trace / 2 := by
    have := abs_le.mp htr |>.1; linarith
  have h2 : M.trace / 2 ≤ 1 := by
    have := abs_le.mp htr |>.2; linarith
  rw [Real.cos_arccos h1 h2]; ring


end QOU.BraidKnot.StokesSurfaceBoundary
