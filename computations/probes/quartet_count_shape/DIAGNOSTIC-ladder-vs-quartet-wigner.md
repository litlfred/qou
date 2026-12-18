# Ladder vs quartet Wigner term along isobars (diagnostic, not a test)

Date 2026-12-18. Owner tap 17:59Z, "Derive ladder vs quartet Wigner". Post hoc: these numbers were looked at after
RESULTS-layer-quantum-ladder.md, so nothing here is a prediction and nothing is adopted.
Scripts: `ladder_isobar_shape.py`, `isobar_slope_diagnostic.py`. Lean: `QOU/Nuclear/LadderTransferLinear.lean`.

## 1. The exact ladder is linear in |N − Z|, not D²/A
Ladder cost in level units along isobars (D = |N − Z|, steps of 4):
- A = 16, 40, 80, 140, 224: cost = D/2 from D = 0 (the Fermi layer is closed: each transferred nucleon crosses one
  layer, `transfer_cost_closed`).
- A = 208 (Fermi layer half full): cost 0 up to D = 16, then D/2 − 8 (the transfer first stays inside the open layer).
The layers hold 1, 3, 6, 10, 15, 21, 28 states per label, so at real |N − Z| the transfer (D/4 per label) stays within
one or two layers and the cost is piecewise linear (`ladder_add_const`, `transfer_cost`). The smooth 5.7·D²/A of
RESULTS-layer-quantum-ladder.md is the many-layer average, not the cost of a given nucleus.
So the ladder and the quartet term have the SAME form at the scale of real nuclei: both linear in |D|. Slopes: ladder
ħω(A)/2 per unit |D| at a closed layer (5.9 MeV at A = 16, 2.5 MeV at A = 208); quartet w₄/4 = 1.588 MeV, A-independent.

## 2. Along isobars the base (QL-L2, which already contains the quartet term) still overbinds with |D|
Median over A in each band of the within-isobar slope d(B_pred − B_AME)/d|D| (MeV per unit |D|, + = overbinds), next to
the ladder's own within-isobar slope (ħω(A) × level cost):

| band | base residual slope | ladder slope |
|---|---|---|
| 10–20 | 3.17 | 4.26 |
| 21–40 | 2.69 | 1.23 |
| 41–100 | 0.56 | 1.29 |
| 101–150 | 1.72 | 2.59 |
| 151–300 | 2.43 | 2.38 |

Reading: the quartet term's 1.588 per |D| is already in the base and the base still overbinds along every isobar by a
slope of the ladder's size. So the two do not count the same cost: the quartet term is the loss of closable cells
(attractive, a Wigner term), the ladder is the kinetic Pauli cost, and both are needed. This matches the literature
split of the Wigner energy (linear, from T = 0 correlations) from the symmetry energy (Satuła, Dean, Gary, Mizutori,
Nazarewicz, Phys. Lett. B 407 (1997) 103, arXiv:nucl-th/9702054).

## 3. Then where is the heavy double count?
Along isobars the ladder is right in the heavy band (2.38 vs 2.43); what goes wrong is the D-independent level. The base
sits near zero error on the valley floor only because a D-independent shortfall balances the missing ladder there. That
is the shortfall production already shows (×1.02–1.09 short above A = 16; the unbonded-contact weight W6, open in the
octahedral-cell work). Adding the ladder exposes it; it does not double-count the quartet term. This corrects the
reading given in RESULTS-layer-quantum-ladder.md.
