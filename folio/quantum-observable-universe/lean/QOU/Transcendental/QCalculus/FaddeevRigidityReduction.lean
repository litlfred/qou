import QOU.Transcendental.QCalculus.FaddeevRigidityReduction.UniqueUpToScalarOfEntire

/-!
# Faddeev–Volkov rigidity reduces to holomorphicity of the ratio (FaddeevPhi-specific)

The `FaddeevPhi`-specific bridge into the generic doubly-periodic Liouville result
`DoublyPeriodicLiouville.ratio_const_of_doublyPeriodic` (which proves:
two entire functions with nowhere-zero denominator and a ratio periodic under an
`ℝ`-basis are proportional). That generic lemma takes *both* period identities as
input; this file supplies the extra `FaddeevPhi`-specific content — the compact
`ib`-period of the ratio is **not** an assumption, it is **derived** from
nowhere-zero via the quasi-period prefactor (`phi_b_quasiperiod`,
`ratio_ib_periodic`). So a caller need only supply the *dual* `i/b`-period, the
entireness, and the basis.

**Convergence note.** The generic elliptic-Liouville step
(`const_of_doublyPeriodic`) and its ratio bridge were landed independently on
`origin/main` (`DoublyPeriodicLiouville.lean`) while this branch developed a
parallel `EllipticLiouville.lean`; per the reuse-and-simplify discipline the
duplicate was removed and this file now consumes the upstream lemma. The two
independent proofs of the same Liouville step are a confirmation, not waste.

**What remains open (anti-laundering, explicit).** Unchanged: (i) `Φ_b`
holomorphic + divisor cancellation so the solutions are entire (the true `Φ_b` is
meromorphic — this is the idealized nowhere-zero-entire setting), (ii) the basis
non-degeneracy `b² ∉ ℝ` (substrate `arg b = π/4`; fails for real `b`), (iii) the
`i/b`-period everywhere (identity theorem off the dual pole lattice). Nothing here
is axiomatized.

Verified `lean`-direct against pinned Mathlib (exit 0).

Ref: [leitner2026] docs/audits/2026-07-18-g3-stokes-keystone-evidence-base.md §8

The earlier steps of this file are a chain of modules under `FaddeevRigidityReduction/`, one
archimedean step each (issue #12834).

Archimedean step: T3 uniqueUpToScalar_of_entire_of_sq_not_real
-/
open Complex Module
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.CyclicDilogPentagon
open PeriodLatticeBasis
open DoublyPeriodicLiouville

namespace QOU.QBeta.FaddeevRigidityReduction

/-- **Cleaner form — the basis is discharged by the substrate non-degeneracy.**
Given `b² ∉ ℝ` (the substrate branch `arg b = π/4`; fails for real `b`), the
period lattice `⟨ib, i/b⟩` is automatically a basis
(`PeriodLatticeBasis.exists_period_basis`), so Faddeev–Volkov rigidity reduces to
just **two** open inputs: the two solutions are entire, and the ratio is
`i/b`-periodic everywhere. (The `ib`-period is still derived from nowhere-zero.) -/
theorem uniqueUpToScalar_of_entire_of_sq_not_real
    {b : ℂ} {Φ Ψ : ℂ → ℂ} [FaddeevPhi b Φ] [FaddeevPhi b Ψ]
    (hΦe : Differentiable ℂ Φ) (hΨe : Differentiable ℂ Ψ)
    (hΦ0 : ∀ z, Φ z ≠ 0) (hb2 : (b ^ 2).im ≠ 0)
    (hibinv : ∀ z, Ψ (z + I / b) / Φ (z + I / b) = Ψ z / Φ z) :
    ∃ c, ∀ z, Ψ z = c * Φ z := by
  obtain ⟨bas, hb0, hb1⟩ := exists_period_basis hb2
  exact uniqueUpToScalar_of_entire hΦe hΨe hΦ0 bas hb0 hb1 hibinv

end QOU.QBeta.FaddeevRigidityReduction
