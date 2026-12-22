# Result: bond-length ordering and the Si2 orbital swap

Preregistration: `2026-12-19-si2-orbital-swap-preregistration.md` (committed before the run). Probe:
`computations/probes/diatomic_si2_orbital_swap_probe.py`. Targets: the 16 NIST X-state multiplicities of
`diatomic-multiplicity-zf1d.witness.json` (PR 15791), stored in `computations/data/zf1d-targets.json`. Scope (a), Conditional.

| p-bar threshold t for order II | matches | misses |
|---|---|---|
| 2 | 13/16 | B2, C2, Al2 |
| **3 (the motivated one)** | **15/16** | **Al2** |
| 4 | 15/16 | Si2 |

**Verdict: no gain.** At t = 3 the switch repairs Si2 (order II gives sigma_g^2 sigma_g'^2 pi_u^2, a triplet) but
breaks Al2: order II fills sigma_g' for the 6 valence electrons, a singlet, against NIST X 3Sigma_g- (and the modern
3Pi_u). The count stays 15/16, so this is a trade, not a gain, as the preregistration's honest-read rule says.
The pass condition (15/16 with no new miss) fails because of the Al2 miss.

What it does and does not show:
- The q-spiral rule only supplies r_e as a function of p-bar, so a bond-length criterion can only be a p-bar threshold;
  the best one swaps one miss for another, and the one that happens to fit Si2 (t = 3) is the physically motivated position
  but is not distinguished from t = 4 by anything except the molecule it fixes.
- Si2 and Al2 pull in opposite directions. Al2 wants the third-row sigma_g' to stay above pi_u (order I, as in B2),
  Si2 wants it below. Same period, same p-bar, different answer, so no function of p-bar (hence no q-spiral bond length)
  can fit both. Electron count, not bond length, separates them.
- This agrees with the literature that both molecules are near-degenerate cases (two close low states).

Not claimed: the order is not derived, and no value is promoted. The orbital swap stays an input; the bond-length
conjecture gives no independent handle on it.
