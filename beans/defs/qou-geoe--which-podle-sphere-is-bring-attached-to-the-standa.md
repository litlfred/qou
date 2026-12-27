---
# qou-geoe
$schema: bean/1.0.0
title: 'Which Podleś sphere is Bring attached to: the standard one or the equatorial one?'
status: completed
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T13:20:00Z
parent: qou-geoc
---

**Conflict recovered by the audit.** `computations/probes/bring_podles_parameter/RESULTS.md` finds, by exact computation, that the quantum trace algebra of Bring's systole torus matches only σ = τ = 0 in Koornwinder's spherical family, the **equatorial** Podleś sphere (c = ∞; that last identification is cited there, not checked). `PodlesStrongGrading`, the pullback audit of 2026-12-19 and the 2026-12-27 notes all use the **standard** sphere, the quotient by U(1).
The two are different algebras at q ≠ 1 and one at q = 1. The Hopf–Galois statement is proved for the standard one only.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The two uses are reconciled by a map or kept apart by name on every page, and each symmetry or no-go result says which sphere it is about.

## 2026-12-27, result (thread "Settle which Podleś sphere fits Bring")

**Verdict: neither, for q ≠ 1.** A flat quantization of Bring that receives a Podleś sphere with classical limit the degree-3 map would give a Poisson map. The sphere's bracket would then vanish at all 12 branch points. For every parameter c it vanishes only on one plane section, and the 12 icosahedron vertices are not coplanar. Lean: `PodlesFamilyBring.lean` (`poisson_vanish_at_ramified`, `height_zero_of_bracket_zero`, `icosahedron_not_coplanar`); that the limit is Poisson is by hand.

**Failed route, do not retry:** the equatorial match of `bring_podles_parameter`. It compares structure constants, shared by every one-holed torus. The central value is −2 for the sphere and 648 + 1050φ for Bring.

**Which no-go covers which sphere:** the subgroup and module-category results are about SU_q(2), so they hold for both. The isometry result is stated for c > 0. A₅ by algebra automorphisms is impossible on every Podleś sphere for q² ≠ ±1 (arXiv:1206.4417, Theorem B). Only the equatorial sphere keeps the antipodal map, which Bring's complex conjugation covers.

**Done:** the one page that tied Bring to the equatorial sphere, `bring-systole-torus-skein`, is corrected in text and title, and a search of the paper on main finds no other. Merged in PR #20624 (4fffd42dfa, 2026-12-27 13:16Z; cards of 11:29Z and 12:24Z).

Full note: [2026-12-27-podles-family-bring-cayley-closed-traces.md](https://github.com/litlfred/qou/blob/main/docs/audits/2026-12-27-podles-family-bring-cayley-closed-traces.md) (PR #20624, issue #20623).
