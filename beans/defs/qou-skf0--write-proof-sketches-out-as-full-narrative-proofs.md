---
# qou-skf0
$schema: bean/1.0.0
title: Write proof sketches out as full narrative proofs (45 Proof (sketch) blocks + 25 candidates)
status: in-progress
type: epic
priority: normal
tags:
    - narrative-proof
    - proof-sketch
created_at: 2026-12-18T18:55:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-lpep
---

Owner, 2026-12-18 (thread "Add proof sketch and Lean-verified labels"): *"dispatch agent to work sketches -> full proofs. put in appropriate milestone"*. Milestone qou-lpep (Exposition & paper), epic qou-uisz (Fill missing narrative proofs).

Since qou PR #15556 (with folio-assistant-sci #324, cat-harness-tools #2693) a proof block with `sketch: true` renders "Proof (sketch)" and QA warns (`proof-sketch`). Goal: each one becomes a full human narrative proof, then `sketch: true` is removed.

## Rules
- A full proof is a complete argument from definitions and proved results, readable without the Lean; no empirical values, no fitting, no measured inputs in a proof.
- Proofs of conjectures (`of: conj:...`, 34 here): a full proof PROVES the conjecture, so promote it to a provable kind (qou-lean-rules §3b "Up": review dependents in the same PR). If it cannot be proved, keep `sketch: true` and say in a status authorNote which step is missing. Never present a conditional argument as a proof.
- Lean: where the result has Lean, the narrative must match it (lean-semantic-equivalent ruling). Prefer writing Lean first when feasible.
- Math changes need Carl's tap before a PR opens ("ask before any math PR"): batch by chapter, one card per batch.
- Run `scripts/gen-block-jsonld.sh` and `scripts/proof-of-reciprocity-audit.py --check` before each PR.

## Provable results (11): write the proof out
- [ ] `prf:fl-action-multiplicative` (of `prop:fl-action-multiplicative`) — `folio/fothleitner2003-quaternionic-flags/flag-manifolds/fl-action-multiplicative-proof.ts`
- [ ] `prf:fl-embeddings-respect` (of `lem:fl-embeddings-respect`) — `folio/fothleitner2003-quaternionic-flags/flag-manifolds/fl-embeddings-respect-proof.ts`
- [ ] `prf:fl-leaves-in-cells` (of `prop:fl-leaves-in-cells`) — `folio/fothleitner2003-quaternionic-flags/flag-manifolds/fl-leaves-in-cells-proof.ts`
- [ ] `prf:skewed-cohomologous` (of `lem:skewed-cohomologous`) — `folio/leitner2005-formal-groups/deformation-theory/skewed-cohomologous-proof.ts`
- [ ] `prf:mi-sw-abelianisation` — `folio/quantum-observable-universe/brings-surface/mi-sw-abelianisation-proof.ts`
- [ ] `prf:quantum-peter-weyl-sketch` (of `prop:quantum-peter-weyl`) — `folio/quantum-observable-universe/fluid-dynamics/quantum-peter-weyl-proof.ts`
- [ ] `prf:topological-decomposition-mass` — `folio/quantum-observable-universe/mass-endomorphism/topological-mass-conjecture-proof.ts`
- [ ] `prf:topological-mass` — `folio/quantum-observable-universe/mass-endomorphism/topological-mass-proof.ts`
- [ ] `prf:flavor-mass-splitting-bound` — `folio/quantum-observable-universe/mass-theory/flavor-mass-splitting-bound-proof.ts`
- [ ] `prf:frobenius-self-duality-forces-lp-dual-extraction` — `folio/quantum-observable-universe/mass-theory/frobenius-self-duality-forces-lp-dual-extraction-proof.ts`
- [ ] `prf:u1-equivariant-reduction` — `folio/quantum-observable-universe/quantum-observable-universes/u1-equivariant-reduction-proof.ts`

