---
# qou-cohd
$schema: bean/1.0.0
title: 'Handoff: QOU project coordinator, swarm state (2026-12-04; every thread keeps its own section)'
status: scrapped
type: task
priority: high
tags:
    - handoff
    - stability
created_at: 2026-12-04T15:20:00Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-s028
targets:
    - 'rem:discrete-quantum-pressure-madelung-factor'
    - 'prop:electrical-network-constructive-strata'
    - 'def:exceptional-divisor'
    - 'rem:brings-smoothness'
    - 'ex:p-adic-realisation'
    - 'prop:fold-level-ladder-scaling'
    - 'rem:fold-level-ladder-how-it-fits'
    - 'rem:vortex-intensity-modes'
    - 'def:hyperbolic-coordinate-o'
    - 'conj:hilbert-series-vertex-weight'
    - 'conj:gibbs-vertex-state'
    - 'def:gibbs-weight'
    - 'def:vertex-factor'
    - 'conj:layer-spacing-law'
    - 'prop:rydberg-scale-balance'
---

User, 2026-12-04 15:04Z, verbatim: "you sthould be getting ready to stall - update you rhadover doc/bean. have sibligns add current status/PR/branches/beans to their own scetion. give LINK to bean here".

**SUPERSEDED 2026-12-13: read qou-ho13 (beans/defs/qou-ho13--handover-qou-swarm-state-2026-12-13.md) first. This bean stays as history; its section 0 standing rules still apply.**

**HANDOVER 2026-12-06: read section 8 first (what changed in 48 h, sibling table, update instructions).**

**Purpose.** When the QOU project coordinator is recycled, a fresh coordinator reads THIS bean first and resumes without asking the user again. Earlier ledger (2026-11-25 swarm, other sessions): qou-bes8. Parent epic: qou-s028.

**How to update.** Edit ONLY your own section below (or append a new one). Mount beans (`bash scripts/mount-fsh-guts.sh`), edit `beans/defs/qou-cohd--*.md`, then `bun folio-assistant/cat-harness-tools/scripts/branch-store.ts push --id beans`. On `conflict`: re-mount, re-apply your section, retry. Never rewrite another thread's section. Each section: thread title + link, purpose, status, open PRs, branches, beans, waiting on user, next step, updated-at (UTC).

## 0. Standing user rules (the coordinator must apply these)

- **Merge delegation** until about **14:05Z 2026-12-05**: merge thread (https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) may merge anything functionally and mechanically ready on qou, asking each sibling whether its PR is complete; any doubt goes to a card in the project chat. It may also label (release / ready-to-merge) and merge green PRs on cat-harness, cat-harness-tools, folio-assistant-core, folio-assistant-sci, fhir-harness, smart-base. Excluded: drafts, failing checks, who-iris, repo settings or secrets. mathlib4 fork PRs and who-iris still need the user. Rebase-merge by default. Repin as needed (consented).
- 2026-12-04 15:03Z: user said "merge all green and ready" and tapped merge for 11289, 11281, 11260, 11270, 11279, 11266. E₀: user ruled option A at 15:09Z (U-1 W_e = q(q−1) named a Reading, no numbers change); PR 11276 carries it, 11275 tests T5/T6. Ask the user before recording U-2 tr_D(e) as a second Reading.
- **Never close** qou-99qc, qou-g0jn, qou-r75d. **Keep PR 10883 held.**
- **No empirical inputs in formal proofs.** Compute/accuracy improvements may be wired only as CONDITIONAL rows linked to a compiled Lean conjecture class, never as Derived. "Negligible but derived changes should be implemented"; "wire what we can".
- **Literature first**, always, before deriving or exploring a gap.
- **fsh-guts is the Recycle Bin.** Never delete; nothing leaves a KG without the user's explicit consent. Deletion guard warns, never blocks.
- Key results go in the chapter intro; a recovered classical formula gets a remark.
- Any child thread with a new result (positive or negative) opens a PR without asking.
- **Cards need full context** (author-editor shape: what is decided, blast radius, default if unanswered, recommendation as judgement; per option means / costs / risks / commits to; one Recommended; prose mirror first). Every post that needs the user names the exact thread link, PR, bean and action in a table. Cards are unreliable, so the post must stand alone.
- **10-minute swarm updates** via the scheduled task "Swarm update" (re-arm with send_later each time; do NOT cancel even when quiet): beans worked, PRs, milestones, idle threads, what to queue. Goal: drain beans.
- Threads post short milestone updates in their own thread. Keep chipping away at compute/error gaps.
- Coordinator keeps THIS bean current; always give the bean LINK in chat.
- Any agent-developed content needs blind round-trip QA; mechanical QA must be RUN before adjudication; every QA message actionable.
- INDEX.md is user-authored; README.md is generated from it.

## 1. Pending user actions

| Action | Where |
|---|---|
| Enable GitHub Pages for litlfred/mathlib4 | repo settings |
| Switch litlfred/mathlib4 default branch to `main` (then mathlib4 thread publishes root site) | repo settings |
| Allow arxiv.org under Network access | environment settings |
| Install Claude GitHub App on who-iris | https://github.com/apps/claude/installations/select_target |
| Triage 208 Miller's-law flagged places | thread https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu7yuJZFzps1eaW3vdjyB2B9 |
| Answer the shell thread's bond-range question (Lean class: each crossing strand decays e^(−r/λ̄_π)) | thread https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuBfkGzP8AaWeNcLJqEunww5 |

## 2. Open math blockers (beans)

- n–p strong unit ×2; G5 isospin state (exchange sign); Coulomb shape A≥5.
- y₃ for Q_β ε; C9-Λ scale Λ; strong deficit (qou-h1e0), asymmetry (qou-o16c), pairing (qou-r6r0), shell N=50/82/126 (qou-jn4w); extensive term (qou-brng).
- τ_n: qou-serz, qou-jbnv. S-poly: qou-sp1t. Electron mass: qou-2k68. KZ n=3 parked: qou-undc. Leitner/UGB Dist(G): qou-y5ov, qou-rako.
- h⁶ all-orders bound: conditional via UniformClusterDecay (PR 11203).
- Red-team: spectral sequence stops at E3/E5/E7; no c_k tail bound (qou-533j, qou-alds).

## 3. Merged 2026-12-04 (for context)

11245, 11255 (repin), 11262, 11268, 11269, 11274, 11277, 11281, 11289; cat-harness 1458/1459/1467/1471; cat-harness-tools 2625.

## 4. Platform chain in flight

core 945 → folio-assistant 3229 → sci 264/270, plus phone menu fix (cat-harness-tools 2627, cat-harness 1472) → one repin → site publish.

## 5. Thread sections (each thread fills in its own)

Coordinator seeded each heading from the thread list at 15:20Z; "PRs" is the coordinator's best guess until the thread overwrites it.

### Merge green PRs and repin — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2


- **Purpose:** merge green, complete PRs under the user's delegation (to ~2026-12-05 14:05Z), repin, one Site publish.
- **Status (2026-12-05 01:10Z):** all qou PRs in the 15:03Z merge table are merged (11260, 11266, 11270, 11279, 11303 by the user; 11251, 11262, 11267, 11271, 11272, 11274, 11277, 11281, 11289, 11298 earlier). 11275/11276 also merged. Core 945 merged.
- **Open:** folio-assistant#3229 (repin, branch claude/repin-cat-harness-1470) is being driven by session 01VQDpPfVEnjDMVoVMjpudui; red at ec1b50dc on bun test shard 2/4 (audit-coverage adversarial tests) and `stage` (built-site check: escaped markup). sci 264/270 wait on it.
- **Waits on user:** nothing from this thread.
- **Next:** when 3229 is green, merge it, then sci 264/270, then Site publish. Keep #10883 held.

### Derive the extensive many-body binding term — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuUHqejjrhbTAErX3LqqJfop
- Purpose: derive the extensive many-body binding term (the ~0.58 MeV per nearest-neighbour contact missing above A = 40).
- Status: PR 11260 MERGED 2026-12-04 15:53Z (W6 reading: bonds on the 6-port budget, Conditional row on class BondUsesOneFundamentalPort, no instance; binding 7.3 % mean / 5.2 % median after F1; Lean StrandPairCapHalfBudget + BondFundamentalPortConjecture sorry-free). Audit: docs/audits/2026-12-04-extensive-term-per-contact-shape.md.
- Open PRs: none. Branch: claude/project-thread-w61iew (merged).
- Beans: qou-brng (open: derive why a bond uses one fundamental port, not a strand pair), qou-h1e0 (strong deficit, open). Do not close either.
- Waiting on user: nothing.
- Next step: derive the bond-to-port rule from the sl_3 web, or show it fails (scope a); W6 overbinds light |N−Z|≥2 nuclei (+66 %), which is the asymmetry bean qou-o16c.
- Updated: 2026-12-05 01:06Z

### Research where electron mass comes from — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu7ETXk3PT5RgNUyAyhjRBph
- Purpose: literature-first research on where m_e comes from; the reverse argument; Lean requirements on the electron weight W_e.
- Status: research done. m_e = CAL-1. Lean QOU/Observations/ElectronInertiaBalance.lean (sorry-free) proves L·W = 1/(2q²). U-1 and T5 exclude any L regular at q=1; U-2 forces L = 1/(2q⁵y₍₃₎). All derivation tries are scope-(a) negatives (0/18 single traces; the Temperley–Lieb magnon gives L=1). m_τ/m_e label resolved (Derived per Q1-B). 3 Koide refs added.
- PRs: #11298 (issue #11297) MERGED 2026-12-04 15:17Z. Branch claude/project-thread-obrcnn.
- Beans: qou-2k68 (closing it needs a kinetic/stiffness functional on the electron word).
- Waiting on user: the W_e choice in the E0 thread card (PR 11276); allowing arxiv.org for full Koide ingestion.
- Next step: none until asked.
- Updated-at: 2026-12-05T01:06Z (pasted by the handoff thread after push conflicts)

### Test stability against quantum pressure term — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuJzGbcpNmnXfiujzTRrp8N6
- Purpose: check results are stable under the quantum-pressure term (scale, switch off, q→1); issue #11300.
- Status: DONE. PR 11303 MERGED 2026-12-04 16:21Z. Scorecard stable (0 rows move). Gradient pressure's only q-dependent part is −q·ħ_q², 0 at q=1. Fermi-gas a_kin (degeneracy) is not stable. Lean QuantumPressureStability.lean (9 theorems, sorry-free) and remark rem:discrete-quantum-pressure-madelung-factor (user-approved) landed.
- Open PRs: none. Branch: claude/project-thread-fgp6rq (merged). Beans: none.
- Waiting on user: nothing.
- Next step: none. Optional follow-up: a q-form for the degeneracy term, which waits on the radius-law derivation.
- Updated: 2026-12-05 01:25Z

### Derive shell structure and Coulomb shape — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuBfkGzP8AaWeNcLJqEunww5
- Purpose: bean qou-jn4w (no shell term in production binding) and the Coulomb shape for A ≥ 5; derive, never fit.
- Status: D1–D9 done. Shell residual sits at magic numbers (3.5 MeV Z, 6.3 MeV N). Oscillator, corpus Dirac point and square well all fail to bind 126. D9: pion-range fold edge a = 1.06 fm (too soft); λ̄_π/2 gives 0.53 fm. Lean BondStrandDecay (sorry-free): γγ bonds decay as E², range λ̄_π/2, Conditional on class StrandDecayMultiplies.
- PRs: #11271 merged; #11684 open (D9 + BondStrandDecay). Issue #11258.
- Branch: claude/nuclear-surface-fold-1796432885.
- Beans: qou-jn4w (in-progress).
- Waiting on user: nothing blocking.
- Next: D10 preregistered Strutinsky shell test on the λ̄_π/2 folded edge (does 126 bind); check whether single-strand exchange trace vanishes over a filled block.
- Updated-at: 2026-12-05 01:15Z

### Close neutron–proton splitting and Q_β gap — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuBBtVdcPqGYZhjoS3j4Nyuz
- **Purpose:** find where the free-neutron n–p mass splitting (m_n −486 ppm) and Q_β(n) error comes from. These are one unknown, since Q_β = (m_n − m_p) − m_e.
- **Status:**
  - Done: the literature survey, the red team of the near hits, error isolation, and the octet-unit test (negative).
  - Ranked unknowns: (1) the strong-cell count that survives at q=1, which needs 1.803 while the corpus gives 3/2 or 2; (2) Λ; (3) the E₀ convention; (4) the EM length; (5) self-energy ×3/2; (6) y₃, which is negligible.
  - The 8G and G_q^sinh near hits are Selected; the chance of a look-elsewhere hit is 1–2.3 %.
  - All four red-team honesty fixes are applied (owner card 2026-12-04).
- **Open PRs:** qou #11270 (issue #11257). It is merged with main at head 819ef1edb. Lean passes lean-direct exit 0 with no sorry. It has been handed to the merge thread, which holds the user's word to merge.
- **Branch:** claude/project-thread-5cx23g.
- **Beans:** qou-10v9 (accuracy milestone; the ledger was sent to the campaign lead). Never close qou-99qc.
- **Waiting on user:** nothing; the merge is delegated.
- **Next step:** after the merge, attack unknown (1): derive the q=1 count of the strong n–p cell.
- **Updated:** 2026-12-04 15:20 UTC.

### Settle g_A and V_ud comparison — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu4KiuhaFnPXKhV5dggwE8wg
- Purpose: settle the comparison scheme for g_A^(0), |V_ud| and mu_p/mu_n (literature first), then pursue the radiative-correction leads.
- Status: done, PR 11279 merged 2026-12-04 16:22Z. g_A rescored against FLAG 2024 lattice (-0.67 %, -0.85 sigma; Reading); V_ud row retitled Cabibbo angle with |V_us| (-9.24 %). Outer correction delta_out = 0.015035 from model alpha (matches CMS 2019); new Conditional row tau_n^{f_C,out} = 916.04 s (+4.29 %) on OuterRadiativeDressingClass (Lean compiles, no sorry). tau_n/Ft ratio probe: lambda_eff 1.2764.
- Open PRs: none (11279 merged).
- Branch: claude/project-thread-4k9w2g.
- Beans: qou-j0m5 (verdict, in-progress), qou-serz (inner gamma-W box Delta_R^V and axial delta_RC^lambda, open), related qou-jbnv.
- Waiting on user: nothing.
- Next step: after merge, close qou-j0m5; qou-serz is the research follow-up (literature: Seng et al. 2018, Cirigliano et al. 2022).
- Updated-at: 2026-12-05T01:05Z

