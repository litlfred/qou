---
# qou-axp1
$schema: bean/1.0.0
title: 'Strangulation Pull-Up: generalize Annex C/H/I/J algebraic & geometric theorems into Volumes 0–1 for non-Standard-Model reuse'
status: todo
type: epic
priority: high
tags:
    - strangler
    - pullback
    - volume-0
    - volume-1
    - annexes
    - non-standard-model
created_at: 2026-12-31T22:39:22Z
updated_at: 2026-12-31T22:39:22Z
parent: qou-stm0
related: [qou-sm5m, qou-v5c1, qou-pt00, qou-dq3c]
---

Owner directive (`2026-12-31 22:38Z`, verbatim):
> "are any of the apdx generalizabld and able to pull back to Vol 1? ... put as part of strangulation pattern so that we can reuse results in non-std-mdoel"

## Strangulation Pull-Up Pattern
Whenever an Annex theorem (especially in Annex C `appendix-standard-model`, Annex H `appendix-knot-stokes-data`, Annex I `appendix-finite-duality`, or Annex J `appendix-transfer-matrices`) holds over `[CommRing R]`, `H_n(q)`, Bring's surface, or general rank `(r_V, N_g)` without relying on Standard Model species names or empirical inputs:
1. **Strangle out SM terminology & gratuitous post-`tau`/field hypotheses** (`QOU.*` Lean modules stay over `[CommRing R]`, particle-free).
2. **Pull the generalized theorem up into Volume 0 (`meqou-foundations`) or Volume 1 (`meqou-geometry-and-mass`)**, preserving Vol 0–1 strict particle-free hygiene (`0` particle names, `0` empirical citations).
3. **Reduce the Annex / Volume 2 SM block to a short specialization/corollary** referencing the upstream Vol 0/1 theorem, keeping existing labels valid via `renamedFrom` or thin specialization blocks so zero cross-references break.
4. **Reuse in non-Standard-Model domains:** fluids, condensed matter, chemistry, nuclear networks, dark `SU(7)`, and arbitrary rank-`N` braided models cite Vol 0/1 directly with zero SM dependency.

## Measured 11-Annex Baseline (`origin/main`, `2026-12-31`)
| Annex (`folio/meqou-annexes/`) | Non-proof | Particle-free now | Lean-linked | Pull-up disposition |
|---|---:|---:|---:|---|
| Annex C `appendix-standard-model` | 185 | 49 | 129 | **Primary target** — 49 already particle-free + ~12 SM-dressed algebraic cores |
| Annex H `appendix-knot-stokes-data` | 31 | 25 | 25 | **High** — `q`-series / Habiro / `4_1` & `5_2` Stokes resurgence -> Vol 1 |
| Annex I `appendix-finite-duality` | 10 | 10 | 10 | **100% ready** — finite duality over ordered rings -> Vol 0 |
| Annex J `appendix-transfer-matrices` | 49 | 19 | 4 | **Medium-high** — general transfer/interaction matrices -> Vol 0/1 |
| Annex D `appendix-surreals` | 144 | 132 | 72 | Stay in Annexes (non-Archimedean extension; pull only core divided-power lemmas if cited by Vol 0/1) |
| Annexes A, B, E, F, G, K | 251 | 196 | 29 | Reference atlas, algorithms, Lean architecture, glossary, classical refs, closed-access index — stay in Annexes |

## Six Strictly Disjoint Pull-Up Tranches (Coordinate with `qou-v5c1` PRs `#21674`/`#21682`/`#21687`)
- [ ] **Tranche A1 (Annex I -> Vol 0):** Pull all 10/10 particle-free Lean-verified blocks of `appendix-finite-duality` (finite duality over ordered rings) into `meqou-foundations`.
- [ ] **Tranche A2 (Annex C Hecke & Flags -> Vol 0/1):** Generalize & pull `gauge-hecke-realization`, `gauge-hecke-braid-three-faithful`, `hecke-image-of-braid-words`, `hecke-algebra-of-flags`, `hecke-algebra-at-two-counts-flags`, `plaquette-loop-area-law`, `sm-colour-schur-weyl-commutant`, `sm-colour-homfly-level-three`, `hecke-sign-channel-is-fermi`, `markov-trace-keeps-both-channels`.
- [ ] **Tranche A3 (Annex C Bring & `S_5` Geometry -> Vol 1 `brings-surface`):** Generalize & pull `strand-count-from-bring`, `bring-twist-flips-hypercharge`, `units-see-only-the-sign-of-s5`, `hypercharge-sign-is-bring-orientation`, `strands-are-bring-elliptic-quotients`, `bring-conjugation-on-gm`, `index-five-subgroups-are-point-stabilisers`, `stokes-area-on-bring`, `complex-volume-sign-placement`, `hypercharge-glue-witt-class`.
- [ ] **Tranche A4 (Annex C Exterior Algebra & Anomaly Cubics -> Vol 0/1):** Generalize to odd-rank exterior algebra `Lambda^even R^(2k+1)` & Fermat-cubic balance over `[CommRing R]`: `odd-strands-force-chirality`, `hypercharge-fermat-cubic`, `weyl-fermion-count-mod-sixteen`, `colour-strand-count`, `fermi-pair-wedge`, `btest-weinberg-unification-scale-free`, `weak-triplet-quadratic-extension`, `label-trading-one-factor`.
- [ ] **Tranche A5 (Annex C Cayley / Plancherel / Koszul / Transfer Cores -> Vol 1):** Generalize & pull `skew-cayley-ckm-cleared-unitarity`, `higgs-plancherel-and-spectral-quartic`, `photon-twisted-koszul-and-generic-bsm-pullback`, `two-port-transfer-channel-calculus`, `tetrahedral-drift-sweedler-mean-and-euler-operator`, `quantum-pressure-gradient-braided-origin`, `gqou-multiindex-transfer-and-quantum-pressure-unification`, `kaplan-manohar-ellipse-chain`.
- [ ] **Tranche A6 (Annex H & J -> Vol 1):** Pull the 25/31 particle-free Lean-verified Stokes blocks (`appendix-knot-stokes-data`) and 19/49 particle-free general transfer-matrix blocks (`appendix-transfer-matrices`) into Vol 1 (`knot-volumes` / `mass-endomorphism` / `braid-networks`).

## Guardrails
- Check `docs/audits/matrix-use-baseline.json` and `scripts/strangler-ratchet-diff.py --fast --jobs 1` before moving any `.lean`-backed block so chapter-keyed baselines stay 16/16 clean.
- Coordinate with `qou-v5c1` (`#21674`, `#21682`, `#21687`) and `qou-sm5m` (Master Theorems I–V) to avoid duplicate moves.
- Every pulled Vol 0/1 block must pass the strict particle-free audit (`0` particle hits) and `paper-preflight.sh` across all touched volumes.