## Conjectures (34): prove and promote, or name the missing step
- [ ] `prf:q-spectral-sobolev-sketch` (of `conj:q-spectral-sobolev`) — `folio/quantum-observable-universe/fluid-dynamics/p1-spectral-sobolev-proof.ts`
- [ ] `prf:topological-mass-dilogarithm-sketch` (of `conj:topological-mass-dilogarithm`) — `folio/quantum-observable-universe/mass-endomorphism/topological-mass-dilogarithm-proof.ts`
- [ ] `prf:alpha-k-derivation-procedure-sketch` (of `conj:alpha-k-derivation-procedure`) — `folio/quantum-observable-universe/mass-theory/alpha-k-derivation-procedure-proof.ts`
- [ ] `prf:archimedean-functor-uniqueness-sketch` (of `conj:archimedean-functor-uniqueness`) — `folio/quantum-observable-universe/mass-theory/archimedean-functor-uniqueness-proof.ts`
- [ ] `prf:atom-word-mass-derivation-sketch` (of `conj:atom-word-mass-derivation`) — `folio/quantum-observable-universe/mass-theory/atom-word-mass-derivation-proof.ts`
- [ ] `prf:bond-order-eq-jet-degree-sketch` (of `conj:bond-order-eq-jet-degree`) — `folio/quantum-observable-universe/mass-theory/bond-order-eq-jet-degree-proof.ts`
- [ ] `prf:calibration-cohomology-alignment-sketch` (of `conj:calibration-cohomology-alignment`) — `folio/quantum-observable-universe/mass-theory/calibration-cohomology-alignment-proof.ts`
- [ ] `prf:chirality-residue-mass-term-sketch` (of `conj:chirality-residue-mass-term`) — `folio/quantum-observable-universe/mass-theory/chirality-residue-mass-term-proof.ts`
- [ ] `prf:curvature-rank-gb-stratification-sketch` (of `conj:curvature-rank-gb-stratification`) — `folio/quantum-observable-universe/mass-theory/curvature-rank-gb-stratification-proof.ts`
- [ ] `prf:cyclotomic-depth3-dimension-synthesis-sketch` (of `conj:cyclotomic-depth3-dimension-synthesis`) — `folio/quantum-observable-universe/mass-theory/cyclotomic-depth3-dimension-synthesis-proof.ts`
- [ ] `prf:cyclotomic-dimension-synthesis-all-depths-sketch` (of `conj:cyclotomic-dimension-synthesis-all-depths`) — `folio/quantum-observable-universe/mass-theory/cyclotomic-dimension-synthesis-all-depths-proof.ts`
- [ ] `prf:graded-hecke-energy-truncation-bound-sketch` (of `conj:graded-hecke-energy-truncation-bound`) — `folio/quantum-observable-universe/mass-theory/graded-hecke-energy-truncation-bound-proof.ts`
- [ ] `prf:hecke-mass-trace-sketch` (of `conj:hecke-mass-trace`) — `folio/quantum-observable-universe/mass-theory/hecke-mass-trace-proof.ts`
- [ ] `prf:hook-weight-derivation-sketch` (of `conj:hook-weight-derivation`) — `folio/quantum-observable-universe/mass-theory/hook-weight-derivation-proof.ts`
- [ ] `prf:mass-tower-coefficient-stratification-sketch` (of `conj:mass-tower-coefficient-stratification`) — `folio/quantum-observable-universe/mass-theory/mass-tower-coefficient-stratification-proof.ts`
- [ ] `prf:symbolic-character-table-sketch` (of `conj:symbolic-character-table`) — `folio/quantum-observable-universe/mass-theory/symbolic-character-table-proof.ts`
- [ ] `prf:three-calibration-inputs-sketch` (of `conj:three-calibration-inputs`) — `folio/quantum-observable-universe/mass-theory/three-calibration-inputs-proof.ts`
- [ ] `prf:transfer-matrix-level-independence-sketch` (of `conj:transfer-matrix-level-independence`) — `folio/quantum-observable-universe/mass-theory/transfer-matrix-level-independence-proof.ts`
- [ ] `prf:unified-curvature-rank-mass-formula-sketch` (of `conj:unified-curvature-rank-mass-formula`) — `folio/quantum-observable-universe/mass-theory/unified-curvature-rank-mass-formula-proof.ts`
- [ ] `prf:wenzl-bridge-applicability-qou-sketch` (of `conj:wenzl-bridge-applicability-qou`) — `folio/quantum-observable-universe/mass-theory/wenzl-bridge-applicability-qou-proof.ts`
- [ ] `prf:wigner-coefficient-derivation-sketch` (of `conj:wigner-coefficient-derivation`) — `folio/quantum-observable-universe/mass-theory/wigner-coefficient-derivation-proof.ts`
- [ ] `prf:bar-involution-invariance-sketch` (of `conj:bar-involution-invariance`) — `folio/quantum-observable-universe/nuclear-interactions/bar-involution-invariance-proof.ts`
- [ ] `prf:gravity-spectral-prefactor-sketch` (of `conj:gravity-spectral-prefactor`) — `folio/quantum-observable-universe/observations/gravity-spectral-prefactor-proof.ts`
- [ ] `prf:baryon-product-from-alt-sketch` (of `conj:baryon-product-from-alt`) — `folio/quantum-observable-universe/predicted-spectra/baryon-product-from-alt-proof.ts`
- [ ] `prf:em-coupling-bring-zero-mode-sketch` (of `conj:em-coupling-bring-zero-mode`) — `folio/quantum-observable-universe/predicted-spectra/em-coupling-bring-zero-mode-proof.ts`
- [ ] `prf:photon-ir-zero-mode-bring-sketch` (of `conj:photon-ir-zero-mode-bring`) — `folio/quantum-observable-universe/predicted-spectra/photon-ir-zero-mode-bring-proof.ts`
- [ ] `prf:observability-q-independent-sketch` (of `conj:observability-q-independent`) — `folio/quantum-observable-universe/quantum-observable-universes/observability-q-independent-proof.ts`
- [ ] `prf:q-dilogarithm-unique-sketch` (of `conj:q-dilogarithm-unique`) — `folio/quantum-observable-universe/quantum-observable-universes/q-dilogarithm-unique-proof.ts`
- [ ] `prf:qou-obstruction-reduction-sketch` (of `conj:qou-obstruction-reduction`) — `folio/quantum-observable-universe/stochastic-mechanics/qou-obstruction-reduction-proof.ts`
- [ ] `prf:q-gl-classical-limit-sketch` (of `conj:q-gl-classical-limit`) — `folio/speculative-open-problems/q-geometric-langlands/q-gl-classical-limit-proof.ts`
- [ ] `prf:q-gl-fiber-functor-sketch` (of `conj:q-gl-fiber-functor`) — `folio/speculative-open-problems/q-geometric-langlands/q-gl-fiber-functor-proof.ts`
- [ ] `prf:q-gl-obstruction-calc-sketch` (of `conj:q-gl-obstruction-calc`) — `folio/speculative-open-problems/q-geometric-langlands/q-gl-obstruction-calc-proof.ts`
- [ ] `prf:q-hecke-eigenvalue-sketch` (of `conj:q-hecke-eigenvalue`) — `folio/speculative-open-problems/q-geometric-langlands/q-hecke-eigenvalue-proof.ts`
- [ ] `prf:q-oper-hecke-sketch` (of `conj:q-oper-hecke`) — `folio/speculative-open-problems/q-geometric-langlands/q-oper-hecke-proof.ts`

