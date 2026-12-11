# Quantum pressure, the electrical-network reading, and nuclear β-decay (2026-12-03)

Issue #10905, PR #10906. Owner question (13:16Z): *"can quantum pressure now help with beta
decay deuteron? can we use electrical network + beta decay viewpont?"*

## 1. What the network reading gives (proved)

On a weighted graph, `−(Δa)_A = Σ_B κ_AB (a_A − a_B)` is the current leaving `A` at
potentials `a` (conductances `κ`). So:

- `Q_A = −(Δa)_A / a_A` is the conductance to ground that makes `a` a Kirchhoff solution at `A`.
- The Fisher identity `2 Σ a² Q = Σ κ (a_A − a_B)²` is Tellegen's power balance.
- **New, sorry-free:** `qp_starMesh` / `lapOn_starMesh`. Eliminating a vertex `v` with
  `(Δa)_v = 0` by the star–mesh step of `prop:kron-reduction` leaves `Q` unchanged at every
  other vertex. Hiding a vertex that draws no current does not change the visible pressure.
  This ties the pressure to the Kron-reduction material of the quantum-networks chapter.

All of this is dimensionless. Nothing in it fixes an energy unit.

## 2. What nuclear β-decay needs

Nuclear Q-values are the free neutron Q-value minus a binding difference (identities of
masses; comparison layer only, not used in any proof):

| decay | identity | value (keV) |
|---|---|---|
| ³H → ³He e⁻ ν̄ | `Q_β(n) − [B(³H) − B(³He)]` | 782.333 − 763.755 = 18.578 |
| p p → d e⁺ ν | `B_d − Q_β(n) − 2 m_e` | 2224.566 − 782.333 − 1021.998 = 420.235 |

Sensitivity to the weak vertex, using the 9-strand value `Q_β(n) = 781.399` keV
(conditional on C9-F, C9-H, C9-Λ):

- ³H: 17.644 keV, **−5.03 %**. The −0.12 % miss on `Q_β(n)` is magnified ~42× because the
  tritium Q-value is a small difference.
- pp: 421.169 keV, **+0.22 %**. Here everything else is `B_d`.

So for the deuteron, the open quantity is `B_d` itself (deuteron ruling A, 2026-08-29: not a
hyperbolic-volume term; the Gram/SDP route was a scope-(a) negative). For tritium it is the
mirror difference `B(³H) − B(³He)`, which is mostly Coulomb and is the open
EM-charge-term-unit gap. Neither is a weak-vertex question.

## 3. Does pressure or the network close either?

Not by itself (scope (a): these constructions alone).

- **Pressure.** `Q` is a ratio of Laplacian to amplitude. It carries no energy unit, and the
  C9-H probe (`c9h_zero_quantum_pressure_probe.py`) shows a zero-pressure rule only restates
  a choice of amplitude.
- **Network, proposal only.** Effective resistance `R_eff(p, p')` between proton sites is a
  volume-free distance on the nuclear graph and a natural candidate for the "categorical length"
  the Coulomb term lacks (`docs/audits/2026-06-03-em-linking-invariant.md`). Two things block
  it: (i) there is no canonical nuclear graph yet. The single-crossing chain bonds were
  superseded on 2026-11-15, and the γγ-selected word per nucleus is pending (#7876).
  (ii) An energy unit is still needed, which is the same gap as the charge-term unit. A
  unit-free test would be a ratio of mirror differences across two mirror pairs, which needs
  (i) for two nuclei.
- **Rates.** The 9-strand thread (PR #10926) reads the neutron lifetime as a fast-charging
  network that drains through one high-resistance weak edge. That concerns lifetimes, not
  Q-values.

Per the owner ruling of 2026-12-03, the resistance-distance proposal must become a Lean
conjecture class with real content before anything is wired. It is not wired here.
