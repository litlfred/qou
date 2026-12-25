# Preregistration: is the heavy-nucleus overbinding in the extrapolation step?

Thread "Pinpoint outstanding decay, binding and mass errors", 2026-12-14. Written before any run of the probe below. Not blind: the per-nuclide residuals of production `arm_4` are known. On A ≥ 151 the median overbinding is +16 MeV, and on A > 208 it is +30 MeV. The error is about 88 % smooth (error map, project file `error-map-2026-12-14/error-map.md`).

**Scope (a), diagnostic only.** Nothing is wired. No production number, content block, Lean file or scorecard row changes. No value is selected. AME2020 is not used in tests T1–T2. It enters only in T3, as a comparison.

## Question

The production arm sets its volume and surface coefficients by a two-term least-squares fit of the model's own FCC-cluster energy per nucleon, y(A), against u = A^(−1/3). The fit runs over the eight shells A ∈ {68, 104, 140, 180, 216, 240, 276, 312}. This fit uses model values only, not data. But writing B = a_vol·A − a_surf·A^(2/3) assumes that y(A) is linear in u. The question is whether the model's own y(A) is that linear, and how large the residual is in MeV at heavy A.

## Tests (fixed now)

- **T1. Model-internal residual.** At each of the eight shells, compute A·[y(A) − (a_vol − a_surf·u)], in MeV.
  - Prediction P1: if the extrapolation step is responsible, the residual at A = 216 and 240 is positive or negative by at least 10 MeV, and it varies systematically with u. A sign pattern across the shells with |residual| ≥ 10 MeV at A ≥ 216 counts as P1 holding.
- **T2. Curvature.** Fit y = a + b·u + c·u² over the same eight shells, by exact least squares in mpmath at 50 dps. This is a model-internal quantity, not a fit to data.
  - Report the c·u²·A term at A = 208 and A = 238.
  - Prediction P2: |c·u²·A| ≥ 10 MeV at A = 208.
- **T3. Comparison only.** Recompute the `arm_4` binding with the volume and surface part replaced by the three-term model expression from T2, all else unchanged. Report the binding median and mean and the signed medians by band (A ≥ 151, A > 208).
  - This is a diagnostic comparison. It is not a candidate for production unless the owner rules it so on a card.

If P1 and P2 both fail, the overbinding is not in the extrapolation step. The next suspects are then the Coulomb term (radius λ̄_π, single Yukawa) and the symmetry half 4T(T+2).

## Literature

- Myers–Swiatecki 1966, 1969 and the droplet model: the liquid-drop expansion in A^(−1/3) carries a curvature term a_curv·A^(1/3), which is not negligible for finite systems.
- For finite clusters, Leptodermous expansions (Hasse–Myers, *Geometrical Relationships of Macroscopic Nuclear Physics*, 1988) include the A^(1/3) and A^0 terms.

So a two-term truncation is a known approximation, not a theorem.

## What would count as done

A table of T1–T3 numbers and a one-line verdict per prediction, committed with the probe and its witness. This file is committed alone, before the probe exists.

## Addendum 1 (written 2026-12-14, after T1–T3 and before T4 is run): Coulomb against symmetry

**T4. Within-isobar attribution.** This uses the `arm_4` per-nuclide residuals ΔB = B_pred − B_AME. AME is the comparison side only.
- At fixed A, both A^(1/3) and the volume and surface terms are constant. So across the isobars of one A, ΔB can vary only through the Z-dependent terms (Coulomb ∝ Z(Z−1), symmetry ∝ D(D+2) with D = |N − Z|), plus shell and pairing.
- For every A ≥ 100 with at least 5 measured isobars, fit ΔB = α_A + κ_C·E_C^model(Z, A) + κ_S·E_sym^model(Z, A) jointly across all those A. Each A gets its own intercept α_A. The E^model values are the production terms.
- Report κ_C and κ_S, with their standard errors, and the share of the A > 208 median overbinding that the κ_C and κ_S terms account for.

**Predictions, fixed now:**
- **P4a:** if the Coulomb term is too weak, κ_C < 0 (more model Coulomb reduces ΔB) with |κ_C| ≥ 0.02, and the κ_C term accounts for at least half of the A > 208 median.
- **P4b:** if the symmetry half is too weak, κ_S < 0 with |κ_S| ≥ 0.05.
- The two are not exclusive.

κ_C and κ_S are diagnostic numbers. They are not candidates for any production coefficient.

**Erratum to Addendum 1** (written before T4 was run). The signs in P4a and P4b were wrong. E_C and E_sym enter as positive magnitudes. If the model term is too weak by a fraction f, then B_pred − B_true = +f·E, so a too-weak term gives κ > 0. Corrected:
- **P4a:** κ_C > 0, with κ_C ≥ 0.02, and the term accounts for at least half of the A > 208 median.
- **P4b:** κ_S > 0, with κ_S ≥ 0.05.

