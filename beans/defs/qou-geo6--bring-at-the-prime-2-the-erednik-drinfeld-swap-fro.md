---
# qou-geo6
$schema: bean/1.0.0
title: 'Bring at the prime 2: the Čerednik–Drinfeld swap from the triangle group to the icosians, with literature intake'
status: in-progress
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T05:10:00Z
parent: qou-geoc
targets:
    - 'prop:bring-length-spectrum-traces'
---

Expected: interchanging a real place with the prime 2 turns A = (−1, φ) into the icosian algebra, so Bring's 2-adic uniformisation is by icosians and the sphere's symmetry group appears on Bring itself.
**Conditional** on Čerednik's totally real case. Boutot–Carayol state it over ℚ only, and Boutot–Zink was not read. It holds up to an unramified twist.
The library holds none of Takeuchi 1977, Vignéras, Čerednik 1976, Drinfeld 1976, Boutot–Carayol, Boutot–Zink. Takeuchi and Clark–Voight are already cited by prop:bring-length-spectrum-traces.
The direct route is qou-geo5.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Verdict 2026-12-27

**Exact theorem found and checked.** Boutot–Zink, arXiv:2212.06886 (2022), Thm 1.1 = Thm 6.7 and Cor. 6.8, is Čerednik's totally real case: D split at exactly one real place, ramified at p₀, K_{p₀} maximal, K^p sufficiently small; Ď = D with the invariants at p₀ and χ₀ exchanged; components Γ̄_g\Ω̂ with Γ_g = {d ∈ Ď^× ∩ gK^{p₀}g⁻¹ : ord det d = 0}; descent datum id × τ × Π⁻¹ (the unramified twist).
For Bring: F = ℚ(√5), p₀ = (2) inert (𝔽₄), D = (−1, φ) ramified at {φ′, 2}, level √5 only, Ď = the icosian algebra. All hypotheses hold except that "sufficiently small" is met by descent from a smaller normal level (by hand, to check). Sh_K has two geometric components (𝔽₅^×/⟨φ²⟩ has order 2); Bring is one.
Second reading of the direct proof (quantum-space thread): all three steps hold. The step "exactly two icosahedral groups contain a given A₄" is reproved in characteristic 0 (24/12 = 2 over K̄; rationality from the trivial centraliser; 1 + i exchanges them), since the mod-2 version had a gap. So the direct proof and Boutot–Zink are two independent routes.
Left: library intake of Boutot–Zink (not done; needs a PR, so ask).

Notes: `/mnt/project-files/bring-primes-2026-12-27/results.md` (thread "Connect Bring's surface through its primes"); Lean `BringFigureEightBridge.lean` in the same folder (no sorry, standard axioms, commutative rings).

## Done when

The sources are ingested, the exact theorem over ℚ(√5) at 2 is quoted, and its hypotheses are checked for Bring.
