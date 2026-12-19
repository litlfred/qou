# The unbonded-contact weight is a trace weight; the N44 split is not fixed by trace weights (2026-12-19)

Bean `qou-h1e0` (stays open). Builds on PR 15917 (z_D Wenzl weights `[n−2k+1]/[2]^n`) and PR 15928
(lead 10, contact weight `1/[2]²`). Preregistration and results:
`computations/probes/contact_weight_tv_trace/`. Lean: `QOU/Nuclear/ContactWeightWenzlTrace.lean`.
Scope (a) for the energy reading; the split exclusion in T2a is scope (b) (proved from monotonicity).

## Literature first
- Turaev–Viro (1992): edge weight `d_j = [2j+1]`; Kirillov–Reshetikhin (1989): q-6j, `d_j`.
- Jones (1983): `τ(f) = [2]⁻²` for the Jones projection at the index point; Wenzl (1988): weights of
  the two-row shapes. The identification `y_j = d_j/d_{1/2}^n` is the standard quantum-Plancherel
  reading of these weights at `z_D`.
- Corpus: `2026-12-07-tf-arc-factor.md` (Turaev–Viro gives no per-cell factor; link-locality is the
  Conditional class `EdgeLinkLocal`), `2026-12-18-bonded-octahedron-edge-label.md` (bond = label 0),
  N44 row of the named-choices table.

## Result 1 (positive rewrite): the contact weight is a trace weight
On `H₂(q)` at `z_D`, the Markov trace has Wedderburn weights `y₍₂₎ = [3]/[2]²` and
`y₍₁,₁₎ = 1/[2]²`, i.e. `d₁/d_{1/2}²` and `d₀/d_{1/2}²`. Proved as ring identities: the two weights
sum to 1; `τ(σ) = z₂ = s₀`; `τ(e) = 1/[2] = s₄`; `τ(σ) = q² τ(e)`; and the Jones projection
`f = e/[2]` has `τ(f) = y₍₁,₁₎ = 1/[2]²`. So lead 10's weight is the trace of the Jones projection:
the weight of label `j = 0` for a pair of strands that carry no bond. The label is the channel the
cup–cap projects onto (`e = [2]P₀`), so no spin is chosen. N44's two endpoints and the contact
weight are one `n = 2` trace.

## Result 2 (negative): trace weights do not fix the N44 split
N44: `s = s₀ T^t O^o`, `q T O = 1`, split `κ = T/O` chosen. Monotonicity (`T, O < 1`) gives the window
`q⁻² < κ < q²`. (a) The contact reading `κ = 1/[2]²` is excluded for every `q > 1`
(`contact_split_excluded`): it would make an octahedron raise the share. (b) The preregistered
prediction that only `κ = 1` survives among trace ratios with at most four strands **failed**: at
`q₀` seven of 75 ratios lie inside, and `[2]²/[4] = τ(e)/y₍₃₎` (0.984 at `q₀`) and `q²[2]²/[4]`
lie inside for every `q > 1` (`second_trace_ratio_in_window`). The probe is exact: it classifies
each ratio on all of `q > 1` by exact roots, and `q₀` enters only as a five-digit rational bracket. So trace weights admit link-locality
but do not select it. N44 stays a choice.

## What is not derived
The energy reading (binding proportional to a trace weight). Which κ N44 takes. A Turaev–Viro cell
amplitude with mixed bonded and unbonded labels. Nothing is wired; no measured value is used.
