# Full-table score of the two odd-odd N = Z fixes: the mirror fix is wired, the P-label is not (2026-12-07)

**Owner card** 2026-12-07 06:45Z, "Both, scored on full table first". **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/odd_odd_nz_wire/PREREGISTRATION.md) (own commit c7f81161c, before any number) · **Probe:** `score_probe.py` → `out.txt`, `score.json`. Follows PR 12725 (`2026-12-07-odd-odd-nz-sign.md`, which has the literature). AME2020 is the comparison side only. The before column reproduces the committed witness to 5·10⁻⁷ MeV.

## F1, charge-symmetric strong labelling (production row B_pred)
| set | n | mean abs % before → after | rms MeV before → after |
|---|---:|---|---|
| all | 2542 | 6.107 → **5.843** | 52.71 → 52.18 |
| proton-rich (Z > N) | 110 | 16.67 → **10.57** | 48.36 → **32.25** |
| A ≤ 16 | 65 | 17.63 → 15.46 | 12.14 → 11.16 |
| 17–56 | 327 | 11.50 → 9.91 | 41.16 → 35.73 |
| 57–150 | 1083 | 6.683 → 6.675 | 59.06 → 59.02 |
| > 150 | 1067 | unchanged | unchanged |

W1 and W2 held, so **F1 is wired** (`strong_contact_budget_mev`: the minority species takes the `p_pref` sites). Neutron-rich and N = Z rows do not move.

## F2, the ladder counts the SU(4) label P (Conditional ladder row)
| | before | after |
|---|---|---|
| mean abs %, all 2542 | 11.173 | 11.278 (W3 failed) |
| mean abs %, A ≤ 16 | 53.0 | 65.1 |
| odd-odd N = Z mean Δ (AME −1.85) | +2.98 | **−1.75** (W4 held) |
| Q_β⁻ mean abs % (1009) | 382.98 | 386.08 (W5 failed, reported only) |

W3 failed, so **F2 is not wired** (preregistered rule). The rise comes from ²H: the step d/2 = 4ε_F/(3A) is 23.4 MeV at A = 2, which pushes the deuteron's error from about 1,100 % to about 2,150 %, i.e. +16 points on the A ≤ 16 mean and +0.4 points on the full mean. This is the same 1/A extrapolation that PR 12670 found and that led to the ladder row's A ≥ 4 domain (PR 12678). Whether to rescore F2 on that domain is with the owner.

## F2 rescored on A ≥ 4 (owner card 07:03Z; addendum `PREREGISTRATION-A4.md`, own commit 2a7eb6415)
On the regenerated F1 table (`rescore_a4_probe.py` → `rescore-a4.json`):

| A ≥ 4 (2540) | ladder counts T | ladder counts P |
|---|---|---|
| mean abs % | 10.359 | 10.375 (W3′ failed) |
| mean abs %, 4 ≤ A ≤ 16 (63) | 29.92 | 30.47 |
| odd-odd N = Z mean Δ (AME −1.85) | +0.05 | **−1.75** (W4 held) |
| Q_β⁻ mean abs % (1009) | 382.98 | 386.08 |

**F2 is not wired on A ≥ 4 either.** ²H was most of the full-table rise but not all of it. The P step fixes the
staggering (a curvature in Z and N), but the conditional ladder row already underbinds light nuclei, so lowering the
odd-odd N = Z rows a further d/2 moves their absolute binding away from AME (⁶Li, ¹⁰B, ¹⁴N). The sign result of
PR 12725 stands as a statement about Δ; turning it into a better row needs the light-band level of the ladder fixed
first.

## What moved in the scored tables (F1 only)
Production binding 6.11 % → 5.84 % mean, 5.43 % → 5.41 % median, within 10 %: 2240 → 2266 of 2542 (`ACCURACY.md`).
Pauli-ladder Conditional row 11.17 % → 10.85 %. Only proton-rich rows of `mass-table-comprehensive.witness.json`
changed (3758 of 14972, all Z > N).

## Prior ruling: this is a restore
The mirror rule was already ruled on 2026-12-05 (owner-rulings row "Production strong binding is mirror-symmetric",
Conditional on `StrongChargeSymmetric`, `QOU/Nuclear/MirrorPlacementSymmetry.lean`) and wired in PR 11776 (5739ae4766).
Commit 284522f70e (radial placement + shell term) rewrote the `B_pred` block and dropped the mirror branch and its
caveat. PR 12725 and the corpus grep for this thread missed both. This PR restores the rule in
`strong_contact_budget_mev` (the function production now calls), the per-row caveat in `mass_table_comprehensive.py`,
and the "strong charge symmetry for Z > N" wording in the scorecard; the Conditional list entry is done by the thread
"Restore the mirror charge row".

## Why no subtractive term can pass an absolute-error rule on this row (follow-up, 2026-12-07)
On the F1 table, the Pauli-ladder Conditional row lies **below** AME2020 on all 2540 nuclides with A ≥ 4, and on all
18 odd-odd N = Z nuclides from ⁶Li to ⁷⁴Rb (by 7 to 70 MeV, against P steps of 0.6 to 7.8 MeV). The production row
itself underbinds (signed mean −3 % at A 4–8, −7 % at 17–40, −9 % at 41–100). So every term that lowers B, however
right its shape, raises mean |%| on this row until the strong-volume deficit is closed. The F2 failure measures the
deficit, not the P-label. A curvature term such as F2 can only be judged now by a finite-difference statistic (the
four-point Δ, isobaric curvature), which cancels the A-smooth deficit; on Δ it passes (+2.98 → −1.75, AME −1.85).

## F2 on finite-difference statistics (addendum 2, `PREREGISTRATION-diff.md`, own commit b8f038d05)
`diff_score_probe.py` → `diff-score.json`, F1 table, P step on A ≥ 4 only.

| statistic | ladder counts T | ladder counts P |
|---|---:|---:|
| four-point Δ miss, odd-odd N = Z (13) | 3.97 | **3.55** |
| four-point Δ miss, all odd-odd (509) | 2.073 | **2.063** |
| isobaric Wigner cusp miss, odd-odd N = Z (14) | 4.91 | **4.87** |
| mean cusp W (AME 1.05) | 2.69 | 0.47 |

V1–V3 held: **F2 passes the difference score.** It is not wired here; that is on the owner card.

## F2 wired (owner card 08:34Z, "Score on differences now")
`pauli_ladder_conditional.ladder_shift` adds d/2 on odd-odd N = Z rows with A ≥ 4. The Pauli-ladder Conditional row
moves from 10.85 % to 10.86 % mean abs (the expected cost of a subtractive term on an everywhere-underbound row);
its four-point and isobaric-cusp misses fall as in addendum 2. `ladder-plus-edge-share.witness.json` regenerated.
