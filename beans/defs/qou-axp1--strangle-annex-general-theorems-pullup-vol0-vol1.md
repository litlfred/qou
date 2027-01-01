---
# qou-axp1
$schema: bean/1.0.0
title: 'Strangulation Pull-Up: generalize Annex C/H/I/J algebraic & geometric theorems into Volumes 0–1 for non-Standard-Model reuse'
status: in-progress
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
updated_at: 2027-01-01T00:02:40Z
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
- [x] **Tranche A1 (Annex I -> Vol 0):** Pull all 10/10 particle-free Lean-verified blocks of `appendix-finite-duality` (finite duality over ordered rings) into `meqou-foundations` — **PR #22289** (`b7a59e7bbdc`, `ready-to-merge`, `merge-guard PASS`): moved all 10 theorems + 10 `-proof` companions + 13 QA attestation sidecars into `folio/meqou-foundations/quantum-networks-and-entanglement/` under `sec:finite-duality-ordered-rings`, kept Annex I (`app:finite-duality`) via thin signpost `prose:finite-duality-signpost`, retargeted all 9 inbound `meqou-standard-model` callers + `chapter-overview.md` + `definition-index.md`, `paper-preflight` PASS (Vol 0 / Vol 2 / Annexes), `16/16` ratchets clean.
- [x] **Tranche A2 (Annex C Hecke & Flags -> Vol 0 `braids-and-knots`):** **PR #22323** (`e95eb2c4af86`, `Closes #22313`, `ready-to-merge`, `merge-guard 10/10 PASS`): lifted all 13 blocks (`gauge-hecke-realization` -> `conj:groupoid-hecke-realization`, `gauge-hecke-braid-three-faithful` -> `prop:hecke-braid-three-faithful`, `hecke-image-of-braid-words` -> `rem:hecke-image-of-braid-words-scope`, `hecke-algebra-of-flags` -> `prop:hecke-algebra-of-complete-flags`, `hecke-algebra-at-two-counts-flags` -> `prop:three-strand-hecke-at-two-fano-flags`, `plaquette-loop-area-law` -> `prop:plaquette-tiling-area-law-creutz-ratio`, `skew-primitive-braid-commutation` -> `prop:skew-primitive-coproduct-braid-commutation`, `sm-colour-three-strand-action` -> `prop:rank-three-octonion-and-jimbo-three-strand-commutation`, `sm-colour-schur-weyl-commutant` -> `prop:three-strand-sl3-schur-weyl-commutant`, `sm-colour-homfly-level-three` -> `prop:ocneanu-trace-level-three-row-cap`, `sm-colour-product-crossing-not-hecke` -> `prop:product-of-hecke-crossings-is-cubic`, `hecke-sign-channel-is-fermi` -> `prop:two-strand-hecke-exclusion-and-symmetric-channels`, `markov-trace-keeps-both-channels` -> `prop:two-row-markov-trace-weights-both-channels`) + 11 `-proof` companions + intro into `folio/meqou-foundations/braids-and-knots/` (`sec:hecke-flags-and-exclusion-channel`) using *exclusion channel* / *symmetric channel* and *writhe character* (`0` particle/SM/`colour`/`flavour`/`fermi`/`wedge` words in Vol 0, `0` forward cross-volume edges, 13 thin SM specialization blocks retained in Annex C, 24 cold 3-RT `proof-narrative-lean-equiv` `pass` attestations, `paper-preflight` PASS Vol 0 & Annexes, `16/16` ratchets clean).
- [x] **Tranche A3 (Annex C Bring & `S_5` Geometry -> Vol 1 `brings-surface`):** **PR #22304** (`10f963b4d506`, `Closes #22301`, `ready-to-merge`, `merge-guard 10/10 PASS`): lifted all 11 theorems (`strand-count-from-bring` -> `prop:bring-five-strand-count`, `bring-twist-flips-hypercharge` -> `prop:bring-orientation-twist-flips-levi-grading`, `units-see-only-the-sign-of-s5` -> `prop:s5-unit-characters-factor-through-sign`, `hypercharge-sign-is-bring-orientation` -> `prop:levi-grading-sign-is-bring-orientation`, `strands-are-bring-elliptic-quotients` -> `prop:strands-as-bring-elliptic-quotients`, `index-five-subgroups-are-point-stabilisers` -> `prop:s5-index-five-subgroups-are-point-stabilisers`, `bring-conjugation-on-gm` -> `prop:bring-conjugation-on-multiplicative-group`, `complex-volume-sign-placement` -> `prop:complex-volume-levi-sign-placement`, `hypercharge-glue-witt-class` -> `prop:pointed-witt-glue-sign-blindness`, `hypercharge-glue-aligns-orientations` -> `prop:pointed-witt-glue-aligns-orientations`, `stokes-area-on-bring` -> `prop:flat-nonabelian-stokes-on-bring`) + 11 `-proof` companions + intro into `folio/meqou-geometry-and-mass/brings-surface/` (`sec:bring-levi-grading-witt-stokes`) using *writhe character*, *Levi grading*, *split strand bundle (3, 2)*, *Bring orientation twist*, *Witt glue*, *flat*, *chiral / amphichiral* (`0` particle/SM words in Vol 1, `0` forward cross-volume edges, 11 thin SM specialization blocks retained in Annex C, 22 cold 3-RT `proof-narrative-lean-equiv` `pass` attestations, `paper-preflight` PASS Vol 1 & Annexes, `16/16` ratchets clean).
- [x] **Tranche A4 (Annex C Exterior Algebra & Anomaly Cubics -> Vol 0):** Promoted 10 Lean-verified theorems (+ 5 `-proof` + 1 intro = 16 particle-free Vol 0 blocks) into `folio/meqou-foundations/quantum-observable-universes/` (`sec:exterior-strand-algebra-levi-grading`) — **PR #22322** (`62eccf57aaf`, `ready-to-merge`, `merge-guard PASS`, `0` edits to `appendix-standard-model.ts`): `odd-rank-exterior-chirality`, `split-bundle-five-unique`, `exclusion-channel-exterior-square`, `levi-grading-fermat-cubic`, `even-exterior-z16-neutral-singlet`, `unit-tangent-lift-blind-to-levi-sign`, `split-bundle-label-trading-one-factor`, `split-bundle-cross-symmetry-single-norm`, `split-bundle-reflection-single-norm`, `two-stage-split-norm-ratio-scale-free`; all 10 Annex C blocks narrowed in place to specialize Vol 0, 20 `proof-narrative-lean-equiv` attestations stamped, `paper-preflight` PASS (Vol 0 / Annexes), `16/16` ratchets clean.
- [x] **Tranche A5a (Annex C Cayley / Drift / Pressure / Ellipse / Trace-Action / Full-Twist -> Vol 0):** Promoted 6 zero-Vol-2-dep Lean-verified cores (+ 5 `-proof` + 1 intro = 12 particle-free Vol 0 blocks) into `folio/meqou-foundations/quantum-universes/` (`sec:ring-first-cayley-drift-trace-cores`) — **PR #22334** (`6b638e314df`, `ready-to-merge`, `merge-guard PASS`, `0` edits to `appendix-standard-model.ts`): `cleared-skew-cayley-unitarity`, `tetrahedral-drift-sweedler-euler`, `braided-monodromy-pressure`, `cleared-algebraic-ellipse-chain`, `weighted-trace-action-exchange`, `framing-scalar-full-twist-obstruction`; all 6 Annex C blocks narrowed in place, 11 `proof-narrative-lean-equiv` attestations stamped, `paper-preflight` PASS (Vol 0 / Annexes), `16/16` ratchets clean.
- [ ] **Tranche A5b (Annex C Plancherel / Koszul / Two-Port Transfer Cores -> Vol 1, post-#22309):** Generalize & pull `higgs-plancherel-and-spectral-quartic`, `photon-twisted-koszul-and-generic-bsm-pullback`, `two-port-transfer-channel-calculus`, and `gqou-multiindex-transfer-and-quantum-pressure-unification` into Vol 1 once `#22309` lands.
- [x] **Tranche A6a (Annex H -> Vol 1):** Pull all 31/31 non-proof + 25 `-proof` blocks (56 blocks, 171 files incl. `fivetwo-cubic-field.lean`) of `appendix-knot-stokes-data` into new Vol 1 chapter `folio/meqou-geometry-and-mass/knot-stokes-data/` (`chap:knot-stokes-data`) — **PR #22299** (`1bae4cc4ddd`, `ready-to-merge`, `merge-guard PASS`): 0 particle words (`three-particle chain` -> `three-strand chain`), 30 QA attestations moved + 6 refreshed, Annex H kept as thin signpost `prose:knot-stokes-data-signpost`, `QOUBlocks` shadow glob updated, `paper-preflight` PASS (Vol 1 / Annexes), `16/16` ratchets clean.
- [x] **Tranche A6b-prep (Ring-first Hecke transfer-matrix core -> Vol 0):** Promoted `def:hecke-transfer-matrix-operator` (`QOU.Archimedean.transferMatrixOf`), `prop:hecke-transfer-matrix-identities` + `-proof` (`QOU.Confinement.RingFirst.transfer_matrix_identities`), and `def:hecke-chebyshev-crossing-coefficients` into Volume 0 `folio/meqou-foundations/dynamics-of-the-vacuum/` (`sec:vacuum-transfer`) — **PR #22309** (`c991e978233`, `ready-to-merge`, `merge-guard PASS`, strictly disjoint from `#22302` / `#22299` / `#22289` / `#22284` / `#22275`): 0 particle words, Vol 2 specializations (`def:transfer-matrix-operator`, `prop:transfer-matrix-identities`, `def:chebyshev-torus-coefficients`) wired in place, 4 attestations written/refreshed, `paper-preflight` PASS (Vol 0 / Vol 2), `16/16` ratchets clean.
- [ ] **Tranche A6b (Annex J -> Vol 0/1, post-#22302):** Pull the remaining particle-free general transfer-matrix blocks from `appendix-transfer-matrices` into Vol 0/1 once `#22302` lands.

## Guardrails
- Check `docs/audits/matrix-use-baseline.json` and `scripts/strangler-ratchet-diff.py --fast --jobs 1` before moving any `.lean`-backed block so chapter-keyed baselines stay 16/16 clean.
- Coordinate with `qou-v5c1` (`#21674`, `#21682`, `#21687`) and `qou-sm5m` (Master Theorems I–V) to avoid duplicate moves.
- Every pulled Vol 0/1 block must pass the strict particle-free audit (`0` particle hits) and `paper-preflight.sh` across all touched volumes.

## Approved Volume 0–1 General-Term Dictionary (owner approved `2026-12-31T22:43:07Z`, Option 1)
Every block pulled up into Volumes 0–1 under Tranches A2–A5 uses these canonical mathematical terms; Volume 2 and Annex C keep the Standard Model terms as 1-line specializations (preserving existing labels via `renamedFrom` or thin specialization blocks):

| SM term (Vol 2 / Annex C) | Approved Vol 0–1 general term | Mathematical definition |
|---|---|---|
| Charge line / Coulomb charge | **Writhe character** | Homomorphism `B_n -> Z` / per-strand framing weight `Q : R^n -> R` |
| Hypercharge (`Y`, `Y_0`) | **Balanced Levi grading** | Unique trace-zero, cubic-vanishing weight on `R^(p+r) = R^p + R^r` |
| Colour (3) + weak (2) strands | **Split strand bundle `(p, r)`** | `p` unordered (exterior) strands + `r` order-sensitive (flag/doublet) strands |
| One generation / 16 Weyl states / `nu_R` | **Even exterior module `Lambda^even R^(2k+1)`** (and **trivial singlet `Lambda^0`**) | `Z_2`-graded exterior algebra of an odd-rank free `R`-module (`rank = 2^(2k)`) |
| Fermi pair / Fermi channel | **Exclusion channel** (paired with **symmetric channel**) of `H_n(q)` | Hecke sign representation `T_i |-> -q^-1` (`Lambda^2 V`) |
| Weinberg angle (`sin^2 theta_W = 3/8`) | **Split trace-norm ratio** | Scale-free ratio `tr(T^2)/tr(Q^2)` of a `(p, r)` Levi split on `Lambda^even R^(p+r)` |
| Weak triplet | **Trace-zero `sl_2` (adjoint) block** | `End_0(R^2)` over the quadratic extension `R[q]` |
| CKM / PMNS mixing matrix | **Cleared skew-Cayley unitary** | Division-free Cayley transform `(I - A)(I + A)^-1` over `[CommRing R]` |
| Higgs Plancherel quartic | **Plancherel spectral quartic** | Polynomial relation between 2-row Hecke/Plancherel weight and quartic invariant |
| Bring hypercharge orientation / Witt glue | **Bring orientation cocycle & Witt glue** | Action of `sgn(S_5)` and orientation reversal on Bring's 5 elliptic quotients |

### Naming Principle (owner directive `2026-12-31T22:46:07Z`)
Prefer crisp, mathematically standard AND physically suggestive terms in Volumes 0–1 (e.g. **writhe character**, **Levi grading**, **chiral** / **symmetric** / **antisymmetric**, **flat**, **spectral quartic**, **Bring orientation twist**, **Witt glue**, **skew-Cayley unitary**, **adjoint triplet**, **neutral singlet**) — zero Standard Model species names, maximum physical/geometric intuition.
- `2026-12-31T22:46:43Z` (owner refinement): use **exclusion channel** (paired with **symmetric channel**) for the `T_i |-> -q^-1` channel (explicitly **not** `wedge channel`).
- `2026-12-31T23:48:57Z` (owner refinement): use **balanced Levi grading** (not `chiral grading`, which clashes with Vol 0 `q <-> q^-1` chirality, and not `Fermat-cubic Levi grading`).