The thresholds are unchanged.

## Addendum 2 (written 2026-12-14, after T4 and before T5 is run): Coulomb radius arms

Owner answer on the card "Next attack on the heavy overbinding?": "Go. Try" (option "Both, Coulomb arm first").

**What this reopens, said up front.** The owner confirmed the Coulomb cell coefficient c = q₀² on 2026-12-04 (Conditional on CellFibreSteps). Production `arm_4` uses c = 1, which is neither q₀² nor the one-density cell value. T5 therefore reports **comparison columns only**. It selects no value, wires nothing and changes no production number, content block, Lean file or scorecard row. Choosing c is an owner card (prop:no-free-scale says nothing in the model fixes it).

**T5. Coulomb radius arms on production `arm_4`.** Run the production producer's own source four times, with only the Coulomb radius parameter r₀ = c·λ̄_π changed everywhere the producer uses it: the bulk binding loop, the ⁴He singlet, and the Q_β Coulomb difference. The single-Yukawa form and the diffuseness λ̄_π/2 stay fixed. Arms:

| Arm | c | Source |
|---|---|---|
| C0 | 1 | production (control) |
| C1 | c_fcc = (3/(4π√2))^(1/3)·3/2 ≈ 0.8290 | one-density cell, 2d = 3λ̄_π (A13, Conjecture) |
| C2 | q₀² ≈ 1.2315 | owner ruling 2026-12-04 |
| C3 | (3/2)^(1/3) ≈ 1.1447 | the c³ = 3/2 arm of 2026-11-28 |

Report for each arm: the binding median over 2,548 (production metric), the signed median ΔB by band (A 57–150, 151–208, > 208), the Q_α (1,051) and Q_β (1,009 canonical, 1,013 unified) medians, and κ_C, κ_S refitted by the T4 method on that arm's own residuals and terms.

**Predictions, fixed now.** These come from a first-order estimate: rescale the production Coulomb term by 1/c on the residual table of the error map. No arm has been run.
- **P5a (control).** C0 reproduces production: binding 0.556 %, Q_β 1009 9.627 %, to the printed digits.
- **P5b (level).** Every arm with c ≠ 1 makes the binding median worse than C0, by at least a factor 5 (above 2.8 %). Estimate: C1 about 6.5 %, C2 about 6.7 %, C3 about 4.6 %.
- **P5c (sign).** C1 turns the A > 208 overbinding into underbinding: signed median ≤ −100 MeV (estimate −137). C2 and C3 make it worse: ≥ +100 MeV (estimates +182, +132).
- **P5d (shape).** The isobar slope moves the way the rescaling says: κ_C(C1) within ±0.05 of −0.06, κ_C(C2) within ±0.08 of +0.40, κ_C(C3) within ±0.08 of +0.30.
- **P5e (decays).** Q_β 1009 worsens for every c ≠ 1 (the Coulomb difference between neighbours is rescaled by 1/c). Q_α 1051: no fixed prediction; reported only.

**Reading, fixed now.** If P5b and P5d both hold, the within-isobar shape asks for c ≈ 0.88 while the overall level asks for c ≈ 1. The level is then held near zero by another term compensating a weak Coulomb. The suspects are the volume coefficient (T1 band ±11 MeV at A = 208, too small to cover it) and the symmetry half κ_S. No single c fixes both. That would send the next step to the symmetry term and to the Z = 82 shell step, not to a Coulomb rewire.

## Addendum 3 (written 2026-12-14, after T5 and before T6 is run): is the Pb Q_α failure the Z = 82 shell step?

**Known before writing.** The parents ¹⁹⁰⁻²⁰⁰Pb have Q_α residuals of −1.8 to −4.1 MeV (error map). For ²⁰⁰Pb → ¹⁹⁶Hg the production terms differ by: shell +5.14 MeV, Coulomb 28.8 MeV in magnitude, symmetry 2.5 MeV. One back-of-envelope number was looked at before writing this: κ_C·28.8 ≈ 3.9 MeV for ²⁰⁰Pb alone. No other T6 quantity has been computed.

**T6a. Slope-corrected Q_α residuals.** Take κ_C = 0.1353 and κ_S = 0.1121 from T4. These were fitted within isobar chains on binding residuals; no Q_α enters them. For every Q_α parent with A ≥ 100 whose parent and daughter are both in the error-map binding table, form
dQ′ = dQ − κ_C·(E_C(d) − E_C(p)) − κ_S·(E_sym(d) − E_sym(p)),
where E_C and E_sym are the production magnitudes and ⁴He cancels (its terms do not change). Report the median signed and |·| dQ and dQ′ over all such parents, and over Pb parents with N = 108–122.
- **P6a.** For Pb parents with N = 108–122, the median signed residual moves toward zero by at least 2.5 MeV. If it moves by less than 1 MeV, the slope is not the cause and the shell step is the lead suspect.

