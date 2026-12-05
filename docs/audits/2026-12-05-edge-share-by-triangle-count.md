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

## Addendum: cell-level rule (preregistered in `PREREGISTRATION_CELL.md`, commit before the run; probe `cell_share_probe.py`, witness `cell-share.witness.json`)
Rule N1: s = z_D^min(1, n_t/n_e), n_t triangles and n_e edges of the PR 12115 complex (cells completed per edge); N3 is the same uncapped. 0 parameters, 8 checks. The trend of s\* was seen before the rules were written, so they are motivated by it, not blind.

| check | N1 | N3 | verdict |
|---|---|---|---|
| C1 light (²H / ³H / ⁴He) | +2.4 / −3.6 / **−18.8** | same | fails at ⁴He |
| C2 wins vs R0, A ≥ 5 (all / holdout Z≠N) | 72.4 / 70.8 % | 72.7 / 71.2 % | passes |
| C2 median signed error (all / holdout) | +0.40 / +0.48 % | +0.11 / +0.15 % | passes |
| C3 largest per-A median, A = 7..40 | 8.4 % | 8.4 % | passes |
| C4 Spearman vs s\* on N=Z | 0.794 | 0.763 | misses 0.8 by 0.006 / 0.04 |

- **Result (scope a):** a share that is z_D to the power "triangles per edge" (capped at 1) is unbiased in the bulk (median +0.4 %), fixes ²H and ³H, wins 71 % of the holdout, and keeps every per-A band within 8.4 %. That is better than any edge-local rule (E3 bias +5.5 %, +25 % at A = 8) and about as good as uniform z_D in the bulk (R1 +0.1 %, 72 %), while also fixing ²H/³H. 2 of 8 checks fail: ⁴He (−18.8 %, N1 gives 0.72 where s\* = 1.14, and ⁴He is where the shell term is absent) and the s\* rank correlation by a hair.
- **Not an improvement over R1 in the bulk**: medians |err| 5.5 % vs 6.0 %, so this is support for the shape "z_D^(cells per edge)", not evidence that the exponent is exactly n_t/n_e.
- **Look-elsewhere:** 2 rules, motivated by a trend seen first. Spearman over all nuclei (post hoc) is only 0.21, so the rise with A is captured but the nucleus-to-nucleus scatter of s\* is not.
- **Pentagon check and q-6j / 12-strand cell weight: not done.** The rules define no cell-weight object, so there is nothing to test against the pentagon; a rule whose exponent is a q-6j or 12-strand-cell weight would need the native engine. Per the coordinator, PR 12147's finding that z_D at bulk cuts median error 10.8 → 3.2 % (A ≤ 60) is consistent with the bulk limit.
- **Next (judgement):** (1) rerun with the shell term to see whether ⁴He is a shell artefact; (2) derive the exponent from a Markov step per fused cell rather than per triangle per edge; (3) Lean class "an edge's share is z_D^(completed cells per edge, capped)" before any Conditional row. Nothing wired.

## Addendum 3: shell term and per-fused-cell exponent (preregistered in `PREREGISTRATION_SHELL.md`; probe `shell_probe.py`, witness `shell-share.witness.json`)
Energy = s·edges(uncapped) + cells − Coulomb_beta + shell, with Coulomb_beta and shell read from the production `evaluate(Z,N)`. 9 checks, 0 parameters. N5 = z_D^min(1,(n_t+n_tet)/n_e), N6 = z_D^min(1,6 n_tet/n_e).

| A = 5..40 | R0 ½ | R1 z_D | N1 | N5 | N6 |
|---|---|---|---|---|---|
| median signed error (all) | **−2.1 %** | +8.2 % | +8.6 % | +8.3 % | +8.7 % |
| wins vs R0 | n/a | 25 % | 22 % | 24 % | 22 % |
| ⁴He | −26.8 | −21.7 | −16.9 | −19.4 | −21.7 |

