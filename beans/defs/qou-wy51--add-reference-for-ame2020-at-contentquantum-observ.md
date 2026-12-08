---
# qou-wy51
$schema: bean/1.0.0
title: Add reference for [ame2020] at content/quantum-observable-universe/mass-theory/mass-from-generato…
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:22Z
updated_at: 2026-08-15T15:28:02Z
---

Correction, not a new entry. The file header states that paper (I) at Chinese Physics C45 030002 is by W.J.Huang, M.Wang, F.G.Kondev, G.Audi, S.Naimi, and that paper (II) at 030003 is by M.Wang, W.J.Huang, ... The existing ame2020 entry carries the title and page of (I) but the author ORDER of (II) (Wang first instead of Huang). qou-mass/src/qou_mass/data/ame2020.json records the correct order, so the two disagree. Fix the author order on ame2020, and consider adding the (II) companion entry since binding energies are cited from it.

Source: `library/mass_1.mas20.txt` (`ame2020`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.
