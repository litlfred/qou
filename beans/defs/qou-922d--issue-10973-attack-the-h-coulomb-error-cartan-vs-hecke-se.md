---
# qou-922d
$schema: bean/1.0.0
title: 'Issue #10973: Attack the ³H Coulomb error: Cartan vs Hecke sector, graph-circuit Coulomb, cell radius c'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-05T10:38:00Z
updated_at: 2026-12-05T09:00:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10973 (no bean was named in it).
Merged PRs that reference it: #10906, #10965, #10967.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

**Question (owner, 2026-12-03):** How can we attack the Coulomb error? Is the error electromagnetic / Cartan? The charge is stored in the electrical graph: are we using at least the classical, if not the quantum, version of computing charge on a graph (graph circuit)?

**Evidence (why this is open):** with charge symmetry proved on the edge (#10965, pp = nn = np(T=1)), the whole ³H→³He binding-split error is Coulomb: model ΔE_C = 0.94817 MeV (`computations/coulomb_energy.py`, `mirror_displacement_mev(2,1,3)`) against AME 0.76376 MeV (comparison only), +24.1 %. Pieces: q-Hankel shape f = 0.520011 (derived, A ≤ 4), uniform ball for A ≥ 5 (imported), radius λ̄_π·A^{1/3} with coefficient c = 1 (selected). #10871 (merged, Conditional) already uses an infinite FCC lattice circuit Green's function, with a selected spacing d_Bor and a postulated factor q₀⁻².

**Plan (preregistered before any new number):**
1. Decompose ΔE_C into Cartan coefficient, EM unit, shape, radius coefficient, exchange; say derived / selected / unfixed.
2. Cartan vs Hecke sector: an exact identity for the mirror split of any pair energy, plus a fixed list of quantum (q-deformed) charge candidates.
3. Graph circuit: finite nuclear graph (Laplacian pseudo-inverse, grounded variant) and the infinite-lattice circuit already on main, for ³H/³He and ¹⁴C/¹⁴N.
4. A c-free test of the shape: the ratio ΔE_C(¹⁴C→¹⁴N)/ΔE_C(³H→³He), including the derived p-shell shape (test only, not wired).
5. Try to derive c, or show it 

[... truncated; see the issue]

## 2026-12-05 — answered by PR #10975

PR #10975 answers the Cartan-vs-Hecke question; it is complete and in the merge train but NOT yet merged (checked 2026-12-05), so this bean stays todo until it merges. What stays open after it is length c / spacing d, which belongs to qou-mbfv.
2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open: the attack itself is open PR #10975 (Cartan vs Hecke, graph circuit, cell radius c). The merged PRs are context only (#10965 charge symmetry, #10967 chiral holonomy negative).

## 2026-12-05 — closed

PR #10975 merged (verified on GitHub). The remaining length c / spacing d goes to qou-mbfv and the bond-length thread.
