# Preregistration: pair conductance on the Tait (checkerboard) network of the ruled 3A-strand word (written before any run)

2026-12-12. Owner chose card option A (shared-patch terminals). Scope (a); no fit; the pairing target (G ~ 29.7 eps/A) is NOT an input.
Literature/corpus first: `docs/audits/2026-12-03-knot-operators-tait-graph-tower.md` (construction, tower lemma),
`2026-12-05-braided-averaging-connected-channel.md` (relabelling average, weights q^{2l(v)}/[A]_{q^2}! primary, uniform 1/A! arm),
`2026-12-06-edge-share-gibbs-level-average.md`, `computations/probes/gibbs_vertex_average/`, cabled stabilisation (PR 13831).

## Arms (owner note 14:19Z: no single interaction is selected at sub-Planck scales, so average)
- S (single): Tait graph of the one ruled word `atom_braid_word_3A(A)`; terminals = the regions around one bond between two nucleon slot groups; Kron-reduce the rest; G_S(A) = effective conductance, edges unit conductance with Goeritz sign handled as in the audit.
- B (braid/relabelling average): average over labellings v of the A identical nucleons, G_B(A) = sum_v mu(v) G(T_v W T_v^-1), mu primary = q^{2 l(v)}/[A]_{q^2}!, arm uniform 1/A!. For A > 6 sample/coset-reduce (exact only A <= 6); report which.
- C (bond average): average over which bond is the terminal pair (all bonds, Gibbs-vertex weights, then uniform), instead of selecting one.
- Cable arm: strands replaced by the corpus 2-cable stabilisation (PR 13831 rule) where the word allows; otherwise not run and stated.
Conductance is a conductance of a graph; Goeritz signs may give a non-positive-definite Laplacian: if so the arm is reported as ill-defined, not patched.

## Predictions
P0: S-arm Laplacian is symmetric with zero row sums. P1: G increases with A and saturates (as the FCC cluster did). P2: G*A flat within 10% (max/min < 1.10) for A in {17, 56, 57, 150, 151, 300} in at least one arm. P3: averaging changes G*A spread by > 10% relative to S (otherwise averaging is irrelevant to this cell).
Not tested: the level dim_q(27), the A 100-150 bump, the bin swing; no derivation that G is the pairing coupling. Free choices: terminal region, mu weights, threshold 1.10. Empirical input: none. Arithmetic: mpmath. Negatives reported.

## Addendum (written before any run, 2026-12-12): how a Hecke letter becomes an edge
The ruled word is letters (c, d, gen) = c*sigma_gen + d*1 with c = 1, not a braid. Rule fixed here: with h = q - q^-1 and t = -d/h, a letter is the mixture (1-t)*sigma + t*sigma^-1 (d=0: sigma; d=-h: sigma^-1; d=-h/2: the plain average, which equals sigma - h/2). Both pure crossings sit at the same slot, so they give one edge with Goeritz-signed conductance s*(1-2t), s = sign of sigma's edge from the audit. Arm U (unsigned): every letter contributes conductance 1 (a crossing count). Terminals: A = shorted vertex set of the largest odd (shaded) slot <= 3k+2, B = shorted set of the smallest odd slot >= 3k+4, bond k between nucleons k and k+1 (slot 3k+3). S = middle bond k = (A-2)//2; C = uniform average over all A-1 bonds. Relabelling arm B (exact, A <= 5 only; not run above): word v W v^-1 where v is a product of adjacent 3-ribbon swaps (9 positive crossings each), weights q^{2 l(v)}/sum, uniform arm too. Effective conductance by exact elimination of the floating nodes (python-flint arb, 200 bits); components touching no terminal are dropped; singular systems are reported as such, not patched. Runs A in {2,3,4,6,8,12,17,24,40,56,57}; A = 150, 151, 300 not run (dense solve). Z = floor(A/2) protons.
