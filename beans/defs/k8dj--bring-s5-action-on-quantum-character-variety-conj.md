---
# k8dj
$schema: bean/1.0.0
title: 'Bring S5 action on the quantum character variety: conjecture, statement only'
status: todo
type: task
priority: low
created_at: 2026-12-10T18:49:54Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'conj:bring-factorization-homology-s5-action'
---

Tracking bean for `conj:bring-factorization-homology-s5-action` (speculations paper, chapter q-geometric-langlands, section "q-Local systems"; branch `claude/bzbj-bring-s5-conjecture-2026-12-10`).

Owner card 2026-12-10, verbatim option: "C1 Bring S₅ action (statement only)". The conjecture is stated only, with no computation.

What is settled (stated in the block):
- S5 is a subgroup of Mod(Σ4) and acts on the factorization homology of Rep_q(sl2) over Bring's surface by linear (not braided) autoequivalences (Ben-Zvi–Brochier–Jordan 2018, J. Topol. Thms 1.5 and 1.7; Selecta Thm 1.1).
- H1(Σ4;Q)^{S5} = 0 because Σ4/S5 has genus 0, so no gluing pattern carries S5 as a permutation of its 8 handle generators. (This corrects the external note's milestone "explicit S5 permutation action on the handle generators".)

Open, and the condition for any future work: construct an S5-invariant functional ω on End(Dist) from categorical data alone (a handlebody state breaks S5). Name ω BEFORE any computation; choosing among states by matching ζ5 period ratios is fitting and is not allowed.

Done when: the block lands in the speculations paper, or the owner retires it. Promotion to compute needs a new owner card.

Source: analysis /home/claude/coord/bzbj-analysis.md (§2 claims 25–31, §5 C1).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.
