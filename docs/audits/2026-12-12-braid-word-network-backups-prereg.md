# Preregistration: braid-word network backups B and C against A (bean qou-8xus)

Registered 2026-12-12, before the probe was run. Status: Conditional on the reading of A below.

**Literature first.** Construction A follows Lam and Pylyavskyy, "Electrical networks and Lie theory": the electrical generators are u_i(t) = 1 + t e_i with e_i^2 = 0, and the owner's choice e' = -e makes the inverse letter 1 - t e_i. Not re-ingested this session (arxiv.org is blocked); the in-repo carriers are MathlibExt/Electrical (PR 10391) and bean qou-nlit.

**Word.** gamma gamma is read as sigma0 sigma1^-1 sigma0 sigma1^-1, with sigma0 = 1 + t e1, sigma1^-1 = 1 - t e2, in the electrical TL_3 algebra (e_i^2 = 0, e1 e2 e1 = e1, e2 e1 e2 = e2; basis 1, e1, e2, e1e2, e2e1).

**Constructions.**
- A: one edge of conductance (+/- t) between nodes i, i+1 per letter (multigraph on nodes 0,1,2). Level k keeps edges whose conductance is nonzero mod t^(k+1).
- B: Kauffman state graph. A state picks identity or e at each of the 4 letters. B1 keeps every state of e-count <= k; B2 keeps only those whose algebra product is nonzero. Edges are single flips.
- C: TL diagram-basis graph. Vertices are basis elements with nonzero coefficient mod t^(k+1) in the expanded word. Edges join d and d.e_i when that product is a nonzero basis element.

**Reported:** vertices, edges, pi_0, b_1 for k = 0..4, per construction.
**Prediction (before running):** A and B1 agree on pi_0 only at k = 0; B1 b_1 outgrows A at k >= 2; C has at most 5 vertices so it cannot track A's b_1. No claim that any of them is canonical.
Scope-(a) comparison only; nothing wired, no measured values.

## Result (probe run 2026-12-12, `computations/electrical/braid_word_network_backups_probe.py`)

| k | A (pi0, b1) | B1 states (V, pi0, b1) | B2 nonzero states (V, pi0, b1) | C diagrams (V, pi0, b1) |
|---|---|---|---|---|
| 0 | 3, 0 | 1, 1, 0 | 1, 1, 0 | 1, 1, 0 |
| 1 | 1, 2 | 5, 1, 0 | 5, 1, 0 | 3, 1, 0 |
| 2 | 1, 2 | 11, 1, 6 | 9, 1, 4 | 5, 1, 0 |
| 3 | 1, 2 | 15, 1, 14 | 11, 1, 6 | 5, 1, 0 |
| 4 | 1, 2 | 16, 1, 17 | 12, 1, 7 | 5, 1, 0 |

Reading (scope-(a), for this reading of A and this word only):
- The prediction that A and B1 agree on pi_0 only at k = 0 was wrong in the other direction: they disagree only at k = 0 (A has 3 isolated nodes, B and C one vertex) and agree on pi_0 = 1 for every k >= 1.
- A stabilises at k = 1 (b_1 = 2, its 4 edges all carry t^1). B1 and B2 keep growing until k = 4; B1 reaches the full 4-cube (b_1 = 17), B2 stops at 12 vertices (b_1 = 7).
- C is a tree at every level (b_1 = 0), five vertices from k = 2: it records only the algebra, not the cycles of the word.
- So none of B, C reproduces A's b_1 = 2 at any level. A's two cycles are the doubled edges (0,1) and (1,2), which B and C do not see.
- Caveats: gamma gamma is read as sigma0 sigma1^-1 sigma0 sigma1^-1; "levels" read as t-adic truncation; A is the owner-chosen construction read from qou-nlit, not a definition I found stated. No witness JSON emitted (integers only).
