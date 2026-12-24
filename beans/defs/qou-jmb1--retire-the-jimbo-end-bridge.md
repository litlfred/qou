---
# qou-jmb1
title: 'Drain the admitted debt of the Drinfeld–Kohno corner step: JimboEndBridge and BraidRepBlockCorner'
status: in-progress
type: task
priority: normal
tags:
    - strangler
    - lean-formalisation
created_at: 2026-12-23T04:00:00Z
updated_at: 2026-12-24T02:13:31Z
parent: qou-stm0
---

Requested by the thread "Make the conjecture carriers honest statements". Admits are temporary (owner, 2026-12-19).

1. Restate `kzBlock_conj_cabledJimbo` and `strandBraid` over `Module.End`, so that `lean/BraidKnotOctonion/JimboEndBridge.lean` (10 Matrix uses, as reported by that thread) can retire to fsh-guts.
2. The 1 per-theorem unit in `QOU/Transcendental/HeckeTemperleyLieb/KZHolonomy/BraidRepBlockCorner.lean` (PR 17703, DR-1912; issue 17974).

## Done when

The matrix-use ratchet shows 0 for the bridge file, or the file is retired, and the per-theorem count of `BraidRepBlockCorner.lean` is 0.



## 2026-12-24 02:15Z claimed
Claimed by 'Derive electric charge from braid writhe'.
