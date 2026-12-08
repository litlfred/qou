---
# qou-kcm3
$schema: bean/1.0.0
title: 'Library claims: Drinfeld 1991 Thm A'''', Le-Murakami rationality, Bar-Natan rational associator'
status: completed
type: task
priority: normal
created_at: 2026-11-29T11:27:42Z
updated_at: 2026-11-29T11:29:08Z
parent: qou-tbd6
---

Extract to library/<doc>/candidates.json with locators; FormalBridgeA.DrinfeldJimboConj cites Thm A'' p.3.

Done 2026-11-29: 4 claims added (Drinfeld A''; Le-Murakami Thm 8, rationality corollary, Phi_KZ MZV proposition). Findings: (1) FormalBridgeA.DrinfeldJimboConj is not Thm A'' nor a special case: needs Drinfeld 1990 Quasi-Hopf (Drinfeld-Kohno twist equivalence, not held), Thm B over Q, Thm A uniqueness; lacks an 'Phi is an associator' hypothesis; weight-preserving F is not in the source. (2) folio-assistant-sci scripts/cited-result-audit.py regexes RE_CITED_LINK/RE_CLAIM_ID/RE_LOCATOR accept only numeric theorem numbers, so theorem:A / theorem:A'' / unnumbered claim ids can never register as stated. (3) Le-Murakami Phi_KZ coefficient formula needs the PDF (Compositio 102 (1996) 41-64), not held.
