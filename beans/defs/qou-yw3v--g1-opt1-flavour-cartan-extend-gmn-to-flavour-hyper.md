---
# qou-yw3v
$schema: bean/1.0.0
title: 'G1-opt1 (flavour Cartan): extend GMN to flavour hypercharge Y_f=B+S+C; derive strangeness S and charm C as KNOT CHARGES (higher Milnor / additional linking invariants) completing Q=I3+(B+S+C)/2. Builds on Y=B=mu-bar_123 (#4597) + T3 (#4618). FLAVOUR SU(3)/SU(4), not colour.'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-flavour
created_at: 2026-08-02T20:19:12Z
updated_at: 2026-12-16T22:45:49Z
parent: qou-8lxd
---


## Progress Update — 2026-11-16 (`litlfred/qou#8155`, `f3af82fd1d99fc5eb05c0bd46bbd812b46330432`)

- **Lean 4 formalization (`folio/quantum-observable-universe/lean/QOU/Eightfold/FlavourCartanOctetDecuplet.lean`, `0` `sorry`, wired into `QOU.lean`)**:
  - Formalizes `FlavourState` in cleared integer coordinates (`twoI3 = 2 I_3`, `threeB = 3 B`, `S`, `C`, `threeYf = 3 Y_f = threeB + 3 S + 3 C`, `sixQ = 6 Q`) and proves linearity of `sixQFromCartan` under composite hadron formation (`sixQFromCartan_combine`, `sixQFromCartan_anti`);
  - Proves exact satisfaction of $Q = I_3 + (B + S + C)/2$ across:
    * the 4 fundamental quarks $(u, d, s, c)$ (`quarks_flavour_cartan_exact`, where $s \sim T(2,5)$ carries $S = -1, C = 0$ and $c \sim T(2,7)$ carries $S = 0, C = +1$ alongside $B = 1/3$),
    * all 8 baryon octet states $(p, n, \Sigma^+, \Sigma^0, \Sigma^-, \Lambda^0, \Xi^0, \Xi^-)$ (`baryonOctet_flavour_cartan_exact`, $B = 1 = \bar{\mu}_{123}$),
    * all 10 baryon decuplet states $(\Delta^{++}, \Delta^+, \Delta^0, \Delta^-, \Sigma^{*+}, \Sigma^{*0}, \Sigma^{*-}, \Xi^{*0}, \Xi^{*-}, \Omega^-)$ (`baryonDecuplet_flavour_cartan_exact`),
    * all 8 pseudoscalar meson octet states $(K^+, K^0, \pi^+, \pi^0, \eta_8, \pi^-, \bar{K}^0, K^-)$ (`mesonOctet_flavour_cartan_exact`), and
    * 6 charmed baryons $(\Lambda_c^+, \Sigma_c^{++}, \Sigma_c^+, \Sigma_c^0, \Xi_{cc}^{++}, \Omega_c^0)$ (`charmedBaryons_flavour_cartan_exact`).
- **Probe & Witness (`computations/probes/flavour_cartan_octet_decuplet_degeneration_probe.py` + `flavour-cartan-octet-decuplet-degeneration.witness.json`)**: `allPassed: true` (`36/36` states verified, `q0Anchor: "independent"`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8155, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — half-twist word per chiral fermion (preregistered probe)

Branch `claude/braid-word-per-chiral-fermion-2026-12-15`, audit `docs/audits/2026-12-15-braid-word-per-chiral-fermion.md`. Under the named choice "the word of a k-line state of Λ(V ⊕ W*) is Δ_k (times the generation winding Δ_k^{2g})", with labels constant on closure components: Y, T₃ and chirality are read from the labels by the determinant-route charges on main and are independent of the generation winding; Δ_k carries every right-handed state and every left-handed weak singlet, and no left-handed weak doublet. Ruled neutrino σ₁ ∈ B₂ conflicts (Y ∈ {1, −2/3}). Owner card pending; no PR yet.

- 2026-12-15 12:55Z part 2 (owner tap "Both: vacuum neutrino + split word"), S1–S8 all hold: every sector of Λ(V ⊕ W*) has the split word Δ_a ⊔ Δ_b; ruled electron Δ₃ and neutrino σ₁^{±1} (on 𝟙𝟙, the Fock vacuum) kept; weak doublet = one free V strand, independent of the generation winding; the half twist alone never carries Q_L, L_L even with 𝟙 strands. Point for the owner: the ruled neutrino is the weak-singlet one; ν_L shares e_L's word σ₁σ₂σ₁ ⊔ 1. Branch claude/braid-word-per-chiral-fermion-2026-12-15; PR card pending.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — one-line scope (owner card "A. Probe 3 production gaps", thread "Probe lattice stiffness and anisotropy")
Scope: G1-opt1 (flavour Cartan): extend GMN to flavour hypercharge Y_f=B+S+C; derive strangeness S and charm C as KNOT CHARGES (higher Milnor / additional linking invariants) completing Q=I3+(B+S+C)/2. Builds on Y=B=mu-bar_123 (#4597) + T3 (#4618). FLAVOUR SU(3)/SU(4), not colour. Status todo; last recorded section before today: "2026-11-20 — claim released (W4 batch-PR triage, owner instruction)". Research or derivation, with no chore part; it stays open until a thread claims it.

## 2026-12-16 — Closed in PR #15272 (main @ 3d60f559bc8e)
Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`), 85-dps `mpmath` witness (`selected = "none"`, `fitted_parameters = 0`), and 6-part audit report merged onto `main` in PR `#15272` under owner Option-1 approval.
