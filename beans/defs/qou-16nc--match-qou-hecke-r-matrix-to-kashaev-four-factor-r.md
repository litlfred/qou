---
# qou-16nc
$schema: bean/1.0.0
title: 'Folding dictionary (a): match the QOU Hecke R-matrix with Kashaev''s four-factor R-matrix through J_N = <K>_N'
status: in-progress
type: task
priority: normal
tags:
    - pentagon
    - pachner
    - tracks-conj-pachner-pentagon-borromean
created_at: 2026-12-10T19:00:00Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'conj:pachner-pentagon-borromean'
    - 'conj:dilog-pentagon-is-associator'
---

Tracks `conj:pachner-pentagon-borromean` (folding dictionary, owner card selection 2026-12-10 relayed: *"C2 folding dictionary as beans"* — beans only, no new block). Read first: the conjecture carries the M2 audit verdict INTENT-MISMATCH (Pachner invariance forces the difference between decompositions to 0, contradicting its −3/4 claim; `docs/audits/2026-11-28-conjecture-audit-M2.md`), so this work restates the dictionary without the −3/4 identification. Corrected pentagon form (PR #13377): `Φ(v)Φ(u) = Φ(u)Φ(−vu)Φ(v)` for `uv = q·vu`, corpus `Φ_q(z)=∏(1−q^{−k}z)^{−1}`; Lean `QOU.FaddeevKashaevPentagon`. Analysis: coord/dilog-analysis.md §4 C2 (session 01EucfRpNM1Dk25meq51giGy). Photon ruling applies: the photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`, a Hecke element, not a knot diagram.

Task: state precisely how the QOU per-crossing Hecke factor at q = e^{2πi/N}, through the colour-N cabling and J_N(K; e^{2πi/N}) = ⟨K⟩_N (Murakami–Murakami 2001), relates to Kashaev's cyclic R-matrix, and whether that R-matrix factors as four Φ_q in the order of Kashaev, *Heisenberg double and pentagon relation* (q-alg/9503005, §3 eq. (3.5), ref key kashaev1996-heisenberg-double). Literature first: Kashaev 1995/1997, Baseilhac–Benedetti, McPhail-Snyder–Reshetikhin (already cited at conj:dilog-pentagon-is-associator). Never reorder factors without a commutation proof (owner ruling 2026-12-07). Output: a restated conjecture text, or a scope-limited (a) negative.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

_2027-01-01T20:30:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (b9cj drain, knot/volume/q-series lane; Carl 2027-01-01 "drain open conjectures milestons"). Settling under the owner relabelling rule of 2027-01-01 (#22398).

## 2027-01-01T21:00:00Z — settle verdict (thread "5₂ Kashaev: algebraic route and horn split", b9cj knot/q-series lane; main 0745b2f493e)
**The carrier block sorts as follows; the bean's research question stays open.** `conj:pachner-pentagon-borromean` has two clauses. (1) 'The Pachner 2–3 move realises the pentagon identity for Φ_q at the state-sum level': a known fact. Invariance of a Φ_q state sum under 2–3 is equivalent to the Faddeev–Kashaev pentagon (Kashaev 1994; Andersen–Kashaev arXiv 1109.6295 §§3–4), so it becomes a cited proposition. (2) 'The −3/4 coefficient matches the difference between the 2-octahedron and 8-tetrahedron decompositions': refuted by the M2 audit's own argument (Pachner invariance forces that difference to be 0), so it goes to the Recycle Bin, not to a remark. Relabel PR pending Carl's card. The bean's own task (matching the QOU Hecke R-matrix at ζ_N with Kashaev's four-Φ_q cyclic R-matrix through J_N = ⟨K⟩_N) is a research question, not a block. It stays open as the folding-dictionary bean.

## 2027-01-01T19:56Z — relabel merged: PR #22536 (Carl tap "Open all of them"). Note: the Olver comparison equation at a simple turning point is Airy, not Weber (corrected in the PR).
