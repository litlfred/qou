# The colour-k chart factorises through cables (2026-12-11)

Follows `2026-12-07-mass-tower-colour-walk-and-cabled-cut.md` (#12643), `2026-12-07-mass-tower-cable-cut-and-exact-renewal.md`,
`2026-12-07-colour-k-cable-symmetriser*.md` and `2026-12-07-colour-weight-from-trace.md`. Owner card (Dec 11):
"Open the PR". No measured value enters any statement below.

## Literature first

- Jones, *Index for subfactors* (Invent. Math. 1983) §3 and Goodman–de la Harpe–Jones (1989) ch. 2: the
  Markov trace through a minimal idempotent factorises (conditional expectation onto the cable algebra).
- Corpus: `CableCut.cable_cut`, `cable_chain`; `CableSymmetriser.colour_cable_cut`; `ColourWeightFromTrace.sym_mul_sym`,
  `tr_sym_conventionD`; `ChainChartFactorisation.chart_chain` (one shared strand only; its docstring left colour k ≥ 2 open).

## What was open

The **trace** of a chain glued along k-strand cables was already cut for every k (#12649, #12732). The **chart**
`R(x) = tr(x̃x)/tr(x)²` needs the paired word `x̃x`, which is not a chain in the same order, and #12643 expected
a left conditional expectation for it. It also asked whether the per-interface factor matches the `[k+1]` of
`chart_chain_normalised`.

## Result (`QOU/MassTheory/MTower/ColourCableChart.lean`, standard axioms only, no sorry)

| Lean | Statement |
|---|---|
| `cable_paired_cut` | `x = a₀Pa₁`, `x̃ = b₁Pb₀`, `P² = μP`: `tr(x̃x)·tr(P)·μ = tr(Pb₀a₀P)·tr(b₁PPa₁)`. |
| `cable_chart_cut` | `r₀r₁·tr(x)²·tr(P)² = μ·tr(P)·tr(x̃x)`: `R(x) = R(x₀)R(x₁)·tr(e)`, `e = P/μ`. |
| `colour_chart_cut` | the same for `Sym b (k+1)`, `μ = c_{k+1}`. |
| `colour_chart_cut_conventionD` | `c·tr(P)·([k+3] r₀r₁ tr(x)² − [2]^{k+2} tr(x̃x)) = 0`. |
| `cable_paired_chain` | any number of pieces and colours: one factor `tr(P_i)μ_i` per interface. |

**Why no left expectation is needed.** By cyclicity, `tr(b₁Pb₀a₀Pa₁) = tr((P b₀a₀)·P·(a₁b₁))`. The left factor
lies left of and on the cable, the right factor on and right of it, so `cable_cut` applies as it stands; the
remaining `P(b₀a₀)P` is read with `P² = μP`.

**The factor per interface.** Under convention D, `[2]^n tr(P_n)/c = [n+1]` for an n-strand cable, so
`[2]^n R(x) = [n+1] R(x₀)R(x₁)`. With the per-strand normalisation `J^fr = [2]^N τ` (as in `RibbonBondColour`)
the factor is the quantum integer `[n+1]`, the same `[k+1]` that `chart_chain_normalised` uses. The #12643
question is answered: they match.

## Not done

Mixed-shape cables (the octet (2,1)): `CableTransferCut.transfer_cut` still assumes matrix units. Karoubi(TL)
(#13227) shows every sl₂ cable splits into Jones–Wenzl pieces (`isoBiproduct`, `hom_S_eq_zero`), so the
mixed-shape case arises only for sl₃ colour; the sl₃ matrix units are open (route: `QSchurFreeBasis`,
`QSchurWeightIdempotent`, #12847).
