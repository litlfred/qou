# Results: odd-odd label, staggering and isobaric Q on one table

Preregistration: `PREREGISTRATION.md` (commit 60d229ead). Run: `joint_score_probe.py`; output
`joint_score.out.json` / `.out.txt`. Same rows and strong part as the 2026-12-07 probe; ε_F 35.023 MeV.

## Aggregate

| arm | U1 staggering miss (13 centres) | U1 mean Δ (AME −1.854) | U2 isobaric mean \|err\| (32 pairs) | U2 sign agrees |
|---|---|---|---|---|
| LE (T, production placement) | 6.476 | +3.052 | 9.933 | 24 |
| LE_P (label, production placement; wired form) | 5.614 | +1.251 | 9.259 | 26 |
| LE_m (T, mirror placement) | 4.024 | +0.059 | 5.510 | 25 |
| LE_mP (label, mirror placement) | 3.567 | −1.742 | 5.560 | 24 |

- **J1 holds**: the label improves staggering on both placements.
- **J2 fails**: on the full isobaric table the label does not worsen Q. It improves it on the
  production placement (9.93 → 9.26) and is neutral on the mirror placement (5.51 → 5.56).

## Where the conflict lives (mirror placement, change in |ΔB error| from adding the label, MeV; + is better)

| A | 6 | 10 | 14 | 18 | 22 | 26 | 30 | 34 | 38 | 42 | 46 | 50 | 54 | 58 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| neutron-side isobar (β⁻ into the centre) | −4.58 | −4.67 | −3.34 | +2.59 | +2.12 | +1.80 | +1.56 | +1.37 | +1.23 | +1.11 | +1.02 | −0.93 | +0.86 | +0.81 |
| proton-side isobar (β⁺/EC into the centre) | −3.28 | −4.67 | −3.34 | +0.56 | +2.12 | +1.80 | −0.40 | +1.37 | +0.43 | +0.73 | +1.02 | −0.93 | −0.17 | +0.81 |

(Neutron side continues to A = 74, all +0.6 to +0.8 except A = 70.)

## Reading

1. **The conflict is real but confined to A = 6, 10, 14.** There the label costs 3.3–4.7 MeV on
   both isobars. From A = 18 on it helps on almost every pair. The aggregate hides the split
   because the light pairs are few.
2. **The aggregate cannot settle the label.** U2 errors are dominated by the strong part's
   mixed-cell cusp (pairs off by 10–25 MeV; PR 15928), which is far larger than the label step.
3. **A cutoff at A = 14/18 would be a fit.** It would be chosen from these residuals. The
   derived question is the one PR 16029 found: what makes ⁶Li, ¹⁰B and ¹⁴N bind more than their
   T = 1 isobars, which the ladder (with or without the label) and the bond network both lack.
4. Nothing is wired. The 2026-12-07 ruling stands; these numbers are for the owner.
