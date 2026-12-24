---
# qou-wl21
$schema: bean/1.0.0
title: 'Prove Wenzl 1988, Lemma 2.1 (i)-(vi) in Lean'
status: completed
type: task
priority: normal
created_at: 2026-12-23T23:07:48Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). `BraidKnotOctonion/WenzlPath/Corollary.lean` cites Lemma 2.1 on the coefficients a_d(q); the parts it
uses are proved there, the full statement is not.

## Done when

- [x] (i), (ii), (iii), (vi) over a commutative ring
- [x] (iv) over an ordered field, (v) for q on the unit circle
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `wenzl1988#lemma:2.1`: `wenzl_lemma_2_1`, `QOU/Transcendental/BraidKnotOctonion/WenzlPath/LemmaTwoOne.lean`
