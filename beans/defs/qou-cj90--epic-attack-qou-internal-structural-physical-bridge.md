---
# qou-cj90
$schema: bean/1.0.0
title: 'Epic: Attack QOU-Internal Structural & Physical Bridge Conjectures (~110 blocks across Waves C1-C7)'
status: todo
type: epic
priority: high
created_at: 2026-11-19T19:55:00Z
updated_at: 2027-01-01T14:10:00Z
parent: b9cj
---

Systematically attack all ~110 QOU-internal structural and physical bridge conjectures across Waves C1-C7: discharge and promote every algebraically/analytically provable conjecture to a sorry-free `proposition`/`theorem` (updating `.ts`, `.md`, `.lean`, and incoming `uses:`/`#conj:` cross-references), and upgrade remaining conditional bridges with non-vacuous §3b-cond Lean reductions and 80-dps zero-float64 witnesses.

Status spelling only (2026-12-23): `open` is not a status that the bean tools know, so this bean was in no list of open work. It is now `todo`, which means the same. Nothing about the work was judged.

## 2027-01-01 ~03:40Z: CLAIM by the mass-tower worker (session_01EucfRosd83tRSqn9uD9X2X), lot of 11
Triage verdicts:
- per-braid-mass-tower R
- archimedean-remainder-exponential-decay R (not well posed)
- borromean-bloch-group-element R (not well posed)
- bring-figure-eight-depth-2-witness D+S
- bring-trilog-depth-3-witness D+B
- canonical-closure-torus-chain B (bridge numbers of L9n10/L11a252/L9a21/L11n202)
- seifert-gram-jacobian S
- hbar-derivative-reading S
- hecke-monodromy-step-two S
- gb-depth-period-correspondence B
- stokes-dt-bps-bridge X
Working the R and P items cheapest first. No change lands without an owner card. The beans on open conjectures stay open.

