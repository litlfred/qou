---
# qou-cohd
title: 'Handoff: QOU project coordinator, swarm state (2026-12-04; every thread keeps its own section)'
status: in-progress
type: task
priority: high
tags:
    - handoff
    - stability
created_at: 2026-12-04T15:20:00Z
updated_at: 2026-12-05T22:16:00Z
parent: qou-s028
---

User, 2026-12-04 15:04Z, verbatim: "you sthould be getting ready to stall - update you rhadover doc/bean. have sibligns add current status/PR/branches/beans to their own scetion. give LINK to bean here".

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
- Next: wait for merge of 12553 on the user's tap; then test fold-vs-dilation if the user asks.
