# Preregistration: is the triplet-channel premise realised by letters of the scored word?

Written before any run. Exact (sympy over Q(q)), no measured data, no fitting.

## Background
`QOU/Nuclear/WeakVertexOnTripletChannel.lean` (sorry-free) proves: if each of two weak vertices
is evaluated as the chiral crossing `σ` on a `σ = q` eigenvector (the symmetric, triplet channel)
and the total replaces it by the averaged interface `⋈ = (σ + σ⁻¹)/2`, then for ANY linear
functional `Q_total·(2q)² = Q_scored·(q+qi)²`, i.e. the class `TwoVertexOneSided`, the factor
`(1+o)⁻²`. The open premise is whether the scored cell actually contains such vertices.

The scored per-state cell is built on `ε_flavour(V³)`, `V = σ₀σ₁⁻¹`, the Markov trace at
`z_D = q³/(q²+1)` (2026-12-06 audit, test D: `ε = (q²−1)P(q)/(q⁴(q²+1)³)`,
`P = q¹²−3q¹⁰+3q⁸−5q⁶+3q⁴−3q²+1`).

## Test
1. Calibration (stop rule): compute `tr_M(V³)` at `z_D` from the H₃ seminormal representations
   with Ocneanu weights fixed by `tr(1)=1, tr(σ₀)=z, tr(σ₀σ₁)=z²`. It must equal `ε` exactly,
   or `ε` up to a stated sign. If not, stop and report; run nothing else.
2. Main: in `V³ = σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹` replace two of the three positive letters `σ₀` by `⋈`
   (all 3 choices), and separately one letter (3 choices). Compute the ratio to `ε`.
3. Diagnostic only: the same with negative letters `σ₁⁻¹ → ⋈`.

## Verdicts (fixed now)
- REALISED: some two-letter choice gives ratio exactly `(1+o)⁻² = ((q²+1)/(2q²))²`.
- NOT REALISED: no choice gives it exactly. Then the premise is not carried by letters of the
  scored word, because inside a trace a letter is not on a single eigenline; the factor's source
  (if any) is outside the word (for example the lepton-current vertex). Scope (a), recorded as is.
- Near values are not matches; only exact equality counts.
