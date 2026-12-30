import QOU.Nuclear.NucleonPairSums
import QOU.Nuclear.WignerCoefficientEveryItem

/-!
Sibling Lean file for
[`prop:wigner-coefficient-from-channel-split`](wigner-coefficient-from-channel-split.md).

One theorem states every item: `QOU.Nuclear.WignerEveryItem.wigner_coefficient_every_item` in
[`QOU.Nuclear.WignerCoefficientEveryItem`](../lean/QOU/Nuclear/WignerCoefficientEveryItem.lean).

The declarations behind it are `contact_energy_of_state` (item 2), with `pairSums_of_state`,
`shape_of_specht` and `position_exchange`, in
[`QOU.Nuclear.NucleonPairSums`](../../quantum-observable-universe/lean/QOU/Nuclear/NucleonPairSums.lean), and `even_projector_split`
(item 1) and `kappa_W_from_edge_weights` (item 3) in
[`QOU.Nuclear.WignerCoefficientFromChannelSplit`](../../quantum-observable-universe/lean/QOU/Nuclear/WignerCoefficientFromChannelSplit.lean).

-- Ref: [leitner2026] prop:wigner-coefficient-from-channel-split — content block
-/

set_option autoImplicit false
