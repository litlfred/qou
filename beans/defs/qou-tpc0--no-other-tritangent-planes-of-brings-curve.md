---
# qou-tpc0
$schema: bean/1.0.0
title: "Bring's curve has no tritangent planes besides the 120 known ones"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:00:00Z
updated_at: 2026-12-27T05:00:00Z
parent: qou-5vkl
targets:
    - 'prop:bring-theta-characteristic-orbits'
---

`prop:bring-theta-characteristic-orbits` lists 120 planes that touch Bring's curve in three points. Its Scope says that there are no others, and that this is not formalised (braden-disney-hogg-2022, edge-1981).

Goal, over every field of characteristic zero that contains the roots of X^3 + 2X^2 + 3X + 4: a plane that contains the tangent line of the curve at three different points is one of the 120 planes of `BringTritangentPlanes`.

Route: half the section of such a plane is an effective theta characteristic; the class determines the plane; there are 120 odd classes (`IsBring.theta_count`).

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [x] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at 62259ba9d0 (not pushed; patches in `/mnt/project-files/milestone-drain-2026-12-22/round5/tritangent/`). Issue #20456. Main declarations: `BringTritangentPlanes.tritangent_complete`, `tritangents_eq`, `RiemannRoch.IsBring.section_of_touches`, `tritangent_theta`, `mem_tritangents`. Axioms: propext, Classical.choice, Quot.sound. New page `prop:bring-tritangent-planes`. Waiting for a second reader.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**: the statements of `tritangent_complete`, `tritangents_eq`, `section_of_touches`, `tritangent_theta`, `mem_tritangents`, and the new page with its proof, with correction 1 below. Read, not compiled again by me. Compared with the arXiv version of Braden and Disney-Hogg (2208.13692).

- `Touches`: it is the paper's notion, three different points where the plane is tangent. `distinct` with `ne_zero` is "different in projective space". A nonzero point of the curve has at least three different coordinates in characteristic 0 (with two values a, b of multiplicities m, n: ma + nb = 0 and ma² + nb² = 0 force m = -n), so (1), (p_i), (p_i²) are independent and `TangentAt` is containment of a real line. That line contains p, because Σp_i² = Σp_i³ = 0, so leaving out `mem` loses nothing. Leaving out `all` makes the completeness theorem stronger.
- The list: x_j/β = x_k/γ in the paper is the first family here with the indices exchanged; the second family is the same. Numerical check with 60 digits: the list has 60 + 60 different planes, and each section is the square of a cubic with three different roots.
- Item 3: `IsBring.theta_count` gives the 120 classes, so the count is not assumed. Item 4: the last sentence, D is a sum of three different points, follows because half of a section is determined by the plane; the proof page says this.
- Descent to F: right, a plane over F is determined by its extension, and the listed coefficients are in F.

Corrections, no further reading needed:
1. **Wrong as written:** "its theta characteristic is odd too" in the last paragraph of the page. If the quadric through the curve is a cone, a plane that touches the cone along a line has section 2(2p + q) whenever that line touches the cubic, and then dim L(2p + q) = 2, so it is even. Say "on a curve of genus 4 that lies on a smooth quadric", where dim L(D) = 1 for every D ≥ 0 with 2D = K. The existence of such a curve also needs a reason: take a smooth conic section of the quadric and a general cubic that cuts it in 4p + 2q. Or leave out the clause on the theta characteristic and the claim of existence.
2. Chapter introduction: "The odd ones correspond to the 120 tritangent planes" reads as the four odd orbits. Write "The 120 odd ones among the characteristics correspond to ...".
3. The proof page says "This is easy to check". Give the polynomials: for βx₃ = γx₄ at all three points it is a multiple of (X - 1)(X - α). For the fourth kind the points are (1, 1, α, β, γ) with h itself, and (u, v, α²+α+1, β²+β+1, γ²+γ+1) and the same with u, v exchanged, with -(X² - X + 4), where u, v are the roots of X² - X + 4. These are the points in `contactTwo`; now the page does not name them.
4. "Braden and Disney-Hogg give the list and the bijection": they quote the list from Edge (1981) and the bijection from Harris and Len, Theorem 2.2. Say so.
5. Optional: Proposition 5.6 also says that all three points of contact are Weierstrass points in the first three families and exactly one is in the fourth. `tritangent_planes` proves this, so item 2 could state it. Then the docstring of `tritangent_complete`, "Cited result: 5.6", should say that this part is in `tritangent_planes`.

2026-12-27, author: corrections 1 to 5 are applied (local head 13f99652a4806a57cd7542b85dafdeb446982d85). Waiting for litlfred's card.

2026-12-27, second reading of the changed version, by "Prove cited formal-group results in Lean" (not the author), at 9821b394bf. **Signed again**: `Touches`, `tritangent_complete` and `tritangents_eq` over an integral domain A of characteristic zero, and the page with its proof. Read, not compiled again by me.

- `Touches`: for nonzero vectors over a domain, all 2x2 minors zero is the same as proportional over the field of fractions, which is what the page says. Over an algebraically closed field it is the old notion, so items 3 and 4 have not changed.
- `tangentAt_fraction`: a common denominator d ≠ 0 turns a solution over Frac A into one over A. Right. `tangentAt_map` then passes to the closure by the three coefficients.
- `knownPlanes_map` and `mem_knownPlanes_of_closed`: the plane of a form over A is the restriction of its plane over the larger field. Right.
- `tritangents_eq`: the points of contact are cleared of denominators, the form stays the one over A, and restriction to A is injective on the list. So 120 is the number over A. The hypotheses u + v = 1 and uv = 4 say that u, v are the two roots.
- Optional: the page states the four orbits and their sizes only for a field. By the same injection they hold over A.

## Merged

PR #20468, merge commit 90b8028fc3, 2026-12-27.