## Candidates (QA `proof-sketch-candidate`): review, then set `sketch: true` or `sketch: false`
- `folio/quantum-observable-universe/braids-and-knots/q-casimir-exists-proof.ts`: defers: "is standard"
- `folio/quantum-observable-universe/braids-and-knots/quantum-weyl-colour-swap-is-lusztig-proof.ts`: defers: "is standard"
- `folio/quantum-observable-universe/braids-and-knots/murphy-basis-proof.ts`: defers: "is standard"
- `folio/quantum-observable-universe/braids-and-knots/meson-qcg-fusion-identity-proof.ts`: short (152 chars)
- `folio/quantum-observable-universe/knots-particles-confinement/q-normal-perpendicular-proof.ts`: short (139 chars)
- `folio/quantum-observable-universe/knots-particles-confinement/confinement-level-unique-proof.ts`: defers: "standard argument"
- `folio/quantum-observable-universe/appendix-surreals/grothendieck-period-proton-pin-bridge-proof.ts`: defers: "analogous"
- `folio/quantum-observable-universe/appendix-mass-binding-algorithms/fivetwo-stokes-unimodular-proof.ts`: defers: "omitted here"
- `folio/quantum-observable-universe/quantum-observable-universes/reeb-u1-chart-swap-proof.ts`: says "heuristic"
- `folio/quantum-observable-universe/mass-theory/mtower-q-base-proof.ts`: short (45 chars)
- `folio/quantum-observable-universe/mass-theory/confinement-categorical-proof.ts`: defers: "analogous"
- `folio/quantum-observable-universe/mass-theory/mtower-jacobi-triple-product-rothe-proof.ts`: defers: "analogously"
- `folio/quantum-observable-universe/mass-theory/spin-involution-lp-dual-invariance-proof.ts`: defers: "analogous"
- `folio/quantum-observable-universe/mass-theory/ideal-tetrahedron-law-of-sines-proof.ts`: defers: "is similar"
- `folio/quantum-observable-universe/mass-theory/flavor-split-substrate-proof.ts`: short (109 chars)
- `folio/quantum-observable-universe/mass-theory/sl2-period-conserved-quantity-proof.ts`: defers: "straightforward"
- `folio/quantum-observable-universe/mass-endomorphism/topological-mass-holonomy-proof.ts`: says "heuristic"
- `folio/quantum-observable-universe/mass-endomorphism/explicit-central-idempotent-cross-checks-proof.ts`: defers: "is standard"
- `folio/quantum-observable-universe/predicted-spectra/skein-finiteness-bound-proof.ts`: says "heuristic"
- `folio/quantum-observable-universe/nuclear-interactions/jucys-murphy-four-row-wigner-cusp-proof.ts`: defers: "analogous"
- `folio/quantum-observable-universe/nuclear-interactions/wigner-spin-isospin-singlet-proof.ts`: defers: "is standard"
- `folio/quantum-observable-universe/nuclear-interactions/nuclear-chamber-groebner-basis-proof.ts`: defers: "is standard"
- `folio/leitner2005-formal-groups/commutative-approximation/fg1-to-spl1-proof.ts`: defers: "analogous"
- `folio/leitner2005-formal-groups/commutative-approximation/weak-deformation-family-proof.ts`: defers: "analogous"
- `folio/leitner2005-formal-groups/commutative-approximation/integration-proof.ts`: says "sketched"; defers: "analogous"
- `folio/leitner2005-formal-groups/commutative-approximation/commutator-lemma-proof.ts`: defers: "analogous"
- `.../mass-theory/plancherel-term-7-formulation-proof.ts`: title says "Proof sketch" but the argument reads complete (conditional); left for review
- `.../mass-theory/qbeta-c4-from-c3-c8-product-identity-proof.ts`: title says "Proof sketch" but the argument reads complete (conditional); left for review

