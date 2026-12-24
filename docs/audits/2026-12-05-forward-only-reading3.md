# Is forward-only forced by the knot-operator ILP's reading-3 feasibility? (qou-jn4w)

Owner hypothesis 2026-12-05 20:49Z. Preregistration: computations/probes/forward_only_reading3/PREREGISTRATION.md (pushed before running).

The ILP in the corpus (qbeta_knot_operator_ilp_ohara_cost_probe.py) picks exactly one knot operator (x_K in {0,1}) subject to reading-3 feasibility of the dressed element, minimising O'Hara energy. Test on the 2-dim H_3 block at the proton q0 (50 digits): forward V^m (V = s1 s2^-1) against the time-reversed R^m (R = s1^-1 s2, all crossings inverted).

| m | tr V^m | tr R^m | feasible (>= 0) |
|---|---|---|---|
| 1 | -1.0437 | -1.0437 | neither |
| 2 | -0.9107 | -0.9107 | neither |
| 3 | 1.9942 | 1.9942 | both |
| 4 | -1.1707 | -1.1707 | neither |
| 5 | -0.7724 | -0.7724 | neither |
| 6 | 1.9768 | 1.9768 | both |

The traces are identical, so the pass pattern is identical: the backward operator is exactly as feasible as the forward one on this block. Hypothesis refuted (scope b on that block: the trace is invariant under the crossing-reversal, an anti-automorphism). Not tested: the 3-dim and 1-dim blocks, the dressed element, the O'Hara cost term, and any port or contact constraint (no ILP with that constraint was found in the corpus). So reading 3 does not by itself force forward-only; whether the O'Hara cost or a port constraint does is open, and this stays a named reading choice.