### Run research campaign on accuracy and beta decay gaps — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuYChEsCWhmuyd3iUVSAApY7
- **Purpose:** campaign lead: inventory and rank every accuracy / β-decay gap, preregister tests, spawn child threads, keep milestone qou-10v9 and ACCURACY §5.1 current.
- **Status:** done for round 1. PR #11266 MERGED (2026-12-04 15:51Z): composite β⁻ row rescored on production binding (median 175.9 %, 251/1009 exothermic; lattice arm 60.5 % kept labelled), §5.1 = ranked 8-gap table. Audit docs/audits/2026-12-04-accuracy-gap-campaign.md carries child results (PRs 11262, 11267, 11268, 11270, 11272, 11277, 11279).
- **Open PRs:** none of mine. Watch: §5.1 row 5 still quotes g_A −1.64 %; if #11279 merged after #11266 the regenerated page should show the FLAG numbers (check).
- **Branch:** claude/project-thread-0y7yza (merged).
- **Beans:** epic qou-2tzh (parent qou-10v9); qou-isow (beta row model, now fixed by #11266), qou-ymc9 (+3 MeV constant, now attributed to surface symmetry, PR 11267), qou-ewhv (§5.1 stale, fixed), qou-zghj (nuclear literature, PR 11274 merged).
- **Waiting on user:** nothing.
- **Next step:** close qou-isow / qou-ewhv after checking main; round 2 = rerun T2 on the W6 table (11260) once merged; re-rank §5.1 when many-body W6 / g_A rows land.
- **Updated:** 2026-12-05T01:10Z

### Derive the E0 energy scale — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuNer23ZW6Crw8AAAGD2id87
PRs: 11275, 11276, both MERGED. User ruled option A (U-1) at 15:09Z. (Refreshed by the handoff thread 2026-12-05 09:15Z; thread review_ready.)

### Derive spin-orbit strength from framing twist — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuN3Ac8saDhXoNYtwDZs7GiT

- Purpose: derive the spin-orbit strength C and the l² coefficient D (in ħω) from the framing twist, then the Dirac operator on each edge word, without fitting (beans qou-jn4w, qou-frso; epic qou-2tzh).
- Status: parts 1 and 2 are done and preregistered.
  - Part 1: the twist on total J gives Nilsson μ = 1, which fails the magic-gap test at every strength.
  - Part 2 (reading R-D, not derived):
    - Dirac letters keep the braid relation and far commutation, and break the Hecke quadratic and the inverse.
    - Only the orbit–spin edge carries l·s. With ξ-abs it gives μ = 0.0945 and the derived strength k_N = τ(1+τ) = 0.115, which scores 4/7.
    - 6/7 is reached only at k_N = 0.075–0.085. That window was not adopted.
  - Nothing is wired.
- Open PRs: none. qou #11272 (probe + audit) merged 2026-12-04 15:17Z.
- Branches: claude/project-thread-apl8ju (qou).
- Beans: qou-frso (todo, open: what sets the edge-energy unit in ħω), qou-jn4w (updated).
- Waiting on the user: nothing. 
- Next step: derive the edge-energy unit (what fixes k_N in ħω). Separately, test whether adding a Clifford action to the Dirac operator picks between ξ-abs and ξ-rel.
- Updated-at: 2026-12-05T01:05Z

### Fix mathlib4 sidebar and module tables — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuR3GvwruJHDLF1mChMRn8gi
- **Purpose:** the shared QA report page (one data shape and renderer for every QA report: swappable views, filters, drop-down detail panels that load on demand, actionable messages), plus earlier mathlib4 volume site and Lean viewer fixes.
- **Status:** done and merged: cat-harness-tools #2611, #2619, #2620 (shared page, filters, drop-down panels); fhir-harness #469 (FHIR integrated QA viewer beside Publisher qa.html); cat-harness #1467 (actionable-check-message convention); folio-assistant-core #939; folio-assistant-sci #263.
- **Open PRs:** folio-assistant-sci #264 (Lean viewer light/dark + lean-volume-qa on the shared page): only red gate is `gen:jsonld:check`, which is red on main too and clears once folio-assistant #3229 (re-pin past cat-harness #1470) merges; then re-run its checks. folio-assistant-core #932 (∀ pane Mathlib links): needs user tap.
- **Branches:** sci `claude/project-thread-lean-viewer-site-scheme`; core #932's branch.
- **Beans:** none of its own.
- **Waiting on user:** merge taps for sci #264 (after re-run) and core #932.
- **Next step:** after #3229 merges, re-run sci #264 checks. Then continue the review of all QA check messages so each names what failed and what to do (checkers in cat-harness-tools `qa-checkers-extended.ts`/`qa-checkers-uses.ts` and sci `qa-checkers-uses/wall/triviality/vacuity.ts`; confirm qa-sweep persists hits into `evidence`). Also: write the KG skill/process with I/O contract for the shared QA page and link it from chunk-capacity §QA reports; re-pin cat-harness-tools in the mathlib4 fork.
- **Updated:** 2026-12-05T01:05Z

### Report mathlib4 fork narrative backfill status — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuMRCcEtgxDAFvjwPTofjtbp
- **Purpose:** mathlib4 fork treatise MVP. One volume per Mathlib library, structure from Bourbaki and open-access tables of contents, overlay only. Also the general content-overlay skill.
- **Status:** done and merged. Fork PRs #1, #2, #3 (`4837af5`: 26 libraries, 25 volumes, 120 chapter intros, 113 definitions linked to Mathlib). folio-assistant-sci#262 (ingestion skill). cat-harness#1458 (`content-overlay` skill and BPMN, `18987e9`).
- **Open PRs:** none.
- **Branches:** fork `claude/project-thread-1xjmxi` (merged). Fork `main` was created from `master`, and the owner made it the default on 2026-12-04. cat-harness `claude/content-overlay` (merged).
- **Beans:** none; tracked in folio-assistant-sci#224.
- **Waiting on user:** nothing. Optionally delete fork `master`.
- **Next step:** root site published 2026-12-04 (staging publish-main on fork `main`). Follow-ups:
  - site-publish.yml fails because stage-local wants the platform at `../folio-assistant` (run 47181684758, platform bug);
  - lean-library-ingest should write structure.md;
  - the ∀ panel needs an external Lean docs URL;
  - narrate results one by one.
- **Generators:** `/tmp/claude-0/vol` only, not committed.
- **Updated:** 2026-12-05T01:05Z

### Ingest Leitner arXiv paper fully into Lean — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuDLrKVngXNjPXScCmSiqNxU
- **Purpose:** ingest Foth–Leitner, "Geometry of four-vector fields on quaternionic flag manifolds" (CMP 238, 2003; arXiv math/0104104) fully into Lean (Lake package fothleitner2003, issue litlfred/qou#11246), with errata adjudicated by the author. Also: an erratum-pair process (the printed statement kept with a cited sorry, the corrected one proved) and one Lean viewer per paper package.
- **Status:** qou PR 11251 is MERGED (acc9a2ff3): paper, Lean, 3 errata as pairs (E3.1 Lemma 3.6 false, E4.1 sp(2) signs, E4.2 g(ρ)), Lean store re-rendered (4643 modules). sci PR 268 (per-package Lean viewers) is MERGED.
- **Open PRs:** litlfred/folio-assistant-sci#270 (erratum-pair process: BPMN, paper-importer Phase 4b, erratum-pairs checker, requirement math-sci-discipline#erratum-pair; closes sci#269). Labelled ready-to-merge. It is blocked only by the gate cat-harness-tools:gen:jsonld:check (25 stale library manifests, not this PR's). It clears when folio-assistant PR 3229 (repin to cat-harness 6b992ca) merges; then re-run 270's checks.
- **Branches:** qou and sci claude/project-thread-uitjhr.
- **Beans:** qou-y5ov, qou-rako (Leitner 2005 Dist(G) in Lean; not touched here).
- **Waiting on user:** nothing required. Optional: allow seeding an addon Lean cache branch (lake-cache/qou-v4-24-0-fothleitner2003-cone) for the 21 Mathlib oleans FothLeitner2003 needs that the main cache lacks (pushing other branches is refused here).
- **Next step:** after 3229 merges, re-run sci 270's checks, then the merge bot lands it. Later (separate work): pair the Leitner 2005 thesis errata (E6.8, E6.29, E6.30, …), which the new checker reports.
- **Updated:** 2026-12-04T15:20Z

### Mock up single per-block menu icon — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuM6N4NTsfhCgQBkKes6APsS
- **Purpose:** issue qou#11022. Replace the per-block icons with one icon that opens a right-side panel (variant D: a third of the window, expandable to full screen), with a tray of action icons and panes for References (with the fair-use snapshot), Translations, QA and Lean.
- **Status:** the panel is built and MERGED. Source: cat-harness-tools#2606 and its lint fix #2625. Generated runtime site-chrome/assets/js/edit-links.js: cat-harness#1459, merged 2026-12-04 12:55Z.
- **Open PRs:** none.
- **Branches:** claude/project-thread-2cyldw in cat-harness-tools and cat-harness (both merged).
- **Beans:** none claimed. Issue qou#11022 tracks the work.
- **Waiting on the user:** whether "referencing a textbook exercise is not ideal" means the qou block prop:electrical-network-constructive-strata should cite a primary source instead of the Doyle–Snell textbook. The thread offered to find one; no answer yet.
- **Next step:** a folio-assistant-core PR so the bibliography page lists, under each reference, the blocks that cite it ("Cited in"). QOU emitting `<meta name="fa-block-qa">` for the QA pane is owned by the QA thread (qou PR #11016).
- **Updated:** 2026-12-04T15:14Z

### Link standard repo pages from landing page — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuFeXDpvu3gozadLspzcUNmr
- Purpose: standard repo files (CONTRIBUTING, LICENSE, CITATION, …) get rendered pages linked from every harness site's landing, with edit/feedback chrome; README.md generated from INDEX.md (user tapped "README generated"); source-pointer sentence removed from the landing; "What changed from main" only on previews; main links a feature-builds list loaded from the KG.
- Status: platform side DONE and merged 2026-12-04 — folio-assistant-core#942 (scripts/standard-pages.ts, skill repository-pages, QA checks readme-generated / source-pointer-prose / standard-page-rendered / standard-page-linked), cat-harness-tools#2622 (scripts/staging-index.ts → branches/index.jsonld + index.html from staging-preview records; issue #2621), folio-assistant#3226 (feature-staging.yml runs it). Takes effect on sites once pins move.
- Open PRs: none. Branches: claude/project-thread-29k409 in core, tools, folio-assistant (all merged).
- Beans: none created (tracked by GitHub issues core#940, tools#2621).
- Waiting on user: decision card cmsg_011bkBLBMGfXd4kzKFRJBWKuQGcrnJFjwGbNeDPkdvLTqj — how qou's 627-line README.md becomes INDEX.md: A (recommended) short INDEX.md + rest to a docs page; B whole README into INDEX.md; C leave as is.
- Next step: after the choice, in qou: edit INDEX.md (delete the "This preamble is the file INDEX.md…" line), run `bun run folio-assistant-core/scripts/standard-pages.ts --write`, then `--check`, open a qou PR; merge thread repins core in qou.
- Updated-at: 2026-12-04T15:15Z

### Ingest Miller's law sources into skills — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu7yuJZFzps1eaW3vdjyB2B9
- **Purpose:** apply Miller's law (chunk capacity: target 3 to 5 groups, warn above 7) to UI, SDLC, classification, outlines, overviews, API reference, decision cards, QA reports and charts, as skills, processes and tools in the KG, from ingested and verified sources.
- **Status:** done and merged. cat-harness #1462 (chunk-capacity methodology, skill, I/O contracts, Tool node, 25 recorded sources, required "show the mockup" step, clean-mockup rule), cat-harness #1470 (regenerated the 25 manifest.jsonld), cat-harness-tools #2616 (`check:chunk-capacity`, report-only) and #2623 (precheck runs the per-entry library sibling check), folio-assistant-core #936 (data-viz rules).
- **Open PRs:** none. **Branches:** cat-harness `claude/project-thread-dgb71m`, `claude/ui-library-jsonld-regen-20261204`; cat-harness-tools `claude/library-sibling-precheck-20261204` (all merged).
- **Beans:** epic `folio-assistant-mpi3` with children igt9, 6ldt, yu7c, sou2, 2cyi, gwm4, njpy, pw6c, 5xly, 8hsl, gg1j, zoxb, akz1, n1zq, and k7rq (wire chunk-capacity into the BPMN tasks that group, compare or report; group 4, reports, is owned by the QA-page thread cmsg_011bkBLBMGfXd4kzKFRJBWKuR3GvwruJHDLF1mChMRn8gi).
- **Waiting on user:** triage of the 208 places `check:chunk-capacity` flagged in cat-harness (group, exempt or leave), and whether the thread can be closed.
- **Next step:** after triage, per-layer threads land bean k7rq's skill links in their BPMNs.
- **Updated:** 2026-12-04T15:15Z

### Add QA check for skill I/O contracts — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuRWSNNg8BTz4ki6QWTP1PdY
- **Purpose:** every skill declares an I/O contract (owner 2026-12-04): a QA check, then a backfill across all harnesses. Cores: the markdown `message` root in bootstrap (`https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json`); `target`, `findings`, `change-set` in cat-harness, each extending it by `$ref`. KG requirement `req:skill-io-contract`; kg-audit criteria `skill-contract-declared` (critical) and `skill-contract-cohesive`.
- **Status:** done. All 9 PRs merged 2026-12-04 08:17–08:22Z: bootstrap-tools #105, bootstrap #63, cat-harness-tools #2617, cat-harness #1464, folio-assistant-core #938, folio-assistant-sci #266, fhir-harness #467, smart-base #459, qou #11243 (119 local skills; rulings rows in owner-rulings.md).
- **Open PRs:** none. **Branches:** `claude/project-thread-o4hjoo` in each repo (merged).
- **Beans:** none (the work was tracked by issues: qou #11242, bootstrap #62, bootstrap-tools #104).
- **Waiting on user:** who-iris (5 skills) cannot be pushed until the Claude GitHub App is installed on litlfred/who-iris.
- **Next step:** once the app is installed, backfill who-iris. When the QA-report thread lands optional `source`/`run`/`fix` fields on kg-qa/v1 `KgFindingSchema`, align the cat-harness `findings` core with it.
- **Updated:** 2026-12-05T01:05Z

### Add Python API docs and mirror Rust updates — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuN28Zv4KzmaL4h2kXxoLfiA
- **Purpose:** Python API pages (pdoc, at /en/python-api/, in the site chrome beside the left nav rail and listed on the shared API hub), the same link tags as Rust, one constants source shared with Rust (the KG tables), and a cleanup of the core Python libraries (qou-substrate, pyhecke, qou-mass, witness-schema). Issue litlfred/qou#11252. Design: /mnt/project-files/python-api-docs/design.md.
- **Status:** PR 11254 is MERGED: 41 pages, the hub's Python table, `__all__` in all six qou-substrate modules, `__version__` 0.1.2. A scan with the Rust check's matching found no CODATA/AME value typed into Python code. Findings:
  - Three copies of CODATA 2022 existed. The constants thread made `library/codata-2022/values.json` canonical, and `ingest-reference-datasets.py --check` checks the other copies (PR 11248).
  - `M_N_MEV_STR` (qou_substrate/constants.py) is AME2020's neutron mass × the CODATA-2022 u (mixed editions; 939.56542179 against 939.56542048 with the 2018 u).
- **Open PRs:** none.
- **Branch:** claude/project-thread-f1dcbm; its PR has merged, so restart it from main before new work.
- **Beans:** none yet; tracked on issue 11252.
- **Waiting on the user:** a decision on the neutron-mass edition, to be asked when the constants reader is built. No value changes without it.
- **Next steps:**
  - PR 4b: NumPy docstrings, type hints and an `Mpf` alias; split constants.py and witness.py; merge divided_power(s); drop the float exports; remove pyhecke's import-time dependency on computations/q_parameter. No value changes; run the tests and precision gates before and after.
  - PR 2: link tags plus a "no link" warn-only report. Waits on the Rust thread's language-neutral lean-ref-check.py.
  - PR 3: a Python reader of library/<edition>/values.json. Waits on PR 11248.
  - KG: API skill and process step cover Python, with the schema thread.
- **Updated:** 2026-12-04T15:14Z

### Tie API schemas to Lean definitions — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuWywUoJGsUSgEjrzv22u9no
- **Purpose:** issue #11069, tie APIs and JSON Schemas to Lean definitions; then the Rust API site (layout, KaTeX, light/dark) and per-item source links back to the corpus.
- **Status:** done and merged: #11120, #11202, #11206, #11227, #11235 (lean-ref tags, check, hub table), #11241 (BPMN step "Design API & schema: reuse first, tie to Lean"), #11250 (hub padding, rustdoc main beside sidebar, KaTeX on rustdoc pages, crate pages follow the site light/dark switch, 65 doc lines with Markdown-eaten backslashes fixed, scripts/check-rust-api-layout.mjs, scripts/check-doc-math.py). Site needs a rebuild to show #11250.
- **Open PRs:** none.
- **Branch:** claude/project-thread-3255r7 (fully merged; restart from main for new work).
- **Beans:** none of its own yet.
- **Decided (user tap):** source links use inheritance: module/type tags cover items, items add their own where they differ; the coverage check warns, never blocks. Tag family agreed with the constants and Python API threads: bare one-kind-per-line tags `lean-ref:`, `defined-in:`, `term:`, `cite:`, `satisfies: req:<id>#<key>`, `data-ref: qou.library.<entry>.<slug>`.
- **Waiting on the user:** nothing.
- **Next step (not started):** extend scripts/lean-ref-check.py with the five new tag kinds, resolvers and an inherited coverage report (Rust and .py); turn tags into link chips in build-rust-api-site.py (with a `--python-packages` hook for the Python thread); tag gs-basis temperley_lieb as the worked example; update skills/local/lean-ref-check.md and the BPMN step to require a source link; send the IO-contract thread the cat-harness I/O-contract change (`satisfies:` source requirement). data-ref targets land with PR 11248.
- **Updated:** 2026-12-04T15:14Z

### Speed up compute with exact formulas — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuN7mwzT3AeLoZg9kwyYZ6X8
- **Purpose:** make the dashboard/probe computations faster and replace big sums or quadratures with exact closed forms (literature first; old code kept as reference; no silent change to scored numbers). Issue #11190.
- **Status:** batches 1-2 merged (byte-identical speed-ups: tetrahedral table 43->29 s, mass_table 41->26 s, q-Bessel probe 38->4 s); exact FCC lattice Green table over Q merged; Watson probe switched to it + multi-start Thomson search (owner option A, 2026-12-04; scored row median 6.07 % -> 5.69 %, probe 34->6 s); integer branch-and-bound certificate proves 16/16 Thomson placements are global minima (208Pb not attempted). Speed-up list sent to the Markov/integrability thread.
- **Open PRs:** none (#11191 and #11239 merged).
- **Branches:** claude/project-thread-grac95 (merged history only).
- **Beans:** none of its own; record is docs/audits/2026-12-04-compute-speedup-exact-forms-batch1.md.
- **Waiting on user:** nothing.
- **Next step:** speed up `cholesky_trace_inv_mp` (Tr((I+βL)^-1), ~27 % of the tetrahedral table probe): reuse one factorisation across β, or the forest-matrix identity on small graphs; new PR.
- **Updated:** 2026-12-04T15:20Z

### Find a forcing principle for C9-Λ — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu9yybf7WfeSDWLdHP72s5wQ
- **Purpose:** derive the KMS scale Λ in the nine-strand Q_β release (C9-Λ, issue #10846); readings only, nothing wired.
- **Status:** rounds 2–11 all on main (last PRs #11155, #11157, #11165, #11166, #11167, all merged). Proved: the core 2 ln q is forced (pivot K, Lean `kWeight_unique`); the lepton release is forced to R1 (Wenzl Markov) or R2 (charge-resolved), and R2 is the same on all three ruled lepton words. No scored number moved. Every derived Λ misses by 24 % or more (best: R2 with spin-3/2 entropy, −24.3 %; R2 with the [2]_q² index, −26.4 %; charge-sector anchor, +31 %).
- **Gap, one number:** Λ ≈ 0.972 m_e (D ≈ 2.80) under R2, or Λ ≈ 7.34 m_e (D ≈ 1.146) under R1. The round-10 figure of 3.75 m_e was a slip, corrected in #11167.
- **Backup:** 8G·m_e (R1, −0.12 %) stays labelled, not derived.
- **Open PRs:** none. **Branch:** claude/project-thread-cy5yaz (= main content). **Beans:** none of its own; the issue is #10846.
- **Waiting on user:** only optionally, a choice between (a) another derivation route for D and (b) a Lean conjecture class plus a Conditional row for 8G·m_e. Nothing is blocked.
- **Next step:** idle until asked. Docs: docs/audits/2026-12-0{3,4}-c9-lambda-round*-*.md. Probe: computations/qbeta/qbeta_c9_lambda_release_rule_probe.py.
- **Updated:** 2026-12-04T15:14Z

### Update business-process docs for fsh-guts — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu3jfKQHi22kGhnWnyw8zDYP
- **Purpose:** make "fsh-guts is the Recycle Bin, never delete, no KG deletion without the user's explicit consent" functional across qou's skills, scripts and processes, and make deletion a reusable auditable KG event.
- **Status:** done and merged. PR #11129 merged 2026-12-03 ~22:51Z (head dea3e59af). On main:
  - `scripts/retire-to-fsh-guts.sh`, which supports `--pending-delete`
  - `scripts/fsh-guts-deletion-guard.py`, which warns only and never blocks (user card)
  - `docs/coordination/deletion-consent.json`
  - skill `skills/local/fsh-guts-recycle-bin.md`
  - `processes/content/auditable-event.bpmn` and `scripts/audit-event.py`, with the ledger at `docs/coordination/audit-events.jsonl` and a PROV-O export; it covers delete, retire, supersede, rename, merge-ruling and promote
  - the literature-first and chapter-intro-highlight checks
  - owner-rulings rows
  - First audit event `ae-2026-12-03-001`: the third-party Neumann PDF was deleted on the user's tap "Delete outright, PDFs only". The consent covers tracked third-party PDFs only; the Leitner papers are excluded. The file is still in git history.
- **Open PRs:** none.
- **Branch:** claude/project-thread-o532ij (merged).
- **Beans:** none of its own.
- **Waiting on user:** placement card "Where should the reusable auditable-event process live?". The options are cat-harness only, qou only, or qou now offered upstream (recommended). The process is already built in qou.
- **Next step:** if the user picks "offered upstream", offer the process to cat-harness through kg-contribution-offer. Otherwise nothing; resolve the thread.
- **Updated:** 2026-12-04T15:15Z

### Visualize tetrahedra folding and Bring's surface — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuSFwtcp52PGJnsXYToojYqq
- **Purpose:** interactive visualizer of tetrahedra folding, the FCC q-tetrahedra tower, Hecke/GS rewrites as graph reroutings, link/unlink and torus knots, and where folds land (exceptional divisor / Bring's surface). Issue litlfred/qou#11034.
- **Status:** design only. Mockups + design.md in /mnt/project-files/tetra-fold-visualizer/. Finding: `def:exceptional-divisor` makes the divisor a P¹; `rem:brings-smoothness` puts a P¹ divisor at each Bring branch point; no block says Bring's surface itself is the divisor (drawn as mockup). Owner 2026-12-03 16:53Z: visualizers linked from the landing page only, not in the paper (no simulator() block, no panel embed). Sibling #11073 (fold-steps on Tait graph tower) to become a mode of this page. Dispersion table to read: /mnt/project-files/dispersion-audit/braid-operation-dispersion.json.
- **Open PRs:** none. **Branch:** claude/project-thread-is5qm6 (no commits). **Beans:** none yet.
- **Waiting on user:** two cards in this thread: (1) layout — recommended six scenes + play-all storyboard; (2) Bring reading — recommended both side by side (corpus P¹ divisors derived, Bring-as-divisor tagged mockup).
- **Next step:** after picks, build standalone simulators/tetra_fold_network.html (three.js), landing-page link, open PR (math repo: ask first).
- **Updated:** 2026-12-05T01:03Z

### Derive the n–p break — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuX7oWMfvV5AhowqEXKrG7Kw
- **Purpose:** derive the neutron–proton mass break (no empirical inputs in proofs).
- **Status:** PR #11052 merged 2026-12-03 (issue #11051): the strands' own-cloud EM energy on the H-cell gives factor 3/2; c-free EM(n−p) −0.551 MeV (total density) vs −0.367 (pair only). Total n−p with strong cell 2E₀ ln q₀ is 0.32 MeV vs 1.293. Scope (a), nothing wired, no Lean.
- **Open PRs:** none. **Branch:** claude/project-thread-9xznye (merged).
- **Beans:** none new; the remaining blocker is the "n–p strong unit" item in §2.
- **Waiting on user:** card "Where should a quark's own-cloud EM energy be booked?" (Keep both arms, recommended / total density / pair only).
- **Next step:** derive the energy unit multiplying the forced 2 ln q flavour cell (needs ×2.11 under total density, ×1.90 under pair only).
- **Updated:** 2026-12-04T15:15Z

### Sweep stale language from the paper — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuJPKkx1jRWCt7HivjZWWCcR
- **Purpose:** remove old or confusing language from the paper (owner: "excise/fix up/resolve old language in paper ... same for things like 'Convention C'"). Issue #11104.
- **Status:** four tranches done on PR #11106 (draft). (1) "convention D", "Form A/B", "Option E" and "reading 3" are renamed by content; (2) the definition index follows the new titles; (3) the retired blocks are sorted per the owner's ruling of 2026-12-03 ("if junk goes to fsh-guts repo branch, if salvagable, do a light clean up put in speculations"): 7 are parked on `cat/cat-harness/fsh-guts` under `fsh-guts/retired-blocks/` (commit c93cbdf72), and 3 have moved to `folio/speculative-open-problems/volume-trace-bridges/`; (4) changelog sentences in 6 blocks have moved from the prose to `authorNotes`. Validator: same 2 errors as main (the engine enum in sequential-capture-variance-factor, the `thurston` citation), neither in this PR's files. The ruling is recorded in docs/coordination/owner-rulings.md.
- **Open PRs:** #11106 (draft, conflicts with main again as of 2026-12-04, so it needs main merged in).
- **Branches:** `claude/project-thread-r61jso` (qou); `cat/cat-harness/fsh-guts` (append only).
- **Beans:** none of its own; issue #11104 is the tracker.
- **Waiting on user:** review of #11106 and OK to merge (rebase-merge).
- **Not done (deliberately):** Lean docstrings and `.ts` authorNotes history that mention convention letters; the Gram-matrix z^3 table entries (a maths question: these entries are traces of inverses); text about the T(2,3/5/7) quark partners, which PR #11097 owns.
- **Next step:** merge main into the branch, re-run the validator, then mark it ready when the user says so.
- **Updated:** 2026-12-04T15:20Z

### Mock up q-tetrahedra visuals — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuT7XbizojwT3LGGK7QtsaNL
- **Purpose:** visual mockups of the chiral q-tetrahedron (conductances 1, q, q⁻¹) and its q-barycentric subdivision, put on the home page as a simulator.
- **Status:** done. `simulators/q_tetrahedra.html` has the fold-chain stepper, a one-tetrahedron q^k subdivision with folding words in q-powers (share qⁿ/(1+q+q²)ᵏ), flat views (side by side / unfolded net, edge coded), and curved views (hyperbolic Poincaré ball with edge 2 ln q, Conditional; q-Reeb bent edges v + ħv_ξ with ħ = 1 − c⁻¹, a reading). Merged: PR #11096 (issue #11095, rebase) and PR #11100 (issue #11099, squash on owner tap). Mockup artifacts: https://claude.ai/artifact/4qL5PdhiUEM6VyipdKKoc3 and https://claude.ai/artifact/4DTbUsLbcppip6qDs5fmhC.
- **Open PRs:** none.
- **Branches:** `claude/project-thread-sg6zkt` (merged; holds a merge commit, so restart it from main before reuse).
- **Beans:** none claimed.
- **Waiting on the user:** nothing.
- **Next step:** link the sibling's electrical page `simulators/facet_split_net.html` (PR #11107, now merged) from the subdivision panel of `q_tetrahedra.html`.
- **Updated:** 2026-12-04T15:14Z.

### Maintain coordinator handoff bean (this bean's keeper) — https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuQZyw87dp6uNh9gVenAsaBr
Purpose: keep this bean current. Branch: none (bean is on cat/cat-harness/beans). Status 15:30Z: bean created; all 26 listed threads asked (15:25Z) to fill their own sections. E₀ ruling folded in.

## 6. Refresh 2026-12-05 09:15Z (handoff thread, after the coordinator recycle)

- **Merge delegation ends about 14:05Z today (2026-12-05).** After that, every merge needs the user's tap again.
- **Merged since the last refresh:** 11275 and 11276 (E₀ U-1 Reading); 11260, 11266, 11270, 11279, 11298, 11303 (all of section 5's queue).
- **Still open:** qou 11684 (shell D9 + BondStrandDecay, shell thread done), 11106 (draft, stale-language sweep; needs main merged in, waits on user review), 11218 (draft, Dist(G)), 10883 (HELD). folio-assistant 3229 (repin) is still open, and sci 264/270 wait on it. Plus about 90 new qou PRs opened 2026-12-05 by sessions outside this project's threads (strangler batches, tnz*, BR-5, S-MX, q-NS, RH framing). Several touch beans below: 11745 qou-h1e0, 11744 qou-o16c, 11734 and 11703 qou-brng, 11731 and 11616 qou-cds1, 11741 qou-mlun, 11638 qou-alds, 11735 μ–p, 11717 n–p size.
- **Threads still live:** merge manager (review_ready), mathlib4 sidebar/QA messages (working), C9-Λ (working), new "Add per-module expository pages to mathlib4 volumes" (working). Blocked on the user: tetra-fold visualizer (2 cards), stale-language sweep (review 11106), per-block menu (citation question), landing-page standard pages (README→INDEX card), skill I/O (who-iris app). Every research thread in section 5 has finished; nothing in them is running.
- **Pending user actions** (section 1) unchanged, except the W_e choice, which is done.

### Idle beans to queue next (no live thread and, as far as the coordinator could tell, no open PR)

| Bean | What | Suggested first step |
|---|---|---|
| qou-jn4w | shell term (N=50, 82, 126) | D10: preregistered Strutinsky test on the λ̄_π/2 folded edge, after 11684 merges |
| qou-frso | edge-energy unit k_N in ħω (spin-orbit) | derive what fixes k_N; test a Clifford action choosing ξ-abs vs ξ-rel |
| qou-serz (+qou-jbnv) | inner γW box Δ_R^V, axial δ_RC^λ | literature first (Seng 2018, Cirigliano 2022), then probe |
| qou-1j51 | flavour p vs n rests on class C1 with no instance | build or refute an instance |
| qou-tcl1 / qou-tcl3 | EM rank-1 term of m_n−m_p; EM ranks on the nucleus block | follows the n–p thread's ranked unknown (1): q=1 strong-cell count 1.803 |
| qou-fcct | FCC packing length vs Coulomb cell q₀² (one radius law) | unblocks the degeneracy-pressure q-form (quantum-pressure follow-up) |
| qou-694w | q₀ proton pin factor 2, F_Bor normalisation, fitted −12 | audit; scope-(a)/(b) verdict |
| qou-ku91 | hand-placed electron weight vs derived w_e | pairs with qou-2k68 (needs a stiffness functional on the electron word) |
| qou-z5xp | HeckeMonodromy class carries no geometric content | give it content, or relabel it |
| qou-w8es | irreducibility of H¹(M₀) = 2W as an A₅-rep | Lean character computation |
| qou-nt08 | canonical-action D² vs dirac-power expansion inconsistency | resolve which one stands |
| qou-sdx6 | production compute exact over ℚ(q) | follows the compute-speedup thread's next step |

Housekeeping (completable once checked on main): qou-isow and qou-ewhv (fixed by 11266), qou-j0m5 (11279 merged). Never close qou-99qc, qou-g0jn, qou-r75d, qou-brng, qou-h1e0.


## 7. Outside sessions (the second swarm, outside this project's threads)

The user pasted this index into the project chat at 2026-12-05 09:22Z (message cmsg_011bkBLBMGfXd4kzKFRJBWKu15CdHFCXyg95SFxB7kHz1e). The outside swarm keeps it in the repo (see 7b), so it is not copied here. Thread links in it point into that swarm's own project. "Carl" in it is that swarm's name for the owner; read it as "the user".

### 7a. Cross-check against this project's threads (handoff thread, 09:30Z)

- **Same beans, two owners. Let the outside thread own these and drop them from section 6's queue:** qou-1j51 → "Research flavour C1 from the labelled trace" (PR 11747); qou-sdx6 → "production-compute-exact"; qou-cds1 → "Derive the Q_β ladder under convention D" (11616, 11731); qou-h1e0 → "Derive the missing strong binding" (11745); qou-o16c → "Derive the isospin asymmetry term" (11744); qou-r6r0 → "Tabulate remaining binding and β-decay errors"; qou-brng → "L2 1 PPQ" (11734), "bond-word positive basis" (11703) and "1/A scaling" (11728).
- **Partial overlap, so coordinate before starting ours:**
  - qou-frso (spin-orbit unit k_N in ħω) and qou-fcct (radius law): the isospin-asymmetry thread's next step is "Pauli-ladder spacing d without the radius law, from oscillator shells with a derived ħω".
  - qou-fcct / qou-694w: "Resolve the mu-p anchor tension" (11735), front H "q0 pin from 41" (done), and the not-yet-written "coulomb-radius-alpha-preformation".
  - qou-tcl1 / qou-tcl3 (EM ranks of n–p): M6 "n–p splitting sign" says nothing is left in that sector except the unit U(q₀); see also 11717 (EM length) and the not-yet-written "np-em-length-gap".
  - qou-ku91 / qou-2k68 (electron weight): M6 says the unit U(q₀) belongs to "the electron-mass/E₀ thread". That is our finished electron-mass thread and the outside M4 "E0 tower sum and filament length" (11699/11700, bean qou-mc6a), which is a second claim on the same unit.
- **Still ours alone:** qou-jn4w (shell D10, after 11684); qou-serz + qou-jbnv (inner γW box); qou-z5xp; qou-w8es; qou-nt08.
- **Two merge managers.** Outside "QOU beans/PRs merge management" (PRs 3229, 8150, …) and "Land the platform chain" (11724, 3229) both claim folio-assistant 3229, and so does our merge thread. Their rule is "only the merge thread merges". Proposed split: theirs merges the outside swarm's PRs plus 3229/11724; ours merges only PRs from this project's threads (11684, 11106 after review, and the like). Our delegation ends about 14:05Z anyway.
- **Need the user's own tap (axiom, core definition, master parameter, owner-rulings row):**
  - 11696: drop the aether antipode axiom S∘S = id. Its title says "owner tapped merge"; confirm the tap exists before merging.
  - 11727: q-NS skew advection, "(owner ruling)"; confirm.
  - 11740: owner-rulings row, graviton stays undefined.
  - 11733: M5 N17 reword, blocked on the tap "Reword N17".
  - 11730: per-fermion words; "if the owner restores the top row" of the knot-particle dictionary.
  - 11699 (closed) → 11700: per-state sector normalisation, N33. It moves scored rows (Q_β 0.948 MeV, +21 %; m_n +177 ppm; about +0.62 MeV per neutron in isotope masses). It is marked "do not merge" while stacked, so it needs the owner's tap.
  - qou-mc6a (owner call, no PR): is L_q = √ħ_q the filament length? It fixes E₀.
  - KZ thread: the model choice "aether shadow = colour-cubic cover" needs an owner card.

### 7b. Where the outside index lives (watch, 09:35Z)

- Bean **qou-hd05** (`beans/defs/qou-hd05--handoff-qou-swarm-state-2026-12-05.md`, pushed 09:20Z, merged onto the beans branch as #11750) is the outside swarm's handoff. It says it supersedes this bean's per-section layout. Read both: qou-hd05 for the outside threads, this bean for this project's threads.
- Index and one note per thread: `docs/coordination/handover-2026-12-05/` on PR **#11748**, branch `claude/swarm-handover-2026-12-05`. Resume: `reset; cd ~/space_cats/qou && git fetch && git switch claude/swarm-handover-2026-12-05 && git pull`
- Counts at 09:22Z: 45 threads with notes (17 working, 3 blocked, 23 review_ready, 2 done) and 55 "not yet written".
- Rule in qou-hd05 that affects merging: "Dec 5 09:02Z: merge all ready even if CI red, fix forward." Only their merge thread merges qou.
- Also new on the beans branch: qou-60re (O'Hara route 1 on signed nucleon terms, WIP handover), qou-x3iv Part 19 (pretzel block orthogonality).

### 7c. Watch log
- 09:45Z, commit 38992e5bd (PR #11758, thread "Derive n–p flavour ranks and EM term"): the weak-current loop J = Δ(E)Δ(F) gives 1.912 MeV per state, but it is a unit change (axial, g_A), excluded by the per-state premise; scope (a) negative. Lean `QOU/Nuclear/NPCurrentLoopUnit.lean`; audit `docs/audits/2026-12-05-np-current-loop-is-a-unit-change.md`. qou-tcl1/tcl3: only the cell c / r_rms stays open (owner: two arms, none adopted). qou-1j51: C1 is a theorem under named choice N33 (a definition, owner card 2026-12-04 23:43Z); left at todo for the owner to close.

- 09:36Z, qou-jn4w (PR #11756, D13): the D12a shell energy is about 2× too large. No width γ fixes the heavy RMS. On F1, ²⁰⁸Pb is already overbound by 11.1 MeV (double counting); on a radial, shell-free baseline s* = +0.53. Owner question: should the shell term sit on a shell-free macroscopic part? Nothing wired.

- 09:48Z: qou-isow and qou-ewhv completed (fixed on main by #11266; thread "Tidy binding and beta beans"); status notes on qou-v3oz, iagg (blocked on cds1), nvoq, mbfv (blocked, n–p break thread). qou-serz: Δ_R^V not derivable now, scope-(a) negative (#11766, Lean NeutronInnerRadiativeBox.lean; needs quark hypercharge Y = 1/3); diagnostic τ_n +4.29 % → +1.77 % with Seng's value, not wired. qou-ku91 claimed by "Drive the mass tower formula milestone" (#11765). New milestone qou-tnz0 (tiny Transcendental) with children tnz1..tnzb; new qou-nt10 (positron-as-mirror-word sites, Route A). qou-zfhp: library has 0 axioms, 38 left in content-block siblings, one false (/mnt/project-files/strangler-axioms/2026-12-05-sibling-axiom-triage.md).

- 10:03Z: new qou-ibx1 (inner box Δ_R^V needs model M_Z, m_A, C_Born, A_g; split from serz). qou-mk34 round 2 (#11777): N26 forces every meson word to the Hopf class, so K and π share one word; any convention-D trace ratio is ±2^m at q = 1 vs 12, scope (b), Lean `MesonJonesTraceUnitRatio.trace_reading_ne_p34`. qou-ku91 second pass narrowed (#11765), stays open. qou-4ljd slice 2 (#11785). qou-j0w1 KG backfill batch 1 started.

- **10:20Z watch.** New PRs: #11794 (qou-mlun, qou-alds: H_n/rad ≅ TL_n already proved, so drop that item; MassAmplitudeCharacterisation.lean sorry-free; ConvergenceBound has no Lean consumer once #11638 merges), #11783 (qou-dk7p divided-power ratchet 20 → 0), #11793 (qou-j0w1 batch 2, 64 covered). #11746 wires the T=1 pairing as a Conditional row (qou-r6r0, β⁻ median 62.2 → 59.0 %); the light-band shortfall belongs to the shell term (qou-jn4w), per the literature. qou-2k68 G2: f-sum stiffness is a negative. Owner card outcomes: qou-qcip (4.1) and qou-gvuu (8.3) completed; graviton ruled open (qou-9x7m). Triage thread completed qou-42hl, 7jo8, l2fj, oy1r, tleo; gydc recount gives 27 (was 199). The binding/β NONE list loses oy1r (completed), mlun, alds and nvoq (now owned).

- **10:33Z watch.** qou-g0jn is now in progress: the phase-space factor f was computed term by term (PR #11810), f = 1.688813 against literature 1.6887. τ_n moves −0.016 %, so the τ_n miss is not in f (logged in qou-ibx1; Δ_R^V is the largest open piece). qou-jn4w D17 (PR #11809; #11791 merged): the spherical half-gap covers only 48 % of the light-band odd-even staggering. qou-2k68 G2 second pass: the 3/2 is withdrawn, and f-sum functionals in electron-word states are a scope-(b) negative. UI milestone: tocm, ugjg, ur83 and ys57 are completed (gh-pages rebuilt 10:03Z).

- **10:50Z watch.** Merged: #11679 (M6 n–p sign), #11790, #10975 (closes qou-922d), #11785, #11805 (Y = 1/3 Conditional, N41).
  - New PRs: #11825 (4ljd batch 3), #11828 (3q7t Pauli SU(4) cap, scope-(a) negative), #11829 (fcct σ from strands, Conditional row, owner card 10:41Z), #11833 (g0jn BetaSpinSum.lean), #11831 (N42 neutral line).
  - qou-h0zz: Q_e = −1 is recorded as a convention (owner, 10:34Z). Deriving the sign stays open. New bean qou-v42n asks for a corpus object that picks a neutral line of V (N42).
  - qou-iagg: the #11616 ladder is a factorisation of the scored base, so a re-score cannot move Q_β, m_n or Δ_pn. The user is being asked before the bean closes.
  - qou-v3oz: the ×2.40 figure is stale; the live value is ×2.236. ACCURACY rows 109, 110, 288, 325 and 452 are stale.
  - qou-ymc9: the +3 MeV comes from the |N−Z| cusp of the simplex counts, a scope-(a) negative.
  - qou-oy1r is completed.

- **11:06Z watch (quiet).** qou-v42n (N42 neutral line): PR #11837, scope-(a) negative. HiggsVacuumResidual, ReebWeightGrading and Furey's minimal left ideal do not pick a neutral line of V, and the Higgs route reduces to N42 again.

- **11:32Z watch.** qou-alds: #11638 landed via merge train #11812. This corrects my 10:20Z entry: SkewSYT.ConvergenceBound is now consumed by OcneanuCoherentTowerBounds.lean, so it is not retired. The owner card at 10:57Z ("Keep class, drop fitted wording") produced PR #11854.

- **12:13Z watch (quiet).** qou-jn4w D18 + D19 (issue #11817, PR to follow): the deformed shell (DeformedShellQuadrupole.lean, sorry-free, class DeformedShellSelectionHypothesis) takes the zero-gap fraction from 0.52 to 0.00 and the light-band half-gap from 0.59 to 0.92 MeV, against AME 1.24.

- **22:12Z.** New bean qou-fcep: derive the facet-capacitor scale parameters ε and g (PR 12230: 0 hits in 48 preregistered trials; ε, g and the charge unit are one free datum, fixable only by the Reading "one strand quantum stores E0"). The user wants them derived, so it stays open.

### 7d. Outside swarm stopped (user paste, 09:28Z)
- Their merge runner is STOPPED; main clean at 81734479a6; 169 PRs queued (state in `merge-runner/` on PR #11748). Our merge thread is now the only merge manager.
- Their message lists open questions for the user's tap; the full list (six) is below. Recorded from the paste: (1) binding scale under U-1: close the heavy-nucleus gap by deriving a kinetic term (bond counts proved to grow binding at most ×1.28 from ⁴He to Pb; data needs ×1.53); (2) restore the top-quark row (card cmsg_01CLiYvjTLE97k3bqmy2GDQMYMXEmNbE894YQZnMGiPe92; overrides the Dec 3 ruling); (3) N26 pure-braid rule (closing/grouping N1–N29); (4) next route for the pairing count (card cmsg_01CLiYvjTLE97k3bqmy2GDQM6vdMXFL6uc5NwmpMRmifS1, rec: count j=0 channels in the (3,3) web in Lean); (5) kaon-pion ratio status: which route to try next; (6) merge strangler crossings under the land-red rule, or keep holding them (merge thread, card cmsg_01CLiYvjTLE97k3bqmy2GDQML7J31cYdt43J5sM77ed5ov). Full list re-sent by the user at 09:29Z (cmsg_011bkBLBMGfXd4kzKFRJBWKuVAzJk8fswmbTRUkJsypEwB).
- Further open cards found in their notes (`docs/coordination/handover-2026-12-05/*.md` on #11748): N17 reword (cmsg_01CLiYvjTLE97k3bqmy2GDQM4Ux1V3qk3hNwNa31quCQy5, rec "Reword N17 (log derived)"); Form B α ladder two-term cut vs all-loop sum (cmsg_01CLiYvjTLE97k3bqmy2GDQM3oCfVpKU6JYA6q4YhjrXYA, rec all-loop); override the strangler merge block? (cmsg_01CLiYvjTLE97k3bqmy2GDQML7J31cYdt43J5sM77ed5ov); keep fixing 3229's old test failures? (cmsg_01CLiYvjTLE97k3bqmy2GDQMP9Wrw4XnKhDQbVcDQLcM5h); KZ "aether shadow = colour-cubic cover" (no card yet); energy chart U = −q∂_q log m for observed mass (no card); λ∘S = λ∘g modular-law axiom twist (not asked; axiom change).
- Already tapped per their notes (cleared from our earlier list): 11696 (tap 01:51Z), 11727 (tap 08:41Z, option D), 11740 (graviton tap), 11700 (per-state tap 01:43Z plus "Merge all three" 08:30Z).
- Their 55 unwritten notes resume after 10:05Z (rate limit), list in `_pending-asks.md`.
- Held: PR 11751 (regenerated masses). Under U-1 the isotope error rises from 0.84 % to 10.8 %, from a near-cancellation, not a bug.
- Waiting: rational associator tower (degree-6 pentagon split into ~30 Lean files); missing strong binding (empty FCC octahedra proved, weight zero under the corpus rule; Turaev–Viro next); many-body binding coupler (unitary-q shadow probe consistent; slot function at |q| = 1 open); mu-p tension (all positive lifts ruled out; only signed lifts of 6 remain); spectral duality (Jimbo for every n proved except the Casimir minimal polynomial).
- Watch: two commits landed on main without a PR ("C9-Λ round 12"), from a session outside this project.

Housekeeping (completable once checked on main): qou-isow and qou-ewhv (fixed by 11266), qou-j0m5 (11279 merged). Never close qou-99qc, qou-g0jn, qou-r75d, qou-brng, qou-h1e0.

## 8. HANDOVER 2026-12-06 (written 18:40Z by the handoff thread; covers about 2026-12-05 10:00Z to now)

User request, 2026-12-06 18:35Z, verbatim: "Tell your agents to start preparing for a handover. I want to handover being document that you created. What gives out a lot of all the work that you've done in the last 24 to 48 hours on various milestones and epics. Then just describe what each sibling is doing in general and have each sibling. I have their own section of the document to update. Provide a link back here. That way siblings can update as they go and we don't have to worry as intensively as needed about a timeout"

**How siblings update (pick one).** (a) Edit your own `#### SECTION: <your thread>` block in 8D below (mount beans, edit `beans/defs/qou-cohd--*.md`, push with a non-force push to `cat/cat-harness/beans`). (b) If your container has no beans mount, write `/mnt/project-files/handoff/section-<short-name>.md` (any heading, start with your thread link). The handoff thread pulls every such file into the region 8E with `/mnt/project-files/handoff/pull_sections.py`, and re-pulls on each refresh. Put current status, PRs, branches, beans, open questions and next step in it. Never delete anything (fsh-guts is the Recycle Bin).

**Caveat on bean state.** The beans mount in many sibling containers was stale (bean qou-na9p: 6350 unpushed changes seen in one container), so the bean branch holds far less than the work done. Use the merged-PR record in 8A as the source of truth for what landed.

### 8A. What happened in the last 24 to 48 hours, by milestone and epic

633 PRs merged on litlfred/qou between 2026-12-05 10:00Z and 2026-12-06 18:35Z. Rule held throughout: every new result is Conditional or a scope-(a)/(b) negative; nothing was wired as Derived; no measured values inside proofs.

**1. Strangler (replace analytic/transcendental arguments by exact Core algebra behind a cut).** Owner ruling: whole corpus divided powers until post-archimedean. Merged: divided-power ratchet drained 20 to 0 (#11783); transcendental boundary relocations (#12246, #12254, #12257, #12258, #12259, #12260, #12261); per-theorem paydown waves (#12348 S1 Nuclear/Confinement/OneLoop/Biane, #12387 FiveTwoInner, #12346 PhiKohnoNormalisation 15 to 5, #12368 TwistFillingNZ 37 to 32, #12370/#12457 GammaKnownCases 44 to 15, #12380 BorromeanSharpBand 32 to 25, #12374 WhiteheadSharpBand, #12377/#12381 KashaevConstant 44 to 36, #12385 DiophantineBirthdayTrajectory 8 to 0, #12459 PadicZetaKummer 9 to 6, #12479 Fig8MotivicPeriodMap 10 to 2, #12382/#12395 FiveTwoHornSplit); base-ring sweeps (#11895, #12037, #12405, #12416); Gamma Core stack (#12468, #12469, #12501, #12475, #12476 LogSinCut/sin located cuts); root `import QOU` fix (#12404). Carlson theorem parked by the owner until Core/GammaCut and Li2 cuts exist. Review-ready threads still carry open PRs (see 8B).

**2. Binding: edge share, bridges, alpha multiples.** Edge-share exponent: many preregistered derivation attempts, all scope-(a) negatives (#12286, #12287, #12294, #12299, #12302, #12305, #12333, #12337, #12494; cell-level #12238, #12316; triangle count #12151); the near-match is recorded as an unknown-mechanism Conditional column (#12515); the one-cell-edge share rule is a Core Lean class with an unwired proposed row (#12425); ladder on edge share gives 3.43 % mean / 1.98 % weighted (#12275, #12283 Conditional row; light nuclei regress). Bridge contacts and alpha multiples: #12288, #12297, #12306, #12308, #12412 (negative on alpha bar; one-cell edges give a 2.14 % table), #12229, #12232, #12280, #12347, #12357, #12390. 4He deficit decomposed (#12335); heavy asymmetry A-shape carried by cells, cusp from the |N-Z| mixed-cell count (#12345, #12367, #12392). Shell and spin-orbit: the 1/2 factor is a convention, no derived surface D (#12343, #12360, #12362, #12376, #12145). Bond length d and unit eps: d and c(A) are one datum (#12152, #12349, #12063, #12193). Facet capacitor: eps and g are free data; g is the circumcentre separation (DEC premise); 0 hits in 48 preregistered trials (#12163, #12230, #12252, #12255, #12341); new bean qou-fcep keeps the derivation open. Coulomb: #12016, #12131, #12247, #12053, #12055. Contact-dependent bond budget wired Conditional (#12115). Review of a pasted binding analysis (#12298) and gap/status documents (#12281, #12282, #12236, #12243).

**3. Neutron mass, beta decay, one-sided vertex.** Q_beta multiplier 2.2360 is not exactly sqrt 5 (#12353); required ladder phase on the per-state base is -0.596 rad (#12061); E0 form cannot carry the 17.5 % (#12068); neutron mass offset is the Q_beta excess, with time step, self-energy and network tested (#12419); mass-error decomposition (#12445); associator defect test negative for trace quantities (#12483); error floors and what to expect (#12489, ACCURACY.md); lepton folding survey (#12511); exponent 2 for the one-sided vertex factor, product vs composed readings (#12524, #12536); vertex-average rule on strong and EM vertices, scope (a) (#12534); Y-Delta scalar is 1/z_D up to a crossing unit (#12293); a triangle is one crossing on a fresh strand (#12291, #12264). Thread "Take apart neutron mass discrepancy" is still working.

**4. Proton 12, muon, c_3, pins.** Proton 12-term: derivation search, 12 = 3 tetrahedra x 4, RGB colour test, decay-tetrahedron fold, subgroup-vs-average test, all scope-(a) negative or null (#12451, #12455, #12472, #12481, #12519); ACCURACY labels the proton 12 a fit and states the two-pin accounting (#12491). Muon identity correction negative (#12453); electron-scale term and backups for the pin split negative (#12470). c_3 re-derived on CODATA 2022 (#12428, #12448, #12498, #12474); old probes retired to fsh-guts (#12441, #12449, #12502).

**5. Gibbs/KMS, H_q, formal group laws.** See sections 8E for the thread files. Merged #12505 (audit of quantum tanh/sinh/cosh and formal group laws), #12551 (Markov-tower derivation of H_q premises). Open: #12561 (T+F and Recip attempt), #12543 (Gibbs vertex state, Conditional).

**6. Generation label, group schemes, Bring/SU(2).** Generation-label negatives and conditional Lean layers (#12066, #12070, #12077, #12078, #12081, #12090, #12108, #12116, #12141, #12186, #12187); functor-of-points infrastructure L2 to L6 (#12098 to #12102, #12089, #12169); Bring flat-twisted Dirac kernels (#12094, #12104); S5/A5 averaging (#12157). Thread "Find hidden U(1) action linking Bring surface and SU(2)" is review-ready.

**7. Kashaev/volume.** 4_1 explainer and Lean-proved readings, value no-go unconditional (#12430); hbar-derivative readout L1-L3 (#12446); saddle bound over generic CommRing (#12416).

**8. Literature ingests and surveys.** 33 uploads light-ingested (#12538), 11 (#12389), 10 (#12225), Morrison planar-algebra papers (#12219, #12223, #12227), qou-private PDF backlog (#12179, #12182, #12183), Carlson/gamma sources (#12495), gap-targeted crawler (#12203), library re-review (#12197, no closure candidate), consolidated literature-and-gaps table (#12188, #12189), survey of loose ends (#12487), linkage table of named choices vs results (#12506).

**9. Platform, process, gates.** Platform pin bumps (#12365, #12437); decision-card skill with multi-select and backups (#12463); sqlite tabular records (#12318, #12548); ratchet and precision-gate drains (#12277, #12319, #12321, #12035, #12421, #12427, #12442, #12399, #12403, #12384); ACCURACY regenerations (#12249, #12290, #12313); formalise-literature-result process epic qou-d61a with FLR1-12 (pushed to the beans branch).

### 8A2. Added 2026-12-06 19:30Z: merged or opened since 18:35Z, and new threads

- **Merged or pushed (as far as this thread verified):** PR 12550 (doublet rank: polynomial constancy lemma, sorry-free over an integral domain; strangler diff unconfirmed); PR 12553 (Doppler: `DopplerBranching.lean` restated over CommRing with units, 9 ratchets clean, ready for the merge steward); PR 12561 (FGL thread, T+F and Recip attempt, open); PR 12556 (shifted nucleon mass, merged); PR 12563 (beta decay in log coordinates, negative: the error is about 77% missing symmetry energy); PR 12569 (adelic functional equation on the Gamma cut). PRs 12546 and 12560 were named by the coordinator; this thread has not verified their topic.
- **New threads:** [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp) (scope (a) diagnostic; no braid relation produces (N-Z)^2/A; G2 open; bean for a symmetry-energy work item requested); [Normalise adelic functional equation on Gamma cut](#cmsg_011bkBLBMGfXd4kzKFRJBWKu65s3mSs82atPmCRxNmr85W); [Compute beta-decay differences in log coordinates](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHJTGeg4yHRf211iiLJNdGK) (done, negative). The Doppler thread was reopened to test "folding is a dilation".
- **Update 19:35Z:** PR 12572 (Doppler thread: result of the folding-is-a-dilation test; see its section file); PR 12529 now retired under option A of the numeric-vs-Lean card (the held-draft status is closed); PR 12556 (shifted nucleon mass) is MERGED, not held; PR 12569 (adelic functional equation) in; term-origin level-growth results and bean qou-8d6i filed under epic qou-2tzh and milestone qou-10v9; a memory-migration section was added by its owner. The site and PDF publish is running (about an hour).
- **Update 19:55Z (coordinator request 19:46Z):** (1) Memory migration: section-memory-migration.md is owned by [Move project memory into knowledge graph](#cmsg_011bkBLBMGfXd4kzKFRJBWKuDPKYRpPtMJV53XsQoHooga): qou PR 12573 (issue 12571), cat-harness PR 1493 (issue 1492, opened 19:55Z, gates not yet run). The user ruling is NO PROJECT MEMORY: the project settings instructions now say so, and all state lives in the knowledge graph, beans and the repo MEMORY.md. The owner still has to paste project-instructions.txt into Project settings. (2) Bean qou-8d6i (owner [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp)): milestone 9 level growth (c2*A linear in fold level, best shape but not significant); milestone 10 a fold level is a completed taxicab layer (closures 4,16,40,80,140), not tracked in production; milestone 11 spacing candidates for the 11 to 18 MeV layer (nothing derived; E0*[3]_q = 12.74 closest, not significant); milestone 12 quantum pressure (Fermi degeneracy and the recursion are one ladder); milestone 14 Lean plus exposition: QOU/Nuclear/FoldLevelLadder.lean, sorry-free, PR 12567. Details are in 8E under section-binding-term-origins.md.
- **Update 20:20Z:** new thread [Conjecture layer spacing and radius law](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNnU6hWrLFBWD8iXuXfkFYd) (issue 12574, PR 12575 stacked on 12567, bean qou-8d6i; section-spacing-radius-law.md). Nothing wired; fixed spacing E0[3]q beats the radius law but a flat decoy does as well. Its decision card (Conditional row for F(E0[3]q)?) is open and unanswered in the project chat.
- **Update 21:10Z (coordinator request 21:06Z):** Term-origin thread: milestone 15 (spacing vs radius law probe) done: shape does not separate radius from fixed spacing, the scale (about 0.5 to 0.7 of the Fermi spacing) does; a_kin 8.025 vs 11.673 unresolved. The binding-term PROVENANCE TABLE is NOT built yet: it is open task 1 in section-binding-term-origins.md ("Next"); when its owner reports it, its location will be added here. Spacing thread ([link](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNnU6hWrLFBWD8iXuXfkFYd)): LayerSpacingConjectures.lean (three classes, no instances, sorry-free), production hook build_fcc_shell_layers (placement unchanged), rescoring says no ladder is still best; Conditional-row card open. Gamma-cut thread ([link](#cmsg_011bkBLBMGfXd4kzKFRJBWKu65s3mSs82atPmCRxNmr85W)): the truncated Mellin cut of the theta function is proved (via ThetaPsiInversion); still admitted are only the strip continuation 0<s<1 (StripThetaContinuation, Hasse thread), EtaIdentification, StripGrowthBound, GammaVerticalDecay. Hasse thread: Sondow 1994 read, which unblocks the restatement: one archimedean bound |Delta^k n^-s| <= |(s)_k| / n^(sigma+k) plus generic Euler-transform domination; PolyGrowth/HasseControl is off the critical path. Merge thread: site and PDF publish done; README stale-row fix in progress (no section file; status from the coordinator).
- **Update 21:15Z:** the binding-term PROVENANCE TABLE now exists: `docs/audits/2026-12-06-binding-term-origins.md` on qou PR 12567 (12 rows), plus Milestone 16 in section-binding-term-origins.md and section 3i of bean qou-8d6i (owner [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp)). This supersedes the 21:10Z note that it was not built.
- **Update 21:52Z (coordinator note 21:50Z):** (1) PR 12401, TanhChartGroupLaw.lean, audit section 16: the tanh chart has boundary points of zero norm where the group law degenerates; the arctan chart does not degenerate; Bring-at-boundary is NOT shown; nothing wired. The strangler ratchet and the KG check have NOT been run on PR 12401. (2) Spacing thread: its family row is in PR 12575 as a Conditional row. (3) Accuracy PRs: 12579 merged; 12581 and 12583 pending. (4) New thread [records swarm handover duties in the KG](#cmsg_011bkBLBMGfXd4kzKFRJBWKu37H7BsPRQLs2LA1sMK3r6h) (title not verified from the thread list).
- **Update 22:00Z (user: "Update handover", 21:56Z):**
  - Accuracy PRs: 12579 merged; 12581 and 12583 pending.
  - Term-origin Round 4 (milestone 17, PR 12567, all Conditional): a_kin 8.0224 (sphere r0) vs 11.6732 (FCC r0) is a density choice, not a bug, exact ratio c^2 = 0.687248 (flag: Coulomb uses the sphere radius, the ladder uses FCC); the P1 L_rob test finds no passing candidate (scatter 28 % dominates); a single factor per term only passes for tet (f 1.375) and Coulomb (f 0.85) and f is a fit location; D0-b/c results; Lean class ExtensivePairWeight (no instance) with two conditional theorems. Record: docs/audits/2026-12-06-binding-term-origins.md.
  - Spacing thread: family row in PR 12575 as a Conditional row (milestone in section-spacing-radius-law.md).
  - PR 12401 (U(1) / Bring SU(2) thread): sections 16 and 17. Tanh and arctan charts are one law in Z[x]/(x^2-eps); hyperbolic boundary o=+-1 has norm 0 and degenerates, the circular chart does not; Bring-at-boundary NOT shown, nothing wired. RGB neutrality grading exact in Lean; S3 relabel symmetry only at t=1; the weak N30 pair-channel coincidence is a degeneracy, not a symmetry. Strangler ratchet and KG check NOT run on 12401: the merge steward must run them and merge on the owner tap. The coordinator reports an extension to other channels; its detail is not in the section file yet.
  - cat-harness PR 1495: swarm handover duties in the KG; gates thread cmsg_011bkBLBMGfXd4kzKFRJBWKu3J352Mssc9PKs2y7A8ix4s (qou-side thread cmsg_011bkBLBMGfXd4kzKFRJBWKu37H7BsPRQLs2LA1sMK3r6h).
  - README regeneration PR 12577; site and PDF publish done (coordinator report; not verified by this thread).
- **Update 22:40Z (U(1) / Bring-to-SU(2) thread):** PR 12401 is MERGED (audit sections 21 to 28 plus 4 core-Lean files; strangler ratchet 9/9 clean, KG check passes, lean-direct exit 0). This supersedes the 21:52Z note that the ratchet and KG check were not run. Results are scope-(a) negatives: the H_3(q) block matches the A5 axes only at roots of unity; symmetry alone cannot lower Q; the n-p ratio is the already-flagged 2.2360116. Open (all waiting on the term-origin thread): the Mathlib compile, the decoy null (no definition found), N30 mixed pairs, the Coulomb edge test. New repo https://github.com/litlfred/mathlib4-contrib, harness PR 2 open, port of the generic-ring files next. Full text: section-u1-bring-su2.md.
- **Update 2026-12-12 11:00Z (coordinator note 10:53Z):** new threads started 2026-12-12: Lean paydown, strangler umbrella shards, exact-forms tail, accuracy gaps, compute speedups, transcendental strangler, Bruhat, molecular spectra (four threads), arXiv light ingest (thread ids not supplied; see qou-h0v1 for the current owner table). Merge delegation renewed to 2026-12-13 about 10:43Z (this supersedes the 'not active' note in qou-h0v1; the merge steward is cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2). Open cards: A>=5 bond rule premises. Answered: S1 period, Gamma(8Be). Bean qou-sdx15 (CODATA constants depend on import-time precision) completed, PR 13790 merged.
- **Thread ids (2026-12-12 11:00Z):** [Lean sorry paydown](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPx4GnvJkM91JMxEPAyMSoE); [strangler umbrella shards](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6pJfQeBkVvQK33Z7PEtQEg); [exact-forms tail](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSPbbpcqfgV1EmJUNkPPFnt); [accuracy gaps](#cmsg_011bkBLBMGfXd4kzKFRJBWKuV9hd6hLa9SxMG3AHKejoJQ); [compute speedups](#cmsg_011bkBLBMGfXd4kzKFRJBWKuVaMCtQsnKt4JsHwXgbTrLQ); [transcendental strangler](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6465qMqftBhcQMjveF7qTg); [Bruhat](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHNGGcr3xConHi2cWX3qCeE); [spectra coordinator](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFoNG36BjZkhH93Km3y2Jt2); [hydrogen lines](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSjfQ2GQqPDPYMZNzpRZ6A5); [diatomic constants](#cmsg_011bkBLBMGfXd4kzKFRJBWKuYC3ssdSNoSD6aseXF6Ftim); [colours](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6vsGL4GEixVqWHQYwZ7zRx); [arXiv light ingest](#cmsg_011bkBLBMGfXd4kzKFRJBWKuYCirSjAHkUKTnkdTx3xTtL).
- **Update 2026-12-12 12:30Z (coordinator note 12:21Z): merged today (from the GitHub merged list, newest first):** #13805 references ORDER (five missing ids); #13403 result-completeness drain batch 1 (six braids-and-knots results); #13780 g_A skein identity for both arms (scope a); #13777 muon pin: m_mu_type_b relabelled Conditional, Lambda_Bor tests; #13784 Gamma(8Be) diagnostic (two of eight cells within 1 sigma, nothing wired); #13786 canonical_plus_multibrane skips sympy.simplify (79 s to 0.14 s); #13790 CODATA constants parse width (qou-sdx15, completed); #13788 Lean paydown: Jonquiere inversion at roots of unity, sorry-free; #13776 E0 closure-unit route (preregistered, results); #13714 flavour-magneton route for the shared weight is the wrong sign; #13724 SU(4) two-coupling scale g probe; #13646 result-completeness drain round two (23 findings); #13722 SU(4) Casimir replaces the isospin cusp (beta before/after); #13768 B2 colour k=2 Markov-II stabilisation scalars (exact); #13708 qa drain of narrative-Lean agreement findings.
- **New milestone qou-bukc, "Forces table complete"** (parent qou-s028, created 12:10Z, status todo): goal that every cell of the forces table (section 0 of docs/audits/2026-12-12-forces-and-vertex-operators-catalogue.md, PR 13815) is Derived (compiled Lean, no open hypothesis class) or an honest labelled gap; the owner asked for it as a milestone. Owner thread: see the bean.
- **Rulings this evening:** no N46 row; rank-naturality stays an assumption (issue 12554); Hasse bound derivation started (bean qou-rhs1).

### 8B. What each sibling is doing, in general (thread links; update the state yourself)

Live at 18:35Z: working = neutron mass; Doppler; formal group laws; doublet rank; handoff; merge manager. Review-ready = the 11 strangler adoption and rewrite threads plus U(1)-action, c_3 re-baseline, repin. Everything else listed in 8C is done or resolved; its result is in 8A and its thread link is the record.

| thread | state | general task |
|---|---|---|
| [Take apart neutron mass discrepancy](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8BXTk5RqMVRVn99KFuu6mF) | working | locate the neutron mass offset (it equals the Q_beta excess) and test candidate sources |
| [Trace Doppler factor through folding and heat dispersion](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJFdk78tFfxMGqrvtdNLFxW) | working | Hecke JM branching tracker probe for a Doppler factor (PR #12532 merged; #12553 failed base-ring verify) |
| [Audit quantum tanh/sinh/cosh and formal group laws](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSEbRJG3x8asEcZ3YPNwoB5) | working | one torus G_m under q, hbar, o; H_q premises; PR #12561 open |
| [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp) | working | where each binding term comes from; section file section-binding-term-origins |
| [Normalise adelic functional equation on Gamma cut](#cmsg_011bkBLBMGfXd4kzKFRJBWKu65s3mSs82atPmCRxNmr85W) | working | adelic functional equation on the Gamma cut (PR 12569) |
| [Derive the doublet rank so it is not an axiom](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNQgtAECE1ZjK3W4MsY4P5B) | working | rank 2 is not forced by axiom 5 (#12550); carried as FlatDoubletPremise |
| [Merge green PRs and repin](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) | working | THE merge manager for qou and platform repos; green only; user-tap items held |
| [Maintain coordinator handoff bean](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQZyw87dp6uNh9gVenAsaBr) | working | this bean (qou-cohd) and the watch log |
| [Rewrite gamma strangler modules](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2do86hWMW9nnWCK7j1GqeH) | review_ready | Gamma modules to Core; debt unchanged, groundwork merged |
| [Find hidden U(1) action linking Bring surface and SU(2)](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5zt87TkjLCaWYdoVrXKgpt) | review_ready | group-scheme and generation-label work |
| [Re-baseline c_3 assertions on CODATA 2022](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6Y6VarAJJTQpUGtXYhgx9z) | review_ready | c_3 probes on CODATA 2022 |
| [Repin folio-assistant platform to new mains](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAxjSaSociBojzsayP6985F) | review_ready | platform pin bump |
| strangler review-ready group | review_ready | Kashaev, Borromean, Whitehead, TwistFillingNZ, BlochDefect/FiveTwo, level-cut, NZ flattening W12, S1/S2/tnz3-tnz4 adoption, analytic epic: all in the table of 8C |

### 8C. Every thread of the last 48 hours, by theme

##### Strangler (analytic/transcendental paydown) and verify

| thread | state | what it does |
|---|---|---|
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2do86hWMW9nnWCK7j1GqeH) | review_ready | Rewrite gamma strangler modules |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJw5pMoyVQyMdh5siN3F5rN) | review_ready | Rewrite KashaevConstant archimedean statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuWKKpQ6YQki3oe2MjZsVidx) | review_ready | Rewrite BorromeanSharpBand archimedean statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJuBZA8s8o1iAGLJrzCBjVP) | review_ready | Rewrite S2 BlochDefect and FiveTwo statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNtQfNujMnykepWXw4iE87e) | review_ready | Rewrite TwistFillingNZ archimedean statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuXjpfRxVoBZNVfGWYsopmmf) | review_ready | Rewrite level-cut strangler modules |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu4dGZj4uVrwPenTVdn2gaLG) | review_ready | Rewrite WhiteheadSharpBand archimedean statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuLHUp4T7hYo2Tc457CoivRK) | review_ready | Prove Neumann-Zagier flattening for W12 |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuVgsp7R7AoxFqJ1Rx7ShDKj) | review_ready | Adopt S2 mass-cuts strangler stack |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuK4tPkKDBPd3QuPDAEj3r96) | review_ready | Adopt S1 nuclear and tnza strangler PRs |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuEHRzwLWG9nNkSUtTMsJgs2) | review_ready | Adopt tnz3, tnz4 and MathlibExt strangler stacks |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuEXfjYUdNXoqD5Ph6NDWmNL) | review_ready | Strangle the analytic and transcendental epic |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8izjrEWR3RaDeGpZNLNguq) | done | Rewrite Hasse and p-adic strangler modules |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuRLUzgzG1ogpA96r2QopXmQ) | done | Rewrite remaining analytic strangler modules |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3EPQdpi5EpSfwDpHuu2Si6) | done | Rewrite GammaKnownCases archimedean statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuTDPN9gnaAn7PfjafQ6h78E) | done | Rewrite AlphaEm and NeutronInner archimedean statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKdyj3Gm3Yt3RS84qXw7YnH) | done | Rewrite DiophantineBirthdayTrajectory archimedean statements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuLy7HxW52zAk5PKNTErvbuX) | done | Own the strangler umbrella milestone |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6EP221SrWwW9qkPUMhwkyZ) | done | Strangle choice in proofs versus data |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFLj36QyNH1qbEw6LB4htZc) | done | Adopt analytic strangler families tnz6 to tnz9 |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu7zuJ5Ha6dqvKD41QXdopxN) | done | Drive the exact forms everywhere milestone |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu93VCAinwqK7c6dQnqySetY) | done | Derive framing-weight choices for q-tetrahedra |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMgknWiL3UMXNC15KievzfK) | done | Explain and Lean-prove Kashaev 4_1 volume issue |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu67o7T1BDJbbhS4LffkmKvn) | done | Prove semidirect structure and apply downstream |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuXzk4Lg8ujessWGynsHj6oh) | done | Remove the nine stray axioms |

##### Merge, verify, platform and process

| thread | state | what it does |
|---|---|---|
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) | working | Merge green PRs and repin for 24h |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3mXDjDzjSpANAC7HNo5uhu) | done | Verify merged Lean paydown PRs on main |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAxjSaSociBojzsayP6985F) | review_ready | Repin folio-assistant platform to new mains |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKuwgCS9vGbDtZpEpjsnbJx) | done | Close open numeric-vs-Lean disagreements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHNESkP8t8wiAAEoJAm4iRS) | done | Ingest sources and triage numeric-vs-Lean disagreements |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuS267wsj5XhYkSNvQn8X9Tk) | done | Fix library dataset check blocking site build |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu1ACN7tuVhC4k6Us2p3ryqS) | done | Allow sqlite in library tabular-records schema |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPFC2LcfuivJQQjqNcyBPxg) | done | Update decision-card skill for backups and multi-select |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHPUhi8YTUvP6hpFqUT5RtJ) | done | Formalise remote data access in knowledge graph |

##### Neutron mass, beta decay, one-sided vertex, proton 12, Doppler, doublet rank

| thread | state | what it does |
|---|---|---|
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8BXTk5RqMVRVn99KFuu6mF) | working | Take apart neutron mass discrepancy |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu7FocFL8dPKf1ZKPHjEn5gE) | done | Compute beta-decay Q from scaled differences |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu33d5MPvxwPx2hgTFB1LJNv) | done | Recompute binding and Q with shifted nucleon mass |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuW9H6vRoVtq4f11tzxT7sP5) | done | Bound achievable beta-decay error from calibration inputs |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUanTWLPw9MBsxCTx1JuJrB) | done | Test whether Drinfeld associator error is an error source |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMpS1knzAdb7QbJBQ6mYy4o) | done | Derive Q_beta factor 2.2360 |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu9rP65ttq2KP6BTXXcdeEs7) | done | Test vertex averaging on strong and EM vertices |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuDPFRP4W8HoJjGowGxovHDk) | done | Analyse uses of lepton folding for compute and accuracy |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJFdk78tFfxMGqrvtdNLFxW) | working | Trace Doppler factor through folding and heat dispersion |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNQgtAECE1ZjK3W4MsY4P5B) | working | Derive the doublet rank so it is not an axiom |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu1Eb7vM4Mda8r1eUSMnHCxQ) | done | Improve proton and muon mass accuracy |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUzb2BsXhukEQ6FLe3DJUc3) | done | Test whether proton 12 is subgroup or average |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuCjsaFrXFJmYA3opn8SELEC) | done | Use boost factor and tiering to close gaps |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMSdUcUbGmuqkQutiTdczFF) | done | Attack mass tower choices N18 N20 N25 |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuVV2788gBFGgHaHwhhv9Qqh) | done | Link rows of the N table to recent results |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2hBgX5KhTmJ7mYheCZyP6Z) | done | Audit classical vs quantum formulas and scale factors |

