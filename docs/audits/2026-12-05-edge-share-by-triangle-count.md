# Edge share s(t) by triangle count: no edge-local rule reproduces light and bulk (scope a)

**Date:** 2026-12-05 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/edge_share_triangle_count/PREREGISTRATION.md), committed (837d27835) before the rule run · **Probe:** `edge_share_t_probe.py` (needs the PR 12115 evaluator) · **Witness:** `edge-share-t.witness.json` · 0 fitted parameters, nothing wired.

## Literature
Not freshly searched beyond the corpus: the MCP/CLI corpus search could not run here (platform not mounted), so I used the audits the sibling threads cite: Yekutieli's non-abelian Stokes (interior edge walked twice, lone edge once), `2026-08-30-nonabelian-stokes-and-the-surface-term`, PR 12136 (lone-edge share), PR 12140 (input alignment counts 6 and 3, no ordering of 0.98 > 0.90 > 0.61), `2026-12-05-potts-star-triangle-tait-weights`. No held source gives a share-versus-triangle-count law.

## What I measured
1. **Triangles per edge in production complexes** (PR 12115): A=3: t=1 only; A=4: t=2 only; A=16: t=2 (18), 3 (24), 4 (6); A=40: t=2 (30), 3 (72), 4 (48). So the bulk sits on t = 2..4, mean 3.1 at A=40. A rule with s(4)=z_D that is monotone in t therefore gives the bulk MORE than z_D.
2. **Uniform share s\* that reproduces AME** (post hoc, shell term absent): 0.976 (²H), 0.898 (³H), 1.14 (⁴He), 0.477 (⁶Li, α+d cluster), then 0.81, 0.78, 0.71, 0.64, 0.63 at A = 8, 12, 16, 20, 24 and 0.614, 0.614, 0.616 at A = 28, 32, 40 (⁴⁸Ca 0.643, ⁵⁶Fe 0.617). **The bulk s\* matches z_D = 0.6127 to 0.2 %** at A ≥ 28; below that it climbs smoothly to about 1. This is a diagnostic, not a rule.

## Rules and checks (15 preregistered checks, 5 rules, 0 parameters)
Population: 2 ≤ A ≤ 40, B/A ≥ 5 MeV (A ≥ 5: 275 nuclei; holdout Z ≠ N: 257).

| rule | ²H / ³H / ⁴He error | holdout wins vs R0 | holdout median signed | within 10 % |
|---|---|---|---|---|
| R0 ½ | −48.8 / −29.8 / −28.7 | n/a | −9.9 % | 121 |
| R1 z_D | −37.3 / −21.3 / −23.7 | **72.0 %** | **+0.1 %** | 178 |
| R4 min(1,2/t) | +2.4 / +7.7 / −6.3 | 48.3 % | +10.6 % | 121 |
| E1 z_D^(t/4) | +2.4 / −1.0 / −16.0 | 58.8 % | +7.6 % | 158 |
| E2 1−(1−z_D)t/4 | +2.4 / +0.4 / −15.0 | 56.4 % | +8.8 % | 147 |
| E3 z_D^max(0,t−2) | **+2.4 / +7.7 / −6.3** | **61.5 %** | +5.5 % | 172 |

- **C1 (light ≤ 10 %):** E3 and R4 pass; E1, E2 miss ⁴He (−16, −15 %); R0, R1 miss all three.
- **C2 (wins ≥ 60 %, |median signed| ≤ 5 %):** R1 passes; E3 passes the win rate and misses the bias by 0.5 points (+5.51 %); E1, E2, R4 fail.
- **C3 (no A band with |median signed| > 10 %):** E3 fails: holdout medians +12 % (A=7), +25 % (A=8), +12 % (A=10), +15 % (A=12–14); it converges to +1 % only by A ≈ 37–40. R1 stays within ±10 % at A ≥ 7 except A=5 (−21 %).
- **Verdict:** no rule passes all three. E3 was post-hoc-selected from the s\* column and is the best shape; it is not a law.

## Reading (scope a, not a derivation)
- Both observed ends are consistent with one structure: **s tends to 1 when the complex has few cells and to z_D = q³/(q²+1) when it has many**, and the transition is smooth in the nucleus, not sharp in t. Because the strong budget is edges + cells, s is partly the split between those two terms, which a per-edge t cannot see (the cells budget is computed separately and is not rescaled by s).
- So the missing structure is probably a **cell-level fusion/Markov weight** (how many cells the edge's walk passes through), not an edge-local count of triangles. This is a hypothesis; it is not tested here. The edge-local candidates (E1, E2, E3, R4) are what I tested, and they fail the bulk by +5 to +11 % bias.
- Unchanged from PR 12136: s(bulk) = z_D is supported (unbiased, 72 % wins) and s(lone) ≈ 1 is supported by ²H and ³H only.

## What was not tested
Cell fusion with q-6j weights (the class in PR 12140's list); a Markov step per **cell** rather than per triangle; port counts per node (PR 11863 found valence uninformative); the shell term (absent from every column, so A ≥ 6 absolute errors are not production numbers); Q_β and g channels.

## Options
1. **Do nothing (default).** Production stays at ½; this audit is a record.
2. **Next probe:** a cell-level rule s = z_D^(n_cells/…) with the exponent fixed by the complex's cell count, preregistered before looking at s\* again. Recommendation (judgement): this, because E3's failure is in A = 7–14, where the cell/edge ratio is changing fastest.
3. **Wire E3 or R1 as a Conditional row:** not recommended; needs a compiled Lean class, a rerun of the 2542-nucleus table with the shell term, and the owner's go.

Look-elsewhere: E3 was chosen after seeing 14 values of s\*; its win rate is therefore not evidence.
