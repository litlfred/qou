# Results: surface-share attribution on the derived bulk stack (qou-k0za)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), pushed in 75c63bde3e before the run. Script:
[`surface_share_arms.py`](surface_share_arms.py) (a 50-digit copy of `../bulk_terms_site_geometry/bulk_arms.py`).
All six arms were re-run on 2026-12-27, after the production pairing solver moved to its fixed point (#19636).
Outputs `arm-F1.json` (base), `arm-F14.json` (U4). Diagnostic only; nothing wired, nothing fitted.

| Arm | a_vol | a_surf | Binding median | A ≤ 16 | Q_α 1051 | Q_β 1009 | Bulk residual (A, A^(2/3), (N−Z)²/A), rms | Signed ΔB A 57–150 / 151–208 / > 208 |
|---|---|---|---|---|---|---|---|---|
| F1 (base, 50 digits) | 15.341 | 16.981 | 2.12 % | 4.77 % | 46.1 % | 18.1 % | −0.292, +2.267, +0.975; 2.12 | +21.9 / +23.6 / +26.8 |
| U4 (bulk share everywhere) | 15.226 | 17.891 | 1.44 % | 4.77 % | 65.7 % | 18.1 % | −0.409, +1.372, +0.976; 2.10 | −9.4 / −24.3 / −32.7 |

**Predictions:**
- **P1 fails, narrowly.** a_surf rises by 0.91 MeV, just under the window of 1 to 4.
- **P2 holds.** a_vol moves by −0.11.
- **P3 fails.** The A^(2/3) residual falls from 2.27 to 1.37, not below 1.0.
- **P4 fails.** The light nuclei do not move. The light regime does not read this share table at the edges that change.

**Reading (scope a):**
- The cell-count dependence of the edge share carries about 40 % of the surface softness (0.9 of 2.27 MeV·A^(2/3)).
- It also moves the level: a_vol and a_surf shift together, so the heavy residual swings from +22 MeV overbound to
  −10 to −33 MeV underbound. The binding median improves (2.12 → 1.44 %) while Q_α worsens (46 → 66 %).
- So the surface gap is not one mechanism. The rest of it (about 1.4 MeV·A^(2/3)) sits in the cell caps, the
  octahedral weight or the Coulomb surface. Each of those has already been tested alone on this stack with no
  closure (`../bulk_terms_site_geometry/RESULTS.md` §§7–8, 19).
- A side check on the same base: over A 57–270 a flat offset of +19.6 MeV fits the residual almost as well (rms 2.36)
  as the volume-plus-surface pair (1.98). Including A 17–56 separates them (3.84 against 2.47), so the
  volume-plus-surface reading stands.

## Addendum 1: the other 60 % (arms M, UM, X)

| Arm | a_vol | a_surf | Binding | A ≤ 16 | Q_α | Q_β | A^(2/3) residual | Signed ΔB 57–150 / 151–208 / > 208 |
|---|---|---|---|---|---|---|---|---|
| F1 | 15.341 | 16.981 | 2.12 % | 4.77 % | 46.1 % | 18.1 % | +2.27 | +21.9 / +23.6 / +26.8 |
| M (min cap) | 15.098 | 21.464 | 11.43 % | 12.25 % | 111.1 % | 18.1 % | −2.14 | −104 / −160 / −193 |
| UM (U4 + M) | 14.984 | 22.374 | 14.93 % | 12.25 % | 129.0 % | 18.1 % | −3.03 | −137 / −209 / −254 |
| X (no octahedral weight) | 14.760 | 15.926 | 2.55 % | 2.08 % | 85.5 % | 18.0 % | +3.30 | −15.4 / −45.8 / −65.3 |

**Predictions:**
- **PM1 holds:** a_surf +4.48, residual −2.14.
- **PM2 holds:** light median 12.2 %.
- **PUM holds:** U4 (−0.89) and M (−4.41) add to −5.30, and UM gives exactly −5.30.
- **PX1 holds:** +1.04.
- **PX2 holds:** a_vol −0.58.

**Reading:** the cell-cap rule spans the gap. The geometric-mean-to-min interval is 4.41 wide, and the 2.27 gap sits
about halfway along it. The octahedral weight already supplies about 1 MeV·A^(2/3) of the surface. Without it the gap
is 3.30.

## Addendum 2: pooled-port cell cap (arm H, harmonic mean of the vertex caps)

| Arm | a_vol | a_surf | Binding | A ≤ 16 | Q_α | Q_β | A^(2/3) residual | Signed ΔB 57–150 / 151–208 / > 208 |
|---|---|---|---|---|---|---|---|---|
| production (C0) | 14.760 | 15.927 | 0.557 % | 1.98 % | 17.9 % | 9.72 % | — | +2.0 / +16.2 / +30.2 |
| F1 | 15.341 | 16.981 | 2.12 % | 4.77 % | 46.1 % | 18.1 % | +2.27 | +21.9 / +23.6 / +26.8 |
| **H** | 15.307 | 17.502 | **0.531 %** | 3.07 % | 54.2 % | 18.0 % | +1.75 | **+7.1 / +2.0 / −0.1** |

**Predictions:**
- **PH1 fails.** The residual is +1.75, inside the geometric-mean-to-min interval but outside the predicted
  [−1.0, +1.5]. The pooled cap moves only 0.51 of the 4.41 interval.
- **PH2 fails, in the good direction.** Light nuclei improve, from 4.77 % to 3.07 %.
- **PH3 holds.** Q_α 54 %.

**Reading:**
- On the derived stack, the pooled-port cap is the first arm whose binding median beats production's (0.531 % against
  0.557 %). It does so with no compensating weak Coulomb: the heavy overbinding of production (+16 to +30 MeV) falls
  to within 7 MeV in every heavy band.
