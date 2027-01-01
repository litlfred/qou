---
# rt2f
$schema: bean/1.0.0
title: 'Keystone W_λ carrier, route 2: colored Ẑ / F_K(x,q) knot-complement blocks (owner-gated)'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-03T00:40:00Z
updated_at: 2026-12-15T12:40:00Z
parent: b9cj
---

## Context

Successor to `s013` (closed 2026-07-03). The keystone value question — what realizes
`bwS0(λ) = d_q(λ)/D` (`BWVacuumRowIsHecke`) — was answered NEGATIVELY for every
constant geometric carrier: the Σ(2,3,5) false-theta S-matrix is D=2 with golden-ratio
row (#3208); the count-matching Σ(3,4,5) row is (1, √2, φ, √2φ) (refuted); and the
**constancy exclusion** closes the whole Seifert/plumbed S-matrix class — constant
algebraic entries (sine products, no q in Hikami eq. 3.8) cannot equal the
nonconstant-in-q family d_q(λ)/D (invariant: [4]_q strictly increasing for q>1).
Audits: `docs/audits/2026-07-02-keystone-valuemap-genuine-smatrix.md`,
`docs/audits/2026-07-03-keystone-route1-closed-route2-scoped.md`.

## The task (route 2 — the surviving type-correct class)

The carrier must be a **q-function family**. Concrete candidate: the two-variable
knot-complement blocks **F_K(x, q)** (Gukov–Manolescu; GPPV framework — radial-limit
theorem proved for negative-definite plumbed manifolds by Murakami,
`library/arxiv-2205.01282v2/2205.01282v2.pdf`; Seifert resurgence machinery in `library/arxiv-1811.05376v4/1811.05376v4.pdf`).
The λ-dependence enters through the colour variable x: state the x-specialization
hypothesis class realizing `bwS0(λ; q)` at real q₀ > 1, THEN probe.

## Discipline (formalize-first — this is new corpus infra)

1. **State before computing:** the hypothesis class (which x-points ↔ which λ ⊢ 5) and
   its invariants (transpose-symmetry λ↔λ′; the self-conjugate (3,1,1) = [4][3]/[2]
   discriminating block; q→1 classical dims 1,4,5,6; bar/chirality ℤ₂).
2. **Prune with invariants first** — the same gates that killed rounds 1–3 (constancy;
   L-value monotonicity; 1-dof overdetermination) apply to any candidate specialization.
3. No F_K formula from memory: build against the uploaded papers (+ Gukov–Manolescu
   when uploaded), validating each specialization against a known invariant (e.g.
   F_{4₁}, F_{trefoil} known expansions) before use.
4. Owner-gated: opening F_K infrastructure is a real tranche; coordinate on
   `docs/coordination/s5-so3-keystone.md` and #2503 (DG session's
   `QBesselRadialPartRealization` obligation class is the Lean-side target this would
   instantiate or refute).

## Cross-refs

- Constancy exclusion + Σ(3,4,5): `computations/probes/keystone_route1_sigma345_constancy_s013.py`
- Genuine S-matrix: `computations/probes/keystone_valuemap_genuine_smatrix_s013.py`
- Lean obligation (sibling DG session): `QOU/BraidKnot/KeystoneQBesselRadialTarget.lean`
- Ledger: `docs/coordination/s5-so3-keystone.md`
- Papers: `library/arxiv-math-ph-0405028v2/0405028v2.pdf`, `library/arxiv-1811.05376v4/1811.05376v4.pdf`, `library/arxiv-2205.01282v2/2205.01282v2.pdf`,
  `library/zagier-the-dilogarithm-function/zagier-the-dilogarithm-function.pdf`


## 2026-11-18 — Round 67 PR #8429 (`claude/round67-devacuify-6qbv-b9cj`)

- PR: https://github.com/litlfred/qou/pull/8429 (`309fbd8f12dcf4d789f3437e4bedf0425965e331`, C1 `202ce0a6f5124bc5df548850fb8706709c33eae1`)
- Probe: `computations/probes/round67_devacuify_6qbv_b9cj_probe.py` (`scriptHash = scriptSha256 = 33016f917e977bd9e4a22e14e192b44ea617b7cd335221741598e8aee1a1a640`, `dps = 80`, `allPassed = true`)
- Directory-mode static audits: `0 CRITICAL, 0 major, 0 advisory` across all 6 scripts; `0` `sorry` and `0` `axiom`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2027-01-01T17:48Z — scrapped (owner card tap, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMV7NquM9jnX4dJRMRFsSNtc, option "Scrap both, with a note")
The target, `conj:s5-so3-fiber-action` (the s5-so3 keystone), is no longer a block on main (0745b2f493e). Only old author notes in .ts files mention it. No open statement depends on this F_K / colored Ẑ route. The history above and the ledger docs/coordination/s5-so3-keystone.md stay as the record. Thread "5₂ Kashaev: algebraic route and horn split".
