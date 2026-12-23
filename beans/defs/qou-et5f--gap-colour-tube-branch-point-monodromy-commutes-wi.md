---
# qou-et5f
$schema: bean/1.0.0
title: 'GAP: colour-tube branch-point monodromy commutes with the Jimbo colour braiding (conj:colour-tube-monodromy-braided)'
status: completed
type: task
priority: normal
created_at: 2026-11-22T21:50:06Z
updated_at: 2026-12-23T16:45:00Z
parent: qou-0uga
---

Owner card 2026-11-22: prove the singlet is kept by any braid-commuting map (done, ColourRelabel.braid_commuting_fixes_singlet, PR #9130) and state the monodromy link as a conjecture. OPEN: show the colour cubic of def:color-tube-fibers carries a flat connection whose branch-point monodromy on (K^3)^{⊗3} commutes with R12, R23 (expected: quantum Weyl group corrected swap, Lusztig 1993; Drinfeld-Kohno). Known: the bare swap does NOT commute at q^2 != 1 (swap_braid_commuting_imp). Next honest step: write the explicit quantum Weyl element T_s on V^{⊗3} for gl3 and check it commutes with R12, R23 (27x27, finite check) before attempting the geometric link.



2026-11-23 (PR #9163, a091ea296): colour ⊗ flavour monodromy splits (BridgeAColourSplit), and Drinfeld–Kohno for C^d is proved (KohnoAssemblyGL). colourC3_flavour_monodromy_conj discharges the colour step for C^3 with no hypothesis. Still open, so this bean stays open: the vanishing of the mixed P_c·P_f term in the Lagrangian pair residue (both couplings generic).

2026-11-23 (WS2 consolidation): Consolidated BridgeAColourSplit + KohnoAssemblyGL into READY PR https://github.com/litlfred/qou/pull/9187 (76a0d2e6187). Bean stays open for vanishing of the mixed P_c*P_f residue term.



2026-11-29 (PR #10057, merged): the explicit Lusztig quantum Weyl element T on K³ is done (QuantumWeylColourSwap.lean, sorry-free): T commutes with R12 and R23, fixes ε_q exactly, and is not a multiple of a permutation unless q² = 1. This is the 'next honest step' above. Still open: the geometric half (tube branch-point monodromy equals T) and the mixed P_c·P_f residue term. Bean stays open.

2026-12-23: CLAIMED by thread "Prove cited quantum-group results in Lean" (lane R5-N1). The geometric half is settled by qou-t3cm (the monodromy is conjugate to the quantum Weyl action). What is left is a joint intertwiner: one operator that carries the KZ monodromy of the strands to R-check AND the Casimir monodromy to the quantum Weyl operators. Plan, for any number of strands n and colours k, q not a root of unity: the two monodromies commute; take matrix units e^l_{ij} of the Hecke algebra H_n(q); for each l the images of e^l_{11} in the two pictures are an sl_k-module and a U_q(sl_k)-module with the same weight ranks (exists_weight_isKZJimbo preserves content), so `casimir_monodromy` gives an isomorphism between them, and the matrix units extend these to one operator that commutes with everything.

2026-12-23 (10:55Z): PROVED on the branch, not merged yet (thread "Prove cited quantum-group results in Lean"). `KZHolonomy.colour_tube_monodromy` (every number h with q = e^{2 pi i h} not a root of unity) and `KZHolonomy.colour_tube_monodromy_formal` (over C[[h]]): one isomorphism carries the KZ monodromy of three strands to R-check_12, R-check_23 and the Casimir monodromy of the standard half-turn to the explicit swap Tw q; along every conjugate braid it is G Tw G^-1 with G commuting with both braidings, and it fixes the singlet. General case: `tensor_monodromy_rev` and `tensor_formal`, n strands and k colours. Axioms: propext, Classical.choice, Quot.sound. 14 strangler ratchets clean. The paper block is redrafted as prop:colour-tube-monodromy-braided. Still needed: the owner's card, then the PR, after PR 18094 merges. Not formalised: the sheet map and the loop around a simple zero.

- 2026-12-23 (R5-N1): in PR #18374, head e67891a5d3, owner card tap 13:57Z (DR-2418); handed to the merge steward. Close after the merge.

- 2026-12-23 16:45Z: CLOSED. PR #18374 merged 16:25:14Z as bf58af1439 (DR-2418). Proved in Lean: the monodromy with the colour swap on three strands: one isomorphism carries it to the Jimbo braidings. Not in Lean, and said so in the text: the map from the base of the tube to the configuration of its three sheets. No sorry; axioms propext, Classical.choice, Quot.sound.
