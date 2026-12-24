---
# qou-afvf
$schema: bean/1.0.0
title: Illustrate the braid and closure of every identified particle
status: completed
type: task
priority: normal
created_at: 2026-11-29T14:06:47Z
updated_at: 2026-12-22T13:34:20Z
parent: qou-ftm4
---

Owner ruling 2026-11-29 (docs/coordination/owner-rulings.md): every particle the paper identifies gets an illustration of its braid and its closure.

Done in PR claude/braid-closure-figures-2026-11-29: electron (σ₀σ₁σ₀, Hopf), muon (σ₀⁴σ₁⁻¹, T(2,4)), figure-eight / Higgs field ((σ₀σ₁⁻¹)², 4₁), tau candidates C0 (Whitehead) and C2a (T(2,6)), and five operator products of H₃(q). Generator: computations/figures/braid_closures/ (draw_braids.fig takes a word and a simplified-panel kind).

Still to draw, from the knot-particle dictionary tables 1-4:
- neutrino (trivial word 1), photon (the photon is the element 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹, not a single word: decide what to draw, owner call)
- gluon σ₀² (B₂), W σ₀⁴ (B₂), Z σ₀⁶ (B₂), Higgs boson σ₀⁸ (B₂)
- strong binding σ₀⁹ (B₂), colour binding (σ₀σ₁)⁴, weak (σ₀σ₁)⁵
- quarks (Borromean-linked unknots) and the nucleon words in particle-interactions
- positron and antineutrino (mirrors)

Corpus points to raise with the owner, not to edit silently:
- C2a closes to T(2,6), the same link the dictionary gives the Z boson.
- The Higgs boson is T(2,8) in table 2 while the Higgs field is 4₁ in table 3.
- The photon row in table 3 says 1, but the ruled photon is a four-term Hecke element.

## Drain note 2026-12-15

Largely covered by open PR #14287 (particle catalogue as the one source; atlas and ladder inserted). Complete it when #14287 merges. (thread "Draw the nine paper figures".)

## 2026-12-22T13:34Z thread "Drain the exposition backlog lane"

## 2026-12-22 closed (exposition lane), checked on main b1a81f4928
PR #14287 merged 2026-12-16. `fig:particle-dictionary-atlas` (figures/particle-dictionary/annex-grid.svg) draws "Every particle that the dictionary assigns a braid word ... closed (left) ... and open (right)", generated from crates/qou-particles/particles/*.json: leptons and mirrors, W, Z, Higgs boson and field, mesons, proton and neutron (Borromean). "The photon is drawn as its four weighted terms"; quarks, gluon octet and graviton are not single words and are listed at the foot.
The three points to raise are settled: tau and Z are separated by strand count (ruling 2026-12-07 N31, tau word confirmed 2026-12-04); the Higgs rows carry a 2026-12-04 ruling; the photon row is now the four-term element.
