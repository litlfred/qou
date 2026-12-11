# C9-Λ round 10: a core clock for Λ and different release rules (preregistration)

Date 2026-12-04. Coordinator relay of the owner's standing instruction (2026-12-03
22:54Z, *"keep trying to derive and close compute / error gaps"*): start both open routes
from round 9. Readings only, nothing wired, no Conditional row without a compiled Lean
class. Issue #10846. Pushed before any number below is computed.

## 1. Literature first

- **Thermal time is dimensionless.** The KMS / modular flow of a state fixes an inverse
  temperature only in units of modular time. Converting it to MeV needs one energy input
  (Connes–Rovelli 1994). In this model the only admissible energy input is CAL-1, m_e. So
  any "core clock" can supply only a dimensionless number N, with Λ = m_e·N. This is a
  structural limit on the route, not a result.
- **Corpus prior (must not be re-derived).**
  `2026-12-03-energy-bridge-log-uniqueness-and-eigenphase-wraps.md` already records two
  facts. The Markov trace is tracial, so its own modular flow is trivial. And Pimsner–Popa
  entropy measures an inclusion, not the energy of a word. The only non-trivial flow here
  is the K-weighted functional, whose generator gives the core 2 ln q. Round 7 already
  forces that factor.
- **Statistical dimension and KMS.** Longo, *Index of subfactors and statistics of quantum
  fields I* (CMP 126, 1989): Jones index = d². Longo, *An analogue of the Kac–Wakimoto
  formula and black hole conditional entropy* (gr-qc/9605073): at the KMS temperature the
  partition-function ratio of a sector is its dimension d, so its free energy is
  −β⁻¹ ln d, and the conditional entropy is ln d². These are the only published rules found
  that tie a temperature to a sector without a new energy input. They supply the
  dimensionless N.
- **Quantum dimensions** (Kassel VII): `V^{⊗3} = V_{3/2} ⊕ 2·V_{1/2}`, with
  `dim_q V_{3/2} = [4]_q`, `dim_q V_{1/2} = [2]_q`, `dim_q V^{⊗3} = [2]_q³`.

## 2. Route A: core clock (statistical-dimension anchor)

Rule: the electron anchor has energy m_e = Λ·ln D, where D is the Kac–Wakimoto
partition ratio (D = d) or the index (D = d²). In each case Λ = m_e/ln D. Cells:

| cell | D |
|---|---|
| A1 | `[2]_q` (the charge ±1 irreducible, spin ½) |
| A2 | `[2]_q²` (its index) |
| A3 | `[2]_q³` (the electron's full 3-strand space) |
| A4 | `[2]_q⁶` (its index) |
| A5 | `[4]_q` (spin 3/2) |
| A6 | `[4]_q²` |

Each is scored under R1 (release 0.208681·Λ) and R2 (1.575103·Λ). That gives 12 cells.

## 3. Route B: a different release rule

R2 compares raw sector traces. The two natural alternatives divide each sector trace by
its dimension, so that the release compares per-state weights:

- **B1** classical: release = Λ·ln((t_L/C(6,2))/(t_Ω/C(6,3))).
- **B2** quantum: the same with `[6 choose 2]_q`, `[6 choose 3]_q`.

Both are scored on the ruled unit Λ = m_e/(−ln τ_e). That gives 2 cells.

## 4. Predictions and discipline

- **Route A.** No prediction of sign was made. Every D > 1 gives a finite positive Λ.
- **Route B.** The dimension ratio 20/15 raises the release; the q-version raises it more.
- **P0:** no cell within 10 %. There are 14 cells in total. The chance rate of at least
  one landing within 10 % will be computed against a log-uniform prior over the observed
  spread of cells and reported.
- **Wiring:** anything that lands is a labelled reading only, until it has a derivation
  that does not choose among the cells by residual.