## 2026-12-19 takeover (session_0151ZZJxP8ors6daM5XwDawq, project QOU thread "Write proof sketches as full proofs")
- Old swarm's threads stalled; this thread owns skf0 now.
- PR #15780 opened: SYT bridge Lean (branch claude/skf0-syt-bridge; owner tapped "Open PR"). lean-direct exit 0, standard axioms only.
- E5.2 (Foth–Leitner Lemma 5.5 false for n>=3): accepted by owner 2026-12-18 per commit 4882b272b0 on branch claude/skf0-e52-accept (no PR yet).
- E5.3 (Theorem 5.7 false at n=3): independently re-checked 2026-12-19: rank of Bruhat 4-vector at Σ f12(A), θ=π/7: 12 (n=3), 20 (n=4); 4 at Weyl point; U(3) Poisson control rank 2. Script: /mnt/project-files/proof-sketches-2026-12-19/e53-rank-check/. Owner card posted (options: erratum with Lean pair [rec] / prose only / keep proposed).
- Remaining 43 `sketch: true` blocks: almost all are conjecture sketches already carrying "not a proof" status notes (PR #15595); none is a quick write-out. Next real items depend on the E5.3 answer (fl-leaves-in-cells, fl-leaves-are-cells, fl-embeddings-respect).

## 2026-12-19 E5.3 landed as a PR
- PR #15801 (branch claude/skf0-e52-accept): erratum E5.3 with its Lean pair (FothLeitner2003/LeavesErratum.lean: theorem_5_7_as_printed with a sorry, theorem_5_7_false proved, rank 12 at c=3/5, s=4/5). It also carries E5.2 accepted and the owner-rulings row. lean-direct exit 0; axioms standard.
- PR #15780 (SYT bridge): preflight green; ready for the merge steward.
- Remaining sketch blocks are conjecture sketches with missing-step notes (PR 15595). No quick conversions are left.

- 2026-12-19: PR 15802, narrowing notes for all 40 sketch blocks plus two Lean special cases (Dirac kernel, content-0 not self-conjugate at n=15). Three owner questions are listed in the audit.

- 2026-12-19 04:40Z: PR 15802 head 2ce8cb6ee6. LP dual attains primal infimum (no attainment assumed); duality for functionals on any f.d. real V; TL_3 trace form tau(xy) indefinite (tau(x^2)=2/d^2-2<0). Sketch Step 4 closed; Step 5 (shadow-price reading) open.
- 2026-12-19 04:45Z: PR 15802 head acc26a5b22. shadow_prices proves Step 5 (dual value = primal inf, u is a subgradient of the value function, complementary slackness). Corollary "every tau-extracted coefficient is a shadow price" holds only for LP dual variables. Audit notes Jones positivity is tau(x* x), not tau(x^2).
- 2026-12-19 04:55Z: PR 15802 head ddf13cf4ef. Length strata = graded pieces (q=1). Rank-one idempotents both depth 1; n=3 block depths 3,2,3 (hand). Q5 (corollary wording), Q6 (depth notion vs sum range) added to handoff owner questions.


## Claim 2026-12-19T15:05Z
Holder: thread "Drain citation and exposition beans" (session_0151ZZJyjnZMK9NuavehPVTU). Starting with the 11 provable sketches. Note for qou-uisz: a fresh scan finds 1 of 1022 results with no proof, and it is the cited prop:coend-ribbon-functional (allowed), so the missing-proof gap is drained.


## Release 2026-12-19T15:10Z
Released by session_0151ZZJyjnZMK9NuavehPVTU: skf0 is already being worked (open PRs 15802, 15780, 15801; commits through 2026-12-19 04:34Z). Not double-claiming.

2026-12-27: claimed `conj:bar-involution-invariance` (thread "Drain the exposition backlog lane"). False as stated: T_w is bar-fixed only for w = 1. Replacement `prop:bar-fixed-normal-forms` with Lean on branch `claude/bar-fixed-normal-forms`, waiting for the owner card.

2026-12-27: owner approved; PR #20301 (issue #20300) is with the merge manager.

2026-12-27: `conj:baryon-product-from-alt` is now `prop:baryon-product-from-alt`, proved in full. Owner approved; PR #20319 (issue #20318) is with the merge manager.

2026-12-27: claimed `prop:skein-finiteness-bound` (thread "Drain the exposition backlog lane", branch `claude/skein-sign`): exact sign of the Skein polynomial `prop:skein-polynomial-sign`, waiting for the owner card.

2026-12-27: owner approved; `prop:skein-polynomial-sign` is PR #20330 (issue #20329), with the merge manager. Next claimed: `conj:transfer-matrix-level-independence` (its Lean already proves the braid-side statement).

2026-12-27: PR #20301 is merged. `prop:transfer-matrix-level-independence` is proved in full on branch `claude/level-independence`, waiting for the owner card.

2026-12-27: PRs #20319 and #20330 are merged.

2026-12-27: #20343 (issue #20342) corrects the two index rows that #20301 and #20319 left under the old conj: labels. When a block is renamed, change its row in notation/definition-index.md too: the generator refreshes only the Lean column.

2026-12-27: read three remaining candidates; none is a real proof as stated. conj:chirality-residue-mass-term is a finite sum split over c_lambda = 0 and its complement, resting on conj:unified-curvature-rank-mass-formula. conj:qou-obstruction-reduction restates its four hypotheses (the Wigner axiom). The product identity c_8 = c_3 c_4 is a one-line monomial identity that rests on closed forms of c_4 and c_8 that are not derived; deriving those closed forms (conj:qbeta-c-k-closed-forms) is the actual work. Not converted: promoting them would only relabel an assumption.

2026-12-27: #20343 merged. conj:transfer-matrix-level-independence is proved (issue #20364, PR #20365); approved by the owner and with the merge thread.

2026-12-27: the closed forms of c_4..c_10 (conj:qbeta-c-k-closed-forms, conj:qbeta-c4-from-c3-c8-product-identity, prop:qbeta-c8-c10-silver-rationals) cannot be derived: they were matched to rungs fitted to the measured Q_beta, and they fail on def:qbeta-d-frame-ck-ladder. Owner card open (cards thread, exposition lane): move them to the Recycle Bin, or keep.

2026-12-27: owner chose "Move all to the bin", then "Merge it": PR #20378 (issue #20377) retires the fitted closed forms c_4..c_10; with the merge thread. Still on fitted c_3..c_5, for a separate owner card: rem:q-beta-categorical-precision-ladder, its context and tables, rem:ck-extraction-from-algebraic-rules and the pages that use them.

- 2026-12-27: the 21 blocks of the fitted Q_beta ladder are in the bin (retired-blocks/qbeta-fitted-ladder); PR #20411 (issue #20410), head 8f4630ca713, stacked on #20378, waits for the owner's answer on the wording card. #20365 merged. Still using a fitted c_3: rem-qstar-decay-sector-q0, epistemic-status-of-calibrations, and the shadow gate prop:q-beta-q-eq-one-shadow-gate (c_3 -> -2).

- 2026-12-27, correction: c_3 = 1/2 of def:qbeta-d-frame-ck-ladder (variable hbar_q) does not contradict the fitted c_3 = -2 (variable b hbar_q^2). #20378 and #20411 (head ae1f38fd7cc) are on hold until the owner confirms with the corrected reason. Shallow clone: run strangler-ratchet-diff with --base, or its fetch fills the disk.

- 2026-12-27: owner confirmed merging #20378 and #20411. The last seven pages on the fitted c_3 are retired in PR #20431 (issue #20429, head 5e77d774212, stacked on #20411); wording card pending.

- 2026-12-27: owner approved PR #20431; with the merge thread.

2026-12-27: bond-order-eq-jet-degree-proof sketch settled by disproof, conjecture retired, PR 20471 (qou-t3bo).



## 2026-12-28 03:44Z slice claimed (24 sketch proofs left on main)
'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo) takes the chapters origin, brings-surface and mechanics-of-the-aether:
- brings-surface/mi-sw-abelianisation-proof.ts
- mechanics-of-the-aether/p1-spectral-sobolev-proof.ts
- mechanics-of-the-aether/qou-obstruction-reduction-proof.ts
- origin/main:folio/speculative-open-problems/q-geometric-langlands/q-gl-classical-limit-proof.ts
- origin/main:folio/speculative-open-problems/q-geometric-langlands/q-gl-fiber-functor-proof.ts
- origin/main:folio/speculative-open-problems/q-geometric-langlands/q-gl-obstruction-calc-proof.ts
- origin/main:folio/speculative-open-problems/q-geometric-langlands/q-hecke-eigenvalue-proof.ts
- origin/main:folio/speculative-open-problems/q-geometric-langlands/q-oper-hecke-proof.ts
The other chapters stay free.


Correction: there is no 'origin' chapter. The five origin/main:… paths above are folio/speculative-open-problems/q-geometric-langlands/.



## 2026-12-28 04:10Z first slice status (session_01Qmmkt96R8sZagXRxRgRnJo)
Five are proved, with Lean and narrative proofs, on the unpushed branch claude/langlands-sketches (backup in /mnt/project-files/proof-sketches/): q-hecke-eigenvalue, q-oper-hecke, q-gl-obstruction-calc, mi-sw-abelianisation and p1-spectral-sobolev. All five statements changed, and the owner card about opening the PR is pending. qou-mgbh and qou-9li9 close with that merge.
Three stay sketches:
- q-gl-classical-limit and q-gl-fiber-functor need an open construction; the missing step is recorded in each block.
- qou-obstruction-reduction rests on the open Wigner axiom.

## 2026-12-28 04:10Z second slice claimed (same session)
- information-theory/gravity-spectral-prefactor-proof.ts
- mass-habiro-plancherel/calibration-cohomology-alignment-proof.ts
- mass-habiro-plancherel/chirality-residue-mass-term-proof.ts
- mass-habiro-plancherel/unified-curvature-rank-mass-formula-proof.ts
- predicted-spectra/em-coupling-bring-zero-mode-proof.ts
- predicted-spectra/photon-ir-zero-mode-bring-proof.ts



## 2026-12-28 04:27Z second slice status
Finished on the unpushed branch claude/mass-spectra-sketches (backup in /mnt/project-files/mass-sketches/); the owner card is pending. No computed value changes.
Proved, with Lean and narrative proofs:
- unified-curvature-rank-mass-formula: the stratified sum is never the trace mass or its logarithm.
- chirality-residue-mass-term.
- gravity-spectral-prefactor: the conjecture is false for both readings.
Kept as sketches, each resting on a physical identification:
- calibration-cohomology-alignment
- em-coupling-bring-zero-mode
- photon-ir-zero-mode-bring
qou-fq4l and qou-yy58 close when it merges.

## 2026-12-28 04:27Z third slice claimed (session_01Qmmkt96R8sZagXRxRgRnJo)
Every sketch left on main in mass-archimedean-realisation (6), mass-endomorphism (2) and mass-theory (2):
- alpha-k-derivation-procedure
- cyclotomic-depth3-dimension-synthesis
- cyclotomic-dimension-synthesis-all-depths
- hook-weight-derivation
- mass-tower-coefficient-stratification
- wenzl-bridge-applicability-qou
- topological-mass-dilogarithm
- topological-mass
- hecke-mass-trace
- three-calibration-inputs
Each is the -proof block of that name.



## 2026-12-28 05:54Z
litlfred/qou#21187 (slice 2) is merged. Slice 3 is litlfred/qou#21218, approved by the owner at 05:25Z. It proves five sketches. Five stay sketches, each with a dated reason on its block: the two cyclotomic dimension counts, hook weight, the dilogarithm evaluation, and three calibration inputs.



## 2026-12-28 06:30Z
Slices 1 (litlfred/qou#21181) and 3 (litlfred/qou#21218) are with the merge manager. Next for session_01Qmmkt96R8sZagXRxRgRnJo: the open construction that q-gl-classical-limit and q-gl-fiber-functor need. The missing step is recorded on each block.



## 2026-12-28 07:14Z
Slice 3 (litlfred/qou#21218) merged at 07:08Z. Slice 1 (litlfred/qou#21181) is still open, updated with main at head 53b82caba8.

The two q-geometric Langlands sketches are done on a local branch, and the owner card is pending:
- Fibre functor: a construction from the category and its Hecke action alone is impossible once the spectral side has a nontrivial line bundle. That impossibility is proved, together with a classification of the normalising objects, so conj:q-gl-fiber-functor becomes a proposition.
- Classical limit: the rank-one torus case on the projective line is proved for every unit q, including q = 1 and roots of unity. The general statement stays a conjecture under cj1f2, and its sketch is retired.

All 16 ratchets are clean.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-uisz` to nearest legal milestone ancestor `qou-lpep` (`epic` requires a `milestone` parent).