## 2027-01-01 lot claimed and triaged: filtration worker (https://claude.ai/code/session_01EucfRq5DQ2E9WYR3PV4nNj)
Owner 2027-01-01, relayed by swarm manager #2: "then drain math conjecture backlog". Lot of ten; branch claude/conjecture-backlog-filtration-lot-2027-01-01. Verdicts (P provable, R false or not well posed, D done, S mathematics + physical reading, B blocked, X external):
- gs-residue-at-root-existence R (not well posed: the specialisation of u and which quantum dilogarithm are not fixed; for u = q the element is 0 in the Habiro ring and both parts are empty). True part: ev_zeta is defined on the Habiro ring (proved).
- gs-spectral-decomposition-existence R (not well posed: the terms lie in different rings Z[zeta_l], the level l = 0 has no root, reality is not shown) + B on the item above. True part: the cutoff at the confinement level (proved).
- e-infinity-page-identifications R (not well posed: "correlate strictly", the pages E_infinity^{p,*}(T_w) and the pairing are not defined; the Lean context is inhabited at 0). Its recorded reason for demotion cites conj:jet-prefix-gb-filtration, which is now the definition def:jet-prefix-block-idempotent.
- two-filtration-bridge-general B (missing: a realisation map intertwining the Goldman involution with orientation reversal, H-match, and a non-vanishing; the boxed formula is a definition by cases).
- crystal-basis-resolves-mass-tower-open-problems R (not a mathematical statement: a claim that three problems reduce to finite computations; belongs in a remark).
- terms-2-6-higher-operations S (item 2 defines Term 6 as a residue sum, an identification; item 1 is a reading) + B on gs-residue.
- hook-weight-derivation S (mathematics: w_[2,2](4) = ([4]/[2])^2/[4]!, value 1/6 at q = 1, in Lean as a definition; reading: that -w/2 is the coefficient of Phi_4 in the four-channel formula, conditional on conj:shell-transition-knot).
- tau-M-asymptotic-rep-theory R (not well posed: tr_M^{V_lambda} at single wrap and alpha_lambda are not defined; with free rung coefficients the ladder product fits any series with constant term 1, so its only content is the N = 1 envelope). True part: the three proved rows of its table.
- vertex-algebra-presentation R (QUO-1 and QUO-2 are not relations in a free algebra; with only the Hecke, braid and far-commutation relations among the sigma's the action on tensor powers of a rank-2 fundamental object is not faithful for n >= 3: the q-antisymmetriser on three strands acts as zero). True statement: the Temperley–Lieb quotient acts faithfully at generic q (cited).
- vertex-algebra-jet-presentation R (same obstruction at each level) + B on the plain presentation.
No P in this lot. Working the R items cheapest first; no wording, kind or retirement changes without an owner card. Beans on these conjectures stay open.

## 2027-01-01 04:10Z — lot claimed by the accuracy-audit session (session_01EucfRoPjLK5N2ghvXT4GRo), on the swarm manager's assignment

Lot (appendix-surreals): conj:b1-hyperbolic-rows-theorem, conj:bigbang-heatdeath, conj:casimir-epsilon-vacuum, conj:casimir-first-q-correction, conj:classical-limit-stpart, conj:surreal-limit-transfer, conj:vacuum-epsilon, conj:os-reflection-positivity-from-reeb. Triage first (verdict P/R/D/S/B/X with evidence, sent to the swarm manager); no kind, wording or retirement change without the owner's card. Then a read-only survey of the Lean carriers of all conjecture blocks under folio/meqou-*.

## 2027-01-01 ~04:10Z: mass-tower lot, draft #22390 (head 2f6de58541)
- per-braid-mass-tower: refuted in Lean (PerBraidMassTowerNotMass). Card: retire.
- archimedean-remainder: not well posed (objects undefined since the ladder retirement). Card: retire or restate.
- borromean-bloch: not well posed (r₂^{(2)} undefined). Exact: V(q²)/4 = 1 + h²/4 − (3/4)h⁴ − h⁶/4. The corpus fit gives a₄ = −0.7500009817. Card: replace.
- Next: the Cl₂ identity (depth-2 witness) and the 2-bridge test for the four nucleon links.
- 04:25Z: canonical-closure-torus-chain: b = 3 settled for L9n10 and L11n202 (non-alternating ⇒ not 2-bridge; 3-braid ⇒ b ≤ 3). L9a21 (det 50) and L11a252 (det 124) have cyclic H₁, so they stay open. #22390 head 602ec6064e.

_2027-01-01T03:55:39Z_ — 2027-01-01 filtration worker lot, PR #22393 head fdcc3b5b53 (draft, waits on owner card): enacted restatements of conj 9, 10 (kernel = ideal of the 3-strand q-antisymmetriser; faithfulness as written disproved by GLnKernel/PhotonTLKernel on main), conj 1 (u quantified, Phi_q(u) != 0), conj 7 (new prop:hook-weight-two-two + Lean HookWeightTwoTwo, agreement review pass); conj 8 evidence LadderProductFitsAnySeries; conj 3 proposal only (collides with #22272); conj 5 proposal only (kind change); 2, 4, 6 blocked. Audit docs/audits/2027-01-01-conjecture-backlog-filtration-lot.md section 4. All conjecture beans stay open.

## 2027-01-01 05:30Z: CLAIM by the 6j worker (https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo), lot of 10
Owner 2027-01-01, relayed by swarm manager #2: "then drain math conjecture backlog". Lot: conj:dim-master-pentagon, dilog-pentagon-is-associator, pachner-pentagon-borromean, whipple-rotation-intertwining, phi-q-aj-machinery-identification, root-of-unity-truncation, root-of-unity-mtc-truncation, cyclotomic-boundary-at-keystone, phi-q-wkb-greens-function, feynman-classical-limit. Triage first (table to the swarm manager), then P and R cheapest first. No change of kind, wording or retirement without an owner card. Beans on open conjectures stay open.
- 04:10Z: S splits draft #22401 (head 7aa5f1aef0). Labels kept, narrowed to the identification; new result blocks carry the mathematics (seifert ratio; figure-eight discrete slope, with the "error ħ²" claim corrected; KZ Hecke monodromy). Card sent: apply 2+3 / all / hold.
- Owner tap "A Retire two, restate one": applying (per-braid and archimedean to the bin; borromean → prop with the exact Jones expansion). Draft in progress.
- 04:45Z: canonical-closure-torus-chain moves B → P. L9a21 and L11a252 are not 2-bridge (exact bracket and Goeritz linking form; S(50,19) has a matching bracket but a square form class). All four nucleon links have b = 3. #22390 head c6c0034941. Card sent: promote to a proposition.

## 2027-01-01 04:06Z: shells, normal forms and braid words worker (https://claude.ai/code/session_01EucfRoSYFE3Skf39znbgGW)
CLAIM, lot of 12, branch claude/conj-shells-words-2027-01-01. Owner 2027-01-01, relayed by swarm manager #2: "then drain math conjecture backlog". Triage (P provable, R false or not well posed, D done, S split, B blocked):
- conj:shell-closure-nf-term-count: R, false. Counts for Z = 1..9 are 2, 2, 6, 6, 24, 24, 120, 120, 720, so the ratio at Z = 6 is 1. Lean: QOU/Observations/QuotientAtomTermCount.lean has the bound (m+2)! for Z = 2m+1, 2m+2 over every commutative ring and the exact count 24 at Z = 5, 6 over Z[q,1/q]. General exactness is computed for Z <= 9, not proved.
- conj:shell-filling-cost-separation, conj:shell-filling-pairing-gap: B, the site cost is not defined (qou-vs2i).
- conj:homological-shell-condensation: R, not well posed.
- conj:categorical-neutrality-saturated-shells: R, the map Phi_n is not defined.
- conj:orbital-fourier-decomposition: D, PR #21395. conj:quantum-computational-universality: D, PR #21448.
- conj:shell-transition-knot: S. conj:bridge-a-factorizable-action: S (qou-xp08).
- conj:nuclear-word-classification: R, not well posed (qou-mpjo).
- conj:hydrogen-shell-writhe: parts 1 and 2 D, part 3 open.
- conj:optimal-normal-form-valley-coefficients: R, part 1 false (qou-5q6x).
No page changes without the owner's card.
- 2027-01-01 04:11Z (shells and words worker, branch claude/conj-shells-words-2027-01-01): Lean for the lot is pushed: QuotientAtomTermCount, NucleusTritonMissingGenerator, ShellFillingNecessity, BraidingFixesUnitFactor. Proposed texts: docs/audits/2027-01-01-shells-normal-forms-braid-words-conjectures.md. Waiting for the owner's card.

- 2027-01-01 13:40Z filtration worker: #22393 ready at b55e6f2ee6 (gates pass; vertex-algebra 9/10 via trace-form radical, hook-weight prop, gs-residue restated, crystal-basis -> rem; e-infinity waits for #22272). Second mini-lot CLAIMED for triage (no page change without card): conj:poincare-lefschetz-borromean = S + one wrong clause (the duality is Lefschetz duality, cited; 'H^2(boundary) = H_1 = Z^3' should read H^2(M, boundary M); H_3(M) = 0 so the fundamental class is in H_3(M, boundary M); 'home of 8G' is a reading); conj:reidemeister-mass-invariance = S (invariance of the Markov trace and of the volume is classical/cited; the shell-transition reading is the conjecture); conj:gb-depth-period-correspondence = B (G^(n) generated by q-polylogarithms inside the grouplikes and tau_arch on them are not defined); conj:cyclotomic-depth3-dimension-synthesis = X (open: period conjecture; upper bound already prop:cyclotomic-dimension-upper-bound). No P.
- 2027-01-01 13:45Z (shells and words worker): drafts #22464 (Lean) and #22465 (page texts) are open. Three blocks relabelled; four texts wait for the owner. #22465 is blocked by the agreement fail on thm:two-component-seifert-orbital-and-spin-stats (items 2 and 4 exceed the Lean). Term count: equality computed for Z <= 12 at q = i, general Z open.

## 2027-01-01 14:10Z: 6j worker lot, triage sent to swarm manager #2 (ten verdicts) and draft PR #22457 (Lean only)
Verdicts (P provable, R false or not well posed, D already proved or published, S mathematics mixed with a reading, B blocked, X external):
- dim-master-pentagon R+D ("each operational flavor" undefined; precise part is a cited result, Bourgine arXiv:2112.14687, theorem number unchecked)
- dilog-pentagon-is-associator B; the Lean carrier is R: DilogPentagonIsAssociatorClass forces f 1 = 0 and 2 f = 0 (proved, PR #22457); bean qou-61dc stays open
- pachner-pentagon-borromean item 1 D (ShapedPachnerMove), item 2 R (the "-3/4 difference" contradicts invariance)
- whipple-rotation-intertwining S+D (Whipple 1917 + proved algebraic core; vortex swap is a reading)
- phi-q-aj-machinery-identification X+S (AJ conjecture, generalised volume conjecture)
- root-of-unity-truncation R+B (the "iff" is over a model never constructed; Lean returns its own fields)
- root-of-unity-mtc-truncation S (items 1-2 proved by seven leanok propositions; anyon spectrum is an identification)
- cyclotomic-boundary-at-keystone D+S (arithmetic in Lean for n <= 9, certificates to 20; "alignment and cause" is not mathematics)
- phi-q-wkb-greens-function R+D (det of the categorical Dirac operator and the Green's function undefined; hbar^0 term classical)
- feynman-classical-limit P+S (q = 1 trace already in MarkovTraceAtOne.tr_word; cleared 2 z = 1 form added in PR #22457)
No clean P. PR https://github.com/litlfred/qou/pull/22457 (draft), head 4c3bdea8c21d15fdbcaf9b34d3c8c367d34b68d0, branch claude/conjecture-lot-6j-lean: two Lean additions only, no wording, kind or status change. Proposed restatements for all ten were sent to the swarm manager for owner cards; nothing is applied. Beans on these conjectures stay open.

2027-01-01T15:20Z (mass-tower worker): bring-trilog-depth-3-witness. Im Li3(zeta5) = 4pi^3/125 proved in Lean (QOU.Transcendental.TrilogZetaFiveImagPart.tsum_sin_div_cube_one_fifth); transcendental-accounting table row corrected (depth 3 -> none, in Q pi^3): draft PR #22473 (head 2f35aca0c2). The narrowed conjecture text (class of Cl3(2pi/5) only) was sent to swarm manager #2 for an owner card after #22280 merges. The conjecture stays open. qou-8p6w parked at "analytic core and Fubini done" (#22463).

- 2027-01-01 14:44Z (shells and words worker): owner card "A Narrow it" applied to thm:two-component-seifert-orbital-and-spin-stats in #22465 (head a4c6894c2e, frozen). Second independent agreement review passes, after the cited Lean was extended to lists in any order. #22464 frozen at 2231b9e919, strangler clean. Five texts wait for the owner: docs/audits/2027-01-01-four-texts-for-owner.md on that branch.

**2027-01-01, lot "shells, normal forms, braid words":** Lean in PR #22464, Seifert wording in #22465, approved texts in #22490 (draft), palindromicity disproof in #22492 (draft). They are stacked in that order. `conj:homological-shell-condensation` stays open (owner: "B Keep it open").

2027-01-01T16:50Z: owner approved the #22473 table row ("A Correct it (Recommended)", relayed by swarm manager #2). Rulings row added; main merged; KG PASS, paper-preflight (meqou-annexes) pass; head 97fa045357. The conj:bring-trilog-depth-3-witness narrowing awaits its own card after #22280; the conjecture stays open.

## 2027-01-01T18:30Z — claimed and sorted (thread "5₂ Kashaev: algebraic route and horn split")
Surreal-appendix blocks: bigbang-heatdeath → remark (reading) + definitions of the named surreal evaluations; os-reflection-positivity-from-reeb → stays conjecture; surreal-limit-transfer → cited proposition (ultrapower + universality of No). Full list: /mnt/project-files/b9cj-prs-2027-01-01/three-groups-verdicts.md. Relabel PR waits on Carl's card.

2027-01-01T20:08Z: #22473 MERGED (Im Li3(zeta5) row depth none). #22516 (two further rows) waits on #22451. conj:bring-trilog-depth-3-witness narrowing awaits its own card; conjecture stays open.

2027-01-02T00:55Z: #22403 main merged (14 conflicts; main label retargets applied), pieri-intro link fixed (Bring worker dropped theirs), main per-braid copy binned (fsh-guts 86b2c25a46); head e7b461f9bd, KG PASS, 4 paper preflights pass. Awaits the owner wording card (decision approved, sentences not). Conjectures in the lot that remain open stay open.

2027-01-02T00:50Z: #22516 (two further Im Li3 rows + rulings row) salvaged into Merge Train #22717 and verified on main.

2027-01-02T01:35Z: owner approved the #22403 wording ("yes to all recommnded", via swarm manager #2). Rulings row added, main merged, marked ready; head 816c00a225, KG PASS, deletion guard OK, 4 preflights pass.

2027-01-02T01:27Z: #22403 MERGED: per-braid tower and remainder bound retired, Borromean proposition V(q^2)/4 landed, citing pages repaired, Lean BacklogRCardRestatements + PerBraidMassTowerNotMass on main. Left in the lot: #22390 (audit + bridge probes, its Lean now on main), #22401 (S-splits, audit only), the trilog narrowing card, canonical-closure-torus-chain (B), gb-depth (B), stokes-dt (X).

2027-01-02T02:30Z: #22390 (head b172eb2072): 45 precision gates run separately: 22 pass, 22 fail, 1 selftest fail; no failure names a file of the PR (all cite files on main). Left draft per swarm manager #2; worker paused. Not yet checked: the same gates on main; serial re-run of witness-shape-guard and provenance-drop.