- **The earlier bulk support for z_D does not survive a different Coulomb term.** Addendum 1 and the main table used the corpus `coulomb_energy_mev` (¹⁶O 12.07 MeV, ⁴⁰Ca 55.11 MeV). The production evaluator's `coul_beta` is 3 to 4 times smaller (3.04 and 16.33 MeV). With the smaller Coulomb, ½ is nearly unbiased (−2.1 %, median |err| 4.4 %) and every z_D-based rule over-binds by +8 %. So "s\* = z_D at A ≥ 28 to 0.2 %" is a compensation between the share and the Coulomb convention (the 10× Coulomb cancellation is already on record, `binding-error-anatomy`), **not** independent support for z_D in the bulk. I withdraw the reading "bulk wants z_D" from the first two sections; what stays is the preregistered results as measured under the corpus Coulomb.
- **⁴He is not a shell artefact:** the production shell term is 0 for ⁴He (and ¹⁶O, ⁴⁰Ca); it is nonzero only near magic closures (⁵⁶Ni 11.6 MeV). ⁴He stays −17 to −22 % for every z_D rule.
- **Per-fused-cell exponent (N5, N6):** no better than N1, ⁴He moves the wrong way as declared in advance (−19.4, −21.7 vs −16.9), and N6 breaks ³H and ³He (+7.7, +16.3 %). Counting tetrahedra adds nothing.
- **Light nuclei are already right in production** (²H +2.4, ³H +7.7, ⁴He −4.4 % with the port-capped edges): the share question for the lightest nuclei is what the production cap already does, and my uncapped-edge decomposition is a different assembly from it.
- **Net:** the edge share cannot be isolated from the Coulomb convention. No share rule here is supported once Coulomb is taken from the evaluator. Nothing wired; the hypothesis-only Lean class `QOU/Nuclear/EdgeShareIsMarkovPowerOfCells.lean` is written (compiled in addendum 5).
- **Next (judgement):** fix the Coulomb convention first (which of corpus vs `coul_beta` is the production term, bean qou-brng territory), then rerun the share test in one fixed assembly; ask the owner thread rather than choose here.

