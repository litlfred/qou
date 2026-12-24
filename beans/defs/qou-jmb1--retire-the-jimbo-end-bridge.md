---
# qou-jmb1
$schema: bean/1.0.0
title: 'Drain the admitted debt of the Drinfeld–Kohno corner step: JimboEndBridge and BraidRepBlockCorner'
status: completed
type: task
priority: normal
tags:
    - strangler
    - lean-formalisation
created_at: 2026-12-23T04:00:00Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-stm0
---

Requested by the thread "Make the conjecture carriers honest statements". Admits are temporary (owner, 2026-12-19).

1. Restate `kzBlock_conj_cabledJimbo` and `strandBraid` over `Module.End`, so that `lean/BraidKnotOctonion/JimboEndBridge.lean` (10 Matrix uses, as reported by that thread) can retire to fsh-guts.
2. The 1 per-theorem unit in `QOU/Transcendental/HeckeTemperleyLieb/KZHolonomy/BraidRepBlockCorner.lean` (PR 17703, DR-1912; issue 17974).

## Done when

The matrix-use ratchet shows 0 for the bridge file, or the file is retired, and the per-theorem count of `BraidRepBlockCorner.lean` is 0.



## 2026-12-24 02:15Z claimed
Claimed by 'Derive electric charge from braid writhe'.



## 2026-12-24 03:24Z done in PR, close on merge
litlfred/qou#18697 (issue 18696) is with the merge steward. JimboEndBridge.lean is retired to fsh-guts/retired-lean/drinfeld-kohno/, and BraidRepBlockCorner.lean has 0 per-theorem debt. The matrix form of strandBraid keeps its name and signature because other files use it; the comparison theorems use braidEnd instead. Close when 18697 merges.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #18697 (`0ab59914a4c`, closes #18696): `BraidKnotOctonion/JimboEndBridge.lean` is retired (`fsh-guts/retired-lean/drinfeld-kohno/`), `BraidKnotOctonion/JimboOperators.lean` (155 lines, 0 sorry) and `QOU/Transcendental/HeckeTemperleyLieb/KZHolonomy/BraidRepBlockCorner.lean` (55 lines, 0 sorry) are on `origin/main`.
