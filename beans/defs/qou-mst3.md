---
# qou-mst3
$schema: bean/1.0.0
title: 'Prove the metastable Markov chain theorem of Bovier, Eckhoff, Gayrard and Klein in corrected form in Lean'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T01:45:00Z
updated_at: 2026-12-23T03:05:14Z
parent: qou-fpjy
---

Claimed by thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), branch claude/metastable-exit-times-2026-12-23, library entry bovier-eckhoff-gayrard-klein2002#theorem:1.2 (Theorem 1.3 in the journal). The printed theorem is false: MetastableExitCounterexample.lean has a three-state chain. Proved in corrected form: MetastableExitTime.lean, MetastableEigenvalue.lean, MetastableExponentialLaw.lean, MetastableSaddle.lean. Not covered: bovier-eckhoff-gayrard-klein2004 (small-noise diffusions).

2026-12-23: PR #17918 merged at 02:54:50Z (9a39fbd3fcff). The counterexample and the corrected theorem are on main. The small-noise diffusions of Bovier et al. 2004 are not part of this bean.
