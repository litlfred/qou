# Preregistration: three-stage Weinberg running, two Higgs doublets only above M_H₂ (k_H = 2)

- **Date (UTC):** 2026-12-26
- **Branch:** `claude/weinberg-three-stage-2026-12-26`
- **Owner card (verbatim, Carl, 2026-12-26 21:41:59Z, card `cmsg_01CLiYvjTLE97k3bqmy2GDQMLfpqu8mWkiRDD9891qEM2F`):**
  *"Recompute with three stages"* on *"Fix the two-stage Weinberg blocks that run two Higgs doublets down to M_Z how?"*.
  Consequence text on the card: *"Run two doublets only above M_H₂ and one below; the headline sin²θ_W and α_s from that
  run get a new preregistered witness, and the numbers move."*
- **Committed:** in its own commit, before the three-stage mode has been written or run. No three-stage number exists
  when this file is committed.
- **Producer:** `computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py`, extended with a stage
  parameter `--stages 3` (default `--stages 2` keeps the existing run and the existing witness
  `weinberg-two-stage-chiral-threshold.witness.json` byte-for-byte in its data).
- **New witness:** `computations/standard_model/weinberg-three-stage-chiral-threshold.witness.json`, headline key
  `triplet_seesaw_three_stage_kH2` (under `data.three_stage_chiral_threshold_running.headline_pre_existing_scale_pairs`).
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`. No comparison to data chooses anything.

## 0. Rulings this run implements

- One electroweak Higgs doublet: the `T(2,8)` carrier (2026-12-26; F18 corollary of N12, PR #20083).
- `H₂` is a non-carrier ultraviolet Hecke `(2,1)`-hook state of `H₃(q)` (2026-12-26, PR #20158 / #20160).
  Its mass is `M_{H₂}^{(k_H)} = M_Z(q₀)(q₀² − 1)^{−k_H}`.
- **`k_H = 2` is a selected rung, not a derived one.** It was chosen elsewhere in the corpus against the `m̄_b(m̄_b)`
  comparison (audit `docs/audits/2026-12-26-h2-second-doublet.md`, Q1). This run uses it because the owner's tap and
  the 2026-12-26 rulings fix `M_{H₂}` at that rung; the run does not re-select it, and its results are conditional on
  that selection.

## 1. What is computed (fixed now)

Everything is the existing two-stage computation, with one change: the infrared Standard-Model stage is split at
`M_{H₂}`.

| Stage | Interval | Gauge group / content | One-loop slopes | Two-loop matrix |
|---|---|---|---|---|
| UV | `[M_R, M_U]` | Left–Right model of the row (unchanged) | `B_i^{LR}/30` (unchanged) | `_lr_effective_two_loop_matrix` (unchanged) |
| mid | `[M_{H₂}, M_R]` | SM with `N_H = 2` | `B_i^{SM}(3, 2)/30` | `_sm_two_loop_matrix(2)` |
| IR | `[M_Z, M_{H₂}]` | SM with `N_H = 1` | `B_i^{SM}(3, 1)/30` | `_sm_two_loop_matrix(1)` |

with `L_mid = ln(M_R/M_{H₂})/2π`, `L_IR = ln(M_{H₂}/M_Z)/2π`, `M_{H₂} = M_Z(q₀)·(q₀² − 1)^{−2}` and `M_Z(q₀)` the
producer's own internal on-shell `M_Z` (the same value the two-stage run uses for every Sweedler scale).

- **Rows:** every `(LR model, M_R candidate, M_U candidate)` with `M_R < M_U`, i.e. the same 3 × 16 = 48 scale pairs
  as the two-stage table, now each with the single Higgs configuration "`N_H = 2` above `M_{H₂}`, `N_H = 1` below".
  If some row had `M_{H₂} ≥ M_R` it would be reported as `not_applicable` and left out of every span; none is
  expected (smallest `M_R` candidate ≈ 2.7 × 10⁹ GeV against `M_{H₂}` ≈ 1.69 × 10³ GeV).
- **Per row, same outputs as the two-stage table:** Route B (eliminate `α_U` against the internal
  `α_EM^{−1}(M_Z; q₀)`): one-loop `sin²θ_W(M_Z)`, one-loop `α_s(M_Z)`, closed-form two-loop leading-log
  `sin²θ_W(M_Z)` and `α_s(M_Z)` (Amaldi–de Boer–Fürstenau, chained stage by stage), `α_U^{−1}`; Route A (Kashaev
  `α_U^{−1} = (4π/3)/ħ_{q₀}`) the same four numbers; the `T_SM1` triangle value; relative residuals to PDG 2024 as
  comparison-boundary output only (they are never read back by any formula or assertion that gates the run).
- **Headline key:** `triplet_seesaw_three_stage_kH2` = row `(LR_Triplet_Seesaw_DParity, MR_Sweedler_k14_7hop,
  MU_Lambda_EWB_cubic)`, the same scale pair as the existing headline `triplet_seesaw_NH2_k14_to_Lambda_EWB`. This
  keeps the comparison like-for-like. As before, that pair is one of the computed rows, not a selection, and
  `k = 14` remains a fitted choice inherited from the two-stage blocks.
  Also recorded, like-for-like with the other existing headline keys: `triplet_seesaw_three_stage_kH2_k14_to_Sweedler_k21`
  and `doublet_lr_three_stage_kH2_k15_to_Seesaw_k12`.
- **Span:** min and max of one-loop Route-B `sin²θ_W(M_Z)` over the 16 triplet-seesaw rows (the analogue of the
  existing "0.2249–0.2444 over 16 rows with `N_{H,IR} = 2`"), and the same for two-loop `α_s(M_Z)`.
- **Side-by-side:** for each row, the matching two-stage `N_H = 2`-to-`M_Z` value (the existing witness row) and the
  difference three-stage − two-stage. The existing two-stage witness is kept and is labelled, in the new witness and
  in the registry descriptions, as the `k_H = 0` configuration (`M_{H₂} = M_Z`, `N_H = 2` down to `M_Z`), a scan
  configuration outside the one-doublet electroweak sector.
- **`k_H` scan:** `rem:two-stage-weinberg-chiral-threshold-comparison` uses none (it quotes only the `N_H = 2`-to-`M_Z`
  run). None is added here as a result. The two endpoints `k_H = 0` and `M_{H₂} = M_R` enter only as the code checks
  C3–C4 below.

## 2. Precision (fixed now)

The producer is not exact: it evaluates logarithms and Cardano roots in mpmath. Per `precision-goals`, the run uses the
producer's existing settings: `WORK_DPS = 95` compute, `OUT_DPS = 85` serialisation, proton anchor `q₀ = q_at(95)`,
zero float64, no root finder, no quadrature, no ODE solver, no grid scan, no fit. The beta coefficients and the
two-loop matrices are exact rationals built from integers (no float literals). The three-stage two-loop step chains
three calls of the existing closed-form `_two_loop_leading_log_shift`. The new symbolic identity (three-stage
triangle law) is checked in SymPy with exact integer arithmetic.

## 3. Code error vs result (fixed now)

A **code error** (the run fails, nothing is written, the cause is fixed and the run repeated; never a reason to change
a physics choice):

- **C1.** The SymPy three-stage triangle identity
  `T_SM1 = −(13860 + 2640N_Φ + 630N_χ + 1140N_Δ)t_UV − 1320(N_{H,mid} − 1)t_mid − 1320(N_{H,IR} − 1)t_IR`
  has a nonzero defect.
- **C2.** Numerically, at 95 dps, over all rows: the three-stage GQW identity
  `8𝒩_W − 3𝒟_W = −15 Σ_s (b_{1,s} − b_{2,s})L_s` or the triangle law (with `N_{H,mid} = 2`, `N_{H,IR} = 1`) has a
  residual ≥ 10⁻⁸⁴.
- **C3.** With `M_{H₂}` set to `M_Z` (`k_H = 0`, `L_IR = 0`) the three-stage code does not reproduce the existing
  two-stage `N_H = 2` rows (all four Route-B numbers, all 48 pairs) to 10⁻⁸⁰.
- **C4.** With `M_{H₂}` set to `M_R` (`L_mid = 0`) it does not reproduce the two-stage `N_H = 1` rows to 10⁻⁸⁰.
- **C5.** `M_{H₂}^{(2)}` differs from the F18 witness value `M_H2_k2_GeV` (computed upstream from the same Sweedler
  step) by more than 10⁻⁶ relative. (Only a cross-check that the same rung is meant; the F18 producer uses a 25-digit
  `M_Z` string, so agreement beyond that is not expected.)
- **C6.** Any Landau pole in a leading-log step (raised by the existing helper), or the default `--stages 2` run on
  this branch differs from the same run on `origin/main` (the extension must not change the two-stage code path). If
  `origin/main`'s producer already drifts from its committed two-stage witness, that drift predates this branch: it is
  recorded, and the two-stage witness file is not rewritten here.

A **result** (recorded as it lands, whatever it is): every number in §1, in particular the headline one-loop
`sin²θ_W(M_Z)`, two-loop `α_s(M_Z)`, the two spans, and the three-stage − two-stage shifts. There is no pass/fail
assertion against PDG in the three-stage mode; the existing two-stage assertion
`lr_triplet_nh2_k14_lambda_ewb_simultaneously_closes_sin2_and_lifts_alpha_s` is not copied into it.

## 4. Expected outcome (stated now, not used to choose anything)

At one loop only `b_1, b_2` depend on `N_H` (`ΔB_1 = 3`, `ΔB_2 = 5` per doublet in the ×30 normalisation), so removing
the second doublet from `[M_Z, M_{H₂}]` changes the IR slopes over `L_IR = ln(M_{H₂}/M_Z)/2π ≈ 0.46` only. The
expectation is a small shift: `|Δsin²θ_W| ≲ 10⁻³` and `|Δα_s| ≲ 10⁻³` at the headline row, the triangle shift
`−1320 t_IR` being replaced by `−1320 t_mid` (`t_mid < t_IR`). The sign and size are reported as they land; neither
the headline row, nor `k_H`, nor any scale is re-chosen after seeing them.

## 5. Literature

- Amaldi, de Boer, Fürstenau, *Phys. Lett. B* 260 (1991) 447: one- and two-loop leading-log running and the
  closed-form two-loop step used here.
- Machacek, Vaughn, *Nucl. Phys. B* 222 (1983) 83: SM two-loop gauge coefficients with `N_H` doublets.
- Mohapatra, Senjanović, *Phys. Rev. D* 23 (1981) 165; Senjanović, Mohapatra, *Phys. Rev. D* 12 (1975) 1502: the
  Left–Right contents.
- Multi-threshold matching in two-Higgs-doublet decoupling: below the heavy doublet mass the running is that of the SM
  with one doublet (Haber, Hempfling, *Phys. Rev. D* 48 (1993) 4280, decoupling limit), which is the step structure
  used in §1.
- Corpus: `docs/audits/2026-12-26-h2-second-doublet.md` (Q1, Q3 items 1–2) and PR #20158 held-back items 2–3.

## 6. Nothing is promoted

The three-stage values replace the two-stage values in `ident:two-stage-weinberg-chiral-threshold-rg` item 1 and in
`rem:two-stage-weinberg-chiral-threshold-comparison` (owner tap). They stay conditional on the selected rung `k_H = 2`
and on the unselected `(M_R, M_U)` menu (`selected = none`).

## Amendment 1 (2026-12-26, before any scan number exists): `k_H` is a free named integer, scanned over `1..k_R`

- **Owner ruling (verbatim, Carl's own tap, 2026-12-26 22:48Z, decision `cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe`):**
  option *"Free integer, scan 1 to k_R"*. `k_H` is a free named integer scanned over `1..k_R`; the 1.691 TeV rung
  (`k_H = 2`) is only a display row.
- **Committed:** in its own commit, before the scan mode has been written or run. No scan number exists when this
  amendment is committed. It supersedes the words "selected rung" in §0, §1 and §6 above: `k_H = 2` is not selected;
  it is the display row of the scan. Everything else in §1–§5 stands (same producer, same precision, same rows).
- **Producer flag:** `--kH-scan` (implies `--stages 3`). The three-stage witness
  `weinberg-three-stage-chiral-threshold.witness.json` keeps every §1 output (the 48-row table at `k_H = 2`) and gains
  a scan section, headline key `triplet_seesaw_three_stage_kH_scan` (under
  `data.three_stage_chiral_threshold_running.kH_scan`). The `k_H = 2` table and headline keys stay in the witness,
  labelled `display row (k_H = 2, not selected)`.

### A1. What is scanned (fixed now)

`M_{H₂}^{(k_H)} = M_Z(q₀)(q₀² − 1)^{−k_H}`, with the same internal `M_Z(q₀)` and the same three stages as §1
(`N_H = 2` on `[M_{H₂}, M_R]`, `N_H = 1` on `[M_Z, M_{H₂}]`).

- **Headline scan:** the pair `(LR_Triplet_Seesaw_DParity, MR_Sweedler_k14_7hop, MU_Lambda_EWB_cubic)`, `k_R = 14`
  (its `M_R = M_Z(q₀)(q₀² − 1)^{−14}`), for every `k_H = 1, …, 14`.
- **Like-for-like scans of the other two existing headline pairs:** `(LR_Triplet_Seesaw_DParity, MR_Sweedler_k14_7hop,
  MU_Sweedler_k21)` for `k_H = 1..14`, and `(LR_Doublet_DParity, MR_Sweedler_k15_color_bring, MU_Seesaw_Sweedler12)`
  for `k_H = 1..15`.
- **Per-`k_H` triplet-seesaw span:** for each `k_H = 1..15`, min and max of one-loop Route-B `sin²θ_W(M_Z)` and
  two-loop leading-log `α_s(M_Z)` over the 16 triplet-seesaw `(M_R, M_U)` rows with `M_{H₂}^{(k_H)} ≤ M_R`; rows with
  `M_{H₂} > M_R` are counted as `not_applicable` for that `k_H` and left out (the number of rows used is reported).
- **Per `k_H` outputs (each scanned pair):** `M_{H₂}`, `L_mid`, `L_IR`; Route B one-loop and two-loop leading-log
  `sin²θ_W(M_Z)` and `α_s(M_Z)`, `α_U^{−1}`; the `T_SM1` triangle value and its Higgs term `−1320 t_mid`
  (`t_mid = L_mid/30`). Per pair: min and max over `k_H = 1..k_R` of the four Route-B numbers.
- **No comparison to data:** the scan section carries no PDG residual and no assertion reads a measured value. No
  `k_H` is selected, ranked or marked closest; the result is the whole table and its range.

### A2. Code error vs result (fixed now)

Code errors (run fails, nothing written, cause fixed, run repeated):

- **S1.** `k_H = 0` (`M_{H₂} = M_Z`) does not reproduce the two-stage `N_H = 2` row of the same pair (all four Route-B
  numbers) to 10⁻⁸⁰, for each scanned pair.
- **S2.** `k_H = k_R` (`M_{H₂} = M_R`, `L_mid = 0`) does not reproduce the two-stage `N_H = 1` row of the same pair to
  10⁻⁸⁰, for each scanned pair.
- **S3.** The scan point `k_H = 2` differs from the §1 three-stage table row of the same pair by ≥ 10⁻⁸⁰.
- **S4.** At any scan point the three-stage GQW identity or triangle law of C2 has a residual ≥ 10⁻⁸⁴.
- **S5.** Any `§3` check C1–C6 fails (the `k_H = 2` table is still produced and checked).

A result: every scan number, whatever it is, and the min/max over `k_H = 1..k_R`. The expectation (stated now, used
for nothing): `sin²θ_W` and `α_s` are monotone in `k_H` between the `N_H = 2`-to-`M_Z` and `N_H = 1` two-stage values
of the same pair, since `L_mid` falls and `L_IR` grows linearly in `k_H` at one loop.
