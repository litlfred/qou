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
