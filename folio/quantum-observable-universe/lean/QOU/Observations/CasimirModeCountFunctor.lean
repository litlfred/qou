import QOU.Observations.CasimirEpsilonVacuum
import QOU.Observations.CasimirZetaPrefactor
import Mathlib.Tactic.Ring

/-!
# QOU.AppendixSurreals.CasimirModeCountFunctor — Stage C scaffolding for N_⊙

Stage C of the `N_⊙`-construction workplan
(`docs/workplans/2026-06-12-n-odot-construction-scoping.md`) for
[`conj:casimir-epsilon-vacuum`](../../../quantum-observable-universe/appendix-surreals/casimir-epsilon-vacuum.md).

Following `CasimirZetaPrefactor` (`qou-dk7p`), the geometric period `π` enters as a scalar
symbol `p : ℝ`. The real-calculus force-per-area corollary (`force_per_area_of_functor`) lives in
`QOU.Transcendental.Observations.CasimirEpsilonVacuumReal`.

Ref: [casimir1948] https://dwc.knaw.nl/DL/publications/PU00018547.pdf
Ref: [leitner2026] appendix-surreals/casimir-epsilon-vacuum.md
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

/-- **Stage-C interface for `N_⊙(A, d)`** (§3b-cond class), parameterized by the period
symbol `p : ℝ` standing for `π`. No instance is provided. -/
class PlateModeCountFunctor (p : ℝ) where
  /-- Archimedean image of `(N⊙^in − N⊙^out)·ε` for plates of area `A`, gap `d` (`ℏc = 1`). -/
  modeCountDiff : ℝ → ℝ → ℝ
  /-- Extensivity in plate area. -/
  extensive_in_area : ∀ A d : ℝ, modeCountDiff A d = A * modeCountDiff 1 d
  /-- Per-area disjoint-unknot scaling `-p² / (720 d³)` for `0 < d`. -/
  per_area_scaling :
    ∀ d : ℝ, 0 < d → modeCountDiff 1 d = -(p ^ 2) / (720 * d ^ 3)

/-- **`N_⊙ ⇒ CasimirEpsilonVacuum`.** -/
instance casimirEpsilonVacuum_of_functor (p : ℝ) [PlateModeCountFunctor p] :
    CasimirEpsilonVacuum p where
  energyPerArea d := PlateModeCountFunctor.modeCountDiff (p := p) 1 d
  energyPerArea_eq d hd := PlateModeCountFunctor.per_area_scaling (p := p) d hd

/-- Area-extensivity of the total energy. -/
theorem modeCountDiff_extensive (p : ℝ) [PlateModeCountFunctor p] (A d : ℝ) :
    PlateModeCountFunctor.modeCountDiff (p := p) A d
      = A * PlateModeCountFunctor.modeCountDiff (p := p) 1 d :=
  PlateModeCountFunctor.extensive_in_area (p := p) A d

/-- Explicit constructor for `PlateModeCountFunctor p` from area-extensive data. -/
def PlateModeCountFunctor.ofData (p : ℝ)
    (f : ℝ → ℝ → ℝ)
    (hext : ∀ A d : ℝ, f A d = A * f 1 d)
    (hscale : ∀ d : ℝ, 0 < d → f 1 d = -(p ^ 2) / (720 * d ^ 3)) :
    PlateModeCountFunctor p :=
  { modeCountDiff := f, extensive_in_area := hext, per_area_scaling := hscale }

/-- **Bridge to the Stage-B prefactor:** `p² / 720 = (p² / 6) * (riemannZeta (-3 : ℂ)).re`. -/
theorem casimir_coefficient_eq_zeta_prefactor (p : ℝ) :
    p ^ 2 / 720 = (p ^ 2 / 6) * (riemannZeta (-3 : ℂ)).re := by
  rw [riemannZeta_neg_three_re]; ring

/-- Transported consistency witness (deliberately a `def`, NOT an `instance`). -/
noncomputable def casimirTransportedFunctor (p : ℝ) : PlateModeCountFunctor p :=
  PlateModeCountFunctor.ofData p
    (fun A d => -A * p ^ 2 / (720 * d ^ 3))
    (fun _ _ => by ring)
    (fun _ _ => by ring)

end QOU.AppendixSurreals