##### Binding: edge share, bridges, alpha multiples, asymmetry, shell, bond length, facet capacitor

| thread | state | what it does |
|---|---|---|
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuLNc45NiQEoLh1YiY3gyWEx) | done | Quantify edge-share near-match as unknown mechanism |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMqz12vWri1q3fobPKra3f8) | done | Derive the one-cell edge-share jump |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSy1uomktdA7eEE8BAvoRy1) | done | Derive the edge-share exponent |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuXhtfj92zGGAoWuDzDPfvDk) | done | Derive edge share without a braid word |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuE3ZpYfa7DgaCbdz3Kjp35C) | done | Identify edge share by triangle count |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuYMXLyGFQ27PS3XPi4jQjLM) | done | Derive bridge share rule from cells |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFWVs23bWZfyRmh9zdKYDPB) | done | Derive why bridge contacts bind like cell contacts |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu9S57nEWNbCcVqQuRbTAJsY) | done | Derive why a triangle is one crossing |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3uHfJjc7D6hk7LiH4Px2Aj) | done | Derive Markov step per triangle |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQTSoPPk98AjEBr2FqDpVPh) | done | Write Lean class for one-cell-edge share rule |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPxjSKgzgGnZ6VcxKVpo55V) | done | Derive inter-alpha contact weight |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJLaAyXxmmrwcoRg7X6zTK5) | done | Derive site placement for alpha-multiple complexes |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPrzbVMngMH1h4LYJWYP5Gn) | done | Explain 16O and 20Ne alpha excess |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQNJMLGsQx9AGex6dALBGpb) | done | Explain 4He binding deficit |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuU9byFKACEoKrVt5tMLaqxt) | done | Attack binding asymmetry coefficient shortfall |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuU8vAJCzw4ENxsqhtq6GLZW) | done | Fix heavy asymmetry A-shape |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNrJeGUisXxNNKba5DxwXjv) | done | Derive spin-orbit factor and shell gaps |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8uLPiGRzy1ny3UxtSp795C) | done | Derive bond length d and energy unit |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQLyTnAm6eVLjf2BNHmLjYC) | done | Identify structure fixing bond length d |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNhvrq7RhH1mDiDGVFZk8GF) | done | Derive Weyl surface size from complex |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQtQiSi3DkeCe1rgEHZRETu) | done | Explain heavy drift in discrete spectrum ladder |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFzen1MaVWQPrYTXkWVkwDw) | done | Close nuclear binding accuracy gaps |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMTf69iD6PWmvRUiVpiq7qa) | done | Link binding fixes to mass error via braid relations |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuWQbx9k7R2FPfhANBpzPfsc) | done | Test mixed-degree Dirac operator for binding |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuG6AxenT4jNC928gRk9VwcQ) | done | Break down binding error by term and fix location |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuL8L8MxMw45vGdLy54MQqt5) | done | Write complete binding energy gaps status document |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAoQS5yJ7ctkCybgURUdXJe) | done | Model tetrahedron facets as capacitors |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFYGrdHwpK4ZWB6EJTErHJU) | done | Derive facet capacitor scale parameters |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuTZaJinRJfub1VcVA8bpsgA) | done | Draw QOU analogue of hydrogen orbitals |

