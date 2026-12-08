---
# qou-aycj
$schema: bean/1.0.0
title: 'G3.4-DJ: Dipper–James route — q-Schur standard basis, triangularity, generation, image = commutant'
status: todo
type: task
priority: normal
tags:
    - quark-state
    - schur-weyl
created_at: 2026-11-15T11:05:14Z
updated_at: 2026-11-29T10:23:58Z
parent: qou-qs0e
---

Stream 16 (Dipper–James route), parallel to stream 14 (#7864: complete reducibility + V=B·N + dimension sandwich). Owner via coordinator: also do dipper-james. Branch claude/g34-dipper-james-2026-11-15. Scoping and milestones DJ0–DJ5: docs/audits/2026-11-15-gl34-dipper-james-scoping.md. Nothing proved yet. Key finding: Doty–Giaquinto (arXiv math/0108046, now in library/) ASSUMES that U→S is surjective, citing Du 1995 and Jimbo 1986. No held source proves the generation step.

## 2026-11-15 takeover (session_01Qmmkt9G83BWVJD2uM6cPfq)
Owner re-scope: **extend G3.4 to any field with q not a root of unity** (option 1). Stream 14 (#7864) covers ordered fields; its only ordered-field step is F1 (`isCompl_dotPerp`). Char 0 first; char p also needs Hecke semisimplicity in char p (`isSemisimpleRing_hecke_generic` is `[CharZero K]`).
**DJ0 done:** `QOU/MathlibExt/Bicommutant.lean`, `centralizer_centralizer_eq`: for `A ≤ End_K V`, V fin-dim and semisimple as an A-module, `A'' = A`, over any field. lean-direct exit 0; axioms propext/choice/Quot.sound only.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-qs0e`: old parent `qou-gl34` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