- It does not fix the decays. Q_α is 54 % against production's 18 %, and Q_β is 18.0 % against 9.7 %. The level is
  right, but the slope over four nucleons is not, and the symmetry term is still about 1 MeV too soft
  ((N−Z)²/A residual +0.98).
- **Status.** The harmonic mean is a Reading (pooled ports), picked knowing it lies inside the interval. It is not
  derived and must not be wired. The derivation question is now specific: **does the braid/TL port algebra give a
  cell the pooled budget kP/Σe_i?** If it does, the level problem of the heavy nuclei closes without the weak Coulomb.

## Derivation check: pooled-port cap against the merged placement theorems (2026-12-26)

**Literature and corpus first.** The cell-cap question was settled on 2026-12-07 (`docs/audits/2026-12-07-strong-cell-cap.md`,
`QOU/Nuclear/ThreeStrandPortCapDerivation.lean`). Under the derived port placement (P1–P3, class
`SymmetricSaturatedStrandPlacement`, which has no instance), a cell's joint occupancy is at most its smallest vertex cap.
This is the Fréchet–Hoeffding upper bound (Nelsen 2006, §2.5): `joint_le_left` / `joint_le_right`, k-vertex form.

**Consequence for H.** For unequal caps a < b, the harmonic mean 2ab/(a+b) exceeds a, just as the geometric mean does
(`geomean_gt_frechet`). So the pooled-port cap is **not** a joint occupancy of any placement that obeys P1–P3.
- **Scope (b), conditional on P1–P3.** The invariant is the Fréchet bound. H cannot be derived inside the current
  placement picture.
- **What it would take.** H could only come from a different premise: ports pooled across a cell, so a cell is not a
  joint event of its vertices' placements. That is a model change and needs the owner.
- **The consistent rule moves the other way.** MIN is the largest rule P1–P3 allow, and on the derived stack it
  underbinds heavy nuclei by 100 to 190 MeV (arm M). That agrees with the 2026-12-07 finding: once the caps are made
  consistent, the bulk deficit grows, it does not shrink.

**So H's 0.531 % is a Reading that the derived placement excludes.** It is not a candidate for wiring under the
current premises. Its harmonic-mean no-go is a one-line sibling of `geomean_gt_frechet`, and is not yet in Lean.