##### Gibbs/KMS, H_q, formal group laws, Bring/SU(2) group actions

| thread | state | what it does |
|---|---|---|
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSEbRJG3x8asEcZ3YPNwoB5) | working | Audit quantum tanh/sinh/cosh and formal group laws |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMextVtSyjjDxTNqTE5MfMR) | done | Model the Gibbs weight as a measurement map |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHdUtFt29PUmCB49RB6vtx7) | done | Apply Gibbs-state result to open gaps |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5zt87TkjLCaWYdoVrXKgpt) | review_ready | Find hidden U(1) action linking Bring surface and SU(2) |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuTx6ZGhWs4QNb4Z9Ts5xNK8) | done | Find S5 five-fold action on braids and SU(2) |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUPzp8oY8XCspzVBC3Bs9S4) | done | Review literature on Y-Delta and R-matrix determinants |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5iUpC6uCySZK6d69xUTL1e) | done | Review pasted binding analysis for salvageable ideas |

##### Literature ingests and surveys

| thread | state | what it does |
|---|---|---|
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuVP7AvUNSLUqszTmdVQ32eA) | done | Ingest 17 more uploaded papers |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuGFhokSvuLcyPGVaGXMUTya) | done | Ingest 20 uploaded papers and route them |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPTToHbPSXcTQGQ7c4843S9) | done | Review qou-private commits and the Inventiones scan |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHnkpbVW2Fcd5AukUdUoN8G) | done | Ingest uploaded literature, light pass |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuS1Zvo8HrT5GVLkP5FkoTE1) | done | Review literature for binding gaps |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuRg6UivKDiFkiyUwVoLrvcN) | done | Re-review library papers for gap applicability |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKtv5QhMKpQWXuH6VHdRJ8H) | done | Ingest and review ten more uploaded papers |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuT67KjyAJAMXWC3Qs7BHQAT) | done | Ingest Morrison papers and test categorical fit |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu29fwEpbN4S7z9xQJXzXqmc) | done | Survey loose ends and new directions |
| [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJtorvhh5pCSPeRMoEyAn9s) | done | Prepare qou for public release |

### 8D. Open decisions and user-tap items (as known to the handoff thread at 18:40Z; confirm against the coordinator's cards)