## Addendum 4: one assembly on the corpus Coulomb (preregistered in `PREREGISTRATION_CORPUS_COULOMB.md`; probe `corpus_coulomb_probe.py`, witness `corpus-coulomb-share.witness.json`)
Coordinator ruling: the Coulomb is `coulomb_energy.coulomb_energy_mev` (c = q0², as in merged PR 12115). **Which column each number uses:** main table, addenda 1 and this one: corpus `coulomb_energy_mev`. Addendum 3 only: the lattice `coul_beta_MeV` returned by `TetrahedralSimplicialEvaluator.evaluate()` in `computations/tetrahedral_3d_simplicial_binding.py` (that file on origin/main is byte-identical to the one I used; it is the lattice Coulomb, 3 to 4 times weaker, not the merged table's). So addendum 3's "½ is unbiased, z_D over-binds" is a statement about the lattice column and is **retracted as a reading about production**; the original reading stands under the corpus Coulomb.

Assembly: s·edges(uncapped) + cells − `coulomb_energy_mev` (+ shell in column B). Result: **columns A (no shell) and B (with shell) are identical for every nucleus with A ≤ 40**: the production shell term is 0 there, so shell never mattered below the first closure above ⁴⁰Ca. (Addendum 3's shell remark stands: nonzero only near magic closures, e.g. ⁵⁶Ni 11.6 MeV.)

| A=5..40, corpus Coulomb | R0 ½ | R1 z_D | N1 | N5 |
|---|---|---|---|---|
| median signed (all) | −9.9 % | **−0.0 %** | +0.4 % | +0.1 % |
| median \|err\| | 10.5 | 6.0 | **5.5** | 6.0 |
| wins vs R0 (all / holdout) | n/a | 73.5 / 72.0 % | 72.4 / 70.8 % | 73.1 / 71.6 % |
| largest per-A median, A=7..40 | 17.9 | 9.1 | 8.4 | **6.9** |
| ²H / ³H / ³He / ⁴He | −48.8 / −29.8 / −32.8 / −28.7 | −37.3 / −21.3 / −23.5 / −23.7 | **+2.4 / −3.6 / −4.0** / −18.8 | +2.4 / −3.6 / −4.0 / −21.3 |

- **Old reading (corpus Coulomb), confirmed:** N1 and N5 are unbiased in the bulk, fix ²H, ³H and ³He (all within 10 %, ³He new), keep every per-A band under 9 %, and fail only ⁴He (−18.8, −21.3 %). N5 (cells = triangles + fused tetrahedra) has the tightest bands (6.9 %) but is no better in the median than N1.
- **Not an improvement over uniform z_D in the bulk** (R1 median |err| 6.0 vs N1 5.5): the rule's evidence is the light end, where N1 fixes three nuclei R1 misses by 20 to 37 points.
- **⁴He is the only miss and it is not shell:** shell = 0 there. It is the one nucleus where the production port cap (⁴He −4.4 %) and the uncapped-edge assembly differ most, so this decomposition, not the share, is the likelier cause; not tested.
- Checks: 24 (4 rules × 2 columns × 3 criteria); columns duplicate each other, so 12 independent. N1 passes C2 and C3, passes C1 for 3 of 4 nuclei.
- Nothing wired. The Lean class compiled in addendum 5.

## Addendum 5: N1 in the production capped assembly, and the Lean class compiled (preregistered in `PREREGISTRATION_CAPPED.md`; probe `capped_probe.py`, witness `capped-share.witness.json`)
All numbers use the corpus `coulomb_energy_mev`; shell is 0 for A ≤ 40. Columns: **P** production capped edges + capped cells; **U** uncapped edges × N1 + cells (addendum 4); **K** N1 on uncapped edge weights + the production capped cells.

- **Production cells equal the uncapped cells exactly** (²H–⁴⁰Ca: `b_strong − Σ c_e w_e` = `cells(bond_share=0)`), so **K ≡ U to every printed digit**. The port cap acts on edges only; there is no separate "capped cells" assembly to move ⁴He. The declared prediction (K ≈ U means the miss is the share) is what happened.
- **What the production cap implies for the share:** s_eff = Σ c_e w_e / Σ w_e is **1.00** for ³H and ⁴He (edges uncapped there), **0.49** at ¹⁶O and **0.39** at ⁴⁰Ca. N1 gives 0.85, 0.72, 0.64, 0.61. So production's cap already is an edge-share rule, and it gives ⁴He a share of 1 where N1 gives 0.72.
- **Errors, corpus Coulomb:** ²H +2.4 (P and N1), ³H +7.7 (P) / −3.6 (N1), ³He +8.4 / −4.0, **⁴He −6.3 (P) / −18.8 (N1)**, ¹⁶O −17.3 / −5.5, ⁴⁰Ca −20.6 / −0.3. Over A = 5..40: P median signed **−15.7 %**, median |err| 15.9 %, worst per-A band 20.9 %; N1 +0.4 %, 5.5 %, 8.4 %.
- **Conclusion on ⁴He:** the miss is the share, not the decomposition: the cap's s_eff = 1 for the 6-edge, all-t=2 ⁴He complex is what reproduces it, and N1's exponent n_t/n_e = 4/6 gives 0.72. A rule must give ⁴He ≈ 1 and ¹⁶O ≈ 0.5 and ⁴⁰Ca ≈ 0.4; N1 satisfies the first only at ²H/³H. N1 improves the bulk over production's cap by 15 points of median error and loses 12 points at ⁴He. Cell content as n_t/n_e does not put ⁴He at 1 (its edges are each in two of four triangles: ratio 0.67); a rule on tetrahedra (⁴He is exactly one tetrahedron) is the untested candidate, but N6 (6 n_tet/n_e) gives s = z_D at ⁴He, which is worse.
- **Lean:** `QOU/Nuclear/EdgeShareIsMarkovPowerOfCells.lean` compiles under `scripts/lean-verify.sh` (lean-direct, exit 0, sorry-free). Class only, no instance, shape not derived.
- **Not wired.** A Conditional row would need the owner's go and a rerun of the 2542-nucleus table; the evidence for N1 is the light end plus bulk bias, and it makes ⁴He worse than production.
