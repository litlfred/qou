---
# qou-ncxf
$schema: bean/1.0.0
title: 'EPIC: Three-Way Blind Multi-Agent Semantic Round-Trip Audits (RT-1 Lean<->English Stmt, RT-2 Narrative Proof<->Lean, RT-3 Thm Stmt<->Narrative Proof)'
status: in-progress
type: epic
priority: critical
created_at: 2026-11-19T16:50:58Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-rtxm
---

End-to-end blind multi-agent round-trip audit architecture across all 741 provable claims (and definitions/conjectures) in QOU, using strictly isolated, tool-free blind agents at every leg plus deterministic comment/spoiler scrubbing (`folio/pipeline/roundtrip-blind-packets.ts`).

## 2026-11-20 takeover (W11, session_01VQDpPdnjTBLBcPi6D5gj61 dispatch; branch claude/roundtrip-blind-audit-2026-11-20)
Stalled-claim takeover: last touch 2026-11-19T17:42Z (>3 h); no backing branch or PR found (searched open PRs and branch names for round/blind/rt-/ncxf). The tool named in the epic body, `folio/pipeline/roundtrip-blind-packets.ts`, does NOT exist on main 917b69399. W11 replaces it with `scripts/roundtrip-blind-sample.py` (deterministic sha256(label) sample, comment-stripped blind packets) and runs a first sampled pass; results go in docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md.

## 2026-11-20 pass 1 result (W11, PR #8528)
- Sample: 10 of 435 eligible blocks, first by sha256(label). Audit: docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md.
- 8 of 10 carry a statement / narrative / Lean mismatch. Classes: A, Lean conclusion supplied by an assumption (4). B, Lean weaker than the .md claim (6). C, narrative does not prove its statement (6+).
- Calibration: the blind legs independently reproduced qou-vkm6 (B07).
- New beans: qou-27ys, qou-ni0g, qou-1iit, qou-n3xv, qou-tdhw, qou-zxuy, qou-xxa9, qou-5d0x, qou-k9tf, qou-pwo1.
- Remaining: 425 blocks. The adjudicator is not yet a separate agent. The sampler misses dotted decl names. Stays in-progress.

## 2026-11-21 (honesty-audits sibling)

Pass 2 done (20 blocks, offset 15; PR #8888, docs/audits/2026-11-21-roundtrip-blind-audit-pass2.md). Class A in 9/20, tautology 2, genuine 9. New: C12 `wigner_coefficient_axiom` is an axiom carrying an empirical 3 % bound at the retired CODATA-2018 muon pin (see also qou-wg3c); C09 and C13 narrative proofs verified wrong; C19/C20 agent findings checked and rejected. Five decl-not-found refs in the window. Pass-1 restatements and the confinement sorry also landed in #8888. Next cursor: offset 40.

## 2026-11-21 (honesty-audits sibling, fixes)

All pass-2 findings acted on in PR #8888 (§6 of the pass-2 audit doc). Self-assuming fields deleted with honest `sorry` + Ref: C04, C06, C09, C17. C12 empirical axiom deleted. C16 conjunct 2 derived. Narrative proofs rewritten: C01, C04, C06, C09, C13. Restated: C03, C11. Minor slips: C02, C08, C18, C20. C13 reclassified genuine → B (scalar-only Lean). New, unfixed: `models-of-qous/skew-poisson-integration.lean` stores Bool flags and reads them back (Class A family). Epic stays in-progress; next cursor offset 40.

## 2026-11-22 honesty-roundtrip (bean-drain wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e; issue #8813, branch claude/honesty-roundtrip-pass3-2026-11-22)
Pass 3 done: 20 blocks at --offset 40 (population 408), four blind legs + my adjudication, docs/audits/2026-11-22-roundtrip-blind-audit-pass3.md (commit 48b749e80). Lean: A 7, T 5, B 4, genuine 4; no sorry/axiom. Text defects in 13/20. Findings only; restatements, sorries, kind changes and disclosures are put to the owner. Sampler fixed twice (docstring taken for a decl; proof paired with every block it cites), which re-pairs pass-1 B07. Next cursor --offset 60, 348 blocks remain.

## 2026-11-22 applicability review (owner instruction 2026-11-22; wave 2, session_01Qmmkt63qmS4AFFfqMq2Z2e)
**APPLIES**: the audit is method-only; its verdicts compare Lean to text and do not depend on physics rulings. Pass 3 (#9136) restated 8 blocks on owner ruling. Premise check against docs/coordination/owner-rulings.md on main: the bean rests on no retired premise (photon form, trefoil electron, convention C, z=1 Q_β base, census selection, absolute mass, muon pin A, virtual photons, adopted quark charges).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Merged `qou-5p7n` (Aug-2026 §3b disclosure backlog; `95jh` verified resolved on `main`, remaining 4 Lean/honesty items `cnd4`, `qou-1n7g`, `qou-9w89`, `qou-yl86` moved here).
- Merged `qou-j79y` (`Q-Drain-2` temporary batch shell retired; remaining Lean backing gap `qou-ja3t` moved here).
