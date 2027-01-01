---
# qou-dwya
$schema: bean/1.0.0
title: 'GAP: PawLei-embedding independence of the transfer matrix'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:45Z
updated_at: 2026-12-30T11:55:00Z
parent: qou-uisz
---

prf:transfer-matrix-level-independence dropped the claim that two PawLei embeddings differ by a Hecke-centraliser element leaving tr_M unchanged; prove it or record it as conjecture. Also: the writhe normalisation uses half-integer powers of z z_-, so state its ground ring (adjoin square roots) per the generic-R convention.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-28 03:25Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 03:43Z
Done locally on claude/pawlei-embedding-independence, stacked on PR 21156. The card asking to open the PR is pending. The claim holds when each component of the closed braid keeps one embedding, and fails otherwise; embedding_independence proves both in Lean over any commutative ring. The reason that was dropped was wrong: the difference is an endomorphism of the tensor power, not an element of the Hecke centraliser. The ground ring was already stated in prop:transfer-matrix-level-independence part 3: units s, t with s² = z and t² = z₋.



## 2026-12-28 04:27Z
Approved by the owner: litlfred/qou#21173, with the merge manager. Close this bean when it merges.

## 2026-12-30T11:55Z — Status-Lag Closure (`qou-y48h` Round 3, Worker S7 `qou-sw29`)
Verified PR `#21173` merged onto `origin/main` at `5793ff10b3b191addd3a81d0eb36e01f6c51a3b9` (`folio/quantum-observable-universe/lean/MathlibExt/ColouredBraidRetract.lean`, `HeckeTemperleyLieb/ColouredHeckeTrace.lean`, `folio/meqou-standard-model/mass-theory/embedding-independence.{ts,md}`) with `0` Rule §13a conjecture references, fulfilling the `2026-12-28 04:27Z` close condition. Flipping `in-progress -> completed`.
