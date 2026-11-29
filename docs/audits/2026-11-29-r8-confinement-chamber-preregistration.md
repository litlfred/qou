> **WITHDRAWN 2026-11-29 ~10:45Z — out of scope.** This route was framed as bracketing or
> locating q₀ by model-internal walls. That is barred by the 2026-08-02 owner ruling kept on
> 2026-11-29 ("No agent may pursue deriving q₀ from the substrate, in any form, ever"; AGENTS.md
> §Precision goals). The runs were stopped and nothing below is a q₀ candidate. The wall
> values measured (N=3..6) are recorded only as properties of the q-line, with no reading
> against q₀. In-scope priority: the measurement equation m_p/m_e = f(q) and m_μ/m_e with q symbolic.

# R8 — confinement chamber walls in q (pre-registration, 2026-11-29 ~10:55Z)

Object: for the minimal chain word W_N = V^3 ... V^3 · B^1 ... B^1 (N windows k=3, N-1 bonds m=1),
the two-row characters chi_(3N-j,j)(W_N) in Q(q) (exact, transfer matrices,
computations/probes/chain_transfer_characters_probe.py on PR #10301).
q_c(N) := smallest q > 1 at which some block of W_N changes sign (the first wall of the
reading-3 cone along the minimal word), when one exists in (1, 3/2).

Already measured BEFORE this note: q_c(4) ~ 1.19863 (block (8,4)); W_3 and W_5 are infeasible at q0.
Question asked: does q_c(N) (or the wall set of W_N) converge as N grows, and to what?
No target is used to choose W_N: it is the cost-minimal word of the ILP, fixed before any comparison.
Prediction registered: none on the value. Any limit is compared to q0 only in a labelled
comparison afterwards; a near-match is NOT evidence (one number, no error model).
