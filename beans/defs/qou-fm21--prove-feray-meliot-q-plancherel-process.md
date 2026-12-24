---
# qou-fm21
$schema: bean/1.0.0
title: 'Prove Féray-Méliot 2012, Definition-Proposition 2.1 (the q-Plancherel process) in Lean over every commutative ring'
status: completed
type: task
priority: normal
created_at: 2026-12-23T23:03:42Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). `HeckeTemperleyLieb/CoherentBranchingFraction.lean` cites arXiv 1001.2180v2, Definition-Proposition 2.1,
for every level and proves only the step from level 3 to level 4.

## Done when

- [x] The transition weights of the process sum to one at every Young diagram
- [x] The law after n steps is the q-Plancherel measure
- [x] The weights are nonnegative for q > 0
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-1001.2180v2#proposition:2.1`: `feray_meliot_proposition_2_1`, `BraidKnotOctonion/QPlancherelProcess.lean`
