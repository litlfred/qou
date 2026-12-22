# Deuteron on the ruled cup-cap bond: weight test, preregistration

Written and committed before the probe is run. Issue #13740. Scope (a); nothing wired, no Conditional row.

## Literature and corpus first
- Bond word e = q - sigma (owner ruling 2026-12-07); `QOU/Nuclear/BondWordOptions.lean` (`tr2_cupcap`, `logDrop_cupcap`): r2 = 1/[2], L2 = ln[2]_q exactly. `docs/audits/2026-11-29-bond-word-options-formalised.md`.
- Chains are additive, one bond reads exactly ln[2]_q whatever the cells: `docs/audits/2026-12-11-cupcap-cycle-term.md` (result 1). So B(2H) = U ln[2]_q for any nucleon cells.
- Markov weights y_(2) = [3]/[2]^2, y_(1,1) = 1/[2]^2 (convention D, two rows; Ocneanu weights, Jones 1987, Wenzl 1988). Pairing thread #12121 / PRs 13730, 13739.
- Bond share: production 2H = 1.139 MeV at the lone-edge share 1/2 (ACCURACY Table 3.2a row 3D q-tetrahedral), 2.278 MeV at share 1; beta-table thread PR 13738 (unlike p-n share 1).
- C1 counit skein 2.2238 MeV: `docs/audits/2026-12-07-deuteron-skein-vs-producers.md`.

## Disclosure
The values E0 ln[2]_q = 2.953 MeV and E0 ln[2]_q y_(2) near AME were seen by hand before this file was written, so the near-match is an observation, not a prediction. The weight set below was declared after seeing it; it has 4 members, all existing corpus quantities, none fitted.

## Quantity
B(2H) = w * U * ln[2]_{q0}, proton pin q0, 80 dps. Units U: E0 tower and E0 order zero (witness `gg-hadron-datum-table.witness.json`), and U-1 = m_e/f with f = q^2(q^2-1)/(q^4+1) (m_e = CODATA 2022 0.51099895069 MeV). AME2020 B(2H) = 2.224566229 MeV enters only at scoring.

## Weight set (declared, 4 trials)
W1 w = 1 (the ruled bond, no weight). W2 w = 1/2 (production lone-edge share). W3 w = y_(2) = [3]/[2]^2. W4 w = y_(1,1) = 1/[2]^2.

## Predictions
P1. W1 gives +32.8 % in the E0-tower unit (arithmetic, not a test). The row -99.7 % is therefore a statement about V^3, not about the deuteron.
P2. Pass criterion for a weight: |error| < 1 % in the E0-tower unit AND it is an existing exact corpus identity. Look-elsewhere: 4 trials, 3 units = 12 cells; report that count beside any pass.
P3. Generalisation, predicted to FAIL by exactness of chains: the same w gives B3/B2 = 2 and B4/B2 = 3 (K_A chain counts) against AME 3.81 and 12.72. A weight that passes 2H cannot pass A >= 3.
P4. Unlike-share link: scaling the production 2H from share 1/2 to 1 gives 2.278 MeV (+2.4 %). Report beside W-cells; it is not part of the 12.
