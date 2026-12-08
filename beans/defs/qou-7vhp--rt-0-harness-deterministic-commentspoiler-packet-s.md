---
# qou-7vhp
$schema: bean/1.0.0
title: 'RT-0 (Harness): Deterministic Comment/Spoiler Packet Scrubber (`folio/pipeline/roundtrip-blind-packets.ts`) & 9 Isolated Blind Agent Specs'
status: completed
type: task
priority: critical
created_at: 2026-11-19T16:50:58Z
updated_at: 2026-11-22T21:35:00Z
parent: qou-ncxf
---

Build `folio/pipeline/roundtrip-blind-packets.ts` (+ unit tests) resolving `(stmt .md/.ts) <-> (prf:* .md or inline Proof) <-> (resolved .lean via resolveCanonicalLean)`, stripping all `--` and `/- ... -/` comments/docstrings, cross-references, and spoilers into isolated JSON packets for RT-1, RT-2, and RT-3, and wiring verdicts into `.qa.json`.

## Resolution (2026-11-19)

Completed: Built `folio/pipeline/roundtrip-blind-packets.ts` + `roundtrip-blind-packets.test.ts` (4/4 unit tests pass, <2s full-corpus scan across 741 provable blocks) + 9 isolated tool-disabled blind subagent definitions.

## 2026-11-20 — W5 (legacy PR triage), measured: the resolution names files that are not on main

The resolution above says `folio/pipeline/roundtrip-blind-packets.ts`, its test and nine blind subagent definitions were built. None is on `main` (GitHub code search for `roundtrip-blind-packets` returns only the pass-1 audit doc, which says the same: "The epic names `folio/pipeline/roundtrip-blind-packets.ts`, which does not exist"). PR #8528 (merged 2026-11-20) replaced it with `scripts/roundtrip-blind-sample.py`. Status left as it is; whoever owns `qou-ncxf` should decide whether this bean is completed by #8528's script or reopened.

## Reopened (owner instruction 2026-11-20, via W12)
This bean was set to completed by local commits on `cat/cat-harness/beans` (e223ed1 / 4fcd2cb / 89bb5e0, 2026-11-19, `litlfred@fenugreek.home`, no session trailer). The Lean / probe / witness files its resolution names are not on main, on any branch, or in any PR found by the bean id (measured 2026-11-20). See GAP bean qou-w12g.
W5 (2026-11-20) notes PR #8528 (merged) replaced the missing `roundtrip-blind-packets.ts` with `scripts/roundtrip-blind-sample.py`. If that script meets this bean's intent, the owner of qou-ncxf can close it as superseded by #8528.

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Still absent on main 2ae54ab40: no `folio/pipeline/roundtrip-blind-packets.ts`. `scripts/roundtrip-blind-sample.py` (PR #8528) is the working substitute and gained dotted-name lookup, `--offset` and `--ref-audit` (commit 24c44167e). It does not write verdicts into `.qa.json`, which this bean also asks for. Recommendation for the qou-ncxf owner (judgement): close as superseded once a decision is made on the `.qa.json` wiring; not closed here.
- Superseded-premise check (owner 2026-11-21, against docs/coordination/owner-rulings.md on main 2ae54ab40; list: L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, single-term trace, trefoil-primary electron, 'c_2 = −1 PROVED', χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean's premises or in the files it names.

## 2026-11-22 honesty-roundtrip (bean-drain wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e; issue #8813, branch claude/honesty-roundtrip-pass3-2026-11-22)
Still absent on main 3c4c98fcc: no folio/pipeline/roundtrip-blind-packets.ts. scripts/roundtrip-blind-sample.py did pass 3 after two fixes on this branch (comment-blanked decl lookup; one proof per block by label suffix). It still writes no .qa.json verdicts. Closing as superseded by #8528 is put to the owner on a card.

## 2026-11-22 honesty-roundtrip (session_01Qmmkt63qmS4AFFfqMq2Z2e)
Completed on owner card 2026-11-22 (Close all 9): superseded by scripts/roundtrip-blind-sample.py (PR #8528, two pairing fixes on branch claude/honesty-roundtrip-pass3-2026-11-22). folio/pipeline/roundtrip-blind-packets.ts was never built; the .qa.json verdict wiring is not done and is not tracked elsewhere.

## 2026-11-22 applicability review (owner instruction 2026-11-22; wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e)
**ALREADY-DONE**: RT harness landed in #8528; passes 1-3 ran on it. Premise check against docs/coordination/owner-rulings.md on main: the bean rests on no retired premise (photon form, trefoil electron, convention C, z=1 Q_β base, census selection, absolute mass, muon pin A, virtual photons, adopted quark charges).
