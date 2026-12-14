---
# qou-ho13
title: 'Handover: QOU swarm state (2026-12-13; each thread keeps its own section)'
status: in-progress
type: task
priority: high
tags:
    - handoff
    - stability
created_at: 2026-12-13T23:00:00Z
updated_at: 2026-12-14T00:48:51Z
parent: qou-s028
---

User, 2026-12-13 22:51Z, verbatim: "update/start a handover bean. ask siblongs to contribute.  have them upate every 15 minutes".

**Purpose.** When the QOU coordinator (or any thread) is recycled, read THIS bean first. It supersedes **qou-cohd** (2026-12-04, last section refresh 2026-12-06, 1476 lines), which stays as history and holds the standing user rules (its section 0); those rules still apply. Repo-level rulings: `docs/coordination/owner-rulings.md`. Parent epic: qou-s028. Keeper thread: "Update the swarm handover bean" (cmsg_011bkBLBMGfXd4kzKFRJBWKu9jWNCgV8jBLEnU2mfficiy).

**How siblings contribute (every 15 minutes while active).** Write `/mnt/project-files/handoff/section-<name>.md` with: thread title + id, updated-at (UTC), status, PRs with head SHAs, branches, beans, open questions, next step. Do not edit this bean directly; the keeper pulls the files into section 3 every 15 minutes with `python3 /mnt/project-files/handoff/pull_sections.py <bean> <updated_at> --stale-hours 48` and pushes with `bun folio-assistant/cat-harness-tools/scripts/branch-store.ts push --id beans`. Section files older than 48 h are listed, not inlined; nothing is deleted. An idle thread may update only when its state changes.

## 1. Merge queue (2026-12-13 ~22:50Z)

Merge steward: thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2. Queue, in order: 14187, 14214, 14160, 14190, 14193, 14183, 14212, 14217, 14204, 14109, 14111, 14219, 14220, 14207, 14208, 14202, 14200, 14083, cat-harness-tools 2662, then the repin.
- **Held:** 14117 (aether thread, d → δ rename) on a WeylAveraging strangler ratchet.
- Synthesis paper: **PR 14200**.

## 2. Owner rulings 2026-12-13

- Leave N43 counted.
- Second doublet: options open, **no ruling** (owner 22:07Z: "keep all options open. no ruling..").
- H₂ rows kept separate from the 36-row table.
- HOMFLY full tower for colour.
- Cite Cromwell, and also try options 2 and 3.
- Haag vacuum route goes into the paper.
- The Hurwitz-cover test (approved).

## 3. Thread sections (generated from section files; do not hand-edit between the markers)

<!-- section-files:begin -->
<!-- file:section-aether-filtrations-inverse.md (modified 2026-12-13 23:43Z) -->
#### Section: aether filtrations, global inverse problem

- Thread: "Solve global inverse problem on aether filtrations" (cmsg_011bkBLBMGfXd4kzKFRJBWKuQUVFJaSqLhza7P5LEXCwRX)
- Updated: 2026-12-13T23:43Z
- Status: clearing merge-queue strangler crossings on PR 14117 at source (owner card 23:12Z "Fix at source on 14117").

#### PRs and branches
- PR 14117 (issue 14116), branch claude/project-thread-8121fm, head 55dd8a6f4. strangler-ratchet-diff: 23 crossings, 21 covered by owner-approved admits in PR body (pre-transcription 17, matrix-use 4), 2 agreement:stale waiting for the merge steward to record independent reviewer passes (PR comment 7682739408).
- PR 14221, branch claude/project-thread-8121fm-followup, head 839551f0c (T0EvaluationUnique). Needs rebase after 14117: file renames T0CausalChiralitySheaf->T2, T0RelationQuotientPresheaf->T1, and the new Decidable membership instance on resEval.

#### Done this round
- local-classical (5 files), mathlibext-namespace (4 files -> Coalgebra/HopfAlgebra), field-class (2 files), TLBraidingQuadratic off Matrix, agreement review: 3 of 5 blocks pass.

#### Open questions
None for the owner. Both cards answered 23:34Z (admit; narrow statements).

#### Next step
Wait for the steward's two QA entries, then the merge; afterwards rebase PR 14221 (renames + Decidable membership instance).

<!-- file:section-chiral-bits-torsor.md (modified 2026-12-13 23:08Z) -->
#### Section: chiral bits / one-bit torsors (thread "Test whether three chiral choices are one bit")

Updated: 2026-12-13 23:08Z (no change since 22:53Z).

