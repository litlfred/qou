# Open nuclear-interactions conjectures, 2 Jan 2027

Twelve conjectures in `folio/meqou-standard-model/nuclear-interactions` are open on main
(0421f150a9). PR 22468 works on three of them, PR 22461 on two and PR 22403 on one, so this note
covers the six others.

## Literature

- The CVC Ward identity for the nucleon mass split: González-Alonso and Martin Camalich,
  Phys. Rev. Lett. 112 (2014) 042501. Both factors, g_S and m_d − m_u, are lattice inputs there.
- Degree-constrained subgraphs (b-matchings): Lovász and Plummer, *Matching Theory* (1986),
  ch. 10. The counting bound 2|E(H)| ≤ Σ_v min(b, deg v) is elementary.

## Verdicts

| Conjecture | Verdict | Lean |
|---|---|---|
| `qbeta-cvc-ward-reading` | As stated ("there are positive g_S, δm_q with \|ε\|Λ = g_S δm_q") it is equivalent to \|ε\|Λ > 0, which holds whenever Λ > 0 and ε ≠ 0. So it is proved, but it has no content beyond positivity. It says something only once g_S or δm_q is fixed apart from the split. Proposed: make it a remark (a reading), citing the lemma. | `CVCWard.exists_cvcWardReading_iff`, `exists_cvcWardReading` |
| `three-strand-port-cap` | P1 and the budget three follow from colour neutrality of an isolated bond. P2 on the whole network at equal bond energies: if one saturated placement exists, every lowest-energy placement is saturated. ⁴He = K₄ meets the premise. Still open: whether a saturated placement exists on the larger production clusters (computed, not proved), P2 with unequal channel energies (false, see `PortCapRestated`), and which joint placement the strand dynamics selects. | `PortCapNetworkSaturation.*` |
| `q-beta-transfer-eigenphase` | Stays a conjecture: a real existence question. The Hecke obstruction already rules out every rational element of H₃(q). | — |
| `deformed-level-pairing-shell` | Not attacked. Its proved parts are already in Lean (`DeformedLevelPairingShellOnPremises`); what is left is a comparison claim ("better described"). | — |
| `confinement-phase-boundaries` | Not attacked. Items 1 and 3 are partly proved in foundations; the rest needs SDP non-degeneracy at the aether parameters. | — |
| `droplet-isobaric-and-davies-nix-slope` | Belongs to the nuclear smoothing thread. | — |

No measured value enters any proof.
