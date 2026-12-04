import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Core.ImQAnchorCarrier

/-!
# The Im(q) reframe of the c₃ anchor-swing, tested against #4293's proved `∂S/∂φ`: the archimedean step

The algebraic part of this module lives in `QOU.Core.ImQAnchorCarrier` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `phaseResponse_hasDerivAt` (kept with it, because their statements or proofs are analytic or use it: `peranchor_imq_fits_anything`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 phaseResponse_hasDerivAt
-/

namespace QOU.QBeta.ImQAnchorCarrier

open QOU.QBeta.ArgUPhaseBranchSelection

/-- **The slope is realized at every `ε` (measurement leg).** `dS/dε = k`, a fixed,
anchor-invariant slope — so the model *measures* `Im(q₀)` with the same
proportionality at both anchors (this is the "good news" of the reframe, and exactly
why a single `Im(q₀)` cannot explain a *swing*: the proportionality does not change
between the anchors). -/
theorem phaseResponse_hasDerivAt (k ε : ℝ) : HasDerivAt (phaseResponse k) k ε := by
  simpa [phaseResponse] using (hasDerivAt_id ε).const_mul k

/-- **THE FIT — per-anchor `Im(q)` fits ANY pair of residuals (unfalsifiable knob).**
For nonzero slope `k` and ANY targets `Sp, Sm`, there exist per-anchor imaginary
parts `εp, εm` with `phaseResponse k εp = Sp`, `phaseResponse k εm = Sm` (namely
`εp = Sp/k`, `εm = Sm/k`). Two free parameters fit two data points — the guardrail's
unfalsifiability made precise: a per-anchor `Im(q)` is a fit, never a measurement of
one substrate `Im(q₀)`. -/
theorem peranchor_imq_fits_anything (k : ℝ) (hk : k ≠ 0) (Sp Sm : ℝ) :
    ∃ εp εm : ℝ, phaseResponse k εp = Sp ∧ phaseResponse k εm = Sm :=
  ⟨Sp / k, Sm / k, by simp only [phaseResponse]; field_simp, by simp only [phaseResponse]; field_simp⟩

end QOU.QBeta.ImQAnchorCarrier
