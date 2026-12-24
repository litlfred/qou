# Is Y = 1/3 forced, and does the Stokes per-shape walk hold the Q_beta factor 0.8957? (2026-12-05)

Beans `qou-serz`, `qou-jbnv`. Preregistered first: `computations/probes/qbeta_hypercharge_stokes/PREREGISTRATION.md`. Exact Fractions for part A. Nothing wired.

## Literature
Charge quantisation with one neutral lepton: Geng–Marshak 1989, Babu–Mohapatra 1989, Foot–Joshi–Lew–Volkas 1990 (as cited in `QuarkHyperchargeFromDeterminant.lean` and the hypercharge-inputs audit). Not re-read.

## A. Y = 1/3 is not forced by the character table or the determinant (scope a)
With the axiom determinant 2yV + 3yW = 0 and T3 = ±1/2, one parameter t = yV remains. Lepton doublet charges are 1/2 − t and −1/2 − t, the quark doublet mean charge is t/3, and the convention-free box coefficient −6Q̄·Qℓ is 4t². Six trials (t = 1/2 … 11/2):

| t | lepton charges | quark charges | box coefficient |
|---|---|---|---|
| 1/2 | 0, −1 | 2/3, −1/3 | 1 |
| 3/2 | −1, −2 | 1, 0 | 9 |
| 5/2 | −2, −3 | 4/3, 1/3 | 25 |

All six give integer lepton charges (P2), so integrality does not single out t = 1/2. Only t = 1/2 has a neutral lepton (P1, which is N42) and coefficient 1 (P3). So Y = 1/3 is the minimal-charge member of an infinite family, selected by the named choice N42. The 32-state table adds nothing here: its charges are sums of these line charges, so it carries the same free t. Result: confirms the hypercharge-inputs audit; nothing new is derived.

Comparison-side diagnostic only: the Δ_R^V sum changes with the coefficient (0.0225 at 1, 0.0627 at 9, vs 0.0236–0.0247 measured). Choosing t by this would be selection against the target, so it is not done.

## B. Stokes per-shape walk (PR 12113) does not hold 0.8957 (scope a)
20 candidates (pairwise ratios of the four tr_M values, 1 − D3/N, each tr_M), tolerance 1e-3 relative. Expected chance matches about 0.04. Hits: none. Nearest: 1 − D3/N for one Borromean = 0.833 (7 % off). The one-letter move 0.997 → 0.611 is the factor z_D = 0.6127 (the Hecke relation), not 0.8957.

## Where the Q_beta excess can still live
Unchanged: the cubic part of ε, the dim W constant, or the assembly. Owners: N=1 phase `qou-pdix` (sibling), V_us (PR 11986).
