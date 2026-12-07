# Edge share as a Gibbs level average (scope (a): consistent with the table, not a derivation of the jump; nothing wired)

Date 2026-12-06. Preregistered first with an amendment, both before any error was computed: `computations/probes/edge_share_gibbs_level_average/PREREGISTRATION.md`. Probe, bucket cache, witness and output in the same directory. Lean carrier `QOU.Core.GibbsLevelAverageShare`. Follows PR 12425 (one-cell rule, Conditional row), PR 12515, and the negatives in `2026-12-06-edge-share-final-derivation-attempt.md` and `2026-12-06-one-cell-edge-share-rule-class.md`.

## Literature first
Corpus re-read: the one-cell rule class audit, the final-attempt audit (Marichal-Zenaidi Bohr-Mollerup and the Gamma/zeta uploads give no cell-count rule), the Markov-property audit (one z_D per added strand, so z_D^t, not a mean), the Stokes-walk audit. No held paper states a cell-count share rule. The Lean theorem used for the cap is in the corpus: `QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows` (convention D annihilates every shape with a third row).

## The reading
Earlier derivations tried to *multiply* Markov steps (z_D per strand, giving z_D^2 at two cells, not 1/2). The vertex-average reading instead *averages*: a handed edge in t tetrahedra carries E[z_D^K], K uniform on the levels the trace admits, K in {1, ..., min(t, 2)}. The depth 2 is the D-trace's two surviving rows, so this gives a reason for the "switch at two cells" that no earlier route had: z_D for t <= 1, and (z_D + z_D^2)/2 for t >= 2.

## Result (2542 nuclei, same cache and Coulomb as the one-cell row; control L1 reproduces 2.906 / 2.139)
| arm | bulk share | all mean % | all weighted % | heavy mean % |
|---|---|---|---|---|
| P production | 0.5 everywhere | 6.107 | 4.554 | 4.869 |
| L1 (PR 12425) | 0.5 | 2.906 | 2.139 | 1.921 |
| **G2 this reading** | 0.49404 | **2.875** | **1.998** | 1.860 |
| D1 decoy 1/[2]_q | 0.49729 | 2.888 | 2.071 | 1.889 |
| D2 decoy 1/(q^2+1) | 0.44802 | 4.486 | 3.383 | 3.597 |
| D5 decoy z_D^(3/2) | 0.47958 | 3.072 | 2.008 | 2.037 |
| D6 decoy (1+z_D)/3 | 0.53756 | 3.910 | 3.861 | 3.257 |
| D7 post-hoc Boltzmann | z_D | 7.880 | 8.914 | not shown |
A bulk scan (diagnostic only) puts the optimum at 0.493 for the mean and 0.487 for the weighted error. Light nuclei and 4He are unchanged to within 0.04 points (4He is not in this table).

## What this does and does not show
- **Q1 holds** (change from L1 is 0.03 mean, 0.14 weighted points). **Q3 holds** (G2 beats D1, D2, D5, D6, but only by 0.01 to 0.07 points on the mean against D1, which is inside what the table can resolve).
- **Q2 cannot be tested.** Only edges in 0, 1 or 2 tetrahedra occur, so depth 2 and depth 3 (or no cap) give identical numbers here. The depth-2 premise rests on the y_(1^3) = 0 theorem alone; the table adds nothing for or against it.
- **The jump is not derived.** t <= 1 giving z_D is the premise "one level at one cell", which is the Markov step count again. What the reading does add is the cap at two (from the D trace) and expressing the bulk in z_D, so there is no separate free 1/2.
- **Negative inside the reading.** The bulk is near 1/2 only at q0. At q = 1 (z_D = 1/2) the bulk is 3/8 (Lean `bulk_at_half`), so the reading has a different classical limit from the one-cell rule (constant 1/2). The weighting must be uniform: Boltzmann weights z^k return z_D at every count (D7 is 3x worse; Lean `boltzmann_two_level`). Uniformity is the undeduced premise.
- **Selection caution.** 0.494 against the scan optimum 0.493 (mean) is one matching number among scan values the table cannot separate from 0.4973 (D1). Not evidence for the reading over D1.

Verdict: scope (a) for the jump (not derived); the reading survives as a consistent, parameter-free, slightly better bulk, with depth 2 untestable on this table. No row wired: the gain is 0.03 / 0.14 points and the premises (uniform levels, level count = cell count) are undeduced. Lean carrier compiled, no instance. If wired later it must be Conditional, linked to the carrier.

## Hilbert-series angle (added after the owner asked for it; preregistered in `HILBERT_PREREGISTRATION.md` first)
**Question.** Can the undeduced "uniform" premise come from the graded dimensions of the algebra the D trace leaves?

**Enumeration (exact, in `hilbert_level_weights_probe.py`).** On three strands the D trace leaves the Temperley-Lieb quotient TL_3, 5 planar diagrams (= 1^2 + 2^2). Graded by minimal word length in e_1, e_2 its Hilbert series is 1 + 2t + 2t^2. Levels 1 and 2 have equal multiplicity 2, so the multiplicity-weighted level average is exactly the uniform average (Lean `weighted_two_level_eq_uniform`, exit 0). So "uniform" is no longer a bare assumption; it is a basis count. Remaining premises: level = word length, levels met = cell count, three-strand algebra.

**Competing weights tested on the table (preregistered).**
| arm | bulk | all mean % | all weighted % |
|---|---|---|---|
| TL_3 Hilbert (= G2) | 0.4940 | 2.875 | 1.998 |
| V1 Molien fake-degree on surviving rows, level = rows (weights 1, 2q(1+q)) | 0.4171 | 6.391 | 5.542 |
| V2 Plancherel f^2 (1, 4) | 0.4228 | 6.030 | 5.128 |
V1 and V2 are worse than the production share 1/2 (6.107 / 4.554), so the table prefers basis-count weights over representation-dimension weights. My preregistered number for V2 (about 0.30) was wrong, because it used z = 1/2 (q = 1); at q0 it is 0.4228. The direction of Q2 held.

**Honest limits.** This does not derive the jump, it does not make G2 independent evidence (the Hilbert weights give G2 by construction), and the choice between basis-count and representation-dimension weights is made on one table. Edges in three or more tetrahedra would test depth, and do not occur in the table. Nothing wired.
