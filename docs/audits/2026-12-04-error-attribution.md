# Error attribution: where the error enters each scored computation (2026-12-04)

Issue [#11256](https://github.com/litlfred/qou/issues/11256). Milestone bean `qou-10v9`.
Script: [`computations/probes/error_attribution/error_attribution_probe.py`](../../computations/probes/error_attribution/error_attribution_probe.py)
(12 s). Witness: `computations/probes/error_attribution/error-attribution.witness.json`.

This is a diagnostic. It changes no scored number, no status label and no proof. Measured values
(AME2020, CODATA, PDG, α measurements) are used only at the comparison boundary. Where a coefficient
is fitted below (the reference Coulomb radius, the strong scale `s`, the residual-shape least squares),
the fit exists only to measure how much error a piece of that shape could carry. None of these
coefficients is a model term or a proposal for one.

> **Note, 2026-12-22 (re-run on current main).** The saved result was refreshed. The probe no longer
> reproduces production: `reproduces_production_B_pred` is now `false`, with a largest difference of
> 336.18 MeV (it was `5.0e-7 MeV`), because the production table `mass-table-comprehensive.witness.json`
> has changed since this audit and the probe still evaluates the strong part of 2026-12-04. Read every
> statement below about production `B_pred` as a statement about that older formula. The binding, derived
> `Q_α` and precision rows come out exactly as before. The nucleon rows moved:
>
> | Quantity | 2026-12-04 | 2026-12-22 |
> |---|---|---|
> | Neutron mass error `δm_n` | −0.4569 MeV | −0.0172 MeV |
> | Share of the rest-mass error carried by the neutron mass | 1.06 % | 0.0015 % |
> | Share of the composite `Q_β⁻` error carried by the nucleon split (scorecard column) | 0.76 % | 0.0011 % |
> | Median `Q_β⁻` error (scorecard column) | 59.9 % | 59.6 % |
> | Median `Q_β⁻` error (production column) | 176 % | 165 % |
>
> The conclusion that the weak vertex is not where the composite β error lives is stronger than before.
>
> **Update, 2026-12-23 (`qou-rpl3`).** The probe was updated to import the current production binding
> pieces (`strong_contact_budget_pieces` with mirror rule, default site-sum `coulomb_energy_mev`, and
> Richardson-extrapolated `ShellTerm`), restoring `reproduces_production_B_pred = true` (`max_abs_diff
> = 4.9993e-7 MeV` across all 2,542 nuclides). Key refreshed production-column numbers: binding error
> **15.92 % mean / 16.32 % median** (shell off: 15.70 %); site-sum Coulomb is **0.967–1.008×** textbook
> reference at ²⁰⁸Pb (carrying **0.1–1.0 %** of squared error vs **99.0–99.9 %** strong+shell); diagnostic
> strong scale `s_best = 1.132` (mean 2.36 %); residual RMS **200.0 MeV** (98.5 % volume-shaped);
> composite `Q_β⁻` (`Bp`) median **189.6 %** (nucleon split share `2.85e-6`); derived `Q_α` (`Bp`)
> median **126.5 %** with `dB(⁴He) = −8.13 MeV` (⁴He share **34.0 %**, parent–daughter difference
> **66.0 %**). All precision rows (`m_μ`, `m_τ/m_e`, `α_EM` Form B) and `B_3d_beta` rows are unchanged.

## Method

Each scored error is split into five source classes:

- (a) inputs and calibrations
- (b) truncation and approximation in the compute
- (c) numerics and constants
- (d) missing physics
- (e) the data side

Two tools do the split:

1. **Exact splits.** Several observables are sums of pieces, and the error splits the same way:
   - rest mass: `M = Z m_p + N m_n − B`, so `δM = N δm_n − δB`;
   - composite β⁻: `Q = (m_n − m_p − m_e) + B(Z+1) − B(Z)`;
   - derived α decay: `Q_α = B(d) + B(⁴He) − B(p)`.

   Shares are reported as fractions of the summed squared error.
2. **Ablation and sensitivity.** We switch a piece off, or set it to a reference value, and re-score.
   Input floors come from `σ(q₀) = 9.213e-13`, propagated by the numerical derivative of the
   closed form.

The probe re-evaluates production `B_pred` (strong part `E+F+T+H` minus the corpus Coulomb). It
reproduces `mass-table-comprehensive.witness.json` to within `5.0e-7 MeV` on all 2542 measured
nuclides. It uses the same 1009 β⁻ and 1051 α selections as the scorecard.

## Error-budget table

"Limited by" means:

- **model**: the model error is far above every data-side spread;
- **measurement**: the residual is the same size as the disagreement between measurements or
  editions.

| Observable (scored error) | Status | (a) inputs / calibration | (b) truncation / approximation | (c) numerics, constants | (d) missing physics | (e) data side | Limited by |
|---|---|---|---|---|---|---|---|
| Binding `B_pred`, 2542 nuclides (29.7 % mean) | Conditional | `q₀`, `m_e`: below `1 ppb` (input floor) | **Strong part 97–98 %** of squared error, against a reference Coulomb with `r₀ = 1.2` or `1.25 fm`. Corpus Coulomb **2–3 %** (it is 85–88 % of the reference at ²⁰⁸Pb). Port cap removed: mean error **187 %**, so the cap carries the magnitude | Reproduced to `5e-7 MeV` | Residual is **99.6 % volume-shaped**. One strong scale `s = 1.297` (diagnostic) gives a mean of **3.1 %**. After that scale, 19.1 MeV rms remains; unique shares: asymmetry 21 %, surface 12 %, volume 10 %, shell 7 %, Coulomb 4 %, pairing 0.2 % | AME σ is `1.9e-5` of the residual (median) | model |
| Nuclear rest mass, 2542 (0.231 %) | Conditional | `m_p` pinned, so `δm_p = 0` | — | — | Binding **99 %** of squared error | negligible | model |
| Neutron mass `m_n`, `Δm_np` (−486 ppm; −35 %) | Conditional | All of it is the C1 normalisation of the free-neutron `Q_β` (×2.404). Owned by the n–p thread (issue #11257; ledger in PR #11270, `computations/probes/np_qbeta_strangle/error_isolation/`); campaign split: `y₃` ×1.76 and `E₀/Λ` ×1.37 | — | — | — | negligible | model |
| Composite `Q_β⁻`, 1009 (scorecard column `B_3d_beta`, median 59.9 %) | Conditional | Nucleon split `−0.457 MeV`: **0.8 %** of squared error. The median would be 10.8 % if only this term remained | — | — | Binding difference `B(Z+1) − B(Z)` carries **99.2 %**. It stays at 59.4 % median if the nucleon split were exact. The production `B_pred` column gives 99.8 %, median 176 % | negligible | model |
| Derived `Q_α`, 1051 (median 192 % beta column; 232 % production) | Conditional | — | — | — | Parent–daughter binding difference **98–99 %**. The ⁴He error (−1.23 / −1.94 MeV) is **1–2 %**. Setting ⁴He exact makes the production column *worse* (232 → 271 %), because the ⁴He error partly cancels the difference error | negligible | model |
| `m_μ` (+211.2 ppb, Conditional) | Conditional | `q₀` floor **0.015 ppb**. The rest is the proton identity: its `12` would need to be `11.99955` (structural reading, issues #8967, #8809) | — | — | — | CODATA 2018 → 2022 moved the residual **1.45 ppb** (209.76 → 211.21) | model (structural integer) |
| `m_τ/m_e` (+61.1 ppm vs CODATA 2022; +22.2 ppm vs PDG 2024) | Derived | Model `m_μ` instead of measured `m_μ`: **0.19 ppm** | — | — | — | The CODATA 2022 vs PDG 2024 spread is **38.9 ppm**, i.e. **64 %** of the CODATA residual. Pulls: +0.92σ and +0.44σ | measurement |
| `α_EM⁻¹` Form B (−0.365 ppb vs CODATA 2022) | Conditional | `q₀` floor **0.006 ppb** | — | — | — | Residual vs CODATA 2018 **+0.31**, Cs 2018 **+0.59**, Rb 2020 **−0.58**, g−2 2023 **−0.28 ppb**. The Rb − Cs spread is **1.17 ppb**, 3.2× the residual. Pulls run from −7.2σ (Rb) to +3.0σ (Cs) | measurement |
| `R_∞ hc` Form B/C | Conditional | Dependent row: `−2 ×` the α error | | | | as α | measurement |
| `m_K/m_π`, `m_K` (+51.4 ppb) | **Selected** | The (3,4) fusion pair and the EM factor were chosen from a scan against this target. The agreement is a fit, not evidence | | | | σ_exp is 26 ppm, so the row tests nothing at 51 ppb | not attributable (fit) |

Not re-measured here, and cited instead:

- `v_weak` (−29 ppb, −0.11σ): measurement-limited, since the residual is inside σ(G_F).
- `g_A⁽⁰⁾`, `|V_ud|`, `τ_n`: see the per-observable witnesses in ACCURACY.md §3.4a.
- ³H/³He Coulomb rows: issue #10973, PR #10900.
- d+d Watson–FCC: ACCURACY.md §3.7a.

## What the table says

1. **One gap dominates the nuclear sector: the strong part is about 30 % short, and the shortfall is
   extensive.** Every nuclear row inherits it:
   - the strong part carries 97–98 % of the binding error;
   - binding carries 99 % of the rest-mass error and 98–99.8 % of the composite `Q_β` and `Q_α`
     errors.

   Two sibling threads measured the same factor independently:
   - the campaign table: ×1.29 above A = 16;
   - PR #11260: 0.567–0.573 MeV per uncapped nearest-neighbour contact above A = 40, which does not
     saturate.

   Beans: `qou-h1e0`, `qou-brng`.
2. **Missing shapes come second.** After the scale, the remaining 19 MeV rms is mostly asymmetry and
   surface, then shell. Pairing is small in this rms but carries the odd–even staggering; the model
   has none (PR #11262; beans `qou-o16c`, `qou-r6r0`, `qou-jn4w`). Shapes absorb 60 % of what is
   left, so about 12 MeV rms has no textbook shape.
3. **Coulomb is no longer the problem.** The corpus Coulomb is within 12–15 % of the textbook value
   at ²⁰⁸Pb and carries 2–3 % of the error. Switching to it removed a cancellation: the old lattice
   Coulomb was about 10× too weak and hid the strong deficit, which is why the mean went from 5.5 %
   to 29.7 %.
4. **The weak vertex is not where the composite β error lives.** The nucleon split carries under 1 %
   of the squared error. The free-neutron gap matters only for the free-neutron rows and for the
   light mirror pairs.
5. **The precision rows are limited by data, not by the model.** For `m_τ/m_e` and `α_EM`, the
   residual is the same size as the disagreement between editions or experiments. `m_μ` is the
   exception: its residual is the structural `12`.
6. **Inputs and numerics are negligible everywhere.** Input floors are 0.006–0.015 ppb. The AME
   uncertainty is 2e-5 of the binding residual. The probe reproduces production to 5e-7 MeV.

## Fits, scan-selected scales and conditional inputs on the scored path

- `m_K/m_π`, `m_K`: Selected (scan).
- Binding, rest mass, composite `Q_β`, `Q_α`: Conditional on the three-strand port cap
  `min(1, 3/deg)` and the linear spectral measure. The cap is load-bearing (removing it gives 187 %).
  The corpus Coulomb uses the CAL-3 length λ̄_π·A^{1/3}. Coefficient 1 is a selection and `A^{1/3}`
  is assumed (`coulomb_energy.py`).
- `m_μ`: conditional on the muon-ratio relation (ruled a calibration, #9952) and on the proton
  identity's `12` and factor 2 (structural readings).
- `α_EM` Form B: conditional on the additive Form B. The loop factor `(1 − h²α)` is a ruling.
- Free-neutron `Q_β`, `m_n`, `Δm_np`: ruled ε = Markov trace at `z_D`. `y₃` and `E₀` are underived.
- The diagnostic fits in this document (reference `r₀`, `s`, shape coefficients) enter nothing.

## Sources for the measured α values

- CODATA 2022: 137.035999177(21).
- CODATA 2018: 137.035999084(21).
- Parker et al., *Science* 360, 191 (2018), Cs: 137.035999046(27).
- Morel et al., *Nature* 588, 61 (2020), Rb: 137.035999206(11).
- Fan et al., *Phys. Rev. Lett.* 130, 071801 (2023), electron g−2: 137.035999166(15).
- Review: arXiv:2506.18328.

None of these is in `library/` yet.
