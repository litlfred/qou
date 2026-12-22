---
# qou-ifwe
$schema: bean/1.0.0
title: Constructive, analytic & divided-power stratification — isolate choice, Zorn, EM & noncomputable/analytic defs and move R/Q statements to CommRing R
status: in-progress
type: epic
priority: high
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-12-22T09:31:05Z
parent: qou-stm0
---

Owner request (litlfred, 2026-11-29, dictated, verbatim): "Also, I expected on the beans work plan page to see the milestones for a strangulation of the constructivist side of things as well. In there, I think there should be some epics related to things like sorens, Loma and axiom of choice. We need to do a scan of lean to see what we can isolate." (Read as: Zorn's lemma.)

Sibling of qou-dk7p (analytic / transcendental stratification) and qou-b86f (divided powers over a commutative ring R). That pair removes analysis and factorial denominators. This one removes LOGICAL strength: every declaration gets a stratum, S0 no axioms, S1 propext and Quot.sound only, S2 Classical.choice, S3 Zorn. Then the cheap S3 and S2 users are moved down.

## Baseline (2026-11-29, main b5e77eea4, 6,968 of 7,062 built library modules, 79,060 declarations)
- S0 8,539 (10.8%), S1 8,631 (10.9%), S2 45,141 (57.1%), S3 16,732 (21.2%). 17 depend on one of 9 project axioms. None reaches sorryAx.
- qou sources never use Zorn directly. 15,836 of the S3 declarations also touch ℝ or ℂ (Real.measureSpace, intervalIntegral); 896 do not (Module.finrank, Nat.card, instIsSimpleModule, Module.Free.of_divisionRing).
- 27,420 S2 declarations avoid ℝ and ℂ and get choice only from inside Mathlib's own proofs (Fin.fintype, Finset.range). 722 name a classical constant in their own term.
- 4,074 noncomputable defs: 2,280 touch ℝ or ℂ, 1,794 do not.
Report and per-declaration CSV: /mnt/project-files/constructive-strata-2026-11-29/report.md (and decls.csv.gz beside it). BASELINE: re-measure before quoting.

## Children
1. qou-a4r0 Strata census as a re-runnable report and ratchet (cheap).
2. qou-wb99 Isolate Zorn on the algebraic side: the 896 S3 declarations without ℝ or ℂ (cheap to medium).
3. qou-4ljd Remove local classical use: the 722 declarations whose own term is classical (cheap, mechanical).
4. qou-b18u Choice inside proofs versus choice in data: a stratum that is honest about Mathlib's floor (research).
5. qou-8h7w Noncomputable defs that do not touch ℝ or ℂ: the 1,794 (medium).
6. qou-zfhp The 9 project axioms that sit outside every stratum (medium; overlaps the b9cj ledger).
The ℝ side of S3 (15,836) goes away with qou-dk7p items 1, 4 and 5, not here.

Nothing here is a ruling on content. Each child that edits an existing file waits on the owner's go (ASK-FIRST rule 2026-09-07).


## 2026-12-01 (`17:07 EST`) — Owner Milestone Consolidation (`qou-ifwe` + `qou-b86f`)
- Consolidated milestone **`qou-b86f`** (*Divided-power translation: move ℝ / ℚ-field statements to a commutative ring R*) into **`qou-ifwe`** (12 child bean(s) re-parented: ['qou-w8fg', 'qou-g48s', 'qou-wka6', 'qou-a2ea', 'qou-vipn', 'qou-xd62', 'qou-n730', 'qou-yn6b', 'qou-5h99', 'qou-u1xy', 'qou-gp24', 'qou-dfrg']).
- Owner directive: **prioritize work on open constructive & divided-power gaps** (`priority: high`).


- **2026-12-02T01:55Z (`merge-steward`):** Landed **`PR #10829`** (Wave 4b constructive strata & divided-power `[CommRing R]` sweep: **`-9` `NEW` outside-boundary drops `55 -> 46`** across `BringH1Standard`, `KIndependenceNearOne`, `GGMFigureEightWronskian`, `GaroufalidisWheeler*`, `MassStatesDownstream`, `SuqStates`, `KhesinHelicity*`, `KoideQVersionReal` + `7x-12x` divided-power Python substrate speedup, `1c0eedd2e3e1` -> **`47e33a5e3bb6eb01ee1b58effd3a7022ebe0d307`**, `merge`, `run-validate.ts` & `merge:guard 10829` `PASS`).


- **2026-12-02T02:09Z (`merge-steward`):** Landed **`PR #10830`** (`qou-6rl2` `completed`: `MathlibExt/Electrical/ConstructiveStrataClassification.lean` + Networks §6 `sec:constructive-strata-electrical-networks` + `MathlibExt/*` **`8 -> 0`** sweep driving outside-boundary `NEW` **`46 -> 38`** (`-8` drops), `3e8d885757e7` -> **`864ff2754ed927c4b31cb3291b569a58c3764109`**, `rebase`, `run-validate.ts`, `.jsonld` delta, `QOUBlocks: 923` & `merge:guard 10830` `PASS`).


- **2026-12-02T05:42Z (`merge-steward`):** Landed **`PR #10832`** (`S04`, `4a445a3f4d1b` -> **`869c505eb67fdef475dc571fdd69e68b6dddb8f7`**, `merge`): completed `DP-2` (`qou-a2ea`, `GmFormalExp.lean` `[CommRing A]`) & `DP-3` (`qou-vipn`, `ToddDilogExpansion.lean` `[CommRing R]` + `dyadicToddInt`), wired `divided_powers.py` + `mu_p_sigma235_borel_resummation_probe.py` + 90-dps `divided-power-todd-exact-recurrence-probe.witness.json`, and completed Wave 4a `QOU/Observations` `18 -> 0` sweep (outside-boundary `38 -> 20`).


- **2026-12-02T06:08Z (`merge-steward`):** Landed **`PR #10838`** (`S13`, `5ea01347243e` -> **`6238c8c1e3656ebf20381dd3856ace8ef35f0e62`**, `merge`): completed `DP-6` (`qou-yn6b`, Formal Borel Divided-Power Basis) and Wave 4d `QOU/MassTheory` `11 -> 0` sweep (driving total outside-boundary `20 -> 9` across the entire repo!).


- **2026-12-02T06:26Z (`merge-steward`):** Completed (Unified Constructive Strata & Divided-Power Milestone (`DP-1..DP-6`, `ConstructiveStrataClassification`, and `380 -> 0` outside-boundary completion)) and verified `transcendental-boundary-audit.py --check` == `0` (`outside boundary: 0, baseline: 0`) on `origin/main` via **`PR #10840`** (`d6d34a44ca19` -> **`d5a0d80856d8e2d1bd7ece09b821ccbdb3a2c4de`**, `rebase`).

Milestone consolidation (2026-12-02T10:49:17Z): reopened to `in-progress` (open children remain active) and unified with `qou-dk7p` (analytic/transcendental stratification, now a child epic) and `qou-b86f` (scrapped divided-power duplicate milestone, now parented here as a scrapped epic) so all constructive, analytic, and divided-power stratification work sits under one milestone.

## 2026-12-07 — staffing census (thread "Staff every remaining open gap")
Census: children qou-4ljd (722 local classical), qou-8h7w (1,794 noncomputable defs), qou-wb99 (Zorn), qou-zfhp (9 project axioms) are claimed by sessions from late November with no live thread. Proposed owner: the thread 'Drain the remaining strangler debt' if it takes them; otherwise a dedicated thread.

## 2026-12-07T17:30Z (session_01Qmmkt5JSL8XN7vNxhvt1L4) — thread "Make the constructive strata explicit"
This thread now owns qou-4ljd, qou-8h7w, qou-zfhp and qou-b18u. PR #12969 does four things: it removes every remaining project axiom (the library had none; the 9 in content siblings were restated per the owner card of 2026-12-07), adds the local-classical ratchet, runs noncomputable batch 2, and adds the choice-in-data census column. qou-wb99 (Zorn) has no new slice: the owner ruled on 2026-12-05 that finrank stays the boundary, and the proof-only uses still need a reseeded census to list.

- 2026-12-09T13:39Z (merge-steward): Shrank `docs/audits/local-classical-baseline.json` `560 -> 523` (`-37` files / `-55` hits; `24` Lean modules `GREEN`, `12/12` strangler ratchets clean) and landed on `origin/main` via PR #13310 (`e6589352950d75d65e498e15073fd0e7a46d949f` -> `d383d7381f3329101ab34ffdb9a0a7f33bf473fc`).

2026-12-17: Added child epic `qou-dq3c` (Pullback results to vacuum ring `k = End_C(1)` & quadratic aether extension `k_q`; clarify `QU` vs `QOU` axioms vs transcription functor `τ` and clean up hypotheses) per owner directive.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-stm0; children unchanged.
