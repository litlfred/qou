# Pre-registration: which mass scale sets the EM energy unit?

**Date:** 2026-12-03 · **Beans:** `qou-tcl1`, `qou-tcl3`, `qou-mbfv` · Written before any probe ran.

## Question

The Coulomb terms in the binding difference use the energy unit
`E_u = α_EM · ħc / (c · λ̄)`. On main `λ̄ = λ̄_π = ħc/m_π` (CAL-3) and
`c = q₀²` is a Conditional row (`CellFibreSteps`). The coefficient `c` has its own
thread. This probe asks about the other factor: why the length is the **pion**
Compton length and not that of another calibrated mass.

The only argument on record is the 2026-07-13 audit, GAP 1(a): the inter-nucleon
bond is the Vol = 0 Hopf class, CAL-1 enters per link only through `m_e·Vol(K)`, so
"the unique calibration class with nonzero support on the Vol = 0 bond channel is
CAL-3". That audit predates the 2026-11-28 lepton ruling (electron = Δ = σ₀σ₁σ₀,
Hopf-link closure, Vol = 0).

## Hypotheses and predictions (fixed now)

- **P1 (structural, Lean).** In any group, `aba` is conjugate to `aab`. So the
  electron word Δ = σ₀σ₁σ₀ is conjugate in B₃ to σ₀²σ₁, the positive Markov
  stabilisation of the π⁺ word σ₀² ∈ B₂. Any class function agrees on them.
  *Prediction:* proved, generic group, no sorry.
- **P2 (exact check).** The convention-D Markov trace (z = q³/(q²+1)) of Δ in H₃
  equals that of σ₀²σ₁, and equals z · tr(σ₀²) in H₂ (Markov property).
  *Prediction:* all three agree exactly as rational functions of q.
- **P3 (consequence).** GAP 1(a)'s step (a3) fails under the current electron
  ruling: CAL-1's own particle sits on the same Vol = 0 Hopf class as CAL-3's, and
  no framed-Markov-invariant functional separates them. *Prediction:* the scale
  class goes from "forced" to a two-way fork {m_e, m_π} at the word level. A
  discriminator, if one exists, must be module data (colour), which the word does
  not carry (gluon-meson selection audit 2026-12-01 (b)).
- **P4 (comparison only; data enter here and nowhere else).** ΔE_C(³He − ³H) with
  the unit taken from each scale: m_e, m_π, model m_N; c ∈ {1, q₀²}.
  *Prediction:* the m_e arm misses by a factor near 270, m_N by a factor near 7,
  the m_π arm is within 25 % (c = 1) and 1 % (c = q₀²). This would exclude m_e by
  data, not by derivation, and must be reported that way.

## What would count as a result

- P1–P3 hold: a scope-(a) correction. The scale class of the EM unit is not derived
  on main; it is a fork that data close. Nothing is wired; no row changes.
- P1 or P2 fails: the electron and pion are separated at word level, and GAP 1(a)
  may stand. Report that.

No selection among arms is made from P4.
