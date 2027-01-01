---
# qou-vpqf
$schema: bean/1.0.0
title: Rename the 24 Lean names declared in two modules, so the whole library imports at once (issue 20905)
status: completed
type: task
priority: normal
created_at: 2026-12-27T18:25:06Z
updated_at: 2026-12-27T21:47:34Z
parent: qou-5vkl
---

litlfred/qou#20905 lists 24 Lean declaration names that appear in two modules. Because of them the whole library cannot be imported at once. One pair is confirmed with Lean; the others come from a text scan. This is a non-math chore: confirm each pair with Lean, rename or merge the duplicates, and update the references.

## 2026-12-27 18:25Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-27 21:48Z: litlfred/qou#20982 merged
Closed.
