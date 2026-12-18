# N51, N34 and N18: closure attempts (2026-12-12)

Scope: (a), Conditional. No measured value enters a statement. Nothing wired.

## Literature first
Jones 1987 and Reshetikhin–Turaev 1990: the Markov/ribbon trace attached to the rank-N fundamental of U_q(gl_N) uses quantum dimension [N]_q. Quantum Schur–Weyl duality (Jimbo 1986): on V^{⊗n} with dim V = N only shapes with at most N rows occur. Turaev, Quantum invariants of knots and 3-manifolds: partial traces over a direct sum of simple objects are sums over the simple summands.

## N34 (result: the z_3 / z_2 premise is not a free choice)
Preregistered question: can the channel assignment of the Markov parameter be derived from the ranks?
Check done: z_N = q^{2N-1}(q²−1)/(q^{2N}−1) equals q^N/[N]_q for N = 1..4 at q₀ = 1.1099785827513808 (agreement to 1e-15 in double precision, identity checked, not a proof for general N here). z_2 equals q³/(q²+1), the convention D value.
Reading: z_N is the ribbon trace of the rank-N fundamental, so a channel reads at z_N with N the rank of its own fundamental. The weak doublet has rank two (from N46), colour has rank three (from the volume form of N34). The three-row colour block and the zero D-weight on three-row shapes then do not clash. The premise needed is the ribbon-trace premise already cited (former N13). The vanishing of weights above N rows is taken from the colour-versus-D audit (PR 13837), Conditional. N34 stays counted: the rank 3 is the datum.

## N51 (result: no closure, one dependency recorded)
Preregistered question: does a corpus quantity select the chamber point (ω, C, D) = (400, 26, 10)?
Result: D/ω = 1/40 = 0.025 lies inside the N50 interval (0.02014, 0.02556). So the D coordinate of N51 is a member of the N50 window, not independent of it. The coordinate C = 26 against 27: both are in the chamber; the chamber bounds were not re-derived here, so no rule choosing 26 over 27 was tested. N51 stays counted, and its D coordinate is now tied to the N50 window.

## N18 (result: negative for the mixed-shape clause)
Preregistered question: does extensivity on pieces glued through a mixed-shape cable follow from Markov-trace multiplicativity?
Argument (structural, not Lean): the trace is multiplicative on tensor products, but gluing along a cable of object C takes a partial trace over C. If C is simple (a one-row or one-column colour) this is a single product, so the logarithm of the normalised trace is additive, as the register states. If C is a mixed-shape sum of k ≥ 2 simple summands, the glued trace is a sum of k products, and the logarithm of a sum of products is not the sum of the logarithms unless one summand dominates or the factors agree across summands. So K₀-additivity of the log trace does not follow from multiplicativity, and fails in general for mixed cables. The cabled stabilisation (PR 13831) covers the one-row case, which is the part the register already proves.
Consequence: N18's mixed-shape clause stays a choice, and the narrowing is correct as worded. No change to N18.

## Not shown
The general-N identity z_N = q^N/[N]_q and the weight vanishing in Lean; the N51 chamber bounds; a Lean counterexample to mixed-cable additivity.
