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

/-- **Eigenvalue product = det (PROVED, compile-pending).**  Once
    `2 cos θ = tr M` and `det M = 1`, the complex pair `e^{±iθ}` has
    product `e^{iθ}·e^{−iθ} = 1 = det M`.  Proved over `ℂ` via
    `Complex.exp_add`. -/
theorem eigenvalue_prod_eq_det (M : Mat2 ℝ) (θ : ℝ) (hdet : M.det = 1) :
    Complex.exp (θ * Complex.I) * Complex.exp (-(θ * Complex.I))
      = (M.det : ℂ) := by
  rw [← Complex.exp_add]
  simp only [add_neg_cancel, Complex.exp_zero]
  rw [hdet]; norm_num

/-- **Eigenvalue sum = trace (PROVED, compile-pending).**  Once
    `2 cos θ = tr M`, the complex pair `e^{±iθ}` has sum
    `e^{iθ} + e^{−iθ} = 2 cos θ = tr M`.  Proved over `ℂ` from
    `Complex.exp_mul_I` (Euler) and `Complex.cos`/`Complex.sin`
    parity. -/
theorem eigenvalue_sum_eq_trace (M : Mat2 ℝ) (θ : ℝ)
    (hθ : 2 * Real.cos θ = M.trace) :
    Complex.exp (θ * Complex.I) + Complex.exp (-(θ * Complex.I))
      = (M.trace : ℂ) := by
  -- Euler: `exp(±θ·I) = cos θ ± i sin θ`, so the sum is `2 cos θ`.
  -- `Complex.exp_mul_I : exp (z * I) = cos z + sin z * I`.
  have e₁ : Complex.exp ((θ : ℂ) * Complex.I)
      = Complex.cos (θ : ℂ) + Complex.sin (θ : ℂ) * Complex.I :=
    Complex.exp_mul_I (θ : ℂ)
  have e₂ : Complex.exp (-((θ : ℂ) * Complex.I))
      = Complex.cos (θ : ℂ) - Complex.sin (θ : ℂ) * Complex.I := by
    have : (-((θ : ℂ) * Complex.I)) = ((-θ : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [this, Complex.exp_mul_I]
    push_cast
    rw [Complex.cos_neg, Complex.sin_neg]
    ring
  rw [e₁, e₂]
  -- (cos + i sin) + (cos − i sin) = 2 cos θ = ↑(M.trace)
  have : Complex.cos (θ : ℂ) + Complex.sin (θ : ℂ) * Complex.I
        + (Complex.cos (θ : ℂ) - Complex.sin (θ : ℂ) * Complex.I)
      = 2 * Complex.cos (θ : ℂ) := by ring
  rw [this, ← Complex.ofReal_cos]
  rw [show (2 : ℂ) * ((Real.cos θ : ℝ) : ℂ) = (((2 * Real.cos θ : ℝ)) : ℂ) by
        push_cast; ring]
  rw [hθ]

/-- **Full eigenphase certificate (PROVED, compile-pending).**  For the
    figure-eight operator `M = M_{4₁}` on `V_(2,1)` with `|tr M| ≤ 2`,
    there is a real q-Reeb phase `θ` whose unit-circle pair `e^{±iθ}` is
    the eigenvalue pair of `M`: product = `det M = 1`, sum = `tr M`.
    This is the rigorous form of the manuscript proof sketch
    (figure-eight-reeb-rotation.md:1-36): det = 1, real trace ⇒
    eigenvalues `e^{±iθ}`. -/
theorem figureEight_eigenphase (σ₁ σ₂ : HoefsmitGen ℝ)
    (htr : |(figureEightOp σ₁ σ₂).trace| ≤ 2) :
    ∃ θ : ℝ,
      Complex.exp (θ * Complex.I) * Complex.exp (-(θ * Complex.I)) = 1 ∧
      Complex.exp (θ * Complex.I) + Complex.exp (-(θ * Complex.I))
        = ((figureEightOp σ₁ σ₂).trace : ℂ) := by
  have hdet : (figureEightOp σ₁ σ₂).det = 1 := figureEightOp_det_one σ₁ σ₂
  obtain ⟨θ, hθ⟩ := eigenphase_exists (figureEightOp σ₁ σ₂) hdet htr
  refine ⟨θ, ?_, eigenvalue_sum_eq_trace _ θ hθ⟩
  have := eigenvalue_prod_eq_det (figureEightOp σ₁ σ₂) θ hdet
  rw [this, hdet]; norm_num

end QOU.BraidKnot.StokesSurfaceBoundary
