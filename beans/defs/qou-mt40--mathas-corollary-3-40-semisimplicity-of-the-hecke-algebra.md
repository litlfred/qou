---
# qou-mt40
$schema: bean/1.0.0
title: 'Mathas 1999, Corollary 3.40: the Hecke algebra is split semisimple iff S = D for all shapes iff e > n'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T00:45:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`hecke-alg#corollary:3.40`, cited by `BraidKnotOctonion/HeckeWedderburnDecompInstance.lean`.

## Done when

- [x] The form on each cell module and its radical, for the Murphy basis
- [x] (iii) => (ii) => (i) => (iii) over every field, q = 1 and non-squares included
- [x] The step from the form to the splitting over a commutative ring
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `hecke-alg#corollary:3.40`: `hecke_split_tfae_field`, `BraidKnotOctonion/HeckeSplitCriterion.lean`

The step over a commutative ring is `hecke_split_tfae` in the same file.
