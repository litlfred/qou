---
# qou-undc
$schema: bean/1.0.0
title: 'KZPullbackGenerators n=3: parked alternatives B (construct substrate connection as KZ pull-back) and C (common conjugator for all lassos)'
status: todo
type: task
priority: normal
created_at: 2026-12-03T22:42:44Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
---

Owner chose A on 2026-12-03 (~22:40Z): KZPullbackGenerators stays the single compiled open input for n = 3 (no instance). Parked alternatives from the card:
- B: construct the connection. Build the substrate connection as the KZ pull-back in a research thread; may not close.
- C: seek a common conjugator. Probe for one conjugator for all lassos, which would give the braid relation; current data says the lassos' conjugators differ.
Context: PR #11127, docs/audits/2026-12-03-triple-collision-residue-eigenvalue-route.md, docs/coordination/owner-rulings.md (2026-12-03 rows). Not a blocker on the mass path (Deligne FF and global KZ are off-path, PR #10934).

## 2026-12-04 — the class is equivalent to the Hecke quadratic (PR #11174, issue #11169)
Lean (sorry-free): `KZPullbackGenerators.iff_quad` (class ↔ ∀ i, T.g i² = h•T.g i + 1, via k := T.g i, u := 1), `of_heckeMonodromy`, `laurentModel` (rank-one Laurent tower inhabits it; theorem, not instance). So the named open content (substrate connection = pulled-back sl2 KZ) is not encoded in the type; B stays blocked on a framework connection object (qou-d0qq 2026-10-11); C is equivalent to the braid relation. Owner card pending: strengthen / keep / retire. Bean stays OPEN. Audit docs/audits/2026-12-04-kz-pullback-generators-equivalent-to-quad.md.

## 2026-12-04 — owner chose STRENGTHEN; KZPullbackGeneratorsKZ (PR #11176)
New class ties phi(T.g (iota j)) to a conjugate of kzGen3 c t j = kzHeckeRep 2 c t (sigma_j) (KZ monodromy on V⊗3). Derived sorry-free: kzGen3_quad, kzGen3_braid, image_quad, image_braid_of_common. No substrate instance; the remaining open content is a framework connection realising phi (qou-d0qq). Bean stays OPEN.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).