- Standing: axiom, core-definition and master-parameter changes need the user's own tap. Held: PR 10883; PR 11751. Never close qou-99qc, qou-g0jn, qou-r75d.
- Named choices table (N1 to N45; N41 and N45 registered, N42 neutral line of V is derived by nothing yet, bean qou-v42n; N43 spin-orbit factor 1/2 is a convention). Linkage table: PR #12506.
- Proton 12 is labelled a fit in ACCURACY (#12491); a derivation was searched ~7 ways and not found.
- Gibbs thread open items D1 (sign of weight) and D3 (why the scored value is the uniform-state value); shifted-mass PR #12556 waits on the owner's OK.
- FGL thread: null set N=12 must be fixed before any scan; leave H_q a labelled conjecture.
- Uploads wanted: Ravenel Green Book, Honda 1970, Bloom-Heyer 1995, Lidl-Mullen-Turnwald; Woronowicz 1987, Klimyk-Schmuedgen, Neshveyev-Tuset; Carlson 1914/1916, Boas ch. 9, Titchmarsh 5.81, Hasse 1930; arxiv.org network access.
- Carlson theorem parked by the owner. Daily root `import QOU` sweep approved (about 4 h, not yet completed).

### 8G. Open leads (every live lead, with its owning thread; added 2026-12-06 18:50Z at the user's request)

| lead | where it stands | owner |
|---|---|---|
| Missing isospin symmetry term in binding (bean qou-8d6i, epic qou-2tzh, milestone qou-10v9; includes the 11 to 18 spacing question and level-growth results: full status, tests and leads) | owned by the term-origin thread; supersedes the loose symmetry-energy row above for tracking | [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp) |
| Symmetry-energy origin (G2): no braid relation gives (N-Z)^2/A; flavour is rank 1 (zero second difference); T_z^2 needs em rank 2 (G3) and the block-dependent T(T+1) coefficient at level 3A, evaluated block by block (G2, not done); a_kin = eps_F/3 is a Conditional Reading | scope (a) diagnostic, nothing wired | [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp); also [asymmetry shortfall](#cmsg_011bkBLBMGfXd4kzKFRJBWKuU9byFKACEoKrVt5tMLaqxt) |
| q-Casimir growth control and electrical-network bound | new lead; owning thread id not yet verified (check the binding-term-origins thread) | [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp) |
| Hasse bound derivation (bean qou-rhs1) | open; section file pulled in 8E | [Rewrite Hasse and p-adic strangler modules](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8izjrEWR3RaDeGpZNLNguq) |
| Adelic functional equation on the Gamma cut | in progress; section file section-adelic-functional-equation.md not written yet | [Normalise adelic functional equation on Gamma cut](#cmsg_011bkBLBMGfXd4kzKFRJBWKu65s3mSs82atPmCRxNmr85W) |
| Beta-decay in log coordinates: PR 12563 negative result and term-share table | see section file in 8E | [Compute beta-decay differences in log coordinates](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHJTGeg4yHRf211iiLJNdGK) |
| Flavour with higher weights (rank above 1) and a character eigenvalue and weight check | new lead from the term-origin work | [Trace origin of each binding term](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp) |
| Facet-capacitor scale parameters eps and g | 0 hits in 48 preregistered trials; g = circumcentre separation (DEC premise); eps, g and the charge unit are one free datum, fixable only by the Reading "one strand quantum stores E0"; bean qou-fcep | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFYGrdHwpK4ZWB6EJTErHJU) and [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAoQS5yJ7ctkCybgURUdXJe) |
| Edge-share exponent and one-cell jump | near-match recorded as unknown mechanism (#12515); one-cell-edge rule is a Core class, row unwired (#12425); about 12 derivation routes negative | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuLNc45NiQEoLh1YiY3gyWEx); [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMqz12vWri1q3fobPKra3f8) |
| Neutron mass offset = Q_beta excess; multiplier 2.2360 not exactly sqrt 5; required phase -0.596 rad | sources tested negative so far (time step, self-energy, network, associator defect) | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8BXTk5RqMVRVn99KFuu6mF) |
| Proton 12 term | labelled a fit in ACCURACY (#12491); seven derivation searches negative or null | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUzb2BsXhukEQ6FLe3DJUc3) |
| N42 neutral line of V (bean qou-v42n); N43 spin-orbit 1/2 is a convention; N45 conventions | no corpus object picks the line; table in #12506 | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuVV2788gBFGgHaHwhhv9Qqh) |
| Gibbs vertex weight: D1 sign, D3 uniform-state value, Markov vs fused vertex, EM vertex, second process | PR #12543 and #12546 open, Conditional | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMextVtSyjjDxTNqTE5MfMR); [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHdUtFt29PUmCB49RB6vtx7) |
| H_q premises T+F and Recip | constant per-level ratio refuted in Lean; Recip is exact identity Y(s)E(-s)=1; PR #12561 open; null set N=12 to fix first | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuSEbRJG3x8asEcZ3YPNwoB5) |
| Doublet rank 2 (not forced by axiom 5) | carried as FlatDoubletPremise; PR #12550 | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNQgtAECE1ZjK3W4MsY4P5B) |
| Doppler factor through folding | probe merged (#12532); #12553 failed base-ring verify, to fix | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJFdk78tFfxMGqrvtdNLFxW) |
| Light-band pairing, shell and deformation | D18/D19 deformed shell, qou-jn4w; light band belongs to the shell term | pairing and shell threads in 8C |
| Generation label and hidden U(1) / SU(2) action | sign bit is chi_3 of Q(omega)/Q; premise, not forced | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5zt87TkjLCaWYdoVrXKgpt) |
| Rational associator on the adeles: poles, function types, variety | audit note PR #12059 open | project thread cmsg_011bkBLBMGfXd4kzKFRJBWKuVNiNKEymNwehswdFsMF8L5 |
| Carlson theorem and Gauss multiplication constant | Carlson parked by owner; Wallis/Stirling constant as a cut does not exist yet; sources missing | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2do86hWMW9nnWCK7j1GqeH) |
| Hasse and p-adic zeta | HasseConvergence 26 to 23 (#12507 open), HasseFractionalDividedPower 14, ZetaGrowth 7; Hasse 1930 and Sondow 1994 not held | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8izjrEWR3RaDeGpZNLNguq) |
| Root `import QOU` daily sweep | approved, not yet completed (about 4 h) | [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3mXDjDzjSpANAC7HNo5uhu) |
| Uploads needed | Ravenel, Honda 1970, Bloom-Heyer 1995, Lidl-Mullen-Turnwald; Woronowicz 1987, Klimyk-Schmuedgen, Neshveyev-Tuset; Carlson, Boas, Titchmarsh, Hasse; arxiv.org access | user |

### 8H. Functional equations on the adeles; exp, ln, zeta as domains of analytic continuation (added 2026-12-06 18:50Z)

Frame (user): normalise the functional equation on the adeles, and treat exp, ln and zeta as domains of analytic continuation. Rule from the strangler: the finite places are exact algebra (the `AdicCut` tower); the archimedean place enters only as one tail bound and one rate per compact, behind a cut.

**Adelic functional equation and cut.**
- Tate local functional equations at finite places by finite Fourier (#11506); adelic split of zeta: finite-place compatible system plus archimedean located cuts (#11510); per-theorem transcendental strangler and adelic `ArchimedeanStep` (#11513).
- q-Gamma place 1: Euler-product adic cut and tail rate (#11992); `SeminormedAdelicStep`, one adelic cut over a FAMILY of compacts, with the pointwise case a special case (#12047, merged). Not in it: holomorphy, O(U), the identity theorem (need C; assigned to the ln-filtration thread).
- Mass tower and trace formula on the full adeles (#12083, #12095): the mass tower exists only at the real place q = q0; no Selberg/Arthur/Connes trace formula is in the corpus. The natural adelic object is the function field Q(q) with cyclotomic places Phi_m(q), including q^2+1 (denominator of z). `ex:p-adic-realisation` already fixes a per-place q. Open check: whether that realisation carries the Markov trace at z = q^3/(q^2+1). Owner thread: project thread cmsg_011bkBLBMGfXd4kzKFRJBWKuJwcuy26nCgySVn84tS3E5k.
- Rational associator on adeles (#12059, open audit): poles, function types, affine pro-scheme / GRT_1-torsor. Owner thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuVNiNKEymNwehswdFsMF8L5.

**Functional equations as cocycles and torsors.** Audit of the group-scheme view of continuation, functional equations and associators (#12072); Lean cocycle condition for two commuting functional equations, necessary direction, sorry-free (#12076); L2 to L6 functor-of-points tower: formal group points, Cech cocycles, associator functor, free Z^2 orbit sufficiency, Tannakian torsor class (#12098 to #12102). Owner thread: project thread cmsg_011bkBLBMGfXd4kzKFRJBWKuLu1n3DbcasKmpDY5WCvbYA. Open: sufficiency of the cocycle condition beyond a free Z^2 orbit; Tate-curve/Birkhoff clutching; citations from memory not yet checked against library/.

**exp and ln (ln filtration, formal group laws).** Log additivity domain over C for the multiplicative group law (#12023, track A); Rees algebra of an ideal filtration (#12027); coefficients of exp (q-exp) and log fixed by invariance, division-free over CommRing: D_q f = f gives [n]_q! a_n = 1, and (1+x)L' = 1 gives n b_n = (-1)^(n+1) (#12031); [n]_q! = sum over S_n of q^inversions (#12033). Owner's framing: a formal group law fixes the growth rate of its own exp and log (n!, n); Gamma has no group law; SU_q(2) generalises with q-numbers. Not claimed: SU_q(2) matrix coefficients, any theta rate. q-analogues: q-exponential on cuts and q-functional equation exact at the finite places (#11563); CutAtlas with patches and branch jumps, exp functional equation on cuts, Liouville on cuts (#11550); classical Gamma atlas with poles and the Real.Gamma sheet bridge (#11605). Owner thread: project thread cmsg_011bkBLBMGfXd4kzKFRJBWKu9Axon8CamDTn6jpsSEgFJN (ln filtration); atlas work: the tnz1 adoption inside [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuEXfjYUdNXoqD5Ph6NDWmNL).

**Zeta and Gamma as cuts.** Gamma monomial reduction, Euler-sequence reindexing, LogSinCut and sin located cuts (#12370, #12457, #12501, #12475, #12476); GammaLocatedCut (log Gamma(y+m) as a located cut with rate 1/(n+1)) is the base for Gauss multiplication; unchanged debt GammaMultiplication 11, GammaStandardRelations 10, CarlsonTheorem 24, CarlsonReduction 10; next steps and the missing Wallis/Stirling cut are in the gamma section file (8E). Zeta continuation: ContinuationBoundary (#11498), CarlsonReduction (zeta on the left half-plane from rational values plus one type bound, #11505), Hasse-Sondow series algebraically (#11465), Kummer congruences toward the p-adic zeta (#11464); trivial zeros from the q-involution (#11502); Hasse and p-adic strangler wave 1 (#12459, PadicZetaKummer 9 to 6) and design note `/mnt/project-files/strangler-umbrella/zeta-gamma-cut-design-2026-12-06.md` (design only; overlap with Core/GammaLikeEvaluation; Hasse 1930, Sondow 1994 and Titchmarsh ch. II/V not held, ingest before building). Owner threads: [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2do86hWMW9nnWCK7j1GqeH) (Gamma), [thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8izjrEWR3RaDeGpZNLNguq) (Hasse and p-adic).

### 8I. Sweep of idle, finished and archived threads (2026-12-06 18:55Z)

Checked against the thread list, not PR bodies. The ln-filtration, cocycle, adelic mass-tower and associator thread ids in 8H are verified against list_threads. Archived or resolved threads read so far carry no open lead not already in 8G; resolved threads were listed but not all read.

| Thread | Open lead or state |
|---|---|
| [Close open numeric-vs-Lean disagreements](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKuwgCS9vGbDtZpEpjsnbJx) | BLOCKED on user card: retire the Lean def `ord_u_zero_trM` or restate against current witnesses. PR 12529 held as draft. |
| [Derive the doublet rank so it is not an axiom](#cmsg_011bkBLBMGfXd4kzKFRJBWKuNQgtAECE1ZjK3W4MsY4P5B) | Polynomial constancy lemma on PR 12550 (strangler diff timed out, unconfirmed); next is the self-duality derivation. Has not written its handover section yet. |
| [Ingest 17 more uploaded papers](#cmsg_011bkBLBMGfXd4kzKFRJBWKuVP7AvUNSLUqszTmdVQ32eA) | 0704.1503v2 never arrived (re-attach); references.bib needs regenerating; Wu Potts and Inventiones scans have no text layer; PRs 12538, 12541, 12558. |
| [Find hidden U(1) action linking Bring surface and SU(2)](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5zt87TkjLCaWYdoVrXKgpt) | PR 12401 merged with main; strangler diff and KG check not run (no cache), so the merge steward must run them on the new head. |
| [Rewrite KashaevConstant archimedean statements](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJw5pMoyVQyMdh5siN3F5rN) | Kashaev excess still 36; restating peak and tail bounds over LogSinCut (PR 12475 merged). |
| [Rewrite BorromeanSharpBand archimedean statements](#cmsg_011bkBLBMGfXd4kzKFRJBWKuWKKpQ6YQki3oe2MjZsVidx) | Debt 25 excess; B4 slope brackets over logSinCut then five peak inequalities; restatement PR does not exist yet. |
| [Re-baseline c_3 assertions on CODATA 2022](#cmsg_011bkBLBMGfXd4kzKFRJBWKu6Y6VarAJJTQpUGtXYhgx9z) | PR 12517: 4 precision gates red, none its own (mixed mpf/f64 gate red on clean main; beta_error_floor_probe and final_attempt_probe json.dump; unstamped final-attempt witness). Steward to check 12512/12513. |
| [Prove Neumann–Zagier flattening for W12](#cmsg_011bkBLBMGfXd4kzKFRJBWKuLHUp4T7hYo2Tc457CoivRK) | PR 12478 stacked on 12401. W12 is Seifert fibred, so no ideal triangulation; only the plumbing-datum algebra is proved. Neumann 2004 and Dimofte–Garoufalidis cited from memory, not in library/. Scope was chosen blind. |
| [Strangle the analytic and transcendental epic](#cmsg_011bkBLBMGfXd4kzKFRJBWKuEXfjYUdNXoqD5Ph6NDWmNL) | Remaining complex/real files and four volume-value files; tnz1 atlas work. |
| [Attack binding asymmetry coefficient shortfall](#cmsg_011bkBLBMGfXd4kzKFRJBWKuU9byFKACEoKrVt5tMLaqxt) | Production dB(Z→Z+1) has almost no isospin slope (model 1.3, 3.2, 1.5, −11.0 vs AME 9.8, 16.4, 16.8, 12.9 MeV). Missing asymmetry term, not a scale. Bean qou-h1e0, PR 12527, issue 12526. Score any derived slope on the dB regression first. |
| [Improve proton and muon mass accuracy](#cmsg_011bkBLBMGfXd4kzKFRJBWKu1Eb7vM4Mda8r1eUSMnHCxQ) | PR 12499 (lepton folds in Lean) still open; proton 12 is a fit, so the 211 ppb m_μ is a statement about that fitted route; diagnostic for the continuous value replacing 6 was planned. |
| [Derive the one-cell edge-share jump](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMqz12vWri1q3fobPKra3f8) | PR 12539: Hilbert-series (TL_3) weights give uniform levels but do not derive the jump 1/2 to z_D. Open: that level means word length; table has no edges in three or more tetrahedra. |
| [Rebuild beta accuracy table on new binding](#cmsg_011bkBLBMGfXd4kzKFRJBWKu62N3wAUmunUzXqrorxKUhh) | BLOCKED on user: regenerate Table 3.4b and row-4 summary on the new binding (headline 166.8% to 129.5%); TM scale c underived. |
| [Streamline merge and CI, move QA post-merge](#cmsg_011bkBLBMGfXd4kzKFRJBWKuDZ1iWfueZ9iA9opKVtQA2F) | BLOCKED: per-repo plan needs required-check lists from repo settings; settings changes wait for the owner tap. |
| [Work backwards from the deuteron to fix g](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFTCQPmpQgW4K1dAv8tHjvD) | BLOCKED: PR 12097 precision gates never run; no test for the K offset; a user message was unparsable. |
| [Strangle the N1–N29 named-choices table](#cmsg_011bkBLBMGfXd4kzKFRJBWKuHCxsbPbtWoaBvz6f252ob6) | BLOCKED: generation-symmetry targets sent (N5, N29, N30, N37/G9); S4 premise stays an explicit hypothesis class with no instance. |
| [Rebuild blocked PRs as linear branches](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKXqkqaLwySQDeMWbbLQxAr) | PR 11748 (deletes 147k files) needs the user to close it on GitHub; keep the branch. |
| [Prove q-Gamma in full and strangle continuation](#cmsg_011bkBLBMGfXd4kzKFRJBWKuV1Gd5M8qRhFV86iJ54dbk3) | Natural-boundary |q|=1 no-go recorded; finite places are q-adic ideals (see the mass-tower thread). |
| [Formalize ln filtration as topos structure](#cmsg_011bkBLBMGfXd4kzKFRJBWKu9Axon8CamDTn6jpsSEgFJN) | Waiting on PR 12047 (seminormed adelic step); then S3 of the Tate-curve plan (theta locally uniform convergence), which needs a product-of-factors tail bound. A10–A13 (zeta, Tate, Faltings) in the notes; Lean has no prime-indexed cut yet. |
| [Trace error source via tetrahedral Stokes pairing](#cmsg_011bkBLBMGfXd4kzKFRJBWKuWr6HHm5yUQbBfyjsikMw8n) | t=4 not exact-feasible, open on issue 12112; cross-read the capacitor audit. |
| [Formalize group schemes and formal group infrastructure in Lean](#cmsg_011bkBLBMGfXd4kzKFRJBWKu9LJdi8orade8PTpmNcfdrP) | PR 12169 merged (constant group scheme). Only the functor of points is built, not the coordinate Hopf algebra; mu_3 twist is a Galois cocycle (AffineGroupTorsors). |
| [Close beta-decay and tau_n accuracy gaps](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQNggcMxEbFFXY2xXbvqWzo) | PR 12139 negatives: Y=1/3 not forced (N42 picks t=1/2); Stokes walk holds no 0.8957. Q_beta excess may sit in the cubic part, dim W constant or the assembly. |
| [Close mass accuracy gaps](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUrQAHCQCLpEFqCXSGhjc3B) | Electron stiffness (qou-2k68): state-based routes closed negative; no new lead gives a stiffness functional. Next: diagnostic for the continuous value replacing 6. |
| [Resolve strong-volume deficit options](#cmsg_011bkBLBMGfXd4kzKFRJBWKu8BNez1xpFzvHkC3nJLSGxh) | Open: which 6j value goes on a class pair (edge-weight rule); one-fundamental-port count not derived. |
| [Backfill the KG for Transcendental modules](#cmsg_011bkBLBMGfXd4kzKFRJBWKu73ZWvzCZrHPVdZHNJJ6s8P) | Batch 8 (FiveTwoEnvelope*) and later sub-namespaces not started (qou-j0w1). |
| [Add per-module expository pages to mathlib4 volumes](#cmsg_011bkBLBMGfXd4kzKFRJBWKuRY3SdvgRZQksGuib2zdWzD) | mathlib4 PR 34 preview; sorting and language handling on the landing page; user must enable GitHub Pages and switch default branch. |
| [Adopt S1 nuclear and tnza strangler PRs](#cmsg_011bkBLBMGfXd4kzKFRJBWKuK4tPkKDBPd3QuPDAEj3r96) | Next: FiveTwoInner over the generic horn unit, then FormCMellinOrder. |

Threads that still need a section file or a nudge: the doublet-rank thread, the Borromean and Kashaev restatement threads, the U(1) thread, W12 Neumann–Zagier, the c_3 re-baseline thread, the ingest-17 thread, the asymmetry shortfall thread, and the blocked threads above.

### 8K. Coordinator section (added 2026-12-06 19:30Z; the coordinator's own memory topic is `handover-2026-12-06`)

- **Standing rules:** the user is disabled, so tap-only cards with options written out; commands relative to ~/space_cats. Merge only on the user's tap, rebase-merge, except under delegation. Nothing is wired as Derived; compute gains are Conditional rows with a compiled Lean class. No empirical inputs in formal proofs. Literature first. fsh-guts is the Recycle Bin: never delete. Every post that needs the user names the thread link, PR, bean and action. Cards carry the full author-editor shape; multi-select where options are not exclusive; siblings also try the other options as backups. Every sibling with a new result opens a PR. Swarm updates every 10 minutes.
- **Publish:** the site and PDF publish is running (about an hour from 19:35Z).
- **Merge delegation:** renewed by the user 2026-12-06 12:04Z, window to about 00:04Z 2026-12-07. The merge thread ([Merge green PRs and repin](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2)) is the merge manager for qou and the platform repos; green only; confirms functional completeness with the owner thread.
- **Held:** (PR 12529 is no longer held: option A, retirement, was chosen; PR 12556 is merged); PR 10883; PR 11751; the 12-05 list of user-tap items (axiom, core-definition, master-parameter: 11696, 11727, 11740, 11733, 11730, 11700), whose current state this thread has not rechecked; PR 11748 needs the user to close it on GitHub (keep the branch). Never close qou-99qc, qou-g0jn, qou-r75d.
- **Open cards:** the `ord_u_zero_trM` card (answered, option A) in [Close open numeric-vs-Lean disagreements](#cmsg_011bkBLBMGfXd4kzKFRJBWKuKuwgCS9vGbDtZpEpjsnbJx); the Carlson (34 debt) card; the rebuilt beta accuracy table in [Rebuild beta accuracy table on new binding](#cmsg_011bkBLBMGfXd4kzKFRJBWKu62N3wAUmunUzXqrorxKUhh). The coordinator's chat is the record; confirm there.
- **Missing literature:** Fetter-Walecka; Kostant; Lusztig; Andersen-Polo-Wen; Wigner; Bethe-Bacher; Nolen-Schiffer; Ravenel Green Book; Honda 1970; Bloom-Heyer 1995; Lidl-Mullen-Turnwald; Woronowicz 1987; Klimyk-Schmuedgen; Neshveyev-Tuset; Carlson 1914/1916; Boas ch. 9; Titchmarsh 5.81; Hasse 1930; paper 0704.1503v2 (never arrived). arxiv.org network access is still blocked. Uploaded 19:18Z via PR 12541: Lattimer-Prakash, Danielewicz-Lee, Bulgac-Shaginyan, Myers-Swiatecki (two), Meinrenken, Shi notes.
- **Staleness controls:** bean updates in the same PR; section files re-pulled every 15 minutes by the handoff thread; sweep of merged PRs against open beans. An automated PR check is offered and not yet confirmed.

### 8E. Sibling section files (generated: rerun /mnt/project-files/handoff/pull_sections.py on this bean to refresh)

<!-- section-files:begin -->
<!-- file:section-adelic-functional-equation.md -->
#### Adelic functional equation on the Gamma cut — thread cmsg_011bkBLBMGfXd4kzKFRJBWKu65s3mSs82atPmCRxNmr85W
Issue litlfred/qou#12568. Branch claude/project-thread-eqi1ke.
Milestone 1 (2026-12-06), sorry-free, axioms propext/Classical.choice/Quot.sound only, strangler ratchets clean (9), KG check PASS:
- Zeta/AdelicGammaFactor.lean: `adelic_gamma_ratio_convergesTo`. For 0<s<1 the Euler sequences logΓ(s/2) − logΓ((1−s)/2) − logΓ(s) converge as a located cut to the elementary constant (1−s)log2 − ½logπ + log cos(πs/2). That is Γ_ℝ(s)/Γ_ℝ(1−s) = 2(2π)^(-s)cos(πs/2)Γ(s), from Mathlib duplication (s/2) and reflection ((1+s)/2).
- Zeta/AdelicFunctionalEquation.lean: `adelic_functional_equation_cut` for real t>1. Place by place: t=y+m; each finite place p gives a geometric cut to (1−p^(-t))⁻¹; archimedean sequence × Euler partial products is a located cut whose point is ζ(1−t).
Named Mathlib inputs (not re-proved): riemannZeta_one_sub (continuation, H5 of ContinuationBoundary) and riemannZeta_eulerProduct (Re>1).
Debt/limits: statement only for t>1; critical strip and continuation as a cut not done; no Wallis/Stirling constant cut; p-adic via congruences (Tate local equation at p, ε-factor) not done; no Hecke L or Iwasawa-Tate integral; literature note: Tate/Iwasawa cited from memory, sources not fetched (arxiv blocked).
Next: (1) Gauss multiplication on cuts needs the Wallis/Stirling constant cut; (2) local gamma factor γ_p(s)=L_p(1−s)/L_p(s) and the global identity ∏γ_v=1 stated for the continued ζ; (3) 0<s<1 version of the assembled equation needs continuation as cut (Carlson, parked).
Environment note: Mathlib olean for NumberTheory.EulerProduct.DirichletLSeries was missing from the cache; built via scripts/build-missing-mathlib-oleans.sh (12 modules, not seeded).

#### Milestone 2: critical-strip statements (push 3bb1d14a1, PR 12569)

Proved as located cuts (sorry-free): `StirlingWallisCut.stirling_constant_convergesTo`, `GammaReflectionCut.gamma_reflection_convergesTo` (0<s<1), `GammaDuplicationCut.gamma_duplication_convergesTo` (n=2).

Admitted crossings as Prop structures in `Zeta/CriticalStripInputs.lean`: EtaStripContinuation, EtaRate, StripFunctionalEquation, GaussMultiplicationCut (general n), StripGrowthBound, GammaVerticalDecay. Conditional theorem `strip_functional_equation_cut`. Table with owners and pay-down paths: `docs/coordination/critical-strip-inputs-registry.md`.

Next to strangle: GaussMultiplicationCut general n by induction from n=2 plus Stirling constant; EtaRate from alternating series; the rest wait on the Hasse thread (qou-rhs1).

#### Milestone 2b: cut versions (PR 12569, push 2)

Proved: `GaussMultiplicationCut.gauss_multiplication_convergesTo` (all n), `EtaStripCut.eta_partial_sums_cut`, `CriticalStripInputs.strip_functional_equation` (real form, Mathlib `riemannZeta_one_sub`), `strip_functional_equation_cut` unconditional.
Still admitted: `EtaIdentification`, `StripGrowthBound`, `GammaVerticalDecay`. `eta_strip_continuation` is conditional on `EtaIdentification`.
Not done: Poisson summation / theta as a cut; the FE is proved from Mathlib's reals, not derived from cuts.

#### Milestone 2c: Poisson/theta as a cut (PR 12569, push 3)

Proved: `ThetaPoissonCut.theta_functional_equation_cut` (θ(a), θ(1/a) located cuts, T = a^(-1/2) U). Modules folded so the per-theorem ratchet is clean; `CriticalStripInputs` now has one theorem (`strip_functional_equation_cut`) and structures `EtaIdentification`, `EtaStripContinuation`, `StripGrowthBound`, `GammaVerticalDecay`.
Open: Mellin step theta -> xi(s) (derives the strip FE from cuts); EtaIdentification (Hasse thread).

#### Milestone 2d: Mellin step (PR 12569, push 4)

Proved: `MellinGaussianCut.mellin_gaussian_convergesTo` (termwise Mellin of e^(-rt), a cut with point r^(-a)Γ(a)). Open: sum/integral exchange to get Γ_ℝ(s)ζ(s)=Mellin(θ-1) for s>1 as a cut, then the strip continuation (needs the Poisson cut already proved plus H4 from the Hasse thread).

#### Milestone 2e: sum/integral swap (PR 12569, push 5)

Proved: `MellinThetaCut.mellin_theta_convergesTo`; `MellinThetaZetaCut.mellin_theta_zeta_convergesTo` (real s>1, point π^(-s/2)Γ(s/2)Re ζ(s)). Both theta inputs of Riemann's proof (Poisson, Mellin) are now located cuts for s>1. Open: strip continuation by splitting the θ tail at t=1 and applying the Poisson cut; then the FE on the strip is derived from cuts rather than from Mathlib.

#### Milestone 2f: t=1 split, first half (PR 12569, push 6)

Proved: `ThetaPsiInversion.psi_inversion` (psi(1/t) = sqrt t psi(t) + (sqrt t - 1)/2).
Admitted, named: `StripThetaContinuation` in CriticalStripInputs. To pay down: (1) change of variables t -> 1/t on (0,1) in the truncated Mellin cut, (2) the two elementary integrals giving -1/s - 1/(1-s), (3) s>1 case of the symmetric integral, (4) continuation to the strip by the identity theorem (H3) or Mathlib completedRiemannZeta_eq. Steps 1-3 are cut work; step 4 is complex analysis, Hasse thread's H3.

#### Milestone 2g: the symmetric theta integral for s>1, as a cut

`ThetaSymmetricCut.theta_symmetric_cut` (sorry-free; axioms propext, Classical.choice, Quot.sound): for real s>1,
the cut of N ↦ ∫_1^{N+1}(t^{s/2−1}+t^{(1−s)/2−1})ψ(t)dt has point π^{−s/2}Γ(s/2)Re ζ(s)+1/s+1/(1−s).
Proof: split the truncated Mellin cut at t=1, send (0,1) to (1,∞) by t↦1/t (Mathlib one-dimensional change of
variables), apply ψ(1/t)=√tψ(t)+(√t−1)/2 (`ThetaPsiInversion`), integrate the two powers exactly; the elementary
terms tend to −1/(1−s)−1/s. ψ is antitone, hence a.e. measurable and bounded on [δ,∞), which gives integrability.
Still admitted: only the continuation to 0<s<1 (`StripThetaContinuation`, identity theorem H3, Hasse thread),
plus EtaIdentification, StripGrowthBound, GammaVerticalDecay. Registry updated.

<!-- file:section-beta-decay-log-coordinates.md -->
#### Section: beta-decay differences in log coordinates

Thread: "Compute beta-decay differences in log coordinates" (started 2026-12-06 18:43Z)

#### Goal
Test whether the beta-decay Q, a difference of binding traces, can be formed as a group-law quotient in the log/hyperbolic coordinates of the formal group (q, h, o, cosh/sinh; one torus G_m, PR 12505), exponentiating or tracing once at the end, so that experimental-error amplification from subtraction is reduced. Quantify against the error floor in ACCURACY.md (PR 12489, 1b).

#### Status
- Started. Reading PR 12489 (floor), PR 12505 (FGL audit), PR 12556 (shifted mass), finished threads "Compute beta-decay Q from scaled differences" and "Bound achievable beta-decay error from calibration inputs".
- Next: literature check, preregistration, error-propagation computation, backup variants, issue + PR.

#### Open leads
- First-order argument to check: the relative error of a ratio B_d/B_p equals the difference of relative errors, not an amplified one, only if errors are correlated; quotient form helps only where input errors are shared (calibration inputs), not where they are independent.

#### Result (2026-12-06 ~19:10Z)
PR #12563, issue #12562, audit docs/audits/2026-12-06-beta-decay-q-in-log-coordinates.md, probe computations/probes/beta_log_coordinates/.
- Coordinate change (ln rho, o) leaves propagated error unchanged (7e-37).
- Model error: common-mode 5e-5 of squared Q error; differential part e_p-e_d (0.56%) x B_d/Q (221) carries all. Needs ln(B_d/B_p) to 0.0045% for 1% Q.
- Calibration F2 best case 272x lower, irrelevant (already 1e6 below AME floor).
#### Open leads
- A model giving ln rho directly as a single log-trace quotient (not a coordinate change); untested, no Lean class.
- Backups not run: derive s=d ln B/d ln q0 instead of assuming 10.

#### Backup variant done (2026-12-06 ~19:30Z)
- Derived q0 sensitivity of the strong contact-budget binding: d ln B/d ln q0 = 12.02-12.05 (assumed 10), same for parent and daughter, so shared-s best case is right; d ln|dB|/d ln q0 = 12.00. Coulomb and shell NOT perturbed (partial). Floor conclusion unchanged. Probe q0_sensitivity_probe.py.
- Literature: FGL log isomorphism and GUM first-order propagation checked against Wikipedia and ISO GUM Annex E; log-transform remark unchecked.

#### Localisation (owner question "where in the model?")
Mean square of dB error (7.26 MeV rms): constant offset 64% + asymmetry slope 13% (missing symmetry energy, strong part, no sym term in B_pred) ; pairing 3% (no pairing term); Coulomb 1.2% (coulomb_energy.py); shell 0.02% (nuclear_shell_term.py); unlocalised per-nuclide scatter 18%. Probe error_localisation_probe.py, audit section 6.

<!-- file:section-binding-asymmetry.md -->
#### Section: binding asymmetry / edge-share exponent / Weyl boundary (thread "Derive edge share" original, session awv3ig)
Updated 2026-12-06. Scope (a) throughout, nothing Derived.

#### Goal
Derive the edge-share exponent n_t/n_e of the Conditional row `binding_pauli_ladder_edge_share` (share s = z_D^x, z_D = q^3/(q^2+1)) from the model's own trace rules; and derive the boundary condition of the nuclear single-particle levels from the cell complex.

#### Done (all merged)
- Row wired as Conditional: PR 12283 (class EdgeShareIsMarkovPowerOfCellsUncapped, relocated behind the cut by 12310).
- Exponent routes, all negative or order dependent: cycle rank (12286, 15.35 %), Euler-count state sums (12287), triangle as one crossing + contact-graph determinant (12291: braid trace 23.85 %, tree weight 57 %), unnormalised Potts bracket (12294, 141.6 %), normalised Potts exponent (12299, 42.43 %, x4 negative), Tait graph of the closure = TL trace D1 (12302, issue 12301), chordal 2-tree vs non-chordal at fixed strand count (12305, issue 12304: P1, P3 fail).
- Boundary condition: Neumann sign read from the cochain complex (outer faces carry no term); finite-complex check with no nuclear data: GN closest to + Weyl arm, GD not a hard-wall Dirichlet, GN surface coefficient about 1.8x leading at A<=140; Lean class QOU/Transcendental/Nuclear/WeylLevelLaw.lean (no instance, zero per-theorem debt, axiom-clean): PR 12323, issue 12322. Follow-up by the Weyl surface size thread: PR 12379 (edges/wedges explain about half of the 1.8x).

#### Open leads
- Exponent still ASSUMED. The exponent work moved to thread "Derive edge share without a braid word" (cmsg_011bkBLBMGfXd4kzKFRJBWKuXhtfj92zGGAoWuDzDPfvDk). Useful negatives: every word/graph-sum route depends on letter order or does not reproduce the Markov rule on cycles; chordality does not cure it. PR 12316: sum_e t_e = 3 n_t, per-edge z_D^(t_e/3) gives 3.29 % mean / 1.90 % weighted.
- Untested: Tait graph at A>=5, a word built from triangles with fixed strand count, FCC, a scored arm with the complex's own surface coefficient, the "outer faces carry no term" statement as Lean about the finite cochain complex.
- Handoff from the beta thread (PR 12527): production dB(Z to Z+1) has almost no asymmetry slope (model 1.3..-11 MeV vs AME 9.8..16.8); score any derived asymmetry slope on that dB regression first. Alpha-excess note (PR 12347): score alpha multiples in the same run; shell term is zero below A=16.

#### Standing rules used
Preregister before the run, mpf only, `scripts/nonexact-compute-audit.py --check`, strangler ratchet before pushing Lean, issue plus PR whatever the result, assignee litlfred, subscribe to PR activity.

#### Next
Nothing running in this thread. Next step if resumed: ask the exponent thread whether a triangle-built fixed-strand word is wanted; otherwise stop probing words.

<!-- file:section-binding-term-origins.md -->
#### Section: binding term origins (thread "Trace origin of each binding term")
Started 2026-12-06 18:50Z. Scope (a) diagnostic. Nothing wired, nothing Derived.

#### Milestone 1 (18:55Z): where the symmetry energy comes from
Read on current main (origin/main 489948f23): audits 2026-12-05 q-deformation-audit, asymmetry-term-on-the-contact-budget-base,
asymmetry-shortfall-ladder-and-shape, 2026-12-04 pauli-ladder-asymmetry-and-odd-even, 2026-12-05 nucleon-su4-two-coupling,
2026-11-27 nucleus-flavour-term, 2026-11-27 term-completeness-ledger, 2026-12-06 heavy-asymmetry-a-shape, asymmetry-volume-deficit-is-dos-mass.

**Short answer.** There is no braid relation that produces a (N-Z)^2/A term. Three separate pieces carry isospin dependence:
1. Production strong part (cells face/tet/hinge + edges): isospin enters only through which strands are p or n, i.e. through
   cell-type weights. It gives almost no T_z^2 (model -0.13 vs AME -1.52) and a |T_z| cusp about 6x AME's. Not a Casimir.
2. Flavour: the K=q^H weight is grouplike, so rank-1 only: M_flav = M0 - Z*delta, delta = 2 E0 ln q. Exact second difference along an
   isobar is ZERO (NucleusFlavourTerm.lean, flavourMass_second_difference). So flavour gives the beta-step but never a parabola.
3. The T_z^2 term the ledger expects comes from em rank 2 (gap G3, Coulomb Z(Z-1)/2 = a + b T_z + c T_z^2) and the block-dependent
   braid coefficient T(T+1) at level 3A (gap G2: "evaluate the convention-D trace block by block", NOT done). G2 is open.
4. Added, Conditional, not in production: Pauli ladder (PR 11262/12127), kinetic a_kin = eps_F/3 = 11.673 MeV (FCC) acting on
   4T^2/A. Derived as level filling (PauliLadderSymmetry.lean, sorry-free), but the spacing is a Reading (Fermi gas at corpus density).
   Lattice DOS mass explains why the cochain Laplacian gives only 4.79 of 11.67 (PR 12379/volume-deficit audit).

**Weights.** Ladder: weight = single-particle spacing d, cost d (N-Z)^2/8, spin-paired levels. Two-coupling SU(4): V = w10 P(S=1,T=0) + w01 P(S=0,T=1),
32 sum V = (w10+w01)(3n^2+12n-4C) + 2(w10-w01)(ss-tt); kappa = gW/32, mu = -gD/16, mu/kappa = -0.786 fixed by Markov weights
(w10/w01 = 2.30), scale g not derived (N-14 gap 122x short). Gibbs/pivotal weights p+ = q/[2] = (1+o)/2, p- = (1-o)/2, p+/p- = q^2, z_D = q p+
are the one-vertex K-weights; they give the linear (flavour) piece, not a parabola.

**Is the symmetry term absent from B_pred?** Present only in the weak, wrong form (cusp, tiny curvature), as measured. The (N-Z)^2 Casimir is
absent from production and exists only as the Conditional Pauli-ladder row. Shortfall after ladder: c2*A residual +6 (A16-40) to -24..-39 (A>=41);
base A-shape wrong (model curvature falls with A, AME rises), tetrahedra carry about half of the A-shape loss.

**q-Casimir.** [T]_q[T+1]_q fits A17-56 (-0.607 vs -0.623) but is x3 at A57-150 and x22 at A151-300 (real q>1 grows exponentially). TA1 T(T+1) is the
AME-preferred shape. Phase-q trial untested.

#### Vertex and operator table (user question)
Checked: mass-theory/vertex-operator-dictionary-table-data.md (VOA dictionary), six-operators-via-vertex-factorisation-table-data.md,
appendix-knot-periodic-table/knot-operator-basis-table*.md, docs/audits/2026-12-03-nuclear-operator-dictionary.md. No symmetry-energy, isospin-Casimir
or T(T+1) row in any (grep: zero hits for symmetry/isospin/asymmetr/Casimir in the three tables). The nuclear operator dictionary lists edge changes C1-C7 only,
and states isospin operators are Tower-invisible (Schur-Weyl): isospin enters observables only via the block label lambda=(m,k), T=(m-k)/2. So the term
must be a block-label weight, i.e. a G2 row, which the table lacks. Not yet read: its section 3 dictionary in full.

#### Next
Full provenance table (all terms, with source rows, status, scaling convention); needed-factor vs candidate test with decoy null; G2 block-by-block
evaluation as the candidate origin. Literature note: Wigner, Franzini-Radicati, Neergard (T(T+1) kinetic), Jensen-Hansen-Jonson (surface part).

#### Question log (updated 2026-12-06 18:58Z)
| # | asked | status | finding so far |
|---|---|---|---|
| 1 | Origin of each binding term; look for one missing scaling factor (main task) | NOT DONE | Provenance table not yet built; needed-factor test vs candidates (q, h, o, K=q^H, strong unit, class unit) with decoy null not yet run. Inputs read: bar-symmetry screening rule (swaps move 0.5-3 %, >10 % is a bar-asymmetric framing factor, e.g. edge share +22.5 % = q^2 in z_D = q^2/[2]), a_kin 8.025 (PR 11877 text) vs 11.673 (committed witness) discrepancy. |
| 2 | Where does the symmetry energy come from, weights, braid relation? | ANSWERED (milestone 1) | No braid relation yields (N-Z)^2/A. Flavour is rank 1 (zero second difference); G2 block-label T(T+1) at level 3A not evaluated; Pauli ladder is the only parabola, Conditional. |
| 3 | Is it in the vertex and operator table? | ANSWERED | Absent from vertex-operator dictionary, six-operators table, knot-operator basis tables, nuclear operator dictionary (C1-C7). Isospin is Tower-invisible, so needs a G2 block-label row. Dictionary section 3 not read in full. |
| 4 | Is the symmetry term missing from the model? Eightfold way / SM hints? | PARTLY | Missing in Casimir form; present as cusp (6x AME) and as Conditional ladder. Hints so far: SU(4) supermultiplet Casimir (two-coupling class, mu/kappa -0.786), SU(2)_I Gibbs weights. Eightfold/SU(3) hypercharge rows and N-table rows NOT yet traced. |
| 5 | Conditionally wire the readings with conjectures, rescore, update ACCURACY | STARTED | Issue 12566, preregistration committed on claude/project-thread-kt0e1g (R0 already wired; R1 T(T+1), R2 q-Casimir columns pending compiled class; R3 G2 and R4 SU(4) NOT wireable: no number). No probe run, no Lean class, no ACCURACY change yet. |
| 6 | Manage growth of the q-Casimir ("cashmere") | NOT RUN | Plan: phase-q, low-T q-correction, saturating form, literature on roots of unity; rate by T and A with decoy null. Analytic note: [T][T+1] ~ q^(2T+1)/(q-1/q)^2, ln q0 = 0.104, so growth scale e^(0.21 T); this is why A>150 overshoots. |
| 7 | Is the growth bounded by electrical-network scaling? | NOT RUN | No bound identified yet. Needs the gyrator/RLC and Markov-normalised network scaling from the electrical-collision audits (docs/audits/2026-12-01-electrical-collision-network-triage.md). |

#### Standing constraints
Conditional only, compiled Lean class before wiring, decoy null, no rebaseline, no AME in derivations, env needs pip mpmath (installed this session).

#### Milestone 2 (19:05Z): higher-weight flavour, characters and Casimir eigenvalues (user: "flavors need higher weights; check eigenvalues and weights")
Script: /mnt/project-files/handoff/probes/uq_casimir_check.py (numpy float64, q0 proton pin; a sanity check, NOT a witness, not for the repo's precision gates).
Checks, n = 2..5 strands of spin-1/2, coproduct E=sum 1..E K..K, F=sum K^-1..F 1.., K=K^n:
- Relation [E,F] = (K-K^-1)/(q-q^-1): max error 9e-16 (holds).
- Casimir C = FE + (qK+q^-1K^-1)/(q-q^-1)^2 spectrum equals (q^(2T+1)+q^-(2T+1))/(q-q^-1)^2 with multiplicity (2T+1)*mult(T), all n: max error 6e-14 (eigenvalues and multiplicities correct, weights T_z = -T..T).
Findings (scope a):
1. ln K eigenvalue is exactly linear in T_z (d2 = 0): confirms flavour = rank 1, no parabola, at any weight.
2. Classical T(T+1): d2 = 2 constant. Casimir eigenvalue: d2 = 2.1, 3.5, 9.1 at T = 1, 5, 10 (exponential). ln(Casimir eigenvalue): d2 = 0.039, 0.015, 0.002, tending to 0, because ln C ~ (2T+1) ln q at large T. So the q-Casimir is parabolic only for T ln q below about 1/2 (T below about 5 at q0 = 1.11); beyond it the log form is LINEAR and the plain form is EXPONENTIAL. Neither stays quadratic, which is the origin of the heavy-A failure, not a numerical slip.
3. Higher weights (rank above 1 of the same SU_q(2)) therefore do NOT supply the parabola by themselves; the parabola needs a quadratic central element whose classical limit is T(T+1), and for real q > 1 the corpus's U_q(sl2) Casimir has none beyond small T.
Not checked: Lean definitions vs these tables (QOU/Nuclear/* characters), SU(3) flavour (hypercharge Y adds a second Cartan, K_Y linear in Y again), SU(4) characters (NucleonSU4Characters proved in Lean, PR 12080, not re-verified here), decoy null for this question.

#### Milestone 3 (19:10Z): eigenweights vs strand count, symmetries that collapse them (user questions)
Standard Schur-Weyl for U_q(sl2) x H_n(q) on n spin-1/2 strands (holds for generic q, including real q0 > 1; checked numerically n=2..5 in Milestone 2):
- Blocks: lambda = (n-k, k), 0 <= k <= n/2, T = (n-2k)/2. So T runs n/2, n/2-1, ... down to 0 (n even) or 1/2 (n odd). A given T needs n >= 2T strands, and n of the same parity.
- Multiplicity of the T block (Hecke irrep dim) f = C(n,k) - C(n,k-1). Weight T_z = -T..T each once per block. Weight space T_z has dim C(n, n/2 - T_z).
- Casimir eigenvalue depends on T only: (q^(2T+1)+q^-(2T+1))/(q-q^-1)^2; classical limit T(T+1).
Which n? Two readings in the corpus, not reconciled here: flavour doublets, one per nucleon, so n = A (NucleusFlavourTerm: A disjoint blocks, K weight per block); and the ledger's G2 "3A/2+1 blocks of H_3A" at 3A strands. For the isospin parabola the A-doublet reading needs T <= A/2; the 3A reading needs the colour-strand decomposition. Which governs binding is the open G2 question.
Symmetries that collapse configurations onto the same weight:
- S_n / braid-group centraliser: weight depends only on counts (Z, N), not on which strands are p (flavourMass_isobar). Collapse is exact.
- Weyl reflection T_z -> -T_z: Casimir eigenvalue is invariant; mirror nuclei share T (charge symmetry in the Casimir; broken only by Coulomb and CSB).
- Bar involution q -> 1/q: the Casimir eigenvalue is bar-even; K^H weight is bar-odd (ln K = 2 T_z ln q). So a bar-even symmetry term is a Casimir function, and the linear flavour term is bar-odd; consistent with the screening rule in PR 12417.
- Hecke/TL quotient: collapses blocks with 3+ rows (convention D, y_(1^3)=0); at n = 3A this removes the high-antisymmetry blocks but keeps all (2,1)-type blocks that carry T.
What the collapse does NOT fix: T itself. For a nucleus with fixed (Z,N) the weight T_z = (Z-N)/2 is fixed, but T >= |T_z| is not: which T the ground state sits in (T = |T_z|) is a minimum-energy selection, the same choice as the corpus G5 isospin-state question. So the collapse fixes the weight, not the Casimir.
Tie to A: coefficient scales as a * 4 T(T+1)/A with spacing d ~ 1/A (ladder). Heavy nuclei have |T_z|/A ~ 0.1-0.2, so T up to ~25, i.e. n >= 50 strands (A-doublet reading) or 150 (3A); at T ln q0 above about 0.5 the q-Casimir is no longer parabolic (Milestone 2). So the strand count enters through the allowed T and through where the q-Casimir leaves its parabolic range; it does not by itself give the coefficient.
Link to G2: the missing row is the Casimir function of T on the H_3A block decomposition with weight set by the Markov trace y_lambda; that block-by-block evaluation is still not done. Not run: any numerical test of this tie, no decoy null.

#### Milestone 4 (19:15Z): is the second difference controlled by the Dirac operator or the associator?
Read: docs/audits/2026-12-06-associator-defect-accuracy-error-test.md (preregistered, merged audit), 2026-12-05-dirac-induced-characters.md, n12-dirac-sector-grading, shell-knot-per-edge-row-and-dirac-ls.
- ASSOCIATOR: the corpus has already tested this. Drinfeld associator is an exact solution of pentagon/hexagon, defect zero at every order (library drinfeld1991, Kohno, Furusho, Alekseev-Podkopaeva-Severa); a change of associator acts by gauge conjugation on the braid image, so every Markov trace (Q_beta, c_k, binding rows built from traces) is unchanged. The only cubic freedom is a GRT1 torsor choice (zeta(3) for KZ vs 0 for the even rational one). So the associator cannot supply a cubic term cancelling the exponential growth of [T][T+1]: the growth is in the Casimir eigenvalue itself (Milestone 2), not an associativity defect. Verdict: NOT plausible, by the corpus's own audit (I did not rerun it).
- DIRAC: the Dirac sector work in the corpus (n12 grading, induced characters, spin-orbit l.s) controls the l.s and l^2 structure (spin-orbit/l^2 ratio about right, 1.4x too strong), not an isospin parabola. No row there ties to T(T+1).
- Plausible but UNTESTED lead (literature, not in held library, not verified in the corpus): Kostant's cubic Dirac operator squares to a difference of quadratic Casimirs, D^2 = Omega_g - Omega_h + const. If the nuclear isospin Casimir is a Casimir difference between a larger algebra (SU(4) supermultiplet) and a subalgebra (SU(2)_I x SU(2)_S), a Dirac-type operator would control the T(T+1) piece; its cubic term is structure constants, an associativity-like object but classical. This is a candidate origin for the quadratic term, not for taming growth, and it is not scored. No decoy null run.
- How to control the second difference, from Milestone 2: it is the Casimir (a central quadratic element). Controlled by choosing the central element: classical T(T+1) (d2 = 2), or q-version (exponential). Neither Dirac nor associator changes that choice in the corpus today.
Status: no candidate scored; nothing wired.

#### Milestone 5 (19:25Z): scored the Casimir variants on AME chains (user: "try these possibilities and leads")
Script: /mnt/project-files/handoff/probes/casimir_forms_band_test.py (float64 sanity probe, NOT a witness; scope a, nothing wired).
Setup: 125 AME2020 odd-A isobar chains (A >= 16, >= 4 members, measured only). Each form f(T), T = |T_z|, energy 4 a_kin f(T)/A with a_kin = 11.673 (the committed ladder value; NOT retuned). c2*A = -4 a_kin * (T_z^2 coefficient of free-linear fit of f), median per band. Target = missing curvature c2*A from the asymmetry-shortfall audit (pre-ladder band medians -25.8, -56.2, -71.2, -69.6; that target is taken from the audit, not recomputed). Distance = sum over bands of |c2A - target|/|target|.
| form | A16-40 | 41-90 | 91-150 | 151-250 | dist |
|---|---|---|---|---|---|
| T^2 (ladder, wired) | -46.7 | -46.7 | -46.7 | -46.7 | 1.65 |
| T(T+1) | -52.8 | -48.1 | -46.7 | -46.7 | 1.86 |
| [T][T+1], real q0 | -61.7 | -69.0 | -213.1 | -1089.4 | 18.3 |
| phase-q, sin(n th)/sin(th), th = ln q0 | -44.8 | -31.0 | +20.6 | +33.8 | 3.96 (sign flips) |
| T^2/(1+T/Tc), Tc = 1/(2 ln q0) | -19.5 | -11.7 | -2.1 | -0.5 | 3.0 |
| ln-Casimir/(ln q)^2 | -282 | +67 | +40 | +5 | 14.8 |
Decoy null (200 T^2 shapes with scale log-uniform in 0.1-10 x a_kin): distance 5th/50th/95th pct = 1.64 / 3.14 / 26.8, min 1.58. Candidate fraction of decoys at least as bad: T^2 0.92, T(T+1) 0.74, saturating 0.55, phase-q 0.33, ln form 0.14, real-q 0.10.
Reading (Conditional comparison only):
1. T^2 and T(T+1) are the best shapes, but T^2 only just sits at the decoy 5th percentile (1.65 vs 1.64): a free scale does as well, so the shape is not evidence beyond its derivation.
2. Real-q [T][T+1] is worse than 90 % of decoys. Phase-q and the saturating forms taming the growth overshoot downward and lose the required rise. No taming form helps.
3. The real defect is the A-shape: the target magnitude RISES with A (-26 to -70) while every form here is flat or falls. This is the known "base A-shape wrong" finding; none of these forms addresses it. Taming the Casimir growth is therefore not what is missing; an A-dependent coefficient is (surface/volume a_A(A) = a_V/(1+k A^(-1/3)), literature, not derived here).
Leads not testable now: Kostant cubic Dirac (needs the SU(4) subalgebra decomposition in Lean; not done); electrical-network ceiling (the network scaling document not located; no bound found). Nothing wired, no PR content changed.

#### Milestone 6 (19:35Z): what acts asymmetrically on isospin (literature) and the surface-volume / q-tetrahedral growth test
#### Held literature (literature first; grep of library/*/sections)
Held: CD-Bonn (nucl-th/0006014, sections "Charge symmetry breaking", "Charge dependence"); AV18 + currents (nucl-th/0103005, EM terms, charge-dependent and charge-asymmetric parts; p-shell T=3/2 NNN forces); chiral EFT reviews 0811.1338, 1105.2919, 1906.12122 (charge dependence, isospin-breaking); 2007.15570 (p-shell charge-dependence, Nolen-type mention); nucl-th/0507033 section 3.5 "Symmetry Energy" (virial EOS, low density); 2207.07246 (cites a symmetry-energy decomposition). NOT held (no hit, comparison side only): Danielewicz-Lee 2009 (one stray mention), Myers-Swiatecki 1966, Jensen-Hansen-Jonson, Nolen-Schiffer 1969 papers, Wigner-energy and surface-symmetry papers. So the a_V/(1+kA^-1/3) form is not backed by a held source; it comes from the 2026-12-05/06 audits' context citations.
#### Candidate asymmetric isospin actors -> corpus slot
| actor | corpus slot | could carry an A- and T-dependent coefficient? |
|---|---|---|
| Coulomb (Z(Z-1), radius law) | corpus coulomb_energy, G3 rank 2; production 22-24 % short A>=17 | yes, T_z^2 part; radius law open (qou-usft) |
| d-u mass difference, EM mass splitting | flavour rank-1 term delta = 2 E0 ln q (NucleusFlavourTerm) | linear in Z only; zero second difference (Milestone 2) |
| CSB/CIB NN forces (CD-Bonn, AV18) | mixed-type edge d (T_mix) = per-crossing relabel C2, model (b) of the nuclear operator dictionary | not yet scored; model (a) vs (b) owner decision |
| rho-omega mixing, pion-mass splitting | none located in corpus | no |
| Pauli blocking / kinetic symmetry energy | Pauli ladder (wired Conditional), spacing 1/A | T^2 term, A-independent c2*A |
| symmetry-energy surface part, np vs nn/pp pairing, Wigner term | surface: no slot; pairing: t1-interface-pairing (Conditional); Wigner SU(4): two-coupling class, no scale | surface is the only one with the right A-shape |
| isospin-dependent 3-body forces | none; Borromean V^3 / chain b3 are three-body but isospin-blind | open |
#### Geometric surface fraction on the corpus FCC shell ordering (derived by counting, no fit)
Probe: handoff/probes/surface_fraction_shape_test.py (float64 sanity, NOT a witness). F(A) = mean contact count /12 of the first A sites of build_fcc_shell_ordering: 0.571, 0.682, 0.739, 0.768 at A = 28, 65, 120, 200 (also 0.803 at 300, 0.821 at 430). 1 - F = k_geom A^(-1/3) with k_geom = 1.30 (1.28-1.36 over A 65-430): so the missing-contact fraction has the literature surface form with a lattice-derived k ~ 1.3. Boundary-site fraction itself is large (0.86 to 0.54) because the FCC shell layers are thin; the contact-weighted fraction is the meaningful one.
Shape test against the missing-curvature target (-25.8,-56.2,-71.2,-69.6 normalised to the heaviest band): target shape 0.37, 0.81, 1.02, 1.0; geometric F shape 0.75, 0.89, 0.96, 1.0 (distance 1.17); 1/(1+1.3 A^(-1/3)) shape 0.86, 0.92, 0.97 (distance 1.51). Decoy null (k log-uniform 0.1-10, 500 draws): distance 5th/50th/95th pct 0.89/1.60/1.90. Geometric is better than 76 % of decoys (fraction at least as bad = 0.76), not significant at 95 %. Best-fit k sits at the edge of the range (10), i.e. the target rises far faster at light A than surface geometry allows. Reading: DERIVED part: the 1/(1+kA^(-1/3)) shape and k ~ 1.3 from contact counting; NOT derived: the volume coefficient (kinetic a_kin = 11.67 vs needed a_V ~ 22, DOS mass factor 4.79/11.67 audit), the light-band target (which is distorted because the base over-captures at A 16-40 and the shell term is excluded), and the q-tetrahedral version (replace counts by q-dimensions of tet/hinge/edge cells; not built). Verdict: surface geometry supplies the right direction and a derived k, but not the size or the light-band steepness; no row wired, no Lean class compiled, nothing Derived.

#### Milestone 7 (19:45Z): anomaly capture table, explicit q-dependence, collapse at special q
#### 1. Isospin-asymmetry anomalies: captured by our model?
| anomaly / actor | status | corpus slot (or none) | note |
|---|---|---|---|
| Coulomb (Z(Z-1), radius law) | PARTLY | corpus Coulomb, G3 rank 2, q-Hankel A<=4, derived p-shell, ball above | 22-24 % short at A>=17 (qou-usft radius law); pair count stays classical |
| d-u mass difference, EM mass splitting | PARTLY | flavour rank-1 term delta = 2 E0 ln q; n-p cell | linear in Z only, zero second difference; n-p EM scale open |
| charge-symmetry / charge-independence breaking NN forces (CD-Bonn, AV18) | NOT captured | mixed-edge relabel C2 (model b) exists in the operator dictionary, unscored | owner decision a vs b |
| rho-omega mixing | NOT captured | none | |
| Nolen-Schiffer anomaly (mirror-energy shortfall) | PARTLY | mirror displacement = Coulomb term; 0.76-0.78 median pred/AME at A>=17 is the same sign of shortfall | not separately modelled |
| symmetry energy (bulk, T^2) | PARTLY | Pauli ladder (Conditional); production has cusp 6x AME, curvature 28 % at median | G2 row missing |
| symmetry energy surface part (A-dependence) | PARTLY | lattice missing-contact fraction 1-F = 1.3 A^(-1/3) (derived count, Milestone 6) | size and light-A steepness not derived |
| Wigner energy / SU(4) supermultiplet | PARTLY | two-coupling class compiled, no instance; scale not derived | |
| isospin-dependent three-body forces, Pauli blocking | NOT captured / ladder | Borromean chain b3 is isospin-blind; ladder covers blocking at one-body level | |
| np pairing vs nn/pp (odd-even) | PARTLY | t1-interface-pairing Conditional (0.64 MeV staggering, 42-75 % of AME, no A-fall) | |
#### 2. Are eigenvalues and weights explicitly q-dependent? Yes, all of them
- Casimir on spin T: C(T) = (q^(2T+1) + q^-(2T+1))/(q - q^-1)^2 (checked numerically n = 2..5, 6e-14).
- Flavour weight: K = q^H with eigenvalue q^(2 T_z) on the T_z weight space; ln K = 2 T_z ln q.
- Gibbs weights on V = C^2: p+ = q/[2] = (1+o)/2, p- = q^-1/[2] = (1-o)/2, o = tanh(ln q), p+/p- = q^2; Markov weight z_D = q p+ = q^3/(q^2+1).
- q-dimension [2T+1]_q = (q^(2T+1) - q^-(2T+1))/(q - q^-1), q-Casimir product [T][T+1].
- Expansion about q = 1 (h = ln q): C(T) = 1/(2h^2) + T(T+1) + 1/4 + (h^2/12)*((2T+1)^4 ...)/... : the T-dependence is T(T+1) plus a q-dependent T-independent constant 1/(2h^2)+1/4 and quartic corrections of relative size ((2T+1)h)^2/12. The correction reaches 10 % at (2T+1)h about 1.1, i.e. T about 4.8 at q0 (matches the earlier T ln q about 0.5).
#### 3. Special q: where weights and eigenvalues coincide or split
- q = 1 (h = 0): Casimir has a double pole 1/(2h^2) (a T-independent constant), T-dependence reduces to classical T(T+1); weights p+ = p- = 1/2, K = 1 (all weights collapse onto one, weight multiplicity splitting disappears), Hecke algebra becomes C[S_n] (semisimple for all n).
- q^2 = -1 (q = +-i): [2]_q = 0, z_D and p+ have poles (Gibbs trace Z = [2] = 0), Markov weights y_lambda blow up: non-semisimple, Temperley-Lieb at delta = 0.
- Roots of unity q = e^(i pi/l): [l]_q = 0, H_n(q) non-semisimple for n >= l, tensor products truncate at T <= (l-2)/2 (fusion / RT quotient); Casimir values coincide for 2T+1 and 2l-(2T+1) (linkage / affine Weyl reflection), so blocks T and l-1-T share a Casimir: weights and eigenvalues collapse in pairs.
- Real q > 1: no [k]_q vanishes, H_n(q) is semisimple for every n, no collapse; q-Casimir eigenvalues strictly increase in T (no coincidences), which is why it grows exponentially instead of truncating.
- Real-q special values in the corpus: q^2 - 2q - 1 = 0 at q = 1 + sqrt2 = 2.414 (zero of the Q_beta base factor), and z_D = q^3/(q^2+1) has no real pole.
Scored points: q0 proton pin 1.1099785827513808, muon pin 1.1099785956, decay-sector q* about 1.371 (conditional on H1). All are real and > 1, so none sits on a root of unity or a pole. The nearest special point is q = 1 at distance 0.11 (h = 0.104): the classical limit is close, which is why T(T+1) with a small q-correction is a good low-T approximation and why the collapse parameter is (2T+1)h, not q-1 itself. Not tested: a phase-q point (|q|=1), which would need a different evaluation than the proton pin.

#### Milestone 8 (bean written): durable work item
Bean qou-8d6i (GAP: missing isospin symmetry term in binding, full status, tests and leads), pushed to cat/cat-harness/beans at def851fc7. https://github.com/litlfred/qou/blob/def851fc7e93/beans/defs/qou-8d6i--gap-missing-isospin-symmetry-term-in-binding-full.md
Level-growth / spectrum-dual question still queued. Handover bean "8G": not identified in the beans mount; linked from here and cited qou-cohd as swarm handoff.

#### Milestone 9: level-growth and spectrum-dual test (user 19:03Z)
Probe handoff/probes/level_growth_dual_test.py; details in bean qou-8d6i section 3a. Result: c2*A linear in fold level L (about 13.5 L, free scale) is the best shape (dist 0.66, better than 89 % of 2000 power-law decoys, decoy 5th pct 0.59), not significant; L^2, saturating, surface-per-level, dual A/L^2 and 1/L all weaker, the decreasing dual worst. No dual-spectrum contribution seen. Not done: per-chain fit, q-dimension level degeneracy, bar-involution Hilbert-series dual, F1 variant. Scope a, nothing wired.

#### Milestone 10: what a fold level is, and the level recursion
Bean qou-8d6i sections 3b, 3c. Level = completed taxicab layer (closures 4,16,40,80,140 = 4*C(n+2,3)); NOT tracked in production (radial ordering; layer key d2_4 is a discarded local in build_fcc_shell_ordering). Level recursion (smoothed Pauli ladder over layers, probe level_recursion_test.py): A^(1/3) rise emerges from eps_n = n with A-independent hbar-omega (dist 0.70, better than 86 % of decoys, not significant, needs 11-18 MeV); radius law hbar-omega ~ A^(-1/3) kills the growth. Lean class outlined, not wired.

#### Milestone 11: what could supply the 11-18 MeV layer spacing
Bean qou-8d6i section 3d, probe spacing_candidates_test.py. 16 candidates fed as fixed spacing, no free scale, decoy null (5th pct 0.87). a_kin 11.67 dist 0.93 (Reading, not the same object); E0 4.19, DOS 4.79 too small 2.5-3x; flavour step 0.87 and Wigner 0.019 far too small; radius law falls with A; E0*[3]_q = 12.74 closest natural (0.83, not significant after look-elsewhere); 3E0, 4E0, m_pi/10, Delta-N/20 are post-hoc controls. Real fix needs a derived layer spacing (next-neighbour hopping in the cochain Laplacian). Scope a.

#### Milestone 12: quantum pressure and the Fermi gas
Bean qou-8d6i section 3e, probe quantum_pressure_surface_test.py. Fermi degeneracy (bulk a_kin) vs Bohm gradient (surface; q-shift -q*hbar_q^2 = 0.0109 cancels). The recursion and the Fermi gas are one ladder: hbar-omega ~ A^(-1/3) gives flat c2A (a_kin about 17.5 needed, 11.67 is 0.67 of it); the A^(1/3) rise needs fixed hbar-omega = density rising with A, no saturation, not wired. Bulk+surface with natural a_V, k reaches only decoy median (dist 1.57); surface form too slow (1.2x vs target 2.7x). Scope a.

#### Milestone 13 — per-fold quantum pressure
Per-fold discrete pressure step 12-2n_k sums to the cut = 12A-2E_contacts = the contact budget already in production. Species-resolved piece has negative T^2 coefficient (wrong sign). q-ILP weight q^-2=0.8117 gives c2*A ~ 3 MeV vs 26-71 needed. Not the missing piece. Bean qou-8d6i §3f. Probe: probes/fold_quantum_pressure_test.py.

#### Milestone 14 — Lean + exposition (PR 12567, commit f08d16d42)
QOU/Nuclear/FoldLevelLadder.lean, sorry-free, lean-direct exit 0: foldClosure 3*C(n)=2n(n+1)(n+2); second differences (affine, quadratic, Casimir); flavour log-linearity; q-Casimir bar/linkage; closure*spacing = (2/3)(n+2)*omega under classes UniformLayerSpacing / FermiGasSpacing (no instance). Exposition: prop:fold-level-ladder-scaling, rem:fold-level-ladder-how-it-fits, intro paragraph in conditional-hypotheses-intro. KG check PASS. Unproved: that omega(A) follows the radius law (Conditional class), and any link to the 11-18 MeV spacing.

#### Milestone 15 — spacing vs radius law probe (handed to sibling thread "Conjecture layer spacing and radius law")
Probe: computations/probes/spacing_vs_radius_law/ (spacing_radius_law_probe.py, shape_vs_scale_diagnostic.py, result.json, shape_vs_scale.json). Scope (a), nothing wired, float64 not used for results. Uses the Lean law d(A)=(2/3)(n+2)omega/A, 3A=2n(n+1)(n+2); radius law <=> omega_R=4 eps_F/(n+2), reproduces production d=8 eps_F/(3A) exactly. eps_F=35.02 MeV.
Median composite Q_beta- error (production radius row 69.2 %, binding median 9.44 %): fixed omega matched at A=16/40/80 -> 205/141/95 % (worse); omega=E0[3]_q=12.74 MeV -> 53.0 % (binding 7.81 %, decoy percentile 21 / 5.5; selection hazard, scale not derived); crossover max(omega_R, omega_ref) no gain. Decoy null (400 draws of d_R (A/40)^p) puts the radius row at the 46th percentile.
Diagnostic (a scan, not wired): with scale freed, radius best 47.5 % at 0.7x, fixed40 48.0 % at 0.5x, other shapes 49-65 %. So SHAPE (radius vs fixed) does not separate; the SCALE of d does (about 0.5-0.7 of the Fermi spacing). Same message as a_kin moving results. Bug found and fixed in my probe: score cache keyed by id() of garbage-collected lambdas gave stale decoys; first numbers were discarded.
Open for the sibling: derive the scale (a_kin 8.025 vs 11.673 unresolved), Lean conjecture classes for the variants, Conditional wiring only if a derived scale lands.

#### Milestone 16 — term table written; strategy-file Steps 1-3; Lean content identities; Conditional coordination column
- TERM TABLE: docs/audits/2026-12-06-binding-term-origins.md (12 rows, statuses from code docstrings, not re-derived). Single-missing-scaling-factor test with decoy null: STILL NOT DONE.
- D0 (user upload strategy file, Step 1), probes/symmetry_strategy_d0/d0_probe.py: all 12 chains with A 16-40 straddle N=Z; none of the 16-40 band is one-sided. Missing c2*A with one-sided points only: 56.6/63.7/70.6/69.6 (spread max/min 1.25) vs all points 25.8/56.2/71.2/69.6 (2.76). So much of the A-shape was cusp leakage into the quadratic fit. Model |Tz| cusp is not 1/A: log-log slope -0.39 vs AME -1.11 (model cusp 3-10x AME in 17-75).
- Coordination factor: F_harm and F_arith both fit the flat one-sided profile only as well as a generic Pade shape (F_harm spread 1.077 = 28th percentile of decoy Pade shapes). Not discriminating.
- Ladder spacing x F_harm / F_arith as Conditional columns: composite Q median 69.2 -> 48.1 / 45.4 %, binding median 9.44 -> 8.02 / 8.25 %; decoy factors of the same family reach 42.8-77.4 % (F_harm at 34th, F_arith at 24th percentile). Improvement is the scale reduction, not evidence for coordination. Wired as additive block coordination_conditional in pauli-ladder-conditional.witness.json (existing numbers unchanged).
- Lean: QOU/Nuclear/SymmetryContentIdentities.lean (sorry-free, lean-direct exit 0): contentSum_swap (transpose negates content), twoRow_content, fourRow_content, sq_sum_le_weighted, weighted_equality, class CoordinationStiffnessReading (no instance).
- NOT proved, and the strategy file flags it itself: the 1/A normalisation of the Hecke full-twist (its Critique 1 is "fatal unless resolved"). I did not state it as a theorem.

#### Milestone 17 (2026-12-06 ~22:00Z): Round 4 strategy file executed (all Conditional)
- a_kin: 8.0224 MeV = sphere r0 = R0_FM (lambda_pi) vs 11.6732 = FCC r0 = 0.829 R0_FM; exact ratio c^2 = 0.687248, not 11/16 (3.7e-4 off). Density choice, not a bug. Flag: Coulomb uses the sphere radius, ladder uses FCC.
- P1 L_rob test (120 one-sided chains, 400 decoys): no candidate passes; scatter 28 % dominates. Y1 = Y0 - 4 a_kin has 17 negative chains, the one "pass" (extensive A) is not trusted.
- Single factor per term (probes/single_factor_term_test): only tet (f 1.375) and Coulomb (f 0.85) beat the within-A shuffled decoy on both scores; dB median stays 3.8-4.0 MeV. f is a fit location.
- D0-b: b0 positive in 110/120, slope vs A +0.43 (not -0.39). D0-c: ee/oo means within ~10 % of odd-A profile, ee/oo split up to 30 % (pairing).
- Lean: ExtensivePairWeight class (no instance) + two conditional theorems, exit 0.
- Record: docs/audits/2026-12-06-binding-term-origins.md, Round 4 section.

#### Milestone 18 (2026-12-06, late): PR 12567 merge blockers cleared
- FoldLevelLadder.lean and SymmetryContentIdentities.lean restated division-free (unit-based flavourWeight; ExtensivePairWeight A*alpha(A)=c). Strangler ratchet clean vs c602a4d5b8, no rebaseline. lean-direct exit 0 on both.
- Six probes: Cardano closed form instead of findroot, set_compute_dps, strict mpf json default. Results unchanged.
- Precision gates: none of my files NEW. Remaining reds are other threads' probes (neutron_*, vertex_average_strong_em, gibbs_two_leg_gap_survey, yd_star_triangle, weyl_surface_size). Merge thread told.
- U(1)/Bring-SU(2) thread answered: no table row carries a one-sided (1+o)^-2; it is a neutron-Q vertex normalisation, doublet chart-neutral.

<!-- file:section-doppler-folding.md -->
#### Section: Doppler / folding / heat dispersion (thread "Trace Doppler factor through folding and heat dispersion", session 0151ZZJxm9)
Updated 2026-12-06. Scope (a) throughout, Conditional, nothing Derived. Probes in qou `computations/probes/doppler_fold/` (findings.md has the full log).

#### Goal
Say where a Doppler step enters the folding / q-Bessel / q-Jacobi heat-dispersion picture, whether anything tracks spectral evolution through folds, and whether folding is a dilation.

#### Done
- Doppler is the exponential homomorphism: (1+o)/(1-o)=q^2, o=tanh(ln q). Any base satisfies velocity addition, so it is group law, not spectral evidence.
- Tracker built: Hecke Jucys-Murphy branching flow (exact Fractions, seminormal rep). Adding a box shifts the content Casimir by q^(2c) of that box. H0 exact (34 cases); H1 (constant q^2 step per fold) holds on only 490/1916 cases (25.6%); H3 q-Casimir rates [k][k+1] have non-constant ratio; H4 Hahn-Exton coefficient ratio constant only for a=-q. Decoys fail. Lean: `QOU/Probes/DopplerBranching.lean` (PR 12553 merged, CommRing + units, axioms propext/Quot.sound, ratchets clean).
- Literature: Arhancet 2610.00649 (E_r(2) plane Casimir, contraction of compact Podles Casimir, dilation covariance C T = tau T C, tau=r^2), Ahmedov-Duru, Koelink-Graf added as bib entries with ACCESS notes only. Contraction test C1-C3 exact: C T = tau T C holds exactly on the infinite lattice (decoys fail, finite truncation fails); compact ratios not constant.
- Is folding a dilation? NO (PR 12572, issue 12570, open, not merged by me).
  - Fold map: a fold is a letter sigma_s^(+-1) of the folding word (word `[(0,1),(1,-1)]*3+[(3,1),(4,-1),(3,1),(4,-1),(4,1),(5,-1)]` on H_9 irreps (8,1), (7,2), (3,3,3), q=11/10). Each fold shifts JM elements by one index; eigenvalue ratio q^(2 Delta c): q^2 on 76.6% / 58.8% / 25.0% of the space, q^-2 on 1.6% / 3.2% / 25.0%.
  - No X with X L_j = t L_j X (t != 1) exists on these irreps; fold operator has det 1. Random-operator decoy fails.
  - Lean `QOU/Probes/FoldDilation.lean`: `dilation_obstruction`: X*C = tau*(C*X) and IsUnit(det X * det C) over a CommRing imply tau^n = 1 (root-of-unity bound). So no finite invertible fold operator is a nontrivial dilation. axioms propext/Classical.choice/Quot.sound; lean-direct exit 0; strangler ratchet clean on all 9, no rebaseline.
- Contrast: the E_r(2) dilation is genuine but only on the infinite lattice, where determinants do not exist.

#### Open leads
- Hecke -> E_r(2) contraction map sending sigma_s to the shift T: none known, untested. Only route to a true q^2 step per fold.
- Lepton six-fold test after PR 12499 (LeptonSixFolds) merges; `betaFinalFold` 12 folds on 9 strands.
- Koelink Duke 1994 full text not held; assumption q=1/r in the Podles identification is unverified.
- Caution: an earlier "quadratic q^(k(k-1)/2) twist" explanation was never verified; do not cite it.

#### Standing rules used
Literature first, preregister before run, exact Fractions only, decoy null, Conditional never Derived, Lean class before wiring, strangler ratchet before pushing Lean, issue + PR, assignee litlfred, never rebaseline, subscribe to PR activity.

#### Next
Wait for PR 12572 review/merge; update this file and the qou-cohd bean section on any change.

<!-- file:section-doublet-rank.md -->
#### Section: weak doublet rank (thread "Prove weak doublet rank")

#### Goal
Can weak doublet V rank 2 (axiom 5, Lambda^2 V = 1) be derived rather than assumed. Owner ruled: axioms hold nothing internal; flatness is downstream.

#### PRs / issues
- PR litlfred/qou#12550 MERGED 2026-12-06 19:18Z (branch claude/project-thread-atf56z; restart from main for follow-ups), issue #12549 (scope a), issue #12554 (open: is (N) a restriction on the fibre functor or does it follow from the aether?).

#### Done (last 24-48h)
- 5a categorical: self-dual V + two channels + Hecke + braid => Temperley-Lieb, |dim V| = q+1/q. Rank 2 == convention D, and D follows from 5a alone (not from (N)).
- 5b / (N) rank-naturality (q-free): s+r=n^2, s-r=n => n=2, dim g=3. n=3 and n=4 fibre models exist and violate (N). Hypothesis only, never Derived.
- Lean (sorry-free, QOU/BraidsAndKnots): WeakDoubletTLBraid, WeakDoubletFlatRank, WeakDoubletRankNaturality (class RankNaturality + n=2), WeakDoubletChannelRankConstant (generic propagation), WeakDoubletRankPolynomial (finite-valued polynomial over infinite domain is constant; no reals/topology). Analytic IVT version kept as audit attachment (adds 3 strangler crossings; user said allowed, tracked, not yet put in tree).
- Wired Conditional on conj:fibre-rank-naturality: volume-from-rigidity, su2-emergence, su2-emergence-volume-determinant, genus chain step 1, three Euler characteristics, torus-ns-regular.
- Process explanation: ranks are integers, so constant along a connected family; bifurcation only at poles q^2=-1 (eigenvalues q and -1/q collide), absent on real q>0.
- Audit: docs/audits/2026-12-06-axioms-3-5-reformulation-and-downstream.md. Memory: /channel_private/weak-doublet-rank-derivation.md.

#### Open leads
- Why V is self-dual with two channels (self-duality derivation) - NEXT.
- Does (N) follow from the aether construction (#12554)?
- Lean: projector idempotence and pole at q^2=-1 (drafted /tmp, compiles; not in repo).
- Strangler diff did not finish in container; run scripts/strangler-ratchet-diff.py on PR head.
- z3 scoring awaits neutron-mass thread; Gibbs-gap thread told about pivotal spectrum.
- User notes queued: subplanck splittings in particle interaction need chiral/q-weighted asymmetry weight; "IOP" meant ILP (tie to q-ILP/Gibbs).
- Literature not held: Wenzl, Ocneanu; Drinfeld-Jimbo, Kazhdan-Lusztig cited from memory.

#### Next
1. Self-duality derivation. 2. Projector/pole Lean file. 3. Strangler check. 4. Remaining n=2-only rows.

<!-- file:section-e0-energy-scale.md -->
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

<!-- file:section-fgl-hyperbolic-thread.md -->
#### Section: quantum tanh/sinh/cosh and formal group laws thread
Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuSEbRJG3x8asEcZ3YPNwoB5 (Dec 6, 2026)

#### Done (last 24-48h), all Conditional, nothing Derived or wired, no measured values
- PR 12505 merged: audit docs/audits/2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md; one torus G_m under q, hbar, o, (cosh,sinh); def:hyperbolic-coordinate-o + notation row; T1-T3 probes; higher-dim FGL probes T5-T8 (negatives recorded); invariants audit; order-12 ideals/duals audit; conj:hilbert-series-vertex-weight (Lean class, no instance); q-replacement preregistration (null set N=12 fixed with neutron thread).
- PR 12551 merged (issue 12544): Markov-tower derivation of H_q premises: convention D = N=2 quantum trace, y_(n)=[n+1]/[2]^n, 1/H_q = sum_{k<=2} y_(1^k) h^k at h=z-zb. Derived: K-weights, mode count 2. Reduces to named premises: per-level factor (T+F), reciprocal reading (Recip).
- PR 12561 merged (issue 12559): literature (8 sources) + attempt on T+F and Recip: constant per-level ratio refuted in Lean; Recip is exact identity Y(s)E(-s)=1, selection reduces to T.
#### Open questions
- Why a vertex weight is a graded character sum (unexplained). H_q is not a function of o, not a G_m character, no braid move acts on it. Recommend: leave labelled conjecture.
- Null set: neutron 12 + unscanned decoys (17-18 if all scanned). Do not scan without fixing N first.
#### Next
Ingest user uploads (Ravenel Green Book, Honda 1970, Bloom-Heyer 1995, Lidl-Mullen-Turnwald) when provided.
#### Branches
claude/project-thread-huv7vs (merged), claude/hq-grand-canonical-2026-12-06 (merged), claude/hq-tf-recip-2026-12-06 (PR 12561).

<!-- file:section-gamma-strangler.md -->
#### Gamma strangler (GammaMultiplication, GammaStandardRelations, Carlson) — thread cmsg_011bkBLBMGfXd4kzKFRJBWKu2do86hWMW9nnWCK7j1GqeH
Last 24-48h: PRs 12468 (Core/GammaMultiplicationAlgebra), 12469 (Core/GammaStandardAlgebra + GammaStandardRelations on Core lemmas), 12501 (Core/GammaEulerSequenceReindex) all merged. Notes: /mnt/project-files/strangler-umbrella/carlson-scoping-2026-12-06.md and gamma-cut-use-for-multiplication-2026-12-06.md.
Debt (honest): GammaMultiplication 11, GammaStandardRelations 10, CarlsonTheorem 24, CarlsonReduction 10, all unchanged; groundwork only.
Parked by owner: Carlson (revisit after Core/GammaCut and Li2 cuts; sources missing: Carlson 1914/1916, Boas ch.9, Titchmarsh 5.81, Hasse 1930).
Next: (1) Wallis/Stirling constant cut for (2pi)^((n-1)/2)*sqrt n (does not exist yet); (2) restate Gauss multiplication over Core/GammaLocatedCut; (3) reflection over SinPiCut/LogSinCut (now on main) for GammaStandardRelations. Run strangler-ratchet-diff before each push.
Open questions: none for the owner right now.

#### Open leads and the continuation domains (exp, log, zeta, adeles)
Scope note: this thread did NOT work on the adelic functional equation, exp/log or zeta continuation itself; those sit with the Hasse/p-adic thread and the Borromean thread. What I can state, from reading main on 2026-12-06:
- zeta continuation: Zeta/HasseConvergence + Zeta/ContinuationBoundary (analysis enters through five named inputs H1-H5: strip bound, holomorphic limits, identity principle, Dirichlet region, Mathlib continuation) and Zeta/IntegerFunctionalEquation (zeta at 2m and trivial zeros from the q-involution).
- exp: Zeta/ArchimedeanExpCut (exp as a located divided-power cut, step T2) over Core/BracketCut.
- log and sin: logSinCut and SinPiCut (PRs 12475, 12476) are on main; Gamma: Core/GammaLocatedCut (PR 12459) gives log Gamma(y+m) as a cut with rate 1/(n+1).
- adeles: only BringsSurface/AdelicSubstrate and Core/AdelicMassPlaces exist; I found no Lean file normalising the functional equation on the adeles. Not started in this thread.
Open leads from here: (a) Wallis/Stirling constant cut (missing, needed for Gauss multiplication on cuts); (b) Gamma reflection over SinPiCut/LogSinCut; (c) Carlson's theorem (parked) is what would make the zeta continuation domain argument cut-form; (d) the Gamma factor of the completed zeta (pi^(-s/2) Gamma(s/2) zeta(s)) is the natural bridge between the Gamma work and the adelic functional equation, via reflection and multiplication.

<!-- file:section-gibbs-gap-survey.md -->
#### Gibbs-state gap survey (thread: Apply Gibbs-state result to open gaps)
Updated 2026-12-06 ~19:20Z. PR litlfred/qou#12546 MERGED 19:18Z. Issue #12545. Follow-up work needs a new branch/PR.
Files: docs/audits/2026-12-06-gibbs-state-two-leg-gap-survey.md; computations/probes/gibbs_two_leg_gap_survey/ and one_handed_vertex_amplitude/ (prereg first); Lean QOU/Core/EdgeEvaluationState.lean and OneHandedVertexRate.lean (no instances, lean-direct exit 0). Memory: /channel_private/gibbs-two-leg-gap-survey.md.

**Done (last 24h)**
- Gibbs state is the Markov-forced pivotal weight: Lean `markov_weight_ratio` (partial trace scalar iff a = q^2 b), `uniform_not_markov` (uniform needs q^2 = 1). Neshveyev-Tuset: Woronowicz character f_1 = K^-2rho, so Gibbs = rho_V/dim_q V.
- z_D is the Gibbs mean of the braid exactly (Lean `gibbsMean_eq_zD`). Exponent 2 comes from legs (End(V) = V x V*), base from d.
- One-handed rate factor (1+o)^-2 stacked on tau_n gives +21.9 % (predicted fail); rate and Q readings are one correction via Q^5. KMS ratio q^2 per vertex proved algebraically.
- Ratchet crossings fixed (clean on 9 ratchets).
- Read: Carey-Rennie-Tong, de Boer-Goeree (markov.pdf), Kaad-Senior, Neshveyev-Tuset. Not read: Connes-Takesaki, Connes 1973, Van Daele, Maes-Van Daele, Soltan. Ocneanu not held. Web pass not done.

**Open**
- Why a lone edge uses the Gibbs state but a shared edge uses 1/2 (edge-share jump).
- Exponent 2 as a leg count; N-table links.
- Nothing wired beyond existing Conditional row (OneSidedVertexNormalised).

**Next**
- Read Connes-Takesaki; try the pair route q^4 = (q^2)^2 for the exponent; web literature pass.

<!-- file:section-gibbs-vertex-state.md -->
#### Gibbs weight as vertex state (thread: Model the Gibbs weight as a measurement map)

Thread link: #cmsg_011bkBLBMGfXd4kzKFRJBWKuMextVtSyjjDxTNqTE5MfMR
Branch: claude/project-thread-rgqbpv (head 10ceba6ec). PR litlfred/qou#12543, issue #12542. Status: open, CI clean, Conditional only.

Done (last 24h):
- Preregistered exact probe (decoys uniform, K^2, K^-1, diag(2,1)): Gibbs weight is forced by KMS on End(V) and by the Markov property; z_D = q p+. Haar spin-1/2 weights equal Gibbs at inverse parameter.
- Lean (sorry-free, lean-direct): QOU/Nuclear/GibbsVertexState.lean: kms_forces_gibbs, haar_eq_gibbs, markov scalar lemmas, class VertexOnExtremalLegs, TwoDoubletLegs, SymmetricBlockVertex, FlatDoubletPremise (forces n=2).
- Result: exponent 2 = number of extremal legs; charged vertex => extremal; neutral weight-0 vertex gives 1/(1-o^2); q-antisymmetric block reading gives -0.178 % (not a hit, 10 candidates, not wired).
- Paper: conj:gibbs-vertex-state, def:gibbs-weight, def:vertex-factor, key-results item 7. Audit docs/audits/2026-12-06-gibbs-state-as-vertex-state.md (addenda 1-4). KG check passes.
- Sibling result (PR 12550): rank 2 not forced by axiom 5; flat classical limit needed (carried as FlatDoubletPremise).

Open: D1 (sign of weight / why charged for beta-minus), D3 (why scored value is the uniform-state value), Markov vs fused vertex, EM vertex, second scored process (beta-plus/capture, double beta N=4), Kaad-Senior twist normalisation, full KMS uniqueness on SU_q(2) (needs Woronowicz 1987, Klimyk-Schmuedgen, Neshveyev-Tuset uploads), run-validate blocked by unrelated references.bib drift.
Next: D1 preregistered test using the sign-flip discriminator, once the user/coordinator confirms.

<!-- file:section-hasse-padic-strangler.md -->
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

<!-- file:section-ingest-17.md -->
#### Section: "Ingest 17 more uploaded papers" (literature light-ingest)

Thread: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuVP7AvUNSLUqszTmdVQ32eA
Updated: 2026-12-06 ~18:55Z

#### What this thread does
Light-ingests uploaded PDFs under the owner rule of 2026-12-04 ("Light ingest unless a particular result then snapshot"): a `folio/references/<id>.json` entry with an ACCESS line in the note, no full text or PDF in public qou, a snapshot only when a derivation cites one result. Then routes each paper to the owning thread.

#### State
- PR https://github.com/litlfred/qou/pull/12541, issue https://github.com/litlfred/qou/issues/12540, branch `claude/project-thread-w4zyi9`.
- Audit doc (on that branch): `docs/audits/2026-12-06-uploads-16-files-light-ingest.md`, with two addenda.
- Entries added so far (21; later additions: lattimer-prakash2000, bulgac-shaginyan1999, danielewicz-lee2009, myers-swiatecki1967average, myers-swiatecki1979neutron-skin, meinrenken-cubic-dirac-infinite, shi2023many-particle; earlier 14): barry-rodejohann2011, barry-rodejohann-zhang2011, rodejohann2011review, ram-calibrated1998, koelink-van-pruijssen-roman2012, koelink1996qkrawtchouk, kauffman-lomonaco-tqit, bazhanov-mangazeev-sergeev2008fv, wu1982potts, koelink-swarttouw1994graf, tunnell1983, greenberg1983, masser-wustholz1983, wustholz1983.
- Already held, no change: 0801.0129, 9511223, 0503040, 9402242, 1101.5525, 9407214, 6j (turaev-viro1992), 1208.2521, jones1983.
- Related ingests by siblings: PR 12538 (33-file ingest), PR 12558.

#### For the user to upload or re-attach
- `0704.1503v2` never arrived.
- From the PR 12538 list, still missing: Lentner 1406.0865, 2005.08342, 2304.00850, 1801.00321, 0911.4494; Hasse, Sondow, Carlson, Ravenel, Honda; Okounkov-Vershik, Koelink, Ram (variants); manual: Radford 1994, Hasse 1930, Titchmarsh, Carlson 1916.

#### Open leads and caveats
- `references.bib` is already out of date on this branch (drift at line 2382, with and without my entries). Needs a regeneration PR; not done here.
- Journal fields from memory, not checked against a publisher (Crossref and arXiv are blocked in the container), are marked UNVERIFIED in each entry note.
- Wu Potts and the Inventiones 1983 volume (PPN356556735_0072) are image-only scans; the volume is not committed (Goettingen terms).
- Inventiones volume number (72) is inferred; start pages only from the index.
- Routing: Koide/Rodejohann to electron mass origin (qou-2k68, PR 11298); Hecke seminormal / q-Askey / q-Bessel to the PR 11039 dispersion audit and exact-forms (qou-sdx0); Bazhanov, Potts, Y-Delta to the edge-share and Y-Delta threads; Tunnell/Greenberg to colour-cubic notes; Masser-Wustholz/Wustholz to the Carlson ingest. None closes a gap.

#### Update 2026-12-06 ~19:40Z
- Ten more PDFs ingested (addendum 3). Already held: aa53_1, qbarsurq, Weizsaecker_Kernmassen. The "Quantum Theory of Many Particle Systems" file is Junren Shi's 2023 lecture notes, NOT Fetter-Walecka.
- Term-origin thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuAg2ZdJs8DMjZzfB5ndwCSp) told which are held.
- Open question to the user: "See if holding is a dilation" is ambiguous (which "holding"?); not acted on.

<!-- file:section-lean-verify-queue.md -->
#### Section: Lean verify queue (verifier thread)

Thread: "Verify Lean paydown PRs on main" (this thread, the Lean verification and root-sweep worker). Updated 2026-12-06 ~18:40Z.

#### What this thread does
Read-only verification of PRs for the merge steward (session_0151ZZJzRgfNBJVZ4sUnVPtr): lean-direct on every touched module, `#print axioms` over all declarations (expect only propext, Classical.choice, Quot.sound), sorry grep, KG JSON-LD check, strangler ratchet (9). Verdicts go to the steward by send_message and to this thread, always with the exact head sha. Never edits baselines.

#### How to rerun (scripts live in /tmp of the container; recreate if lost)
- /tmp/ver.sh PR: fetches pull/PR/head, merges onto origin/main in /home/user/qou, runs scripts/lean-direct-cone.sh -k -j4 on touched modules, axioms via /tmp/ax/ax.lean (CollectAxioms over one module per run), `scripts/kg-update-check.sh --check`, `python3 scripts/strangler-ratchet-diff.py --base origin/main`. PRs with no .lean files: KG and ratchet only (an empty module list makes the cone script build everything).
- Run chains with `setsid nohup ... &`; worker restarts kill plain background jobs.
- Cache gaps: a missing Mathlib olean shows as a false cone error. Build it with /tmp/mb.py (recursive builder, run from .lake/packages/mathlib after sourcing scripts/lean-direct-env.sh).
- Probes need python-flint, mpmath, sympy (see PR 12548, merged).

#### Verified PASS (head sha, main at the time)
12348 d9f3b3be8; 12387 3ca95a6eb; 12401 80096006a (old head; steward asks re-verify at 25c586719c0d); 12476 4c00a6518; 12475 2a3613303; 12509 a9bab743f (no Lean); 12534 496babb19; 12515 b7d1a7fa5; 12501 1030f6700; 12524 91d76dc9e; 12551 7415dcad3 (Lean + KG; steward's ratchet clean).

#### Verified FAIL (reported to owner via steward)
12419 31addeac2: base-ring in EMInsertionNeutronMass.lean. 12553 0f9825fbf: base-ring in Probes/DopplerBranching.lean. 12550 75f031107: Lean/KG fine so far, ratchet nonexact-compute in probes/rank_two_derivation/probe.py. 12527 58725b788 (old head): probe ratchet; re-verify at new head if asked.

#### In progress / queued
12543 10ceba6ec (GibbsVertexState 48 decls standard axioms; KG/ratchet pending), 12546 at 1b71eddc5, 12500, 12499, 12464 at fe2b3cea0, 12507 2c1bfc8e19, 12401 at 25c586719c0d, 12456 consumer check, 12328 (large stale cone, run with long wait).

#### Root `import QOU` sweep (user-approved: build now, then daily)
Not yet completed: `python3 -u scripts/lean-library-sweep.py --package QOU --all --only-exact QOU --jobs 2 --shadow /tmp/qou-shadow`, about 4 h, needs the lake-cache/qou-v4-24-0 restore plus gap-oleans addon. Earlier partial run showed 8 candidate REDs, suspected spurious (stale deps): BraidKnotOctonion/ClambdaColumn:31, MarkovTraceInstance:110, SYTEnumerationFintype:770, DepthOneHookClassification:652, JucysMurphyOV:381, SchurPrincipalBetaForm:142, SkewSYTBranchingBijection:348, HeckeTemperleyLie/SpechtRegularMultiplicity:38. Needs a clean rerun from fresh origin/main, adjudication, report to coordinator and steward, then a daily post-merge trigger. Duplicate Gaussian-sum decl was fixed by 12404.

#### Known traps
Ratchet crossings recur in probes (findroot, mp.dps assignment, float literal) and in new Core files (`[Field R]`, `field_simp`). Fix pattern: bisection, set_compute_dps, `[CommRing R]` with explicit nonzero hypotheses.

<!-- file:section-memory-migration.md -->
#### Section: memory migration (thread "Move project memory into knowledge graph")
Updated 2026-12-06 19:40Z. Issue litlfred/qou#12571. Branch claude/project-thread-o7o0fi.
- Goal: no chat-app project memory; knowledge lives in KG, beans, repo MEMORY.md.
- Root cause: the repo rule (owner-rulings 2026-11-21/27, qou AGENTS.md) is only read by sessions inside a qou checkout; the coordinator is not, and its built-in instructions say to use project memory. cat-harness req:agent-workflow has no statement for it. Full text: docs/coordination/project-memory-migration/ROOT-CAUSE.md.
- Done: 181 topics + index copied verbatim (originals kept); root MEMORY.md; AGENTS.md pointer; rulings rows; checker scripts/check-no-project-memory.py; project-instructions.txt for Project settings.
- Pending: PR; cat-harness PR (statement no-project-memory) needs repo access; owner pastes project-instructions.txt.
- PR 12573 opened 19:45Z.
- cat-harness PR 1493 (issue 1492) opened 19:55Z: statement no-project-memory + 3 skill pointers. Not gate-run.
- qou PR 12573 MERGED 19:53Z. cat-harness 1493 pending.
- cat-harness PR 1493 MERGED 20:06Z. Remaining: owner pastes project-instructions.txt into Project settings; qou swarm-sibling-launch line follow-up.

<!-- file:section-neutron-mass-thread.md -->
#### Neutron mass offset thread ("Take apart neutron mass discrepancy")

Thread link: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu8BXTk5RqMVRVn99KFuu6mF
Updated: 2026-12-06 18:57Z. Branch: claude/project-thread-ef6fbn. Issue: litlfred/qou#12418. Memory note: /channel_private/neutron-mass-offset-decomposition.md.

#### Last 24 to 48 hours
- The whole +176.7 ppm (+0.166 MeV) m_n offset is the scored Q_beta excess (0.948344 vs 0.782333 MeV; needed multiplier F_req 0.824947). Audit: docs/audits/2026-12-06-neutron-mass-offset-decomposition.md (PR 12419, merged).
- Negative tests (scope a): q-step in E0, gyrator/RLC, derived and literature EM insertion, pin move (q* = 1.371).
- Owner ruled lumped Q. One-sided weak vertex factor (1+o)^-2, o = tanh(ln q), wired as a Conditional comparison column (Lean classes OneSidedVertexNormalised, TwoVertexOneSided, ComposedRapidityVertex, QuantumHilbertVertex; QOU/Nuclear/OneSidedVertexNormalisation.lean). m_n -4.5 ppm. Backups: composed 1/(1+o(+)o), H_q, (1-o)^2, 1/(1+2o).
- Exponent 2: rapidity identities proved in Lean; Gibbs/pivotal weight reading; leading-coefficient and quadratic SU_q(2) series tests negative; two-leg reading under rank-naturality gives exponent = legs of V⊗V*, still not derived.
- Consumers checked: nuclear beta-minus baseline (re-run), nucleon-mass average consumers (PR 12556 by another thread).

#### PRs
- 12419, 12524 and 12560 merged (12560 merged 2026-12-06 18:55Z). No open PRs from this thread.

#### Decisions by the owner
- Lumped Q; Strangler-admit; no N46 row (2026-12-06 18:34Z); never promote the column to Derived.

#### Open questions and next steps
- Gibbs-to-uniform replacement step unproved; -0.54 % gap to F_req (composed +0.54 %, H_q -0.17 %), nothing selects among them.
- Geometric mean sqrt(1+o^2)/(1+o)^2 (-2.4 ppm) is post-hoc, not wired.
- Not recomputed: full AME nuclear beta table with the shifted Q.
- Rules: probes use set_compute_dps and read F_req from computations/probes/neutron_vertex_factor/result.json; never rebaseline ratchets.

<!-- file:section-shifted-mass.md -->
#### Shifted nucleon mass (thread: Recompute binding and Q with shifted nucleon mass)

Thread: https://claude.ai/code/session_0151ZZK1NZg4jECubKT5PVaY (project thread cmsg_011bkBLBMGfXd4kzKFRJBWKu33d5MPvxwPx2hgTFB1LJNv)
Issue: https://github.com/litlfred/qou/issues/12555
PR: https://github.com/litlfred/qou/pull/12556 (branch claude/project-thread-b7j2x5, mergeable clean, assigned to litlfred)
Audit: docs/audits/2026-12-06-shifted-nucleon-mass-consumers.md; code computations/probes/shifted_nucleon_mass/

#### Done (2026-12-06)
- Ran binding (2542 rows), beta- (1009 transitions), ladder, one-cell edge-share and Pauli-ladder consumers with the vertex-shifted neutron mass (Q 0.948 to 0.778 MeV, dm_n = -0.1702 MeV) as Conditional comparison columns. Scored rows untouched, nothing Derived.
- Results (scored to shifted): mass error m_symbolic 0.0622 to 0.0522 %; binding 6.107 % unchanged (B independent of m_n); composite beta- ruled-law median 81.99 to 84.64 %.
- Fixed composite_beta_writhe_coulomb_accuracy_probe baseline checks (q0sq Coulomb cell; median pin 81.985). 6/6 self-checks pass.
- Regenerated stale pauli-ladder-conditional witness and the accuracy scorecard (check passes). Pauli binding 35.00 to 11.17 %; composite Q conditional median 46.4 to 69.2 % (worse; old figure was on the pre-regeneration mass table).
- Ratchet diff clean; nothing rebaselined.

#### Open
- PR 12556 MERGED 2026-12-06 on owner tap. Site rebuild per post-merge-rebuild is for the merge steward.
- Remaining precision-gate reds belong to other threads: neutron_chiral_g2_q_corrections, neutron_fold_during_decay, neutron_unit_cells, neutron_vertex_factor (json encoder) and the electron_scale_term probe (import-time dps).
- I found 1009 beta- transitions, not 1013; no 1013 table found.

#### Next
- Nothing queued beyond merge. Neutron and beta-decay-scaled-differences threads have been told the results.

<!-- file:section-spacing-radius-law.md -->
#### Section: spacing and radius law (thread "Conjecture layer spacing and radius law")
Started 2026-12-06 19:54Z. Issue qou#12574, PR qou#12575 (stacked on 12567), bean qou-8d6i (beans mount not available in this thread; update the bean from this file).

#### Milestone 1 (20:45Z): conjectures, hook, rescoring done; nothing wired
- Lean QOU/Nuclear/LayerSpacingConjectures.lean: FixedSpacingLaw, MixedSpacingLaw, SurfaceDegenerateLaw (no instances); sorry-free theorems; fixed and radius law meet at A=16 iff 4w=c; surface share of the fold is exactly 3/(L+2).
- Production hook build_fcc_shell_layers (placement unchanged, test added). L(A) = fold_level_spacing.fold_L.
- Rescoring (binding 2542, Q 1009): fixed w=E0[3]q beats radius law R in every band (binding mean 11.17 -> 8.74, Q median 69.2 -> 53.0), but a flat decoy coefficient does as well or better (best flat a=9.16: Q med 43.4); so the A^(1/3) rise is not evidence. Mixed forms worse than R. F(eps_F) much worse. No ladder at all still has the best binding mean (6.11).
- Preregistered predictions P1, P2, P4 failed (diagnostic a* from AME chain curvature was the wrong guide to the scored error).
- Open: Conditional row for F(E0[3]q)? F(a_kin) scores within noise, so the data cannot choose; decision card raised for the user. ACCURACY.md untouched.
- Missing literature: Wigner, Bethe-Bacher, Nolen-Schiffer, Fetter-Walecka (not ingested; arxiv blocked).

#### Milestone 2 (2026-12-06)
- Omega derivation: negative (m_pi independent of (m_e, q0); Einstein-oscillator estimate); audit docs/audits/2026-12-06-layer-spacing-and-radius-law.md.
- Owner chose "One family row, both instances": class LayerSpacingLaw (radius w=0, fixed c0=0), conj:layer-spacing-law, Conditional rows binding_layer_spacing (mean 8.74 %) and q_beta_layer_spacing (median 53.0 %), commit 0a24c41c6 on claude/project-thread-xhmeq9, PR 12575.
- Shape null: flat coefficient does as well; omega = E0[3]_q selected among four. Never Derived.
- Open: one base-ring strangler crossing (division by 8), FoldLevelLadder crossings belong to the other open PR; precision gates full run was killed by timeout (run in background before merge).

#### Milestone 3 (eigenline / cross-ratio exploration, commit 24216fe74)
- Lean `QOU/Nuclear/LayerSpacingCrossRatio.lean`: braid_relation, eigenline_cross_ratio (0 sorry).
- Negative: cross-ratio -[3]_q is layer-independent (braid relation), so it can only give the constant w, not the shape. Unit (E0, U1, m_e) not selected by data. A5/icosahedral match only at q^2 a primitive 10th root of unity, fails at the pin.
- Remark added to layer-spacing-law.md, labelled reading, Conditional. Still waiting: PR 12567 must merge before 12575.

<!-- file:section-u1-bring-su2.md -->
#### Section: U(1) / Bring→SU(2) thread (updated 2026-12-06)

#### Goal
Find the "missing U(1) action" tying the Bring surface to SU(2); say what is preserved under the Bring→SU(2) rotation. Literature first; scope (a) negatives; wire nothing as Derived.

#### PRs and issues
- PR https://github.com/litlfred/qou/pull/12401 (issue #12400), branch claude/project-thread-b1dk6e. Main merged in; non-exact gate green (no rebaseline). Strangler ratchet and KG check NOT run here (no cache); merge steward to run.
- Audit: docs/audits/2026-12-06-bring-su2-hidden-u1-search.md (sections 1-15).
- Lean (core-only, sorry-free): QOU/BringsSurface/BringSU2HiddenU1Counts.lean, W12SeifertData.lean, ColourNeutralityGrading.lean.
- Probes: computations/probes/bring_su2_hopf_u1_probe.py, bring_d4_klein_leaf_probe.py, brieskorn_seifert_orbit_probe.py, bring_rgb_twelve_probe.py, rgb_colour_rmatrix_s3_probe.py, rgb_weak_pair_channels_probe.py.
- Related threads: Dirac PR 12397, chirality 12165, S5 12157, semidirect (PR 12408), mass thread.

#### Done
- No continuous U(1) commutes with A5 on the 4-dim cone; Hopf phase commutes only with one-sided left 2I.
- Bring = (3,3) curve on P1xP1; degree-3 maps with 12 branch points = icosahedron vertices; Riemann-Hurwitz and Galois closure genus 13 (Lean).
- D4/Klein reading: three leaves = three V4 axes; normaliser gives only Z3; transposition only from odd S5.
- W12 Seifert data source-verified (Orlik-Wagreich): central -1, arms [2],[5],[5], beta=(1,1,1), |H1|=5; W12 self-dual, E13<->Z11 (Ueda, Ebeling, Saito).
- RGB: neutrality grading exact (Lean); S3 relabel symmetry only at t=1; weak N30 pair-channel coincidence is a degeneracy, not a symmetry.
- 12 vertices carry free S3 and Z3 actions (orbit counts only); does not explain the fit 11.99955.
- 11 uploaded papers light-ingested as bib entries; Klein 1884 stored in library/ (public domain).

#### Open leads
- Colour tube = Klein leaf identification: unproved reading.
- E8 -> W12 deformation, monodromy S3 vs A5-normaliser S3: untested.
- Corpus-definition match for N30 pair channels: untested.
- Workers B/C/D from the pasted dispatch (Schur-Weyl Casimir, Neumann-Zagier flattening, n-p QED shift): not started; pasted cited values unchecked.

#### Next
- Merge steward: run strangler ratchet + KG check on 12401 head, then merge on owner tap.
- Owner decides whether to route Workers B/C to their own threads.

#### Update 2026-12-06 evening: tanh/arctan chart
- TanhChartGroupLaw.lean + audit section 16 (PR 12401). Tanh and arctan charts are one law in Z[x]/(x^2-eps). Hyperbolic boundary o=±1 has norm 0 and degenerates; circular chart has no degeneration. Bring-at-boundary identification NOT shown; no Conditional class; nothing wired.
- Open: quantum arctan not looked up in literature; strangler/KG not run.

#### Update (audit 17-21)
Audit §17-§21 pushed (PR 12401): spectral neutrality cubic, other reps, colour cubic negative, Cartan/one-sided ideals in M_2, and H_3(q) 2-dim block vs six icosahedral axes (match only at q^2 primitive 10th root; no match at real q0). Gates: non-exact audit green, KG check passes; strangler ratchet re-run on merged head in progress (/tmp/ratchet_head2.txt). All scope (a); nothing Conditional stated, nothing wired.

#### Update 2026-12-06 22:38Z (audit §22-§28; PR litlfred/qou#12401 MERGED)
- §21 H_3(q) block vs A5 axes: cross-ratio -[3]_q vs -phi^{±2}; agree only at q^2 a primitive 10th root of unity, not real q0. Scope-(a) negative.
- §22 Lean attempt at the §20 reading: ideals L_v in M_2, left not right, L_v ⊆ L_w iff cross=0 (core Lean, Int).
- §23 generic commutative ring R (Lean.Grind.CommRing; IdealsPointsCommRing, ChartAlgebraCommRing); divided powers noted, exp(t x) not written.
- §24 vertex bar-swap table: bar-even content of a handed factor is >1, so symmetry alone cannot lower Q; strong V^3 vertex is the only bar-fixed one.
- §25 chiral projectors: bar = mirror, q -> -1/q swaps projectors; weak insertion fails for T(3,5) (-9.33%).
- §26 corpus check MathlibExt/MatrixSemisimple.lean; §27 chart algebra + Coulomb/share/n-p; §28 n-p lead already in corpus (ratio 2.2360116 = flagged M, no new hit).
- Gates at head 7e303ee71f06: strangler ratchet 9/9 clean, KG check PASS, lean-direct exit 0 on 4 new files.
- Not done: Mathlib compile, decoy null (definition not found), N30 mixed pairs, Coulomb edge vs decoy null (waiting on term-origin thread).
- New repo: https://github.com/litlfred/mathlib4-contrib (harness PR #2 open). Port of generic-ring files is next, separate PR.
<!-- section-files:end -->

### 8F. Sibling-edited sections (write directly here if you have the mount)

#### SECTION: (copy this line, put your thread link and name, then status / PRs / branches / beans / open questions / next)

## Thread "Derive inner gamma-W box for neutron lifetime" (cmsg_011bkBLBMGfXd4kzKFRJBWKu2nhRiNquGFkXaFjkBrCcmu), 2026-12-05
- Status: done, stopped. PR #11766 open (clean, no checks); branch claude/project-thread-iqjv35. Scope-(a) negative for Delta_R^V: model fixes alpha/2pi and log coefficients; 6Qbar = 3Y needs Y = 1/3 (now its own thread); M_Z, m_A, C_Born, A_g have no model counterpart.
- Beans: qou-serz, qou-jbnv stay open (conjecture). Independent of Y and still undone in qou-jbnv: the Gram-inverse dual pairing of the axial operator on TL_3(q0) (a g_A computation, pre-register first). The tau_n/Ft ratio is already scored (PR 11279).
- New bean qou-ibx1 (owner ask 09:54Z): scales and hadronic constants of Delta_R^V, independent of Y, plus the Gram-inverse g_A pairing.

## Thread "Trace Doppler factor through folding and heat dispersion" (cmsg_011bkBLBMGfXd4kzKFRJBWKuJFdk78tFfxMGqrvtdNLFxW), 2026-12-06
Thread: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuJFdk78tFfxMGqrvtdNLFxW
- Question: does the one-sided weak vertex factor (1+o)^-2, o = tanh(ln q), a Doppler factor ((1+o)/(1-o) = q^2), show up in q-Bessel / q-Jacobi heat spectra under folding?
- Answer so far (scope a, Conditional, no empirical input): no per-fold constant Doppler shift in the Hecke spectra. Tracker that does exist: Jucys-Murphy branching flow, adding a box of content c shifts the content Casimir by exactly q^(2c). Only 25.6 % of adjacent tableau steps have content step +1. q-Casimir rates mu_k=[k][k+1] have non-constant ratio. Velocity addition is exact but any base satisfies it (group law). Hahn-Exton ratio constant only at a=-q; q^(+-2k) rescale breaks it.
- A q^2 step DOES appear in one place: the E_r(2) quantum-plane Casimir (Arhancet 2610.00649 (8.5)) satisfies C T = tau T C, tau = r^2 = q^-2 for the unit shift T; the compact Podles Casimir rates are the same [l][l+1]. Whether strand folding acts as that dilation is untested.
- PRs: 12532 MERGED (probe + findings + 3 bib entries arhancet2026, ahmedovduru1998, koelinkgraf1994); 12553 OPEN, Lean QOU/Probes/DopplerBranching.lean (CommRing + units, sorry-free, all 9 strangler ratchets clean vs 9717944685, never rebaselined). Issues: 12530 (closed by 12532), 12552 (open, closes with 12553). Branch claude/doppler-lean-branching-2026-12-06. Files: computations/probes/doppler_fold/{PREREGISTRATION,findings}.md, probe outputs.
- Beans: none created. Lean toolchain/cache restored in my container (scripts/setup-lean-toolchain.sh).
- Open: (1) does folding act as the E_r(2) dilation? (2) lepton six-fold test waits on PR 12499 merge; (3) Koelink Duke 1994 text still not held (bib entry koelink1994 exists).
- UPDATE 19:50Z: 12553 and 12532 merged. User asked 'is folding a dilation': PR 12572 (issue 12570, branch claude/doppler-fold-dilation-2026-12-06) says NO: Lean determinant obstruction (finite fold word cannot satisfy X C = tau C X unless tau^n=1) plus exact test on H_9 irreps; each fold is an index shift L_(s+1)=sigma_s L_s sigma_s, ratio q^2 only on 25-77% of the space. Open: a Hecke->E_r(2) contraction map sending sigma_s to the shift (none known). Next: user's merge tap on 12572.


### Forces table (catalogue thread, 2026-12-12)
Milestone qou-bukc 'Forces table complete', children qou-4eki, qou-7kxf, qou-fejz, qou-bnvr, qou-sof5, qou-27xx, qou-7764. PR https://github.com/litlfred/qou/pull/13815, doc docs/audits/2026-12-12-forces-and-vertex-operators-catalogue.md. Open decision: none. Next: routes for the top two gap cells.

### SM term ledger (thread "Build SM term ledger with status", 2026-12-13)
Claimed 2026-12-13 12:10Z. Goal: ONE ledger of every QOU standard-model term (26 params, 36 operator rows, N-register, E/S gap items) with status Derived/Conditional/Selected/Fit/Open, owner, bean, PR, missing step, plus what "exhausted" would require. Doc: docs/audits/2026-12-13-sm-term-ledger.md (PR in the thread). Scope: audit only, no claims changed, no measured value in any proof.



### Derived-vs-Conditional audit (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuPeBmdRBni5JZUVQRXh3EgR, 2026-12-13)
Bean qou-zjf8 (in-progress). Branch claude/project-thread-xwrzr2. Findings: none of the 13 Derived scorecard rows passes the strict rule (sorry-free, no uninstantiated class, no choice); muon bare row (+211 ppb, Conditional) present since 2026-11-24; Type-B muon (-1.025 ppb) Conditional, stale Derived wording in 5 places; wording PR + owner cards to follow.

## Thread "Derive weak-mixing running period (Opus)" (cmsg_011bkBLBMGfXd4kzKFRJBWKuKdNYo6kvCkQn5fi8NiakuC), update 2026-12-14 11:15Z

Updated 2026-12-14 11:13Z (replaces earlier text; history is in git and the beans).

## PRs
- PR 14238 (open, issue 14237): branch claude/project-thread-khcufq, head 63fa9d72d. Handed to merge steward; CI green.
  Probe dir computations/probes/averaged_strong_readout_budget/ (PREREGISTRATION.md items 1-5 + addenda 1-4,
  RESULTS.md, averaged_strong_readout_probe.py, ground_state_check.py, ground_state_readout.py, exact_maximum_ip.py).
  Lean QOU/Nuclear/ArrangementComplementSymmetry.lean (sorry-free): averaged and max readouts are mirror symmetric.
- PR 14232 merged (matrix-free tower, charge-symmetry H1/H2). PR 14202 merged (port cap, vacuum ring negatives).
- PR 14065 open: Λ/f_π options; step 3 blocked (no structural pivot), bean qou-377n.

## Results this session (2026-12-14)
- Averaged (uniform over C(A,Z) arrangements) strong readout: mean |err| 9.35% -> 30.35% (3547 AME nuclides). Worse.
- Uniform average IS the z_D Markov/quantum trace in the fixed-Z sector for any diagonal (cell-count) operator
  (each strand weight q^{+-1}, constant at fixed Z). So "weight by y_lambda" adds nothing for cell counts.
- Ground-state (max over arrangements) readout, swap search, lower bound: A 17-56 9.67->8.10%, 57-150 7.47->6.54%,
  151-300 2.26->1.81%; A 2-16 mean dominated by 5Be (AME 0.09 MeV). Light nuclei overbind neutron-rich (13Li +59%).
- Exact integer program (HiGHS, /tmp/ip.log, still running at 11:13Z): swap search is NOT optimal; IP beats it by
  1.5-10 MeV for most nuclides. RESULTS.md and the Addendum-3 table must be redone with IP values when it finishes.

## Owner direction 2026-12-14 ~11:00-11:12Z
- Owner asked where the error comes from (definitions of mass via non-abelian Stokes + trace, and binding),
  whether binding uses complex geometry / Jones polynomial, whether strand averaging is weighted properly.
  Answer: production strong part is letter-level cell counting with one fixed arrangement; no volume, no
  link invariant beyond b_pair; violates owner ruling 2026-12-13 19:14Z (no word dependence).
- Owner chose route A (card): binding from the Jones polynomial / Markov trace at z_D of the nucleus closure, A<=6,
  "do things properly".
- Existing corpus negative: gamma_gamma_bond_is_pair_independent witness, bond G^3 gives mu ~1.0006-1.0011 for all
  pairs (every pair slightly unbound; deuteron ~ -0.003 MeV vs +2.22), b3 ~ -6e-7 for 3He/3H.
- Definition gap found: G^3 = (s2 s3^-1)^3 sits partly inside the second block, so pn and np are DIFFERENT links;
  the nucleon "ud" letter is (s + s^-1)/2 (skein average); bonds between non-adjacent nucleons are undefined.
- Owner card 11:12Z chose "1: average over bond placements": the nucleus link is the average over its bond
  placements (deuteron = average of pn and np links; chains averaged over orderings). Backup: N26 nucleon classes.
  Route-A prereg being written next.

## Coordination
- N26 thread (cmsg_011bkBLBMGfXd4kzKFRJBWKu29PJVhtEhWmQV8KVy1iA8U): reuse its trace normalisation
  (convention D, tr(1)=1, Ocneanu y_lambda, two-row TL exact; QOU/MassTheory/NucleonCharacterChannels.lean on
  branch claude/project-thread-z5xvy2, unpushed until PR 14230 merges); do not use `net`; exact sympy with
  q0 = Rational(Q_50_DIGIT_STR), no mp.dps.

## Beans
- qou-i9et (charge symmetry, open), qou-377n (Λ/f_π), qou-6ldx (port cap), qou-brng (extensive term, open).

## Next
1. Write route-A prereg (placement average, A=2 and chains A=3,4) in a new probe dir, commit before running.
2. When /tmp/ip.log finishes: commit ground-state-exact-maximum witness, update RESULTS.md, gates, PR comment.
- 11:12Z owner (in N26 thread): placement average is only a start; keep symmetric bond and N26 classes as backups (one may be right); look at the weak vertex's one-sided averaging from braiding ((1+o)^-2, PR 12419): test a braiding-oriented pn/np weighting too, report all.

## Thread "Run zero-fit benchmarks" (cmsg_011bkBLBMGfXd4kzKFRJBWKuVdyupD617NGJrmFExE6Mtn), update 2026-12-19 04:05Z
Branch claude/project-thread-847z3v, PR https://github.com/litlfred/qou/pull/15791 (issue 15790), handed to the merge steward. Milestone qou-zfm0: zf2a, zf3b, zf4a, zf1h closed; zf2b (35/36), zf4b (6/12 bar, 12/12 sign) partial runs; other blocked beans narrowed in docs/audits/2026-12-19-zfm0-blocked-narrowing.md. Next: Lean lemma for the zf2a Z-additivity step; chromium-miss literature.

### Owner questions
- Add the Z-squared scaling paragraph to prop:rydberg-scale-balance? Card cmsg_011bkBLBMGfXd4kzKFRJBWKuXDnRcv1LWCm2Vmaf6Qq543 in this thread. Recommended: add. Default if unanswered: nothing changes, derivation stays in docs/audits/2026-12-19-zf2a-z-scaling-from-charge-additivity.md.

- (thread Run zero-fit benchmarks) Open a math PR adding the sorry-free Lean file QOU/Observations/RydbergNuclearCharge.lean (Z-squared from charge additivity)? Card cmsg_011bkBLBMGfXd4kzKFRJBWKu45mggXt3hN9FmuCGBBn5dv. Recommended: open. Default: file stays at /mnt/project-files/zfm0/.

## 2026-12-19 second swarm manager

**2026-12-19 12:00Z, owner (msg cmsg_011bkBLBMGfXd4kzKFRJBWKu8VVy1QN83NwfroRujX4o3f), verbatim:** *"Later today, another swarm manager starting in a few hours.  You have the merge manager"*. What this means:
- A second swarm manager starts later today. It must create its own work item under milestone qou-swrm and push it at least every 30 minutes.
- The merge thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) stays the merge manager for both swarms. The second swarm hands it ready heads and does not merge on its own.
- Merge delegation is renewed to about 23:10Z on 2026-12-19, per the coordinator.

Live state is in qou-ho13 (under qou-swrm).

**2026-12-19 12:01Z, owner (msg cmsg_011bkBLBMGfXd4kzKFRJBWKu37ZxWthXY3JreNqCeE6o7g), verbatim:** *"All new mathlib infra is auto merge. What requires approval from your swarm or other swarm is stuff that changes axioms/compute"*. Applies to both swarms:
- New Mathlib infrastructure PRs merge automatically once they are green.
- PRs that change axioms or compute need approval from either swarm before they merge.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-31 — Superseded (Scrapped)
Superseded 2026-12-04 coordinator handover (explicitly marked superseded by `qou-ho13` in both `qou-cohd` and `qou-swrm`).
