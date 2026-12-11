import QOU.MassTheory.ParticleKnots
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic


/-!
# QOU.Archimedean.Positron — σ₀⁻¹σ₁⁻¹σ₀⁻¹ ∈ B₃ with dual weights (antiparticle of electron)

The positron is the antiparticle of the electron, its CP image (owner cards 2026-12-07):
the mirror of the electron word `σ₀σ₁σ₀ ∈ B₃`, every crossing reversed, with every strand
weight dualised. It closes to the negative Hopf link and carries charge `+1`
(`QOU.StandardModel.Particles.antiparticleCP`). Its mass equals the electron's only through
the readout at `q⁻¹` (named choice N32). The Route A positron (same word, dual weights;
2026-12-05 to 2026-12-07) is kept as `PositronRouteA`.

LaTeX label: `def:positron-knot`

## References
- [jones1987] https://doi.org/10.2307/1971403
- [leitner2026] Ch. 5, §positron-knot

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

namespace QOU.Archimedean

noncomputable section
/-- The positron's closure is the mirror of the electron's Hopf link: the same torus
parameters, with the crossings reversed (`positron_opposite_orientation`). -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
theorem positron_same_torus_type_as_electron :
    ({} : Positron).torusP = ({} : Electron).torusP ∧
      ({} : Positron).torusN = ({} : Electron).torusN := ⟨rfl, rfl⟩

/-- The positron has opposite charge to the electron. -/
-- Ref: [leitner2026] Ch. 5, §positron-knot
theorem positron_charge_opposite_electron :
    ({} : Positron).charge + ({} : Electron).charge = 0 := by decide

/-- The positron's word has the electron's letter indices; the crossing signs are reversed
(`positron_opposite_orientation`). -/
-- Ref: [leitner2026] Ch. 5, §positron-knot
theorem positron_same_word_as_electron :
    ({} : Positron).braidLetters = ({} : Electron).braidLetters := rfl

/-- The positron reverses every crossing of the electron's word: the mirror, parity
(owner card 2026-12-07, "Flip to −1"). -/
-- Ref: [leitner2026] Ch. 5, §positron-knot
theorem positron_opposite_orientation :
    ({} : Positron).orientation = -({} : Electron).orientation := by decide

/-- Superseded 2026-12-07: the Route A positron kept the electron's crossings. -/
-- Ref: [leitner2026] Ch. 5, §positron-knot
theorem positronRouteA_same_orientation :
    ({} : PositronRouteA).orientation = ({} : Electron).orientation := by decide

@[deprecated positronRouteA_same_orientation (since := "2026-12-07")]
alias positron_same_orientation := positronRouteA_same_orientation

end

end QOU.Archimedean
