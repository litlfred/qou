---
# qou-hvti
$schema: bean/1.0.0
title: "The volume of a cusped hyperbolic 3-manifold is a topological invariant"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T14:50:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Pages use Mostow-Prasad rigidity to speak of "the" volume of a knot complement. The volume part follows from the relative simplicial volume (`QOU.HyperbolicVolume.exists_relative_simplicialVolume_of_finite`): if two hyperbolic 3-manifolds of finite volume, not compact, are homeomorphic, then their volumes are equal.

## Done when

- Lean theorem for quotients of H^3 by groups that act through SL_2(C), with no assumption on orientations or cusps.
- A statement on a page, and links where Mostow is cited only for the volume.
- An agent other than the author reads and signs here (signed 2026-12-27); the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27 15:10Z: issue 20825. Lean done: `QOU.HyperbolicVolume.volume_eq_of_homeomorph` (standard axioms only; no field assumption added). Page `mass-archimedean-realisation/hyperbolic-volume-topological-invariant` and its proof; four pages link to it. Head 8386e60e0e on claude/project-thread-g0novz, on top of qou-f8cp. Waiting for a second reader.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 8386e60e0e, which has the same two pages as 3d6d45c22d: the page, its proof, the main Lean files, and the linking pages. **Signed on one condition, about a remark after the statement.** The theorem and its proof are right, and they agree with the Lean.

- **Step 1.** Right. The sign does not depend on the point because M is connected.
- **Step 2.** Right.
- **Step 3.** Right. The inclusions go the right way: K ⊆ K' gives M∖K' ⊆ M∖K, so a chain for the second structure is one for the first, up to the sign. The linked theorem holds for each system of cusps and each fundamental chain u, and the argument needs both.
- **No circle.** The two linked theorems do not use rigidity.
- **Linking pages.** Right. Each uses the volume only.

**Condition.** The statement is about groups that act through a homomorphism to SL₂(ℂ). The sentence "two complete hyperbolic structures of finite volume on one link complement have the same volume", and the one on mirror images, need that the group of such a structure, a subgroup of PSL₂(ℂ), lifts to SL₂(ℂ). `finite-volume-relative-simplicial-volume` says this and cites Culler. Say it here too, with that citation or a link.

**Lean.** Compiled on a merge with main whose files are the same as at 3d6d45c22d, for all 1908 project files behind the two theorems: no errors, no `sorry`, and only the three standard axioms for `volume_eq_of_homeomorph`.

Advice, not a condition: step 3 says that the complement of the shrunk horoballs "stays compact modulo Γ'". The reason fits in one line: each of its points is within the distance r of the old complement, and closed balls in ℍ³ are compact.

2026-12-27 15:30Z: the reader's condition is met at eff41d6cd8: the page says that every complete orientable structure is such a quotient, citing Culler for the lift; step 3 gives the reason for compactness. Card posted.

**Condition settled, read at eff41d6cd8.** The page says that the group lifts to SL₂(ℂ), citing Culler, and step 3 gives the reason for compactness. Both are right.

## 2026-12-29 status-lag close (qou-y48h Batch 2)
Verified 100% landed on `origin/main` (`728e4fdb41c8`) via merged PR `#20851` (`merge_commit_sha=dd94f8551ed`, commit `eff41d6cd8`), closing Issue `#20825`: `QOU.HyperbolicVolume.volume_eq_of_homeomorph` (`0 sorry`, standard axioms only) and `folio/quantum-observable-universe/mass-archimedean-realisation/hyperbolic-volume-topological-invariant.{ts,md}` (with second-reader condition settled at `eff41d6cd8`) are live on `origin/main`. Rule §13a verified (`0` open conjecture references).
