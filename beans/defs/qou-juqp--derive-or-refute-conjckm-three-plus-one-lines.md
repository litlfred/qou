---
# qou-juqp
$schema: bean/1.0.0
title: 'Derive or refute conj:ckm-three-plus-one-lines (four C5 lines of H^{1,0}(Bring) = three generations + one coupling)'
status: todo
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
    - ckm
created_at: 2026-12-18T18:50:00Z
updated_at: 2026-12-18T18:50:00Z
parent: qou-8lxd
---

Tracking bean for conj:ckm-three-plus-one-lines (folio/quantum-observable-universe/appendix-standard-model/ckm-three-plus-one-lines.ts), added on PR #15461 after owner card 2026-12-18 18:36Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMXcU61QyDe8vsAcKaoXoAKu, verbatim option "Name both, keep attacking"). Premise: the four non-zero C5 charges on H^{1,0}(Bring) split as three generation lines plus one coupling line, the quark spurion carrying the charge of the coupling line. Proved around it: `zmod5_no_negation_stable_triple` (no A5/D5 or real reason picks the triple), `zmod5_dropped_charge_is_step`, `zmod5_unit_scaling_adj` (the split is unique up to S5). Lean class `QOU.StandardModel.CkmCyclicSelectionRuleTexture.ThreePlusOneLinesPremise` (zero instances). Dossier: /mnt/project-files/sm-conditionals-s2-2026-12-18/B-ckm.md §6b-§6c; audit docs/audits/2026-12-18-sm-conditional-ckm.md.

## Done when

A Bring reason that selects one C5 line of H^{1,0} as the coupling line (it must break D5 = N_{A5}(C5), by R6) is proved (narrative + Lean, no sorry), or a sharp no-go, or the owner retires the premise to fsh-guts. A proof would derive the nearest-neighbour texture of conj:common-scale-skew-cayley-ckm-texture from Bring data.

## 2026-12-19 note (thread "Find what fixes the CKM CP sign", PR 15808)

Stabiliser table, exact (probe computations/probes/ckm_coupling_line_stabiliser_probe.py, audit docs/audits/2026-12-19-ckm-coupling-line-stabiliser.md): for every C5 and split, H ∩ N(C5) acts on the four lines by all units for S5 and S4, by ±1 for A5 and for the 3+2 split S3×S2, and trivially for S3×1 (weak strands labelled). So the unordered weak pair leaves a pair {d,-d}; labelling up/down is the minimal listed datum that can mark one line. Candidate rule (not derived): the ζ^k-eigenline of the unique g ∈ C5 with g(u)=d. Scope (a). Still open; owner card on whether to add a remark + Lean.


2026-12-19 (later): owner card "Yes, remark plus Lean" done in PR 15808 head 2a9ac0fdc5: rem:ckm-coupling-line-stabiliser + QOU/StandardModel/CkmCouplingLineStabiliser.lean (3+2 split acts by +-1, labelled weak strands trivially; sorry-free). Premise still open: which line the labelled strands mark is a choice. Bean stays open.
