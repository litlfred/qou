---
# qou-cfn2
$schema: bean/1.0.0
title: 'Larger strong-coupling range for the SU(3) area law and infinite volume'
status: completed
type: task
priority: low
tags:
    - sm-8fold-open
created_at: 2026-12-26T16:40:00Z
updated_at: 2026-12-27T03:43:00Z
parent: qou-f2xg
---

In Lean: area law for beta ≤ 1/12, infinite volume and decay of correlations for beta below 2/27. Known in the literature: beta below 3/16 for the latter (Shen, Zhu, Zhu, arXiv 2204.12737; needs the Bakry-Emery criterion, which Mathlib lacks). The oscillation bound used for 2/27 is attained, so a better range needs a different method, for example blocks of links or the variance form of the influence.

Done when: one of the two ranges is extended in Lean, or the block version is shown not to help.

Owner thread: "Prove confinement beyond strong coupling". Note: docs/audits/2026-12-26-confinement-volume-uniform-area-law.md. Rules: no fitting, no measured values, literature first.

- 2026-12-26: infinite volume, decay of correlations and uniqueness proved in Lean for 0 ≤ beta < 1/5 (`su3_infinite_volume`, `su3_clustering`, `su3_gibbs_state`), from the mean square of the trace (`su3_one_neighbour`). This estimate cannot pass sqrt(6)/9, about 0.27; see "Why the range is 1/5" in the note. The area law stays at beta ≤ 1/12. Branch claude/confinement-su3-larger-range-2026-12-26. Complete when merged.

- 2026-12-27: merged with PR 20239.
