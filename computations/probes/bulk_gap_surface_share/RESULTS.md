# Results: surface-share attribution on the derived bulk stack (qou-k0za)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), pushed in 75c63bde3e before the run. Script:
[`surface_share_arms.py`](surface_share_arms.py) (a 30-digit copy of `../bulk_terms_site_geometry/bulk_arms.py`).
Outputs `arm-F1.json` (base), `arm-F14.json` (U4). Diagnostic only; nothing wired, nothing fitted.

| Arm | a_vol | a_surf | Binding median | A ≤ 16 | Q_α 1051 | Q_β 1009 | Bulk residual (A, A^(2/3), (N−Z)²/A), rms | Signed ΔB A 57–150 / 151–208 / > 208 |
|---|---|---|---|---|---|---|---|---|
| F1 (base, 30 digits) | 15.341 | 16.981 | 2.12 % | 4.77 % | 46.1 % | 17.9 % | −0.292, +2.267, +0.975; 2.12 | +21.9 / +23.6 / +26.8 |
| U4 (bulk share everywhere) | 15.226 | 17.891 | 1.44 % | 4.77 % | 65.7 % | 17.9 % | −0.409, +1.372, +0.976; 2.10 | −9.4 / −24.3 / −32.7 |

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
