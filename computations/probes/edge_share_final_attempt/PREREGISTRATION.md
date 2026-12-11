# Preregistration: final derivation attempt of the edge-share exponent (2026-12-06)

Written before the probe ran. Scope (a). No empirical input in any identity; AME2020 is not used at all (identities only).

## Question
Can the jump from z_D (one-cell edge) to 1/2 (bulk edge) in the wired Conditional row `binding_one_cell_edge_share` (PR 12425), or the exponent n_t/n_e of N3, be derived from the corpus?

## Literature first
Uploaded papers (Sondow/Guillera products, Artin Gamma, Bohr-Mollerup generalisation, Perez-Marco Gamma, Waldschmidt) are about Gamma/zeta values, not cell counts. Only possibly relevant: Bohr-Mollerup (log-convex interpolation of a discrete sequence). Corpus: 12 earlier edge-share audits (Markov property, cycle rank, state sum, closing handle, cell principle, Y-Delta, impedance, one-cell rule).

## Candidates tried (each must be exact, no tuning)
C1. Parity of framing: the closing-handle residue is z_D = q^2 * tau(e); can a 3-crossing triangle boundary supply q^2 (even writhe)?
C2. Classical-limit interpolation: exponent x(q) with z_D^x = 1/2 for all q; is x(q0) a corpus constant (e.g. sqrt 2)?
C3. Bohr-Mollerup: can a log-convex interpolation in the cell count t give a step from z_D to 1/2?

## Stop rule (fixed in advance)
If none of C1-C3 yields a derivation of the jump or exponent from corpus identities without using the target, stop: wire nothing new (the Conditional row with its compiled Lean class already exists), record negatives, park the gap.