**T6b. Isotonic spike at Z = 82.** On the slope-corrected binding residual dB′ = dB − κ_C·E_C − κ_S·E_sym, for each even N from 104 to 124 with measured Z = 80, 82, 84, form S(N) = dB′(82) − ½[dB′(80) + dB′(84)].
- **P6b.** If the Z = 82 shell step is too strong, the median S ≥ +1.5 MeV. A median |S| < 1 MeV means the step is not too strong.

Both are diagnostic. κ_C and κ_S are not production candidates. AME2020 is the comparison side only. Inputs: `binding-mass-residuals.csv` and `qalpha-residuals.csv` from the error map (production arm_4 at main 8e94c409b, which T5's C0 reproduces).

## Addendum 4 (written 2026-12-14, after T6 and before T7 is run): shell damping exp(−θ²)

Owner card tap 15:55Z: "Both, damping first".

**Known before writing.** From T6, the isotonic spike S(N) on the slope-corrected residual peaks at 2.6 MeV at N = 116–118 and is near 0 at N = 104 and 0.5 MeV at N = 124. In the error-map table, the shell terms are ²⁰⁰Pb 11.18 MeV and ¹⁹⁶Hg 6.04 MeV, and the deformation terms are 0.002 MeV and 0.49 MeV. The values of θ² and of the undamped shell table have not been looked at.

**Model.** In production `arm_4`, sh_d = (sh(Z) + sh(N))·exp(−θ²). θ² = (β₂^eff/β₂⁰)² comes from the cluster polarisation profile. The deformation energy db_def adds back binding for deformed shapes.

**T7.** Record sh(Z), sh(N), θ², sh_d and db_def per nuclide from the production source, using read-only hooks. For each even N from 104 to 124, with Z = 80, 82, 84, form the model spike of three quantities:
- S_sh(N) from sh_d;
- S_sh⁰(N) from the undamped (sh(Z) + sh(N));
- S_def(N) from db_def.

The part due to damping is D(N) = S_sh(N) − S_sh⁰(N). The net is D_net(N) = D(N) + S_def(N).

**Predictions:**
- **P7a (profile).** D_net(N) correlates with the T6 spike S(N) over the 11 values of N, with Pearson r ≥ 0.8.
- **P7b (size).** The median D_net over N = 112–120 is ≥ 1.5 MeV.
- If both hold, the N-dependent excess of the Z = 82 step comes from Hg and Po being damped while Pb is not. If P7a fails, the damping is not the cause, and the step amplitude or the N-shell cross term is next.

Diagnostic only. No θ or shell parameter is changed or selected.

## Addendum 5 (written 2026-12-14, after T7 and before T8 is run): the symmetry term and the isobar intercepts

**Known before writing.** From T4 and T5: κ_S ≈ 0.112, and it does not move with the Coulomb radius. The κ_C·E_C term alone at A > 208 is about 0.135 × 808 ≈ 109 MeV. That is far above the +30 MeV median overbinding, so the isobar intercepts α_A must be strongly negative. Neither α_A nor any split of the symmetry term has been computed.

**T8a. Split the symmetry halves.** Production E_sym = a_eff·[D² + D(D+4)]/A. Here D² is the derived kinetic half and D(D+4) = 4T(T+2) is the Reading half. Refit the T4 regression with three regressors: E_C, E_D2 = E_sym·D/(2(D+2)) and E_D4 = E_sym·(D+4)/(2(D+2)). Inputs and A-selection are the same as T4.
- **P8a.** If the Reading half is the defect, κ_4 ≥ 0.1 and |κ_2| < 0.05.
- **P8b.** κ_C stays within ±0.03 of 0.135.

**T8b. Isobar intercepts.** Report α_A from the T4 fit against A, and the median α_A for A 100–150, 151–208 and > 208.
- **P8c.** α_A is negative and grows in magnitude with A. The median α_A for A > 208 is ≤ −60 MeV.
- If P8c holds, the Z-independent part of the model (volume, surface, extrapolation) underbinds the heavy nuclei by tens of MeV. A Coulomb term that is too weak in Z then hides this. The +30 MeV overbinding is the small difference of two large errors.

Diagnostic only. No coefficient is selected.

## Addendum 6 (written 2026-12-14, after T8 and before T9 is run): Coulomb slope or a missing term linear in D?

Owner card tap 16:00Z: "Literature + probe: linear-D term".

**Literature.**
- The symmetry energy is usually written a_sym·T(T+x)/A.
  - Wigner's SU(4) supermultiplet theory gives x = 4 for even–even ground states.
  - Mass analyses find x ≈ 1, and the AME2003 analysis reports an apparent shift from x ≈ 1 to x ≈ 4 for A > 80, with x ≈ 2 near A = 92 (Bentley–Frauendorf, arXiv:1202.2795, summarising Jänecke et al.).
  - Neergård derives T(T+1) plus small corrections (x ≈ 1.01–1.03) from isovector pairing plus RPA. Superfluid isorotation needs the pairing force for the ½DT linear part (arXiv:nucl-th/0304060; arXiv:0905.4095).
- The Myers–Swiatecki / FRDM Wigner term is a_W·|N − Z|/A, with a_W of the order of the symmetry coefficient. Bentley and Frauendorf derive it from isovector np pair correlations.
- Production `arm_4` has D² + D(D+4) = 8T(T+1), so x = 1.

Corpus:
- `wigner-np-pairing` is an identification; its (2,2) scale is m_e·[3][2]².
- `wigner-coefficient-derivation` is a conjecture whose Lean proof unfolds only [5]_q!·m_e.
- `wigner-2-coefficient-interpretation` gives a (Z − N)(A − 1) channel.
- The 2026-12-11 owner ruling: no Wigner arm promoted; test the D(D+4) shape against Pauli.
- `docs/audits/2026-12-12-su4-casimir-replaces-isospin-cusp-beta.md`: the screened T(T+1) gain is an amplitude coincidence.

T9 therefore promotes nothing. It only asks which attribution the binding residuals support.

**Why T4 could not tell.** Within one isobar, E_C ∝ Z², E_sym ∝ (A − 2Z)² and a linear term L ∝ (A − 2Z) all lie in span{1, Z, Z²}. They are told apart only by how their coefficients scale with A:
- Coulomb slope ∝ Z/A^(1/3), roughly A^(2/3);
- symmetry slope ∝ D/A;
- linear-term slope ∝ 1/A.
So the joint fit across 153 isobars does identify them, but weakly.

**T9.** Use the T4 data and selection. Define L = D/A, with D = |N − Z|, in MeV per unit coefficient. Fit three regressor sets, each with an intercept α_A per isobar:
- **M1:** {E_C, E_sym} (= T4);
- **M2:** {E_C, E_sym, L};
- **M3:** {E_sym, L}, with no Coulomb rescaling.

Report the rms, every κ with its se, the correlation between κ_C and κ_L in M2, and the implied linear coefficient a_L = κ_L in MeV. Literature a_W is shown beside it for comparison only.

**Predictions:**
- **P9a (linear attribution).** If the missing piece is linear in D, then in M2 κ_C < 0.05, and the M3 rms is within 2 % of the M1 rms.
- **P9b (Coulomb attribution).** If it is the Coulomb slope, then in M2 κ_C ≥ 0.10, and the M3 rms is at least 10 % worse than M1.
- Exactly one of P9a and P9b, or neither, can hold. If neither holds, the data cannot tell the two apart, and that is reported as the result.

Diagnostic only. No coefficient is selected and nothing is wired.

## Addendum 7 (written 2026-12-14, after T9 and before T10 is run): bulk vertex hunt at the one-density Coulomb radius

Owner card tap 16:13Z: "All three, in this order". Owner, 16:13Z, verbatim: *"If there's a previous ruling that needs to be relaxed that can be explored, but we need to understand the downstream impacts"*.

### The ruling this explores relaxing, and what depends on it

The ruling of 2026-12-04 (owner-rulings rows 137 and 142) set c = q₀², with the Z(Z−1) count, Conditional on `CellFibreSteps`. T10 uses c_fcc = 0.829 as a **comparison column only**. The ruling's own text says it was "not blind, since a comparison had pointed near c ≈ q₀^2.07".

What depends on c = q₀² today:

| Consumer | What it does with c | Effect if c were relaxed to c_fcc |
|---|---|---|
| `conj:coulomb-cell-fibre-steps` (observations) | States c = q² from two meridian steps | The step-count hypothesis would be refuted for the nuclear radius. The proved parts stay: step holonomy q, composition, and the 1/c scaling. |
| Lean `QOU/Nuclear/CoulombCellFibreSteps.lean`, `CoulombCellPionEigenvalue.lean`, `CoulombCellGammaGammaVertex.lean`, `QOU/Core/PressureRadiusGrowth.lean` | The theorems are generic in c; the conjecture carrier names q² | The carrier statement would change. Proofs that are generic in c are unaffected (to be checked by lean-direct before any change). |
| `computations/coulomb_energy.py` (`cell="q0sq"` default) and its callers: `mass_table_comprehensive.py` (old tetrahedral arm, ACCURACY §2 rows), `mirror_nuclei_coulomb_systematics.py`, `mass_binding_dashboard.py`, `charge_symmetric_coulomb_binding.py`, and about 15 other scripts | The radius default | Every number that reads the default would move. ACCURACY §2 rows that score the old arm would change. |
| Production `arm_4` (`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`) | **Uses c = 1 already, not q₀²**, through its own `ec_single_yukawa(…, r0_pi_fm)` | So production is not on the 2026-12-04 ruling today. That inconsistency exists regardless of T10. |
| `droplet-isobaric-and-davies-nix-slope` (mirror benchmark) | Already uses r₀^FCC = 1.172 fm; reports the 36 mirror pairs at 2.66 % | Consistent with c_fcc. Inconsistent with q₀², which it reports at 23 % on the uniform ball. |

**Observations already in hand that point at c:**
- the mirror displacement energies favour c_fcc = 0.83;
- the arm_4 isobar slope, c ≈ 0.88 (T4, T9);
- the arm_4 level, c ≈ 1 (T5);
- the old tetrahedral arm comparison, c ≈ q₀^2.07 ≈ 1.24.

Four observables pull c four ways. That alone says c is absorbing errors from other terms, and T10 asks which.

### T10

Run the production source once, with the bulk Coulomb radius set to c_fcc·λ̄_π (as T5 C1), and with read-only hooks. No production number changes.

1. **The gap.** On the arm_4 binding residuals under c_fcc, over measured bulk nuclides with A ≥ 57, fit dB = g_v·A + g_s·A^(2/3) by least squares. This is comparison with AME only, to measure the gap, and is never a coefficient. Report g_v, g_s and their standard errors.
2. **The vertex classes.** At each of the eight heavy shells, recompute the model's own y(A) with one vertex weight set to zero at a time: b_pair, b_like, w_face, w_tet, w_hinge, and w_oct (the oct caps). Each class contribution is y_full − y_without. Fit each class contribution two-term in u = A^(−1/3), as production does. Its intercept v_k is that class's per-nucleon bulk contribution. Check linearity: the class contributions should sum to y_full within 1 %, otherwise report the cross terms.
3. **The candidates, fixed now: 12 in total.** These are |v_k| and |v_k|/2 for the six classes. The first reads as "a class is counted once too few". The second reads as "a class carries a missing factor ½ or 2", for example a share or orientation double count. No other multipliers are tried.

**Predictions:**
- **P10a.** Under c_fcc, g_v < 0 and |g_v| is between 0.3 and 0.7 MeV per nucleon (estimate 0.5 from T5 C1).
- **P10b.** At least one of the 12 candidates lies within 2·se(g_v) of |g_v|. If more than 2 do, the test does not single anything out, and that is reported as the result (look-elsewhere).
- If P10b holds for exactly one or two candidates, they are named as **leads for a derivation**, not as a fix. Wiring one would need a derivation and an owner card.

## Addendum 8 (written 2026-12-14, after T10 and before T11 is run): the [3,2,1] channel as the linear term

**Corpus status, read before writing.**
- `wigner-2-coefficient` proves the trace identity tr(σ_g^(λ))/dim(λ) = (q − q⁻¹)/2 for self-conjugate λ.
- Its interpretation says that for [3,2,1] the pn crossings cancel and the energy scales as (Z − N)(A − 1).
- The block's own caveat (2026-10-11) is decisive on three points:
  1. [3,2,1] has three rows, so its Markov weight is **zero under convention D**, which production uses.
  2. Two inconsistent definitions of C_λ exist in the corpus: m_e·H_q(λ) (q-hook product) and w_λ·h/2. No map relates them.
  3. Neither is derived.
- One number was computed before writing: m_e·H_q([3,2,1]) = m_e·[5][3]² ≈ 24.7 MeV at q₀. That is about 2 × κ_L = 11.9 from T9. **This is not a test.** The shape (Z − N)(A − 1) has no stated normalisation that would turn it into MeV·D/A, so a coefficient comparison is not well posed, and a factor 2 would be a selection.

**T11 is therefore a shape test only.** Use the T9 data and selection. Replace L = D/A by L′ = D·(A − 1), with D = |N − Z| and N ≥ Z throughout A ≥ 100, so that (Z − N) = −D. Then fit:
- **M2′:** {E_C, E_sym, L′};
- **M4:** {E_C, E_sym, L, L′}.

**Predictions:**
- **P11a.** The [3,2,1] shape fits worse than D/A: rms(M2′) > rms(M2) = 1.0918 MeV.
- **P11b.** In M2′, κ_C ≥ 0.10. The [3,2,1] shape does not absorb the Coulomb slope either.
- **P11c.** In M4, L stays significant (|κ_L/se| ≥ 3).

Whatever the outcome, convention D gives [3,2,1] zero Markov weight. So a positive shape result would raise a question about the convention, not hand over a ready vertex. Diagnostic only.

## Addendum 9 (written 2026-12-14, after T11 and before T12 is run): bracketing the shell damping

**What T12 can and cannot do.** The intended replacement is the shell energy of the deformed shape, a Strutinsky correction computed on a deformed single-particle spectrum. The corpus has no deformed spectrum: `nuclear_shell_term.py` is spherical, and the Nilsson probe covers odd–odd Q_β only. So that replacement is a **derivation task** and is not attempted here. T12 instead **brackets** it: it measures what removing or weakening the damping does, which tells a future deformed-shell term what it must achieve.

**T12 arms.** Each arm runs the production source once. Only the shell damping factor changes, in the binding loop (sh_d) and in the Q_β midpoint shell (exp_mid). The octupole factor exp(−4θ²) and the Pauli damping are untouched.

| Arm | Factor |
|---|---|
| D0 | exp(−θ²) (production, control) |
| D1 | exp(−θ²/2), damping of the amplitude rather than the energy |
| D2 | 1 (undamped shell, deformation energy kept) |

**Report per arm:**
- the binding median (2,548), the Q_α 1051 median and the Q_β 1009 median;
- the Pb Q_α signed median for N = 108–122, as production dQ plus the arm's change in B(d) + B(⁴He) − B(p);
- the Z = 82 spike S median for N = 104–124, using the T4 κ's;
- the signed ΔB median for deformed rare earths (Z 62–70, N 90–104) and actinides (Z 90–96, N 140–150).

**Predictions:**
- **P12a.** D2 lowers the S median below 0.5 MeV and moves the Pb Q_α median to within ±1.5 MeV of zero.
- **P12b.** D2 raises the signed ΔB in rare earths and actinides by ≥ 2 MeV (more overbinding), so its binding median is worse than D0.
- **P12c.** D1 lands between D0 and D2 on S and on Pb Q_α.

If P12a and P12b both hold, a deformed-shell term must keep shell binding near Pb while still removing it in mid-shell deformed nuclei. That is the job of a Strutinsky correction at the deformed shape, not of a single damping exponent. Diagnostic only.

## Addendum 10 (written 2026-12-14, after T12 and before T13 is scored): the deformed folded-Yukawa shell energy at arm_4's shape

Owner card tap 16:28Z: "Run T13, both arms". Plan: `docs/audits/2026-12-14-deformed-shell-energy-plan.md`.

**Inputs, extracted before writing (no scoring).** Pass 1 (`t13_pass1_betas.py`) records arm_4's β₂^eff for all 2,477 nuclides the producer evaluates. The values range from 0 to 0.555. The deformed well and its shell energy δE_n(β) (Kruppa–Strutinsky, γ = 1.2ħω) are the D18 code, unchanged (`shell_coulomb_attribution/deformed_well_probe.py`). They are evaluated on β ∈ {0, 0.05, …, 0.55} and interpolated linearly in β. The well needs the D18 depth table, which covers A = 16–270; outside it, the production term is kept, and the count of such nuclides is reported. Levels are float64, as in D18, so the result is diagnostic only.

**Arms (each one producer run):**
- **D0.** Production, sh_d = (sh(Z) + sh(N))·exp(−θ²).
- **R (ratio).** sh_d = (sh(Z) + sh(N))·R, with R = [δE_Z(β) + δE_N(β)] / [δE_Z(0) + δE_N(0)]. If |δE_Z(0) + δE_N(0)| < 0.5 MeV, R = 1 (fixed now), and the count is reported. In the Q_β midpoint term, exp_mid is replaced by ½(R_i + R_f).
- **F (full).** sh_d = −[δE_Z(β) + δE_N(β)]. In Q_β, (sh_raw_f − sh_raw_i)·exp_mid is replaced by −[δE(f; β_f) − δE(i; β_i)].

Everything else is unchanged, including the octupole factor and the Pauli damping.

**Scored as T12:** binding median, Q_α 1051, Q_β 1009, Pb Q_α (N 108–122), the Z = 82 spike S, and the rare-earth and actinide signed ΔB.

**Predictions:**
- **P13a.** R brings Pb Q_α within ±1.5 MeV of zero and S below 0.7 MeV. Pb is nearly spherical (R ≈ 1), while Hg and Po get the well's deformed ratio in place of exp(−θ²).
- **P13b.** R keeps the decay medians within 0.5 points of D0: Q_α ≤ 18.94 % and Q_β ≤ 10.13 %.
- **P13c.** F has a worse binding median than D0. Its spherical baseline is not the one arm_4's macroscopic part was built with, so this is a baseline mismatch, not a verdict on deformation.

If P13a and P13b both hold, the deformed-shape shell ratio does what no damping exponent could (T12). It would then be a lead for the Lean class of plan step 3, not a fix. Diagnostic only.

## Addendum 11 (written 2026-12-14, before T14 is run): U_q(3) ⊃ SO_q(3) q-oscillator shells at q₀

Owner card tap 16:36Z: "Both, U_q(3) first". The owner uploaded Bonatsos et al., quant-ph/0105143 and quant-ph/9909002.

**Literature.** The 3D q-deformed oscillator with u_q(3) ⊃ so_q(3) symmetry has the spectrum
E_q(n, l) = ħω₀{[n]_q·q^(n+1) − (q(q − q⁻¹)/[2]_q)·[l]_q[l + 1]_q},
with l = n, n − 2, …, and [x] = (q^x − q^(−x))/(q − q⁻¹) (Bonatsos, Karoussos, Raychev, Roussev, Terziev, eq. 3).
- To first order in τ = ln q, this is the Nilsson oscillator without spin–orbit, with an l² term (eq. 4).
- The cluster fits use a **fitted** τ of 0.020–0.050 and no spin–orbit.
- The nuclear application (Raychev, Roussev, Lo Iudice, Terziev, J. Phys. G 24 (1998) 1931, nucl-th/9709034) adds a spin–orbit term; its formula was not available to me.

**T14 (no fitting).**
- Levels: ε(n, l, j) = ħω{[n]q^(n+1) − (q(q − q⁻¹)/[2])[l][l + 1] + C·⟨ℓ·s⟩}.
  - q = q₀ (primary).
  - C = −(q₀ − 1) is the corpus spin–orbit premise (`RadialSpinOrbitReductionHypothesis`, the same as D12a/D18).
  - ⟨ℓ·s⟩ = l/2 for j = l + ½ and −(l + 1)/2 for j = l − ½.
  - Degeneracy 2j + 1, n ≤ 14.
  - ħω = the corpus ħω(A).
- A secondary arm with q = q₀^(1/2) is reported, labelled, and not selected.
- **T14a, model-internal magic numbers.** The particle numbers at the 10 largest single-particle gaps up to 184 (A = 208 scale; gaps in units of ħω, so they do not depend on A).
- **T14b, Strutinsky shell energy.** δE(n) = Σ_{i≤n} ε_i − Ẽ(n), using the D12a Kruppa–Strutinsky routine with γ = 1.2ħω and no continuum subtraction (an oscillator has none). Report δB(²⁰⁸Pb) = −[δE(82) + δE(126)] and δB at ¹³²Sn, ⁴⁸Ca, ⁴⁰Ca.

**Predictions:**
- **P14a.** At q₀, at least 5 of {2, 8, 20, 28, 50, 82, 126} are among the 10 largest gaps.
- **P14b.** At q₀, δB(²⁰⁸Pb) lies between 8 and 16 MeV, the band around the literature's 10–14 MeV.
- **Staging.** Only if P14a holds is the T14 shell energy put into arm_4 as a comparison arm, in place of the triangular table, keeping the production damping. That arm would be preregistered separately.

**Status.** The u_q(3) spectrum is a cited model, and q = q₀ is an identification, not a derivation. Anything that holds is Conditional on that identification and on the C premise. Nothing is wired.

## Addendum 12 (written 2026-12-14, after T14 and before T15 is run): Hahn–Exton (Jackson third-kind) q-Bessel well

**Setup.** The corpus defines Jackson's first- and second-kind q-Bessel coefficients (`prop:jackson-q-bessel-contiguity-recurrence`) and names J_ν^(3) as the E_q(2) matrix coefficient. For a spherical well of radius R, the natural q-analogue of the classical levels j_{l+½,k} is the zeros of the Hahn–Exton function:
J_ν^(3)(x; p) ∝ x^ν Σ_k (−1)^k p^(k(k+1)/2) x^(2k) / ((p; p)_k (p^(ν+1); p)_k), with 0 < p < 1.
Its positive zeros are real and simple (Koelink–Swarttouw). Levels are ε ∝ x²_{l,k} + C·ħω·⟨ℓ·s⟩/(ħ²/2mR²), with R = λ̄_π·A^(1/3), A = 208 and C = −(q₀ − 1). The base is p = q₀^(−2), the Hecke convention in which (q;q) carries q² (primary). The secondary base p = q₀^(−1) is reported, labelled, and not selected.

**T15a.** The particle numbers at the 10 largest gaps up to 184, as T14a, with ν = l + ½, l ≤ 12 and the first 8 zeros per l.
- **P15a.** At p = q₀^(−2), at least 5 of {2, 8, 20, 28, 50, 82, 126} are among the 10 largest gaps.
- **Staging.** A Strutinsky δB and any arm_4 arm follow only if P15a holds.

The identification of q-Bessel zeros with well levels is a reading, not a derivation. Nothing is wired.

**Erratum to Addendum 12** (written after a first T15 run, before any scored rerun). The addendum left out the length scale of the q-Bessel argument. The first run used x_{l,k} as kR directly. That made every level tiny (≈ 0.03ħω apart), so the spin–orbit term alone set the ordering. The run is invalid as a test and is kept only as `t15-first-run-invalid-scale.json`.

The scale is fixed by the standard classical limit, not chosen from any result: J_ν^(3)((1 − p)x; p) → J_ν(2x) as p → 1 (Koelink–Swarttouw; Hahn–Exton). So kR = 2x/(1 − p). P15a and the staging are unchanged.

## Addendum 13 (written 2026-12-14, after T13 and before T16 is run): arm_4's deformation against the well's own

Owner card tap 17:11Z: "Both, deformation first".

**T16a.** For each of the 2,477 nuclides, the well's shell-selected deformation is β* = argmin over the T13 grid {0, 0.05, …, 0.55} of δE_Z(β) + δE_N(β). This is the zero-stiffness arm of `DeformedShellSelectionHypothesis`, as in D18. The T13 grid is prolate only, a stated restriction. Report the median arm_4 β₂ and the median β* for these groups:
- doubly-magic-adjacent nuclei (Z or N magic, other within 2 of magic);
- rare earths (Z 62–70, N 90–104);
- actinides (Z 90–96, N 140–150);
- Hg/Pb/Po at N 108–122.

Also report the Spearman correlation of β₂ with β* over bulk nuclides (A ≥ 57).

**T16b.** Rerun the T13 arms with the shell term evaluated at β* in place of arm_4's β₂: R* (ratio) and F* (full). The deformation energy db_def keeps arm_4's β₂, so only the shell term moves. Scoring is as T13.

**Predictions:**
- **P16a.** In the rare earths, |median β₂ − median β*| ≥ 0.05.
- **P16b.** Spearman ρ(β₂, β*) < 0.7 over bulk nuclides. The two deformation sources disagree materially.
- **P16c.** F* makes the rare earths at least as overbound as F (+10.3 MeV). β* minimises δE, so it maximises the shell binding, and with zero stiffness nothing restores it.
- **P16d.** R* keeps the Pb fix, with |Pb Q_α| ≤ 1.5 MeV.

If P16a and P16b hold, the deformation source disagrees with the shell's own preference. A consistent treatment would then need a stiffness, meaning a macroscopic deformation energy minimised together with δE(β), as Brack et al. do. That points back to the absent derived E_s and E_C noted in `DeformedShellQuadrupole.lean`. Diagnostic only.

## Addendum 14 (written 2026-12-14, after T16 and before T17 is run): spin–orbit strength, with a correction

**Correction to the T14/T15 reading** (RESULTS, "Reading for T14 and T15 together"). I wrote that the corpus spin–orbit is "about five times too weak". That was not computed. Against the literature:
- The Nilsson / modified oscillator spin–orbit is −2κħω·ℓ·s, with κ ≈ 0.064 (Nilsson) or k = 0.07–0.08 (the MHO values in Raychev et al.). That is a coefficient of −0.13 to −0.16ħω.
- The corpus C = −(q₀ − 1) = −0.110ħω, which is **70–85 % of the Nilsson strength, not a fifth**.
- The same C in the folded-Yukawa well already gives minima at 28, 50, 82 and 126 for A = 208 (`conj:folded-yukawa-shell-term`).

So spin–orbit strength is not what fails in T14. The first-order q-term −τ·l(l + 1)ħω has τ = ln q₀ = 0.104. That is about 5× the τ = 0.022 that Raychev et al. matched to the MHO spectrum near ²⁰⁸Pb, so the l² term is about 5× too strong at q₀.

**Literature.** Raychev, Roussev, Lo Iudice, Terziev, J. Phys. G 24 (1998) 1931 (nucl-th/9709034), eq. 48:
E = ħω₀{[n]q^(n+1) − (q(q − q⁻¹)/[2])[ℓ][ℓ + 1] − κ([j][j + 1] − [ℓ][ℓ + 1] − [½][3/2] − ((q − q⁻¹)²/[2])[ℓ][ℓ + 1][½][3/2])}.
Their q (τ = 0.0219) and ħω₀ were matched to the MHO near ²⁰⁸Pb, and κ is one constant for all shells.

**T17.** Evaluate eq. 48 at q = q₀ with κ = −C/2 = (q₀ − 1)/2. This is the identification that makes the q → 1 limit −2κ·ℓ·s = C·ℓ·s. Report the 10 largest gaps up to 184. As a control, run the same with the q-terms switched off (plain oscillator + C·ℓ·s).
- **P17a.** At q₀, at most 3 of the 7 nuclear magic numbers appear, because the l² term is too strong.
- **P17b.** The control (no q-terms) gives at least 4 of 7, because spin–orbit alone at C suffices for 2, 8, 20 and 28.

Diagnostic only. q = q₀ in this formula is an identification, not a derivation.
