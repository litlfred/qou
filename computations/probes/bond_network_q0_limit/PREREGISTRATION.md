# Preregistration: is there a binding limit for the bond network at q₀? (bean qou-h1e0)

Written 2026-12-23 before any code in this directory ran. Scope (a). Nothing will be wired. Follows
`docs/audits/2026-12-23-bond-network-point-sum.md` (ceiling proved at q = 1 only).

## Setting
Full Markov trace at q₀ (not the loop formula) of cup–cap bond networks with centre-expectation cells
`c = α p₃ + β (1 − p₃)`, at most one bond on each strand. `S = ratio · [2]^E`, `L = E − log_[2] S`.
Cell ratios at q₀: `r_p = −0.1015`, `r_n = −0.1657`.

## Tests
* T1: every connected simple cubic graph with A = 10 (19 graphs), labellings all p, all n, alternating;
  route "over", nucleons in the graph's own order. Double precision to search, the best and the worst case
  repeated at 60 digits. Check first: A = 4 and A = 8 values of the earlier probe are reproduced.
* T2: the same graph under other nucleon orders (route dependence), for the two best graphs.
* T3: q = 1 network with a general cell ratio r: for which r does K₄ lose a positive trace (known by hand:
  r ≈ −0.213), and is there a graph with A ≤ 12 that loses it earlier, that is for r closer to 0?

## Predictions
* P1: no graph with A = 10 beats K₄ (`L/A = 2.1259`) at q₀.
* P2: every S in T1 is positive.
* P3: in T3, K₄ is the first graph to lose its trace.

## Verdict rules
A counterexample to P1 or P2 is reported as such: it shows that K₄ is not the limit or that the readout
does not always exist. If all hold, that is evidence for a limit at q₀, not a proof. No graph, route or
labelling is dropped.
