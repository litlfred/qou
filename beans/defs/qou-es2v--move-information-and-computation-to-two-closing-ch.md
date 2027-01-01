---
# qou-es2v
$schema: bean/1.0.0
title: Move information and computation to two closing chapters of Volume I (issue 21446)
status: in-progress
type: feature
priority: high
created_at: 2026-12-28T22:38:53Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-aajn
---

Owner approval 2026-12-28 22:32Z, card cmsg_01H9cBvdoT3vcjHkS7QAyTqg2WBYQMLBgGLBzVLuhquEaC, option 'Approve, Information first'. Issue https://github.com/litlfred/qou/issues/21446. Plan https://claude.ai/artifact/SEqREPDFXzyFf2VELnRRhh.

- [ ] Information chapter (16 results), branch claude/project-thread-wzqxy9
- [ ] Computation: normal forms, confinement, binding, circuits
- [ ] Computation: electrical networks, after PR 21410
- [ ] Computation: finite duality
- [ ] Volume II: one-line applications in place of moved proofs
- [ ] After the Lean 4.35 port: path comments in QOU/Core/ObservableSubcategory.lean and QOU/InformationTheory/{ComputationalHorizon,JetHorizonTransfer,p_bandwidth_bound}.lean

2026-12-29: Information chapter is draft PR 21452. Computation chapter opened as draft PR 21460, stacked on it: normal forms and confinement levels done. Next: optimisation (LP/SDP), binding blocks, circuits; electrical networks after PR 21410; duality appendix last.
