---
# qou-z3rb
$schema: bean/1.0.0
title: Prove that the Bring QOU exists as an object (rem:brings-is-qou-passage)
status: completed
type: task
priority: normal
created_at: 2026-12-27T23:41:31Z
updated_at: 2026-12-28T04:27:03Z
parent: qou-uisz
---

Split from qou-olms (PR 21059). thm:descartes classifies the lifts and terminality up to gauge equivalence, but rem:brings-is-qou-passage still assumes that the Bring universe exists as a QOU object. Construct it, with every axiom checked in Lean over a commutative ring, or state exactly which axiom fails.

## 2026-12-27 23:42Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 03:25Z
Done in litlfred/qou#21156 (issue 21155), now with the merge manager. It proves thm:comodule-universe, thm:aether-filtration and prop:component-vacuum-sheaf in Lean, and removes the existence hypothesis from thm:descartes. Close this bean when the PR merges.



## 2026-12-28 04:27Z: litlfred/qou#21156 merged at 04:24Z
Closed.
