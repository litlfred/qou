---
# qou-zqno
$schema: bean/1.0.0
title: 'RT-1 (Audit Sweep): Blind `Lean -> English -> Lean` Statement Round-Trip & Paper Statement Equivalence Across Provable Claims'
status: todo
type: task
priority: critical
created_at: 2026-11-19T16:50:59Z
updated_at: 2026-12-22T16:05:00Z
parent: qou-ncxf
targets:
    - 'prop:braid-closure-geometry'
    - 'prop:lepton-connector-monodromy'
    - 'prop:murphy-basis'
    - 'prop:high-energy-impact-folding-rebound'
---

Independent 3-agent blind pipeline (`rt1-lean-to-english` -> `rt1-english-to-lean` -> `rt1-adjudicator`) verifying whether stripped Lean declarations survive `Lean -> English -> Lean` round-trip without vacuity, ring weakening, or finite-case collapse, and match `.md` statements.

## 2026-11-20 takeover (W11, session_01VQDpPdnjTBLBcPi6D5gj61 dispatch; branch claude/roundtrip-blind-audit-2026-11-20)
Stalled-claim takeover: last touch 2026-11-19T17:42Z (>3 h); no backing branch or PR found (searched open PRs and branch names for round/blind/rt-/ncxf). The tool named in the epic body, `folio/pipeline/roundtrip-blind-packets.ts`, does NOT exist on main 917b69399. W11 replaces it with `scripts/roundtrip-blind-sample.py` (deterministic sha256(label) sample, comment-stripped blind packets) and runs a first sampled pass; results go in docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md.

## 2026-11-20 pass 1 result (W11, PR #8528)
- Sample: 10 of 435 eligible blocks, first by sha256(label). Audit: docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md.
- 8 of 10 carry a statement / narrative / Lean mismatch. Classes: A, Lean conclusion supplied by an assumption (4). B, Lean weaker than the .md claim (6). C, narrative does not prove its statement (6+).
- Calibration: the blind legs independently reproduced qou-vkm6 (B07).
- New beans: qou-27ys, qou-ni0g, qou-1iit, qou-n3xv, qou-tdhw, qou-zxuy, qou-xxa9, qou-5d0x, qou-k9tf, qou-pwo1.
- Remaining: 425 blocks. The adjudicator is not yet a separate agent. The sampler misses dotted decl names. Stays in-progress.

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Sampler improvements (commit 24c44167e): dotted written decl names now resolve (pass 1's parser miss on `QuantumObservableUniverse.exists_instance`); `--offset K` so pass 2 continues after pass 1's 15 candidates; `--ref-audit` (see qou-5d0x: 148 of 717 refs name no theorem).
- The 8 pass-1 findings were re-checked on main 2ae54ab40 (all hold) and disclosed as caveat authorNotes.
- Pass 2 (next 20 by hash, `--offset 15`, blind legs + separate adjudicator) NOT run; offered to the owner on a card. 425 blocks remain. Stays in-progress.
- Superseded-premise check (owner 2026-11-21, against docs/coordination/owner-rulings.md on main 2ae54ab40; list: L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, single-term trace, trefoil-primary electron, 'c_2 = −1 PROVED', χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean's premises or in the files it names.

## 2026-11-22 honesty-roundtrip (bean-drain wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e; issue #8813, branch claude/honesty-roundtrip-pass3-2026-11-22)
Pass 3 done: 20 blocks at --offset 40 (population 408), four blind legs + my adjudication, docs/audits/2026-11-22-roundtrip-blind-audit-pass3.md (commit 48b749e80). Lean: A 7, T 5, B 4, genuine 4; no sorry/axiom. Text defects in 13/20. Findings only; restatements, sorries, kind changes and disclosures are put to the owner. Sampler fixed twice (docstring taken for a decl; proof paired with every block it cites), which re-pairs pass-1 B07. Next cursor --offset 60, 348 blocks remain.

## 2026-11-22 applicability review (owner instruction 2026-11-22; wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e)
**APPLIES**: same reason as qou-ncxf; next cursor --offset 60, 348 blocks left. Premise check against docs/coordination/owner-rulings.md on main: the bean rests on no retired premise (photon form, trefoil electron, convention C, z=1 Q_β base, census selection, absolute mass, muon pin A, virtual photons, adopted quark charges).


## 2026-11-23 Backlog Drain Batch 2 Audit (qou-j79y, claude/backlog-drain-batch2-20261123)
- **Audited against `origin/main` (`cfd526231ce`, including #9180..#9219):** Pass 1 (`--offset 0`, 10 blocks, PR #8528), sampler dotted-decl/`--offset` fixes (`24c44167e`), and Pass 3 (`--offset 40`, 20 blocks, `35a56274abb`, `docs/audits/2026-11-22-roundtrip-blind-audit-pass3.md`) are landed on `origin/main`.
- **Narrowed remaining open sub-problem (`in-progress`):** Blind round-trip passes on `--offset 15..39` (25 blocks skipped between Pass 1 and Pass 3) and `--offset 60..407` (`348` remaining eligible provable blocks).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed: no new RT-1 pass on main since its last note.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-19 pass 4 (thread "Prove TL normal forms are a basis")
10 blocks sampled from a population of 849, sha256(label) order, excluding the 71 already audited. Audit: docs/audits/2026-12-19-roundtrip-blind-audit-pass4.md, PR 16047. Results:
- 6 faithful.
- P06 prop:braid-closure-geometry: the genus relation is assumed, not derived (major).
- P09 prop:lepton-connector-monodromy: lean.ref covers 1 of 7 items, and items 5 and 7 were not located (open).
- P07: partial reference.
- P02 and P10: each has a tautological conjunct.
The owner decisions are listed in §4 of the audit. Stays in-progress: further passes remain (81 of 849 done).

## 2026-12-19 pass 5
10 more blocks were audited (91 of 849 done). Results:
- 8 are faithful.
- F1: prop:murphy-basis. The lean.ref points at a Module.Basis wrapper, so the statement holds by construction (medium).
- F2: prop:high-energy-impact-folding-rebound. The statement is an 86-conjunct omnibus with filler conjuncts (medium).
- Sampler fix: a named-argument `:=` was being treated as the end of the statement, which truncated 3 statements.
Audit: docs/audits/2026-12-19-roundtrip-blind-audit-pass5.md.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.
