# Preregistration 5: spin-orbit j-shell labels for the pn cup (written before any run)

Date 2026-12-29. Owner card (19:17Z): "Try spin-orbit j-shell labels". Same frame as
[PREREGISTRATION_ORBITAL.md](PREREGISTRATION_ORBITAL.md), with labels from the spin-orbit shell
model instead of the oscillator. Already seen, so declared: with oscillator labels, sharing a shell
mattered only for A < 40.

## Labels (literature, not chosen here)

Mayer–Jensen single-particle order, one list for protons and neutrons (Bohr–Mottelson Vol. I,
Fig. 2-30): 1s1/2, 1p3/2, 1p1/2, 1d5/2, 2s1/2, 1d3/2, 1f7/2, 2p3/2, 1f5/2, 2p1/2, 1g9/2, 1g7/2, 2d5/2,
2d3/2, 3s1/2, 1h11/2, 1h9/2, 2f7/2, 2f5/2, 3p3/2, 3p1/2, 1i13/2, 2g9/2, 1i11/2, 1j15/2, 3d5/2, 4s1/2,
2g7/2, 3d3/2. Major shells close at 2, 8, 20, 28, 50, 82, 126, 184. The odd nucleon's label is the
subshell holding its Z-th (N-th) nucleon in this naive filling.

## Readings and test T10

Weight `w = ½ f`, `r/Δ = 2w − (1−w)c₁` per nucleus, band median against measured.
- **J1**: `f = 1` if the odd p and odd n are in the same spin-orbit major shell, else 0.
- **J3**: `f = 1` if they are in the same j-subshell, else 0.

Pass if `|pred − meas| ≤ 0.1` in all four bands. **Predict both FAIL**: each is all-or-nothing per
nucleus, so medians sit near 0.99 or −0.02. Also reported (preregistered here, not a pass/fail): measured
`r/Δ` split by J1 and by J3 match, per band. **Predict** the split is small (≤ 0.05) for A ≥ 100, as with
oscillator shells.

Nothing selected or wired. 0 fitted parameters. Scope (a).
