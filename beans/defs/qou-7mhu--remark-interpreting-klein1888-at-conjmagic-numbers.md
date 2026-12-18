---
# qou-7mhu
$schema: bean/1.0.0
title: 'Remark interpreting [klein1888] at conj:magic-numbers-bring'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:53Z
updated_at: 2026-11-29T10:24:43Z
parent: qou-vva9
---

Record that the S_5-stable-sublattice attribution at MagicNumbersBring.lean:29 is unverified against the cited work, whose subject is the icosahedron/A_5 and the quintic; the S_5 action on Bring's curve needs a separate source. Scope-(a): as read from the corpus alone the attribution is unsupported, not disproved.

Source: `klein1888` (bib key; PDF not committed to this repo)
Relevance: **undetermined** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-07 — source checked against the ingested Klein 1884 (https://claude.ai/code/session_01Qmmkt8v14tHunwjYgFuv7Y)

library/klein1884-ikosaeder, II.3 §10 (pp. 210–212, section sec-101): on the Hauptfläche the curve α = 0 "d. h. die Bring'sche Curve" has no double points, is irreducible, genus p = 4 (footnote), and the curves there go into themselves under the 60 even collineations (A5); II.3 §14 (sec-105) ties Bring's form to Hermite's normal form. So Klein 1884 supports Bring's curve with its A5 (and, as the symmetric-function curve, S5) action. It contains **no** classification of S5-stable period sub-lattices. The attribution at MagicNumbersBring.lean:29 ("klein1888 ... classification of S5-stable sub-lattices") stays unsupported; the S5 action is citable to klein1884 II.3 §10, and the S5 action on H1(B, Z) = 2·χ6 to Riera–Rodríguez 1992 (`QOU.BringsSurface.RieraRodriguez`). Citation change needs the owner's card (content).


## 2026-12-07 — done in PR #12851 (merged)

Owner card "Do both" (08:57Z). Citation in conj:magic-numbers-bring and MagicNumbersBring.lean now klein1884ikosaeder II.3 §10 and riera-rodriguez-1992.
