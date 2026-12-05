import QOU.MassTheory.ParticleKnots
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic


/-!
# QOU.Archimedean.Positron — σ₀σ₁σ₀ ∈ B₃ with dual weights (antiparticle of electron)

The positron is the antiparticle of the electron: the electron word `σ₀σ₁σ₀ ∈ B₃`
with every strand weight dualised (`T₃`, `B`, `Y` together), so it closes to the
electron's Hopf link and carries charge `+1` (owner card 2026-12-05, Route A: "weights
flip"; `QOU.StandardModel.Particles.antiparticle`). The word `σ₀⁻¹σ₁⁻¹σ₀⁻¹`, which this
file called the positron from 2026-11-21 to 2026-12-05, is the time-reversed electron.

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
/-- The positron's closure is the electron's (the Hopf link `T_{2,2}`): the antiparticle
keeps the word. -/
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

/-- The positron keeps the electron's word. -/
-- Ref: [leitner2026] Ch. 5, §positron-knot
theorem positron_same_word_as_electron :
    ({} : Positron).braidLetters = ({} : Electron).braidLetters := rfl

/-- The positron runs forward in time, as the electron does: the antiparticle map does not
reverse crossings. -/
-- Ref: [leitner2026] Ch. 5, §positron-knot
theorem positron_same_orientation :
    ({} : Positron).orientation = ({} : Electron).orientation := by decide

end

end QOU.Archimedean