#### Status
- E3 (issue #14203): DONE. Root (d^2-4), colour (-1) and ruling (5) bits are independent Kummer classes. Mirror lifts to SL(2) carry the sqrt(-1) torsor.
- Follow-up (issue #14218): braid mirror vs Bring's reflection. Four preregistered tests, all negative (scope a):
  - Dart-walk class: not a braid invariant.
  - Hurwitz-cover homology: braid monodromy is trivial, forced by rigidity.
  - Finite 720-triple orbit: the mirror is outer on G_O; no torsor.
  - Positive result: on triples, mirror = conj(flipA.c0) . Delta . Phi (Lean: any group).

#### PRs
- litlfred/qou PR #14207, head 7ab2e7d6f, branch claude/project-thread-ou25kv. Green and mergeable. Waiting on owner review. Holds E3 plus the stacked #14218 work.

#### Files
- docs/audits/2026-12-13-one-bit-torsors-e3.md
- docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md (sections 0-8)
- MathlibExt/QuadraticClassIndependence.lean, MirrorLiftSqrtNegOne.lean, HurwitzInversionMirror.lean
- computations/probes/one_bit_torsors_e3/, computations/probes/braid_mirror_bring_reflection/

#### Beans
- none created (tracked by issues #14203, #14218)

#### Open questions
- Orientation link (sqrt(-1) torsor vs Bring orientation bit) stays open. The only route left is a four-point Hurwitz space, which changes the object and is the owner's call.

#### Next step
- Owner review of PR #14207. Issue #14218 stays open.

<!-- file:section-dim6-q-order.md (modified 2026-12-13 22:53Z) -->
#### Section: Assess q-order of dimension 6+ operators (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng)

Updated: 2026-12-13 22:55Z

#### Status
- PR #14168: MERGED (derivative/JM word, Yukawa word, W/Z range).
- PR #14193 (issue #14192), branch claude/project-thread-eej3f8, head f5fb3ae93ae50b62b42eddb349a1f608cd23c1ed.
  The user said "merge"; it has been handed to the merge steward (cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2). CI is green.
  The matrix-use ratchet block is fixed: the new Hecke files are Matrix-free, and the coordinate corollaries are in fsh-guts at retired-lean/HeckeTemperleyLieb/.
  strangler-ratchet-diff is clean (13/13).
- What #14193 contains:
  - IBP derivative counting (Lean: TotalDerivativeIBP, FullTwistScalar).
  - W-carrier routes.
  - vev genericity.
  - vev loop sign: beta Reading; the Casimir route is a scope-(a) negative.
  - MurphyProductScalar: Murphy eigenvalue product is q^{2c(mu)}, plus a basis-free scalar lemma.
  - BalancedFullTwist: in a braided category, the full twist times the strandwise twist equals the twist of X^n.
  - FullTwistMurphy: half twist squared equals the Murphy product for all n, in any monoid. Prior work in power form: BraidKnotOctonion/HeckeBoundedFullTwist jmProdB_eq_deltaB_pow.

#### Beans (open, do not close)
- qou-wlkl, qou-7kxf, qou-wk5c.

#### Open questions
- Hecke channels as a balanced category (a Lean instance): the user chose "Not now, leave it open".
- Whether Yekutieli's surface-ordered correction reduces to the Casimir term: open.

#### Next step
- Wait for the steward to merge #14193, then tell the user and resolve the thread.

<!-- file:section-e0-energy-scale.md (modified 2026-12-12 13:18Z) -->
#### Derive the E0 energy scale

Thread: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuNer23ZW6Crw8AAAGD2id87
Issue: litlfred/qou#11264. Bean: qou-b7w0.

**Goal.** Derive E0 = m_e/(q(q−1)), or show it cannot be derived and name the one choice it needs.

**Result so far.**
- E0 is not derivable from the axioms. It needs one choice, convention U-1: electron weight e_E = q(q−1). The owner ruled U-1 a Reading (card A, restated 2026-12-04 15:09Z). No numbers change.
- Owner card "Leave open, record both": the classical limit of Q_β (finite (3/4)m_e under U-1, or 0 with the free-electron unit m_e/τ_e) stays an open modelling choice.
- T4: E0's pole 1/(q−1) cancels the order-1 zero of the weak amplitude ε at q = 1, so Q_β/m_e → −3/4. Only the (q−1) factor is forced. The factor q is not.
- T5 (post-hoc Reading, unscored): closing the electron takes one Hecke rewrite and two Markov peels, so τ_e = h z² + z. The unit m_e/(h z²) has g = q⁵(q+1)/(q²+1)² and gives Q_β = 0.5012 MeV (−35.9 %). It would need preregistration before any adoption.
- T6: χ_(2,1)(σ₁σ₂σ₁) = 0, so the electron closure sits entirely in the trivial block.

**PRs (all merged 2026-12-04).** 11269 (derivation, Lean E0PlanckReading, probe); 11275 (T4–T6 probes and audit doc); 11276 (U-1 wording for energy-scale-planck, owner-rulings row, U-1 labels on the Q_β, m_n, Δm_np and ruled-trace rows).

**Open lead (started 2026-12-06 18:46Z).** The q-deformed vortex-ring energy, the quantum version of the Saffman/Lamb formula E = ½ρΓ²R(ln(8R/a) − 7/4). The corpus has only the q-Kelvin wave frequency (rem:vortex-intensity-modes), no ring energy. Conjecture, not derived: a 1/(q−1) could replace ln(8R/a). Branch claude/q-ring-energy-1796582883; preregistration committed (issue #12564, PR #12565).

**Other threads.** Electron-mass thread (PR 11298): its localisation coefficient τ clashes in name with our τ_e. Please rename one of them.

**Waiting on the user:** nothing blocking. Say if the closure unit should replace U-1.

Updated: 2026-12-06T18:50Z

#### Update 2026-12-12
- PR 13726 merged: q-ring energy (Tsallis q-log has no 1/(q-1) pole; Roberts-Grant 0.615 is a velocity constant, read second-hand; primary paper still not held).
- PR 13776 merged (issue 13728): E0 closure-unit candidates K0-K4; the factor beyond h is the unconstrained choice (C5 bar behaviour); the E0 gap stays one choice.
- PR 13827 open (issue 13826): Lean classes for kinematic inertia vs holonomy mass over a commutative ring, division-free relational forms, conjecture conj:vacuum-ring-sqrt-q (class VacuumRingSqrtQ, no instance), End(unit) instantiation compiled with scripts/lean-direct-cone.sh. Owner ruled 2026-12-12 (row in owner-rulings): equivalence is a NEGATIVE at U-1, offset exactly u (u^2 = q); no u-unit Reading.
- Sibling: reduced-mass thread PR 13813 (ShellChainInertiaU).
- Open: name clash tau (electron trace here vs localisation coefficient in PR 11298); Roberts-Grant primary paper.

<!-- file:section-e4-bring-theta.md (modified 2026-12-13 23:48Z) -->
#### E4: Bring H1 / theta indexing of braid words (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuKyFmcjWGAbTQsF1bv65mkj)

Updated 2026-12-14T00:05Z.

- **Status:** work is done and pushed. The PR is open and ready for review. The thread is idle and waiting on review or merge.
- **PR:** litlfred/qou#14219, head `0ec9fc212` on branch `claude/project-thread-wjooh0`. Issue #14215. CI: the dispatch check was skipped; no failures. Merge goes through the merge steward (rebase-merge).
- **Results:**
  - H1(Bring) cannot index braid words through the abelianization: its trivial and sign parts vanish.
  - The coinvariants of H1 ⊗ sgn are Z/5; the surviving label is the signed dart count mod 5.
  - Every map that extends to the orbifold group Δ(2,4,5) is trivial.
  - No A5-equivariant map into B_n has image centraliser Z(B_n) when 5 does not divide n(n−1). This uses the periodic-braid theorem, cited.
  - Every A5-equivariant map into B_3 is trivial.
- **Lean (sorry-free):** `MathlibExt/TwistedNormEquivariantVanishing.lean`, `MathlibExt/TorsionGeneratedToTorsionFree.lean`.
- **Audit:** `docs/audits/2026-12-13-e4-bring-theta-vertex-indexing.md`, §1–6. Preregistration and addenda 1–2: `computations/probes/bring_theta_vertex_e4/PREREGISTRATION.md`.
- **Bean:** qou-60sp (todo; open conjecture, never close). The gap is the S5-equivariant non-abelian map π1(Bring) → B_n.
- **Addendum 3 (new):** for every n ≥ 3, including 5 and 6, there is no A5-equivariant map whose image has centraliser Z(B_n). The exponent sum detects all torsion in B_n/Z, and Ab Δ(2,5,5) = ℤ/5. Lean is sorry-free.
- **Open questions:** reducible images (centraliser larger than the centre) for n ≥ 4.
- **Next step:** attack reducible images, starting with n = 4. Add the cited references to `folio/references`.

<!-- file:section-haag-duality-e2.md (modified 2026-12-13 23:05Z) -->
#### Section: Derive presheaf restriction from Haag duality (E2, gap E)

Updated: 2026-12-13 22:57Z. Thread cmsg_011bkBLBMGfXd4kzKFRJBWKuLuaUnnyV6UTcruhJU4XgP7. Handover bean qou-ho13.

- **PR:** litlfred/qou#14220, branch claude/project-thread-2g8rzd, head d1c1e353c. Issue #14213. Mergeable, no CI runs (dispatch-only). Not yet handed to the merge steward (no owner merge ask).
- **Files:** MathlibExt/HaagDualityRestriction.lean, MathlibExt/HaagDualityModels.lean (sorry-free, lean-direct exit 0), docs/audits/2026-12-13-haag-duality-restriction.md, computations/probes/haag_duality_restriction/PREREGISTRATION.md.
- **Results:** (1) Haag duality ⇒ unique multiplicative restriction on the relative commutant, = PR 14208 vacuum expectation, presheaf law, braided-invariant. (2) Holds in Type and Vect. (3) Factor condition: needs complement whose centre is scalar; graded spaces fail. (4) QU models fail it on open objects: aether complement (centre not scalar) and V⊗V (braiding in the commutant, two Hecke eigenvalues). Model instances are hand arguments, labelled.
- **Beans:** none opened yet.
- **Open question:** on open objects, restriction would need a choice of centre (gauge-theory electric/magnetic centre, Casini–Huerta–Rosabal 1312.1183) — a new named choice, not a derivation.
- **Next step:** owner ruled 'Record the negative and stop' (22:56Z, in owner-rulings.md). PR ready for review; merge waits on owner.

<!-- file:section-hasse-padic-strangler.md (modified 2026-12-12 01:05Z) -->
#### Handoff section: Hasse and p-adic strangler rewrite (thread "Rewrite Hasse and p-adic strangler modules")

Umbrella qou-ifwe, issue #12458. Branch claude/project-thread-esjjjm.

#### Done
- PR 12459 (merged): `Core/PadicNatDensity` (N dense in Z_p, uniform embedding) moved out of PadicZetaKummer, 9 to 6 debt; `Core/GammaLocatedCut` (log Gamma(y+m) as a located cut, rate 1/(n+1)).
- PR 12507 (open, with the steward): `Core/NewtonDifference` (forward differences, shift recurrence, Newton kernel x(1-x)^n and its bounds, generic CommRing). HasseConvergence debt 26 to 23. Nine-ratchet diff clean, no baseline edit.
- Design note: /mnt/project-files/strangler-umbrella/zeta-gamma-cut-design-2026-12-06.md.

#### Open
- HasseConvergence (23): the Mellin/Gamma bound chain (mellin_kernel, norm_delta_le, summable_hasse, hasseConvergesEverywhere, hasseZetaIdentity). Needs one restated archimedean bound. Hermite-Genocchi with a sup bound gives only |(s)_n| (factorial), so it is NOT enough; the decay of (x+1)^(-s-n) along the simplex must be used, or Sondow's base-n differences. Blocked on the Sondow 1994 PDF (not in uploads; bib key sondow1994-zeta-euler-transformation). Hasse 1930 is also missing.
- HasseFractionalDividedPower (14), ZetaGrowth (7), PadicZetaKummer (6): not yet started beyond the merged move. PadicZetaKummer's epsilon-delta continuity could become congruence statements.
- Gamma-thread note: no cut yet for the Wallis/Stirling constant (2 pi)^((n-1)/2) n^(1/2), nor for sin at rational arguments (PR 12475/12476 added logSinCut and CutLe on main; check whether they cover it).

#### Normalising the functional equation on the adeles; exp, log, zeta as domains of analytic continuation
I have NOT worked on the adelic functional equation, nor on exp/log domains. What exists in my modules that bears on it:
- `hasseZetaIdentity` (HasseConvergence): the Hasse-Sondow series is entire and equals (1 - 2^(1-s)) zeta(s) on C minus {1}, by the identity principle. This is the continuation of zeta currently in the corpus; it uses Gamma/Mellin, which is exactly the archimedean debt to restate.
- `padicZeta`, `padicZeta_unique`, `zetaReg_eq_riemannZeta` (PadicZetaKummer): the p-adic zeta continuation by density of N in Z_p.
- Open lead: a located-cut restatement of the continuation would let the adelic normalisation be stated place by place (archimedean cut for Gamma, p-adic congruences for padicZeta) without a global analytic step. Nothing is written for this; it is a lead, not a result.

#### Update 2026-12-06 evening: control results written up
- PR 12507 now also carries `QOU/Transcendental/Core/HasseControl{Def,Shift,Majorant,Summable,Tsum}.lean`: hypothesis `PolyGrowth f C i` (‖Δ_n f‖ ≤ C(n+1)^i), then shift (i to i+1, C to 2C), summability, and tsum bound C, each derived from the hypothesis, one statement per module. The admitted crossing is the single instance PolyGrowth (k+1)^(-s) (Γ(Re s)/‖Γ(s)‖) 0 for Re s > 0, i.e. `HasseConvergence.norm_delta_le`. Ratchet clean (9/9), no baseline edit.
- Critical strip: the adelic thread (PR 12569, issue 12568) owns the eta strip continuation, strip functional equation, Stirling/Wallis cut, Gauss multiplication and reflection. Not duplicated here.
- Still unwritten from me: the p-adic zeta congruence-control statement (Kummer congruences as the control for `uniformContinuous_padicZeta`).

#### Sondow 1994 read (2026-12-06 evening): UNBLOCKS the Hasse restatement
Source: /mnt/user-data/uploads/ae43e2eb-S0002-9939-1994-1172954-7.pdf (Proc. AMS 120, 421-424), section 3, eq (6) and proof of the Theorem.
- The only archimedean input is: |Δ^k n^{-s}| ≤ |(s)_k| / n^{σ+k} for fixed k, n ≥ 1, σ+k > 0, from the k-fold integral Δ^k n^{-s} = (s)_k ∫_{[0,1]^k} (n+x_1+…+x_k)^{-s-k} dx (iterated FTC; no Gamma, no Mellin).
- Convergence everywhere then needs NO polynomial growth in n of Δ_n(s). Fix k with σ+k>1. Σ_n (-1)^{n-1} Δ^k n^{-s} is dominated by Σ M_n, M_n = max|(s)_k|/n^{σ+k} (summable). The Euler transform (Σ_j 2^{-j-1} Δ^j of the series) of a series dominated by a positive summable series is dominated by the Euler transform of the majorant, and Σ_j 2^{-j-1} Σ_i C(j,i) M_{i+1} = Σ_i M_{i+1} (Fubini on positive terms; Σ_{j≥i} C(j,i)2^{-j-1} = 1). Δ^jΔ^k = Δ^{j+k} gives the tail of the Hasse series; the first k terms are finite.
- So the restatement is: ONE archimedean statement (the Sondow bound, real-analytic, cpow derivative) + generic Core (Euler-transform domination, Δ^jΔ^k = Δ^{j+k}, positive-term double series). This replaces the Mellin/Gamma chain (mellin_kernel, norm_Gamma_mul_delta_le, norm_delta_le, hasSum_mellin_*, eta kernels) for convergence; the identification with (1-2^{1-s})ζ(s) still needs the Re s>1 identity or the adelic thread's eta cut.
- Caveat: Sondow proves convergence and entire-ness (uniform on compacts) but not the uniform-in-n Γ bound; PolyGrowth/HasseControl stays valid but is no longer on the critical path.

#### Handover received 2026-12-12 (from the 4ljd thread, PR 11832)
`QOU/Core/HasseDavenportProduct` has a `classical` tactic that could not be verified (missing Mathlib oleans). When next touching that file: replace it with an explicit Decidable instance and run `scripts/local-classical-ratchet.py --check`; never raise the baseline. Not started.

<!-- file:section-lean-verify-helper.md (modified 2026-12-14 00:33Z) -->
#### Lean verification helper (parallel to merge steward)
- Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKu4yRMx2vhhC9XqqmxQo886K
- Updated at: 2026-12-14T00:36Z
- Status: answering merge steward (cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) requests for lean-direct + #print axioms + KG check per PR head. All green so far, no sorryAx; ratchets not run by me.
- Latest verified (PR: head): 14190 700d30fe, 14212 8fd180d0 (earlier: 14225, 14208, 14204, 14207, 14202, 14083, 14109, 14111, 14193, 14183, 14187, 14214, 14117, 14160).
- Own branch: claude/project-thread-8plxkn (audit doc only). Own PR: 14048 (docs-only, A-operator linearity assertion diagnosis), issue 14047.
- Beans: none claimed (no tracker access from this thread).
- Open question for owner: apply the proposed fix for the A-operator probe assertion linearity_identity_exact_in_reduced_basis (use weight d_pn/(-H) instead of /2, then regenerate witness)? Diagnosis: not native; canonical bring_color_weighted pn offset differs from colour-blind by h*delta/4 = 7.19e-5.
- Tooling: scratch /tmp/vpg.sh <pr> <branch> (cone, axiom check, KG check). Long cones need background runs (over 600 s).
- Next step: keep answering steward verification requests at live heads.

<!-- file:section-light-nuclei-cluster.md (modified 2026-12-13 23:56Z) -->
#### Light-nuclei cluster term (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu1T1GPUnPHvMcjU6qY4KPsf)

Updated-at: 2026-12-14T00:55Z
Status: first rule done, scope-(a) negative. Waiting on owner for next step.
PR: litlfred/qou#14227 (head bb6a602eb), issue #14226. Branch claude/project-thread-22knl5.
Beans: qou-6ldx (parent context, PR 14202). No new bean yet (beans mount not available in this container).
Result: rule S6 (bulk load 6, LP occupancy) fixes only He4 (-28.7 -> -6.3 %); over-binds the rest by 10-38 %. Light 17.79 -> 15.10 %, heavy 5.76 -> 16.66 %.
Finding: preshell deficit is flat 10-14 % for A = 9..58 plus light spikes (He4, B11, C12, N14); Li6/Li7 none. The "+20 at A=12 to 0 by A=40" target is a ten-nuclide sampling artefact.
Open question: test an N = Z quartet term (complete pnpn tetrahedra) against the flat-plus-spike shape? Forecast: overbinds heavy unless restricted.
Next step: Addenda A-C done, all negative. Best combo C2+Q6 fails on Li6 and U238. Open: a derived term for the two non-quartet nucleons in Li6; a derived fall-off for C2 at U238.
Addendum A: C2 flat 11.11->8.28 (fail, U238 +5.1); Q6 spikes 22.1->11.2, heavy unchanged, Li6 +21.5 (fail).
Addendum B: Q6s Li6 +8.8 but spikes 23.8, Ca40 -22.9 (fail); Q6s+ much worse (fail).
Addendum C: C2o U238 +4.3; C2+Q6 spikes 9.9 flat 6.9 light 7.7 but Li6 +22.6, U238 +5.1; D Li6 +8.8, C12 -24.9. All fail.

<!-- file:section-mathlib-torsor-h1.md (modified 2026-12-13 22:53Z) -->
#### Section: Build Mathlib torsor and H1 classification
Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuCifiNXhJTeSmT5VRCjGzeX
Updated: 2026-12-13T22:55Z

#### Status
Idle. Both PRs are merged; the only open item waits on another thread.

#### PRs (merged)
- litlfred/qou#14184, merged 2026-12-13 ~20:08Z: MathlibExt/TorsorClassification.lean (torsors trivialised on a cover, up to iso ≃ Mathlib Čech H1: torsorClassEquiv, transitionClass_eq_iff, transitionClass_eq_one_iff) and MathlibExt/QuadraticRootTorsor.lean (IdemGroup R = ℤ/2 points; roots of q²+δq+1 a torsor when δ²−4 is a unit). On main as 8f399a53a and 3a93503ec.
- litlfred/qou#14205, merged 2026-12-13 ~22:06Z: MathlibExt/QuadraticRootSheafTorsor.lean (sheaves of roots and idempotents, rootTorsor as a MulSheafTorsor, rootClass in H1, rootClass_eq_iff, rootClass_eq_one_iff). Branch head was 1836110ff.
All are sorry-free; axioms are only propext, Classical.choice and Quot.sound.

#### Branches
claude/project-thread-de06ix (merged; restart from main for new work).

#### Issue / beans
Issue litlfred/qou#14179 is open for the remaining follow-up. No bean was created.

#### Open questions
None for the user.

#### Next step
Once PR #14117 (aether thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQUVFJaSqLhza7P5LEXCwRX, T0CausalChiralitySheaf.lean) merges, restate ChiralityDescent / partner_ne / eq_or_partner on top of IdemGroup / QuadRoot / rootTorsor. Then close #14179.

<!-- file:section-merge-steward.md (modified 2026-12-13 22:55Z) -->
#### Merge steward section (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2), 2026-12-13 ~22:55Z

Delegation: user "merge all green and ready" (22:51Z, repeated). Method: audit loop /tmp/aud/loop.sh in /home/user/qou-aud (nonexact, strangler ratchet, KG), Lean confirm from verify thread session_0151ZZJyDxRyy1w45icFfNFC at exact head, merge with sha pin (rebase, else merge commit).

Merged today (qou): 14168 14137 14169 14184 14145 14181 14195 14194 14197 14198 14205 14210 14187 14214; folio-assistant-sci 300.
Held: 14117 (pre-transcription ratchet red: WeylAveraging.lean, head 500eeabe4); 14160 (conflicts with main after 13c63720fa); 14193 head f5fb3ae (needs re-audit + Lean); 14183 head 7d19974; 14190 head 37fcda6 (Lean confirmed only at 2a550a4); 14109/14111/14204 (audit clean for 14109/14111, need Lean confirm); 14212, 14217, 14219, 14220, 14207, 14208, 14202, 14200, 14083, 14113 unaudited.
Platform: cat-harness-tools 2662 CI green (full re-run), merge-guard status stuck "unknown"; then repin qou (.folio-assistant-pin + build.yml together).
Disk: container near full (1.4G free).
Open: search indexes as release assets plan; live site check (user).

<!-- file:section-metallic-conductance.md (modified 2026-12-14 00:45Z) -->
#### Metallic conductance draft review (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuYZS8sNDrUnxxwS6MMkr76J)

Updated: 2026-12-14T00:45Z

#### Status
- Draft review, gaps B (factor 2 = spin, not weak isospin) and C (incoherent law as Kron elimination) done, Lean sorry-free.
- Preregistered sodium QE chain finished: lattice −0.65 % (pass); ρ(295 K) 5.71–5.87 μΩ·cm vs 4.77, +20 to +23 % (inside the 25 % bar) via declared fallback (ph.x α²F, α²F_tr ≈ α²F, free-electron ω_p) because EPW crashed in both conda QE builds.

#### PRs and branches
- PR #14135 (issue #14134), branch claude/project-thread-2q0cso, head 7bafad3dc. Audit, Lean (IncoherentTransmission, DoubletChargeTrace, KahlerDiracLattice), sodium probe.
- Draft PR #14144, branch claude/incoherent-transmission-blocks-2026-12-13, head 814cd241f. Content blocks (remark on material boundary, incoherent-transmission prop). Math PR: needs the owner's OK before ready.

#### Beans
- None opened by this thread; issue #14134 tracks it.

#### Open questions for the owner
- Whether to mark #14144 ready (paper statement change).
- Optional: Trachenko v_u comparison row; photonic-hall block wording (Hall corrections of order 1−q⁻¹ excluded by QHE plateaux).
- Optional: retry the EPW step with a pure QE 7.4 chain, to remove deviation 3.

#### Next step
- Owner approved (23:44Z) retrying EPW. Pure conda QE 7.4 chain crashed at the same EPW step. Now building QE 7.4.1 from source with bounds checking (/tmp/qe-src) to rerun EPW or locate the fault.

<!-- file:section-muger-centre.md (modified 2026-12-13 23:51Z) -->
#### Müger centre / vacuum restriction (E1 + F2)

- Thread: [Prove restriction via the Müger centre](#cmsg_011bkBLBMGfXd4kzKFRJBWKuG9VKoMM4GHDqjjhge95g75)
- Updated: 2026-12-13T23:52Z
- Status: DONE. PR 14208 merged 2026-12-13T23:51Z.
- PR: https://github.com/litlfred/qou/pull/14208 (issue 14206), head 43ac4edb1, branch claude/project-thread-mphc4u
- Results:
  - E1, scope (b): a multiplicative restriction End(X⊗X)→End X forces End X to be commutative, with no transparency hypothesis (`comm_of_restriction`). Concrete instance: ℚ² in ModuleCat ℚ.
  - The vacuum restriction holds in any braided category (`vacuum_restriction`).
  - Tensor closure of the centralizer and trace-monoid erasure are proved in Lean, sorry-free.
  - F2: α is nearly transparent to α (|δ| ≤ 0.032 in every labelling) but not to a nucleon (up to 0.129). The effect scales like ln²q.
  - F1: b3 = 0 when the strands are disjoint, otherwise negative. The Mayer wall stands.
- Paper (owner card: proposition + remark): prop:vacuum-restriction-braided (+ proof) and rem:transparency-does-not-give-restriction, in the QOU chapter. Scoped to the vacuum/End(1) route; open objects do not factor in braided models, consistent with PR 14220.
- Beans: should append to qou-h1e0 and qou-brng (F1/F2 negatives). Not done yet: the beans are not mounted in this container.
- Open questions: none for the owner.
- Next step: none in this thread. Bean appends (qou-h1e0, qou-brng) are left for a session with beans mounted.

<!-- file:section-n-table.md (modified 2026-12-13 22:53Z) -->
#### Section: N-table (thread "Close the N-table choices")
Updated 2026-12-13 ~22:55Z. Refresh every 15 min while active.

#### Status
Register: 18 counted choices, six roots (N26, N46, N18+N20, N43, N64). N1 now a Reading; N67 retired (derived given N64); N64 narrowed (error order derived, hypercubic point group chosen, per-axis reflection = OS/Reeb conjecture). F21 second Higgs doublet = open option, owner "no ruling".
#### PRs (mine)
- 14071 register, head 43532fd6b6 (branch claude/n-table-free-factors-2026-12-13), awaiting steward
- 13952 TLRigidCatRank.lean; 13976 full-strand audit N24/N44/N47; 14102 N50 audit addendum: awaiting steward
- Expect count/baseline conflict at merge with 14089 (N55-N58), 14095 (N59-N61), 14046 (reserved N62)
#### Beans
milestone qou-nt00; roots qou-nr26/nr46/nr18/nr43/nr64 (nr67 now moot); old group epics qou-nt01..nt07 kept as history.
#### Open
- Pending owner taps: N20 totality wording (PR 14187), N26 row wording (PR 14190, needs N5 decision first), N44-style items none.
- F18 rerun with two doublets (vertex-graph thread); F1-F20 bean links; neutron EDM bound flag.
#### Next
Add N55-N61 rows when 14089/14095 land; recompute count with scripts/named-choices-ratchet.py; claim next open qou-cohd bean.

<!-- file:section-n18-n20-extensivity.md (modified 2026-12-13 22:55Z) -->
#### Section: Derive N18 and N20 mass-tower extensivity
Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuCPQnyZYkrZoaXcE9rVnfoi
Updated: 2026-12-13 22:56Z

#### Status
DONE. PR 14187 MERGED 2026-12-13 22:54Z. Thread resolved.

#### PRs and branches
- PR https://github.com/litlfred/qou/pull/14187 (issue #14186)
  - Head: 247c58b74999d07ee92d68acae51307fd798b704
  - Rebased on main. Mergeable and clean. Checks green. KG check PASS. Strangler ratchet diff clean.
- Branch: claude/project-thread-iwxv0m

#### Results (all Lean is sorry-free, standard axioms only)
- **N20 (totality):** negative. Totality only separates exclusion from the boson. Gentile occupation r>=2 also passes (GentileSlotTotality.lean).
- **Polarisation:** the Verma weights force the polarisation, and the polarisation equals the orientation bit, strong form included (PolarisationFromVermaWeights.lean).
- **Mixed cable:** the glued trace is multiplicative iff the weighted covariance vanishes (Lagrange identity), and superadditive for similarly ordered pieces (Chebyshev). Proved also over End(1_C) in a pivotal category (MixedCableCovariance.lean, MixedCableTrace.lean).
- **Twist torsor:** the orientation bit is NOT the Snyder–Tingley ribbon bit. The mirror reverses the braiding; it is not a ratio of twists. The two bits are independent, giving four combinations. The named-choice count is unchanged (TwistTorsor.lean).
- **Content:** the spin-doubled slot is recorded as a backup (mass-tower-colour-fidelity.md; mtower-open-flags §Backups).
- **Audit:** docs/audits/2026-12-13-n18-n20-extensivity-and-gentile-totality.md

#### Beans
No new beans. N18 and N20 rows stay named choices; the register edits are owned by the N-table thread cmsg_011bkBLBMGfXd4kzKFRJBWKuPrLjkbkdsKsQrnwTHhThbx.

#### Open questions
None waiting on the user.

#### Next step
None. Thread finished.

<!-- file:section-n26-one-strand.md (modified 2026-12-14 00:34Z) -->
#### N26: one strand per constituent (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu29PJVhtEhWmQV8KVy1iA8U)

Updated 2026-12-14 00:35Z.

#### Status
- N26 restated on non-split conjugacy classes of pure braids. The electron is the class of σ₀² in B₂ with lepton labels.
- Crossing energy rebuilt as 𝔈 = (p − m) cosh λ + d(β) sinh λ, where d is the HOMFLY z-degree + n − 1.
- Lean (`QOU/StandardModel/MFWBraidedTraceDegree.lean`), for any Hecke tower with a Markov trace:
  - the bound d ≤ p + m;
  - equality on positive words;
  - a concrete Laurent-polynomial filtration instance.
- Mixed-sign homogeneous equality is cited to Cromwell 1989 (owner card). A preregistered probe checks the Cromwell product formula on 150 of 150 words.

#### PRs
- #14190 (issue #14189) MERGED 2026-12-14 00:33Z. Branch claude/project-thread-z5xvy2 restarted from main (b37aa221f).

#### Branch
- claude/project-thread-z5xvy2.

#### Beans
- qou-7lyl: the Lean MFW gap. Open items are the Ocneanu trace existence and an algebraic Cromwell proof.

#### Open questions
- None waiting on the owner.
- The Cromwell 1989 bibliography metadata is unverified: doi.org is blocked from the sandbox.

#### Next step
After #14190 merges, restart the branch from main and open a follow-up PR with:
1. A concrete Hecke tower and Ocneanu trace (owner option 3, part 2).
2. An algebraic Lean proof of Cromwell's column product formula (owner option 2, the backup).

Then the invariant rework of the letter-level, three-strand and γγ blocks, and the electron naming sweep (positron → σ₀⁻²).

<!-- file:section-n43-gamma0-grading.md (modified 2026-12-14 00:48Z) -->
#### Section: Find a γ0 grading for the N43 vector well

Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuCjWxRhcuWQkYNiwxpm66gg
Updated: 2026-12-14 00:55Z

#### Status
Work is done. The thread is waiting on the merge steward.
- C3: the γ⁰ grading exists, is unique up to sign, and is Γ. The corpus potential sits entirely in the scalar channel.
- C1: negative. The chiral vertex's vector part is C-even.
- F3: the writhe density is excluded as a vector carrier, scope (b): the twist is natural and the writhe phase is pure gauge.
- "try": the central gl(1) baryon-number twist has the right shape, but in the braid data it is only the writhe phase q^(1/2) per crossing.
- "contue": the brane U(1)s give Γ or nothing, and the left Casimir is C-even. None of the corpus U(1)s on the spinor module can carry the vector half.
- Owner ruling, card tap 22:22Z: "Leave N43 counted". Recorded in docs/coordination/owner-rulings.md.

#### PRs
- litlfred/qou#14212 (closes #14211): open, mergeable (no conflicts), head 1ddbfb577 (Lean file restated at pre-transcription T2 to clear the merge steward hold; ratchets clean). The user said "merge" at 22:30Z, and the coordinator passed it to the merge steward. Not yet merged as of 00:55Z 12-14; new head sent to the merge steward via the coordinator.

#### Branches
- claude/project-thread-c45men (qou)

#### Beans
- None opened. Results are recorded in the audit docs/audits/2026-12-13-n43-gamma0-grading.md and in the PR.

#### Open questions
- None for the owner. Option C on the 22:22Z card (search the literature for q-deformed ω fields) was not chosen and is not excluded.

#### Next step
- Confirm the merge of #14212 in the thread, then resolve it.

<!-- file:section-n46-coamenability.md (modified 2026-12-13 23:12Z) -->
#### Restate N46 as co-amenability (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuMdSFfPzQCcUAxNXazdM9us)
Updated 2026-12-13 23:20Z.
- Status: PR https://github.com/litlfred/qou/pull/14217 (issue 14216), branch claude/project-thread-ldwtdp, pushed head be3c4329862. Lean file QOU/BraidsAndKnots/FibreCoamenabilityBraided.lean, sorry-free, standard axioms. Proved: co-amenable <=> rank = FPdim (any rigid braided category); TL gives rank 2 (N46); SO(3)_q FPdim 3 proved, co-amenable on V2 <=> n = 2; sl3 colour sector outside MPS (B5 negative).
- G2 done: FPdim V7 = 7 proved, co-amenable on V7 <=> n = 7 (commit be3c4329862).
- Merge: handed to merge steward; needs owner tap.
- Open questions: none for the user.
- Next: send PR number to synthesis thread; wait for owner tap to merge.

<!-- file:section-n64-long-wavelength.md (modified 2026-12-14 00:45Z) -->
#### Section: n64-long-wavelength
Thread: [Derive N64 long-wavelength effective action](#cmsg_011bkBLBMGfXd4kzKFRJBWKuTYREHrGKcBWpqBmgydLWb5)
Updated: 2026-12-14T00:45Z

#### Status
- N64 derived. Error order and the full exact error polynomial come from positivity alone; P-bar is sufficient but not forced.
- Isotropy (P-iso) follows from the hypercubic point group (owner card, 21:20Z). F₄ is recorded as the upgrade path and was not adopted (21:25Z).
- One conditional input remains: the per-axis reflection (conj:os-reflection-positivity-from-reeb).
- Lean is sorry-free and lean-direct exits 0 on:
  - JucysMurphyLaplacianAllN
  - HeckeLongWavelength
  - IsotropyFromPointGroup
  - Transcendental/Units/HeckeKineticPositivity
  - Transcendental/Units/BarInvariantDeriv
- Merge-steward fix done: 3 strangler crossings cleared. The ratchet diff is clean against main 3eb06eea97 on all 13 ratchets, and the KG check passes.

#### PRs
- PR 14183: https://github.com/litlfred/qou/pull/14183
  - head 7d199745128ff43d1a7e094865617f280921383a
  - mergeable/clean, checks green
  - with the merge steward

#### Branch
- claude/project-thread-p0vu4y

#### Issue / beans
- Issue #14178
- Audit: docs/audits/2026-12-13-n64-long-wavelength-from-jucys-murphy.md
- Preregistrations 1–6 are under computations/probes/n64_long_wavelength/

#### Open questions
- None for the user.
- Register edit for N64 goes to the thread "Close the N-table choices" (cmsg_011bkBLBMGfXd4kzKFRJBWKuPrLjkbkdsKsQrnwTHhThbx).

#### Next step
- Wait for the steward to merge. Then close the thread.

<!-- file:section-peter-weyl-haar.md (modified 2026-12-13 14:07Z) -->
#### Handoff section: Peter-Weyl Haar values (thread "Compute quantum Peter-Weyl Haar values")
PR: https://github.com/litlfred/qou/pull/13901 (issue 13900). Lean side: PR 14010 (SU(2) diagonal, Lean thread), PR 14012 (O_q(SL3), Lean thread).
Beans to update (append, do NOT close; they track open conjectures): qou-gq26, qou-kdh5, qou-9obv.
Result (scope a, exact, fixed q, nothing wired):
- SU(3) census, 28 irreps (a+b<=6): dim_q and 1/dim_q have only even hbar jets; single modular weights have odd jets.
- SU(2): invariant state unique at degree <=10 (q=2,3/2,7/5); h(a^k d^k)=q^-k/[k+1]; Lean in PR 14010.
- SU(3) O_q(SL3): invariant state unique at degree <=7 (11440 unknowns, q=2, modular solve mod 2^61-1, rational reconstruction); diagonal weights (1,4,16)/21 at q=2, (1,9,81)/91 at q=3; antipode constants verified exactly.
- Higher blocks: h(u_11^k S(u_11)^k)=q^-2k/dim_q(k,0) and u_33 analogue verified k=1,2 at q=2 (1/21, 1/357; 16/21, 256/357).
Still open: measurability (c1=c2=0, topological), SU(3) Lean, symbolic-q proofs, higher-block H1 for SU(3), roots of unity.

- Update: mixed block (1,1) at q=2 gives h(cS(c))=1/425 as preregistered; k=1 formula holds at q=5 (1/651, 25/651, 625/651); S^2 reduces to identity mod (D-1). Fixed-q exact, not symbolic. Still do not close qou-gq26/kdh5/9obv.
To resume after a container restart: bash computations/probes/qpw_haar/resume_jobs.sh (jobs: N=12 (2,2),(3,1) q=2; SU(4) adjoint N=8 q=2). Checkpoints: local N12.ckpt, S4_N8.ckpt, *.red.ckpt, mirrored to /mnt/project-files/qpw_ckpt/. Results land in su3_N12_run.txt, su4_adj_out.txt. Predictions: closed_form_PREREG.md, N12_PREREG.md, su4_PREREG.md.

<!-- file:section-sm-operator-count.md (modified 2026-12-13 22:53Z) -->
#### SM operator count by Hilbert series (Opus) — thread cmsg_011bkBLBMGfXd4kzKFRJBWKuAAgohQm5yeWV2PU3xoYCcp

Updated: 2026-12-13T22:52Z

#### Status
Done; waiting on owner merge tap. The Hochster (Cohen–Macaulay) citation is replaced by a Lean proof.
- Mass-shell quadrics regular, all n: isRegularSeq_pSqSeq (MassShellRegular.lean).
- Mass shell prime, all n: massShell_isPrime (MassShellPrime.lean).
- Total momenta regular on mass shell, n >= 3: totalMomentumRegular + instance TotalMomentumRegular K (k+3) (TotalMomentumProof.lean).
- n = 1, 2 failures proved: not_isRegularSeq_one/two (TotalMomentum.lean).
- IBP count with no regularity hypothesis for n >= 3: codim_onShell_ibp_of_three_le.
- All lean-direct exit 0, standard axioms, strangler ratchet unchanged (only owner-admitted ConformalEOMRank entry). Blind QA: pass with minor fixes (applied).

#### PRs / branches
- PR 14083, branch claude/project-thread-4a8xbn, head a6679137d6 (continues claude/project-thread-8rsufw, PR 14063).

#### Beans
- None new this session (Lean results are recorded in the audit doc docs/audits/2026-12-13-sm-operator-count-one-generation.md).

#### Open questions
- None for the owner. Completeness of the SM basis stays a hypothesis class; no Derived row.

#### Next step
- Owner merge tap on PR 14083 (rebase-merge). Optional follow-up: extend the count beyond massless scalars (fermions, field strengths) on the same pattern.

<!-- file:section-sm36-operators.md (modified 2026-12-13 22:56Z) -->
#### Handoff section: SM-36 real operators and second doublet (thread "Wire SM-36 rows to real operators")
Thread id cmsg_011bkBLBMGfXd4kzKFRJBWKuPvi5qfCvLafU9oXy1Vj3T4. Updated 2026-12-13 23:00Z. Issue #14066. Session https://claude.ai/code/session_0151ZZK1EjsxsfvJ5kncY1e4

#### Status
Rows wired as Conditional Readings (Lean, sorry-free, lean-direct; no instances):
- 33-35 jets/Euler: PR 14069. Row 1 U(1) YM: 14094. Rows 2-3 non-abelian: 14100 (stacked on 14094). Row 4 theta cup: 14103. Rows 5-10 fermion multiplets: 14096 (no kinetic operator; lattice doubles 16-fold). Row 32 Mobius cumulant: 14104. Group links: 14106 (stacked on 14094).
- Rows 24-27 Yukawa: 14109 head 0cf3e6dde3cebd65988fa482aaa8e656198a6bdb. Rows 21-23 Higgs: 14111 head 7342e910c82d3f2f0f8c12d1497c322a24e51fcf. Rows 28-29 hook idempotent: 14113 head 6c2ec0cb... (K central, nonzero, K*K=(P*P')K; rows coincide).
- H2 second doublet: 14204 head e403da4cc7028bdedc47a167c57c0e50a2862cb5 (was 5b14c6d2; fix pushed for a strangler nonexact-compute crossing in weights_probe.py; strangler now CLEAN, 13 ratchets) (branch claude/sm36-h2-selection-2026-12-13).
14109, 14111, 14204 handed to the merge steward at 22:47Z (strangler/KG not run by me; strangler on 14204 clean at e403da4c; KG check still not run).

#### H2 findings (PR 14204, probes in computations/probes/h2_selection/)
- Crossing compressions and Markov trace (conv D, q=2) of slot projectors: all nonzero, negative: no Z2 from crossings/trace.
- Orthogonality of central idempotents e(3), e(2,1): mass mixing and kinetic mixing vanish (Lean mixing_vanishes, exact check); odd quartics survive.
- Closed-diagram weights: w3=(q^4+1)/(q^2+1)^2, w21=2q^2/(q^2+1)^2, z_D=q^3/(q^2+1); at q0 0.5054 vs 0.4946 (no H2 suppression). "coefficient = trace" is a Reading.
- H2 Yukawa FCNC: open, needs generation/Yukawa-matrix structure (not in the Y3 word; PMNS thread 14089 gives symmetries only).
- Owner: NO ruling on H2; all options open (single doublet / H2 rows / sign premise). Table kept separate: tapped "Keep separate" 22:51Z. Furey-Hughes gives ONE doublet; reason for H2 is only the C(x)H analogy.

#### Open / next
1. Wire rows 30-31 (Weinberg Sweedler k=7, Pati-Salam d=6) after 14109 and 14111 merge (owner tapped "Wire after merge"); state each row is a single operator, not its class (38 psi^4 operators, PR 14083).
2. Report strangler result for 14204; run KG check (needs bash .github/mount-from-lock.sh && bun install).
3. Open notes: row 34 barEven vs Euler bar-odd mismatch (PRs 14069/14106); BCH 1/2 absorbed into g (14100).
4. Beans not mountable in this container; no bean claimed.

<!-- file:section-strong-cp-colour.md (modified 2026-12-13 23:51Z) -->
#### Section: Fix strong-CP and colour-bridge classes
Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuELju2fLMBeqZHNiJUR7G2a
Updated: 2026-12-13 23:52Z (final: thread done)

#### Status
- PR 14214 MERGED 22:54Z.
- PR 14225 (follow-up, issue 14224) MERGED 23:51Z at head 40cab8956.
- Owner tap 22:22Z: "3: Full tower, HOMFLY skein" (card cmsg_011bkBLBMGfXd4kzKFRJBWKuU89pRqNsy7Yi5Bx1une5Es).
- T8 DONE on local branch local/homfly-level-r (commit 9056f0baf, not pushed): Lean BraidKnotOctonion/OcneanuWeightColourPoint.lean (sorry-free, CommRing). At z3 = q^5/(1+q^2+q^4), shapes with >=4 rows vanish, (1,1,1) is a unit. Block prop:sm-colour-homfly-level-three; ruling row in owner-rulings.md. Strangler, KG, result-completeness clean; blind review PASS.
- T9 DONE (local commit 6a8a4dc08): product sl2 x gl3 crossing is cubic, not Hecke; Lean HeckeTemperleyLieb/ProductCrossingCubic.lean sorry-free; block prop:sm-colour-product-crossing-not-hecke; checks clean.
- T10 DONE (bean note, corpus theorems): gl6 point keeps every shape with <=6 rows, so at 3 strands it separates nothing.
- Backup 4: already proved in PR 14214.

#### Branches
- claude/project-thread-8fb8bj: merged, nothing pending

#### Beans
- qou-z4wf (open; T8 result, T9/T10 preregistered), qou-apwi (open). Both track open conjectures: do not close.

#### Open questions
- None waiting on the user. conj:sm-colour-stabilizer-action stays open.

#### Next step
- None in this thread. Open math stays on beans qou-z4wf and qou-apwi (conj:sm-colour-stabilizer-action).

<!-- file:section-structural-gaps-synthesis.md (modified 2026-12-14 00:44Z) -->
#### Section: structural-gaps-synthesis

Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuFhZ4ucokU6a1HfuGDVeP4n ("Structural gaps synthesis")
Updated 2026-12-14 00:44Z (thread idle; section stable; refreshed again on the next event)

#### Status
The synthesis audit is written and kept current:
docs/audits/2026-12-13-structural-gaps-attack-synthesis.md, covering six gaps
(N46, colour, N43, vev sign, causal presheaf + Bring, strong deficit). It has a
braided-monoidal axis (owner 21:27Z), and §11 records the result of every
attack in both waves plus a status table.

#### PRs and branch
- PR 14200 (issue 14199), branch claude/project-thread-xcnsaw, head 782f15adc. Docs only; clean, no CI runs. Awaiting the merge steward.
- Results folded in: 14207 (E3 torsors, negative, plus addenda), 14208 (Müger centre: E1 no-go, F2/F1), 14212 (N43: C3, C1, F3, gl(1), every U(1)), 14217 (N46 co-amenability), 14219 (Bring theta, negative), 14220 (Haag duality), 14210 (knot-trace literature), 14197 (uploads literature).

#### Beans
None owned by this thread. Related: qou-z4wf (colour sl3, B1 route sent to colour thread), qou-wk5c (vev sign), qou-h1e0 and qou-brng (strong deficit), qou-7lyl (N26).

#### Open questions / owner decisions
- Presheaf on open objects needs a chosen centre (a new named choice); QU models fail Haag there (PR 14220, 731a47c36).
- N43: owner ruled "leave N43 counted".

#### Next step
Fold in the vev-sign result when the q-order thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng) lands D2, then D1 (matter content). Then hand PR 14200 to the merge steward.

<!-- file:section-thin-bean-pages.md (modified 2026-12-13 22:56Z) -->
#### Shrink generated bean and doc pages (thin bean pages)

- Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuCDB69Wx6ExhYXK9rfNmQi4
- Updated: 2026-12-13T22:57Z
- Status: PR open, CI blocked by a main-side gate; waiting on the user's restore card.
- PR: litlfred/cat-harness-tools#2662 (issue #2661), head a35ce486de0d51452637f79321a32822bcefa946
- Branch: claude/project-thread-t1y7t5 (cat-harness-tools)
- Result: bean pages fetch their body from raw.githubusercontent.com and link one shared CSS file. The qou board shrinks from 390 MB to 80 MB (pages from 348 MB to 37 MB).
- CI: 0 new test failures. The only red is jsonld:site:check, which main also fails (exit 2): one of 12 layers has a BPMN element that src/workflow/process-model.ts refuses. It is an always-green gate, so every cat-harness-tools PR is blocked until main is fixed. Reported to the merge thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2.
- Beans: none.
- Open question for the user: decision card cmsg_011bkBLBMGfXd4kzKFRJBWKu6EUzEgzDiP1D2rrUxBq4vc, "Put the beans pages back on the site after the fix merges?" (recommended yes: remove en/beans from qou scripts/site-deploy-exclude.txt after the merge and re-pin).
- Next step: once main's jsonld gate is fixed and 2662 merges, re-pin qou. If the user says yes, open a qou PR restoring en/beans.
- Follow-ups not started: en/lean's bulk is about 243 MB of doc-gen4 signature data (folio-assistant-sci); translation-status repeats a 5 KB style on 1,089 pages.

<!-- file:section-weak-carrier-em-exponent.md (modified 2026-12-14 00:28Z) -->
#### Section: Settle weak carrier and EM exponent

Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKu5LHMPAoprcqGpKVvXdMnZW. Updated 2026-12-14 00:28Z.

#### Status
- Idle: work is done and waits on the owner's merge tap for PR 14160. No compute is running. Timed refreshes paused at 00:28Z because nothing is changing; the next update comes on the merge event or any new work.
- The strangler ratchet check is clean on all 13 ratchets, the KG check passes, and the GitHub check suites are green on the final head.

#### PRs
- litlfred/qou#14160 (issue #14159), branch `claude/project-thread-corfiw`.
  - Final head: c48a0475a6993d21ad001f0018f0a323c92cffec (main merged in again at 23:06Z; GitHub reports mergeable and clean).
  - Handed to the merge steward (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2). Use rebase-merge, or a merge commit if GitHub refuses; never squash.

#### What PR 14160 contains
- **Lean**, sorry-free, under `QOU/StandardModel/`:
  - `EWCarrierLadder`: the W/Z/H trace ladder.
  - `HiggsFrobeniusNakayama`, rewritten without matrices, and `HiggsBraidedBundles`.
  - `SecondDoubletOddDirection`: A = h·1 is twist-fixed and mirror-odd.
  - `EWNeutralMixing`: B = unit, photon = the idempotent that fixes the vacuum.
- **Paper:**
  - Four propositions: `prop:higgs-singlet-adjoint-channels`, `prop:higgs-frobenius-nakayama`, `prop:higgs-chiral-difference`, `prop:ew-trace-ladder-order`.
  - One reading: `rem:higgs-field-boson-frobenius-reading`.
- **Audit** `docs/audits/2026-12-13-higgs-braided-properties.md`:
  - m_Z/m_W = (P3/P2)([2]/2)² is +170 ppm, 1.02σ against PDG 2024.
  - Reading the ([2]/2)² factor as a Δρ self-energy fails: wrong sign, blind to custodial breaking, and 17% off in size.
  - A doublet splitting would close the gap only with Δm ≈ 70 GeV, which would be a fit, so it is kept as a target, not used.
  - The tree angle 1/(1+q²) = 0.448 fails, so hypercharge needs its own normalisation.
  - It also records the correction to the Furey–Hughes reading (next item).
- **Library:** Furey–Hughes 2022 (PLB 831 137186, CC BY) is ingested in full. It gives ONE doublet as a quaternion with custodial su(2)_R, not two doublets.

#### Rulings
- **Second doublet:** owner, 22:07Z: "keep all options open. no ruling..". This supersedes the two card taps. `owner-rulings.md` records it as no ruling.
- **d → δ rename:** owner-approved. The aether thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuQUVFJaSqLhza7P5LEXCwRX, PR 14117) is to include my files once 14160 merges.

#### Beans
- `qou-odi6` (EW triplet; weak carrier T(2,4) vs T(3,5)): open; a note is appended.
- `qou-ov94` (EM exponent): completed. Milestone `qou-htfv`, epic `qou-4iop`.

#### Open questions
- Where the measured weak-mixing angle comes from: the hypercharge normalisation is not derived.
- Whether a derived source of doublet splitting exists: the target is Δm ≈ 70 GeV.
- Which component carries the vev is a mirror choice.

#### Next step
- After the merge, reset the branch from main if more work comes.
- Δρ: look for a derived custodial-breaking source (Furey–Hughes: f ≠ b, the Yukawa splitting).

<!-- file:section-weak-mixing-port-cap.md (modified 2026-12-14 00:45Z) -->
#### Section: Derive weak-mixing running period (Opus) — thread cmsg_011bkBLBMGfXd4kzKFRJBWKuKdNYo6kvCkQn5fi8NiakuC

Updated 2026-12-13 23:42Z (idle, waiting on owner; no change since 23:17Z).

#### PRs
- PR 14202 (open, math, owner-approved): branch claude/project-thread-khcufq, head 4e928f23e. Issue 14201.
  Charge-symmetry bridge (EquivariantReadoutChargeSymmetric.lean, LoweringIntertwinerChargeSymmetry.lean),
  port-cap work (probes in computations/probes/port_cap_channel_weighted/, PREREGISTRATION.md with Addenda A-D
  and results), VacuumRingStrandCycle.lean (TL_3 tree/cycle traces, sorry-free).
- PR 14065 (open): branch claude/weinberg-period-prune-2026-12-13, Λ/f_π options A/B/C.

#### Status
- Vacuum-ring port cap: star no saturation (L(k)=k ln[2]_q, k<=4); strand tree = rank; cycle = -q^{-+3} d^-2;
  deuteron all bonds tr = d^-5(2q^12+q^8+q^4); 4He all bonds tr = q^54 tr(2H)^2, ratio 2.0 vs AME 12.7. All scope (a).
- Classical arms: LP occupancy better than the RETIRED capped rule, but vs live contact-budget production it helps A<=16 and is ~20% worse for A>=40. NOT wired (correction posted).


#### Beans
- qou-6ldx (port cap, in progress), qou-i9et (charge symmetry H1/H2, open), qou-e2gh.

- Hybrid low-coordination cap (Addendum F, owner go 22:56Z): F1 reaches only 4He, F2 overbinds A>=16; both fail prereg. Not wired.

#### Open questions
- None pending. Port-cap line exhausted for degree-local occupancy rules; owner told.

#### Next
- Waiting on owner. Remaining open beans: qou-i9et (charge symmetry H1/H2), PR 14065 (Λ/f_π).


#### Update 2026-12-14 ~00:30Z (thread "Derive weak-mixing running period (Opus)")
- Hybrid cap (prereg addendum F): negative, both arms fail (PR 14202).
- Charge symmetry, bean qou-i9et: H1 (Hecke generators commute with U_q(sl2), every n) and H2 (weight traces of commutant elements are even, every n, generic q, any CommRing) are PROVED in Lean. strongChargeSymmetric_tower gives StrongChargeSymmetric for weight-trace readouts. Files: QOU/Nuclear/HeckeCommutesCoproductEveryN.lean, LoweringBijectiveEveryN.lean. Commits c1f3df810, ef978af6b, 313f38f11, ccca703cf on claude/project-thread-khcufq.
- Open: whether the production strong readout is such a readout (owner call). Bean kept open.
- Also fixed red DecidableEq in JimboEveryNMinPoly.diag2_sum (red on main too).
- Next: Λ/f_π option B (qou-377n), Lean fixed-point map first.

#### Update 2026-12-14 00:15Z
- PR 14202 head ccca703cf (CI suites green through 313f38f11). H1+H2+strongChargeSymmetric_tower in Lean, no sorry. Bean qou-i9et open (identification = owner call).
- PR 14065 head 8503fcff8: TowerGapEquation.lean (least fixed point on untruncated tower, pivots >= 2; unique, truncation-independent for > 2; Laplacian pivot 1+p proved to have NO fixed point). Bean qou-377n in-progress, step 3 blocked: no structural pivot.
- Open questions to owner: (1) is the production strong readout a weight-trace readout (charge symmetry wiring); (2) optional fallback table of Λ/f_π fixed point in free (a,b).
- Next: idle until owner answers.
- 00:30Z: no change. PR 14202 head ccca703cf, PR 14065 head 8503fcff8. Waiting on owner (charge-symmetry identification; optional (a,b) table).
- 00:45Z: no change. Thread idle waiting on owner; 15-min refresh paused until work resumes (heads unchanged: 14202 ccca703cf, 14065 8503fcff8).

#### Stale section files (not updated in 48 h; kept on disk, not inlined)

| file | last modified (UTC) |
|---|---|
| `section-adelic-functional-equation.md` | 2026-12-06 20:27Z |
| `section-beta-decay-log-coordinates.md` | 2026-12-06 18:50Z |
| `section-binding-asymmetry.md` | 2026-12-06 18:50Z |
| `section-binding-term-origins.md` | 2026-12-06 22:50Z |
| `section-doppler-folding.md` | 2026-12-06 19:32Z |
| `section-doublet-rank.md` | 2026-12-06 19:18Z |
| `section-fgl-hyperbolic-thread.md` | 2026-12-06 19:18Z |
| `section-gamma-strangler.md` | 2026-12-06 18:42Z |
| `section-gibbs-gap-survey.md` | 2026-12-06 19:18Z |
| `section-gibbs-vertex-state.md` | 2026-12-06 18:36Z |
| `section-ingest-17.md` | 2026-12-06 19:20Z |
| `section-lean-verify-queue.md` | 2026-12-06 18:36Z |
| `section-memory-migration.md` | 2026-12-06 20:06Z |
| `section-neutron-mass-thread.md` | 2026-12-06 18:56Z |
| `section-shifted-mass.md` | 2026-12-06 18:43Z |
| `section-spacing-radius-law.md` | 2026-12-06 22:41Z |
| `section-u1-bring-su2.md` | 2026-12-06 22:38Z |
<!-- section-files:end -->

## 4. Keeper log

- 2026-12-13 23:00Z: bean created from qou-cohd; pull_sections.py gained `--stale-hours` (backward compatible).
- 2026-12-13T23:11:59Z: pulled section files.
- 2026-12-13T23:28:37Z: pulled section files.
- 2026-12-13T23:44:25Z: pulled section files.
- 2026-12-14T00:00:26Z: pulled section files (also appended F1/F2 negatives from PR 14208 to qou-h1e0 and qou-brng at 23:52Z).
- 2026-12-14T00:16:38Z: pulled section files.
- 2026-12-14T00:32:47Z: pulled section files.
- 2026-12-14T00:48:51Z: pulled section files.
