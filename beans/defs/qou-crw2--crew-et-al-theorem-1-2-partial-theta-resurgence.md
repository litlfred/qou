---
# qou-crw2
$schema: bean/1.0.0
title: 'Crew–Fantini–Goswami–Osburn–Wheeler, Theorems 1.2 and 1.4: resurgence of partial theta series'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T10:35:00Z
updated_at: 2026-12-27T10:35:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids
`arxiv-2304.07001v3#theorem:1.2`, `#theorem:1.4` (then `#corollary:1.5`), cited in
`appendix-surreals/habiro-tail-archimedean-action.md`, `kashaev-surreal.md`, `st-is-median-resummation.md`.
Builds on the saved median-sum lemmas of the McSpirit–Rolen branch (qou-mr15, not merged).

Source issue found while reading: the radial limits in part (2) need the strange identity (3.9). For
`M = 5, k_1 = 1, k_2 = 2, b = 5, alpha = 1` the twisted mean `2(e(1/5) - e(4/5))` is not zero, so the partial theta
series has no limit there. The remark after the theorem, that the proof does not need the strange identity, holds for part (1).

## Done when

- [ ] inversion formula of the even partial theta series, decay at 0
- [ ] (1) explicit Borel transform, continued along every path that avoids the singular set
- [ ] (2) the median sum is the partial theta series, holomorphic on Re x > 0, with radial limits
- [ ] (3) the limit formula
- [ ] Theorem 1.4 (torus-knot characters)
- [ ] No sorry, standard axioms only, ratchets clean, merged
- 2026-12-27. Theorems 1.2 and 1.4 are proved in Lean (scratch files, axioms propext, Classical.choice, Quot.sound). Theorem 1.2 assumes only the vertical limits which the strange identity gives; Theorem 1.4 assumes nothing. Next: arrange into repository files, checks, card. Corollary 1.5 is open.
- 2026-12-27 12:10Z. Commit 65566eee26 on main 3c12f9a249 (local branch claude/cited-results-crew-1-2, patch in /mnt/project-files/cited-results/crew-1-2): all 139 modules compile, axioms propext, Classical.choice, Quot.sound; 16 ratchets clean (measured on 0b72776918 vs 2fca5ef184, before a file rename and the rebase), KG-UPDATE PASS, paper-preflight pass, deletion guard OK; the audit lists theorem:1.2, theorem:1.4, lemma:3.1, lemma:3.2, proposition:3.3 as proved. Owner card posted; not pushed before the tap.
- 2026-12-27. Owner card tap 12:13Z "Open it, merge when checks pass". PR 20696 opened, head a7975a590155da2bf406794b69563f7cbbad383d (DR-3387).
- 2026-12-27. PR 20696 merged at 12:48Z as 20a5bb673b612cf70b99715db766c49e73e8b759: Theorems 1.2 and 1.4, Lemmas 3.1 and 3.2 and Proposition 3.3 are proved on main. Closed. The comments print a wrong title for the paper; the right one is "Resurgence, Habiro elements and strange identities" (bib key crew2023); the correction is on the qou-ct15 branch.
