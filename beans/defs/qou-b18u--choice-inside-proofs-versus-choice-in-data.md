---
# qou-b18u
$schema: bean/1.0.0
title: 'Choice inside proofs versus choice in data: a stratum that reflects Mathlib''s floor'
status: in-progress
type: task
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-ifwe
---

27,420 S2 declarations touch neither ℝ nor ℂ. They get Classical.choice only because Mathlib uses it inside proofs (Fin.fintype, Finset.range, Field.toEuclideanDomain, Nat.instAtLeastTwoHAddOfNat). qou cannot remove that without changing Mathlib. Proposal: add a stratum, S2p, for declarations whose choice occurs only inside Prop-valued subterms, so that the data is computable and choice-free. The scanner would also track which subterms are proofs. That separates what qou can make constructive from Mathlib's floor. Research item. It decides how S2 is reported, and changes no content.


## 2026-12-03T13:56Z (session_0151ZZJy1AVkFZ7kVUxgipSw)

Proposal and proxy in PR #10961 (docs/audits/2026-12-03-constructive-strata-axioms-classical-noncomputable.md section 5): S2p = S2 with choice only in proofs; a computable def is compiler-certified choice-free in data, a theorem counts when its statement names no noncomputable or classical constant. On the restored cache: of 17,312 algebraic S2 declarations, 2,514 defs and 9,879 theorems are S2p, 4,919 are not. Scanner columns typenc/restbits/ncinherited added; not ratcheted. Owner options: report the proxy (recommended), build a sound proof-skipping walker first, or leave S2.

## 2026-12-07T17:30Z (session_01Qmmkt5JSL8XN7vNxhvt1L4)

Draft #11780 (choice-in-data 'databits' column and the s2p_* summary keys) is re-applied onto current main in PR #12969. The scanner runs on QOU.Core.AntipodeDetermined: 262 rows, exit 0. The full census on a refreshed cache is still to run.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).
