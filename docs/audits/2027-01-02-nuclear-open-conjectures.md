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
| `three-strand-port-cap` (larger clusters) | Saturated placements with budget three exist on the production clusters exactly for even A from 8 to 60, and for A ≤ 5 (exact integer search over the production bond graphs; a committed probe needs preregistration first). None exists for odd A ≥ 7, by parity: Lean `not_saturated_of_odd`. None exists for A = 6: Lean `sixCluster_not_saturated`. So P2's premise fails on every odd cluster and on ⁶Li, and P2 cannot give the budget there. | `PortCapNetworkSaturation` |
| `three-strand-port-cap` (unequal energies) | P2 holds when the bond energies lie in [m, M] with (N − 1)·M < N·m, where N is the number of bonds of a saturated placement. Lean: `saturated_of_maximal_weight`. The window needs M/m < N/(N − 1), already below 1.2 at ⁴He (N = 6). At the isospin-projector ratio 3.31 (audit 2026-12-27-unequal-bond-strengths) P2 fails at ⁸Be and ¹²C. | `PortCapNetworkSaturation` |
| `three-strand-port-cap` (equal energies) | Already on main: the budget three from neutral bonds (`NeutralBondBudget`) and saturation when every nucleon gets three bonds (`PortSaturation.saturated_of_ge_full`, audit 2026-12-27-port-saturation-split, clusters 4He, 8Be, 12C, 16O, 20Ne, 40Ca). New here: the graph form with min(b, deg) (`saturated_of_maximal`) and the K₄ witness. An earlier draft of this branch restated the neutral-bond lemmas; they were dropped as duplicates. | `PortCapNetworkSaturation` |
| `q-beta-transfer-eigenphase` | Stays a conjecture: a real existence question. The Hecke obstruction already rules out every rational element of H₃(q). | — |
| `deformed-level-pairing-shell` | Not a mathematical conjecture. It specifies a shell-and-pairing term (a level scheme, Strutinsky and Lipkin–Nogami settings, a deformation grid); its proved parts are in Lean (`DeformedLevelPairingShellOnPremises`). The remaining claim, "better described for A ≥ 100", is a comparison with measurement, which cannot be proved. Under the one rule it is a choice: a definition, with its rows Selected. That goes to the thread "Derive the selected choices". | — |
| `confinement-phase-boundaries` | Items 1 and 3 are proved in foundations, item 3 under primal and dual non-degeneracy. Item 2 (strict complementarity on every phase) holds only for generic data: Alizadeh, Haeberly and Overton, Math. Programming 77 (1997) 111–128, show that strict complementarity and non-degeneracy are generic for SDP, not universal. So item 2 can fail at isolated q inside a phase, and "on each phase" needs a generic-q proviso. What stays open is whether the aether's Gram data is non-degenerate at the parameters used. Not attacked in Lean. | — |
| `droplet-isobaric-and-davies-nix-slope` | Belongs to the nuclear smoothing thread. | — |

No measured value enters any proof.

## Pages (owner card 2027-01-02, "Both pages, one PR")

- `conj:qbeta-cvc-ward-reading` is now `rem:qbeta-cvc-ward-reading`.
- New `prop:port-cap-network-saturation` with its proof. The P2 paragraph of `conj:three-strand-port-cap` is corrected: it said a saturated placement exists on every cluster from ⁴He to ⁴⁰Ca, but only six clusters were checked.
- `definition-index.md` still lists the old conj: label: its generator writes to a path that no longer exists (eight stale rows on main already).
