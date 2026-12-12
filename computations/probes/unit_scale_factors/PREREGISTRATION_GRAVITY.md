# Preregistration: does the vertex-operator picture fix lambda = (q-1)^2/sqrt(q)? (2026-12-12, owner question 14:22Z)

Scope (a). Conditional only. Not blind: the reduction in G1 was found by hand before this file. Corpus first: `gravitational-constant-properties`
(S_cell = eta_q * sum_k hbar^(2k), eta_q = (2q-1)/q^3; the summand "eta hbar^(2k)" is an area-scaling ansatz, **not derived**),
`g-q-closed-form`, forces catalogue section 0b (gravity: gap, "unknown whether a vertex operator is expected", PR 13815).
Literature: no held paper derives a graviton vertex from a Hecke/braid word; area-law entropy is an analogy there too.

**G1 (reduction).** lambda is fixed by S_cell alone, and S_cell = hbar^2 * q^-1 exactly because eta_q = (1 - hbar^2) q^-1, so the level
sum cancels. Equivalently l_G^2 = q. Prediction: exact identity; it moves the ansatz, not removes it.
**G2 (vertex count).** Read hbar_q as the weight of one Reeb vertex and q^-1 as one horizontal link (the q-connection weights in
`speed-of-light-regimes-lieb-robinson`): S_cell = two vertices + one link. Prediction: the corpus has no statement that a Reeb vertex
carries hbar_q or that a level carries two, so this stays a Reading. Number of free choices: 2 (vertex count, link count).
**G3 (Hecke form).** With e = -q^-1 the antisymmetric eigenvalue, S_cell = -e(1+e)^2. Prediction: exact; selection hazard high (every
rational function of q is a polynomial in e), so it is recorded, not used.
**G4 (all strands).** Does the 3-strand word change the count? The area ansatz has no strand dependence; prediction: it does not enter, so
any strand-dependent vertex trace would be a new choice, not a test of this one. No vertex trace is computed here.
Nothing wired; any class has no instance.
