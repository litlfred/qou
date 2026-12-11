---
# qou-et5f
$schema: bean/1.0.0
title: 'GAP: colour-tube branch-point monodromy commutes with the Jimbo colour braiding (conj:colour-tube-monodromy-braided)'
status: todo
type: task
priority: normal
created_at: 2026-11-22T21:50:06Z
updated_at: 2026-11-29T10:43:01Z
parent: qou-0uga
---

Owner card 2026-11-22: prove the singlet is kept by any braid-commuting map (done, ColourRelabel.braid_commuting_fixes_singlet, PR #9130) and state the monodromy link as a conjecture. OPEN: show the colour cubic of def:color-tube-fibers carries a flat connection whose branch-point monodromy on (K^3)^{⊗3} commutes with R12, R23 (expected: quantum Weyl group corrected swap, Lusztig 1993; Drinfeld-Kohno). Known: the bare swap does NOT commute at q^2 != 1 (swap_braid_commuting_imp). Next honest step: write the explicit quantum Weyl element T_s on V^{⊗3} for gl3 and check it commutes with R12, R23 (27x27, finite check) before attempting the geometric link.



2026-11-23 (PR #9163, a091ea296): colour ⊗ flavour monodromy splits (BridgeAColourSplit), and Drinfeld–Kohno for C^d is proved (KohnoAssemblyGL). colourC3_flavour_monodromy_conj discharges the colour step for C^3 with no hypothesis. Still open, so this bean stays open: the vanishing of the mixed P_c·P_f term in the Lagrangian pair residue (both couplings generic).

2026-11-23 (WS2 consolidation): Consolidated BridgeAColourSplit + KohnoAssemblyGL into READY PR https://github.com/litlfred/qou/pull/9187 (76a0d2e6187). Bean stays open for vanishing of the mixed P_c*P_f residue term.



2026-11-29 (PR #10057, merged): the explicit Lusztig quantum Weyl element T on K³ is done (QuantumWeylColourSwap.lean, sorry-free): T commutes with R12 and R23, fixes ε_q exactly, and is not a multiple of a permutation unless q² = 1. This is the 'next honest step' above. Still open: the geometric half (tube branch-point monodromy equals T) and the mixed P_c·P_f residue term. Bean stays open.
