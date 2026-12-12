# Results: dn2m stage 1, full deformed oscillator with ΔN = 2 mixing (`qou-dn2m`)

- **Preregistration:** `PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md` (commit c9f1fd8a8, amendment A1 c059d1c95, both before any output was read).
- **Witness:** `dn2m-stage1-deformed-oscillator-convergence.witness.json`, stamped at 6ec2db389 (`commitSha == scriptCommitSha`), `q0Anchor = proton`, run time 99 min, eigenvalue bound 2.2 × 10⁻¹⁰ ħω₀ (limit 10⁻⁸).
- Model only. No AME quantity is read. `fitted_parameters = 0`, `selected = "none"`.

## Verdict (preregistered): refutation (a)

`N_cap = 32` was reached with `Δ(32) ≥ 1 keV`. Stage 2 (scoring) is **not** preregistered on this basis. Nothing is promoted.

## What each check gave

| Check | Result |
|---|---|
| S1a, `κ = 1` (derived) | passes at all 174 points: `min f = 0.3553` |
| S1a, `κ = 4` (C1's) | **fails at 82 of 174 points**, `min f = −1.579`. The potential is unbounded below even at `β₂ = 0.05` once `β₄ = 0.12`. |
| S1b, shell minima at the 8 corners | rise at every shell `N = 0..32` at every corner (for example 1.54 → 19.57 ħω₀ at `(0.35, 0°, −0.08)`). The increase per shell slows towards the predicted turnover near `N ≈ 43`. |
| S1c, ground level | the drift over the last two shells is ≤ 10⁻⁴ keV at every corner |
| S2, `Δ(N)` | 31.3 keV at `N = 13`, then about 1.0–1.2 keV (first violation found) through `N = 32`. The scan of each `N` stops at its first violation, so these are lower bounds. |
| S3, plateau at `N_cap` (report only) | order 2 at width 1.0: 0 of 9,222 pairs. Order 4 at 1.2: 9,222 of 9,222. Order 6 at 1.2: 9,222 of 9,222. |
| A1, `D` sensitivity (report only) | `D = 0.020137`: `Δ(32) = 0.53 keV`. `D = 0.025560`: `Δ(32) = 37.9 keV`. S1b and S1c hold at both ends. |

**Compared with C1 and C1′.** C1′ changed by about 450 keV per added shell and did not settle. Here the change falls by a factor of about 30 by `N = 16`. The pathology C1′ found came from `κ = 4`: four times the deformed-oscillator coupling, and unbounded below once the ΔN = 2 couplings are kept.

## Exploratory diagnostic (not preregistered; selects nothing)

`dn2m_stage1_tail_diagnostic_exploratory.py` computes the full `max_M |δe(N) − δe(N−1)|` in keV at three corners, for four variants. "Ladder-Y40" keeps only the `|ΔN| ≤ 2` part of `ρ²Y₄₀`.

| Corner `(β₂, γ, β₄)` | Variant | N = 20 | 24 | 28 | 32 |
|---|---|---:|---:|---:|---:|
| (0.35, 0°, +0.12) | full, `D = 11/500` | 147.2 | 27.6 | 6.83 | **2.02** |
| (0.35, 0°, +0.12) | ladder-Y40 | 44.9 | 3.95 | 0.30 | 0.022 |
| (0.35, 0°, +0.12) | full, `D = 0.020137` | 116.0 | 17.9 | 3.00 | 0.53 |
| (0.35, 0°, +0.12) | full, `D = 0` | 68.7 | 5.20 | 0.59 | 0.032 |
| (0.35, 0°, 0) | full | 1.00 | 0.016 | < 0.001 | < 0.001 |
| (0.35, 60°, +0.12) | full | 0.83 | 0.033 | 0.001 | < 0.001 |

**Reading.**
- The slow corner is the prolate end with `β₄ = +0.12`. There `f` is smallest on the symmetry axis (0.356), so the potential is soft along `z` and the spherical basis needs many shells.
- The tail is geometric, not a drift. At the full corner it falls by a factor of about 0.75 per shell, so it would cross 1 keV near `N ≈ 35`. This was not run, and the cap is not raised (§3).
- The slow part is the `l → l + 4` element of `ρ²Y₄₀`. This element is not a ladder polynomial, so it reaches every higher shell. A larger `D` makes it slower, because the `l²` term pulls the high-`l` levels of high shells down towards the Fermi window.
- Every other corner converges well inside the cap.

## Review (independent, before this note)

No blockers. Fixed after the run, with no effect on this verdict:
- Refutation (b) is now added only when S2 converged.
- A precision bound above 10⁻⁸ now invalidates the run.

Noted for the next preregistration:
1. S1 for `κ = 4` was run only as S1a. The text said all of S1.
2. Convergence was checked only at C1's Strutinsky setting (order 2, width 1.0), while S3's fallback is order 6 at 1.2. The next rule must check convergence at the setting it scores with.
3. The A1 wording "every ΔN" should read: the `l → l + 4` element is non-zero only from the lower-`l` state up to higher shells.
4. The matrix elements are rounded more than once, not once. The bound still holds with a wide margin.

## Next step (proposed, needs a new preregistration)

**Stage 1′: a deformed cylindrical basis.** Use oscillator quanta `(n_z, n_⊥, Λ)` with `ω_z`, `ω_⊥` taken from the quadrupole part of `f_g` itself. These are derived from the shape, not fitted. This is the standard remedy for slow spherical-basis convergence at large deformation (as in Bengtsson & Ragnarsson 1985). In that basis the quadrupole is diagonal, and only `ρ²Y₄₀`, `l²` and `l·s` couple shells. The rule would be the same as here (two consecutive steps below 1 keV, cap fixed in advance), checked at the Strutinsky setting that stage 2 will use. Order 4 or 6 at width 1.2 is suggested by S3.

---

# Stage 1′: the bean's ΔN ≤ 2 hexadecapole (owner card *"Bean-literal ΔN≤2 Y40, same basis"*)

- **Preregistration:** `PREREGISTRATION_dn2m_stage1prime_ladder_y40_convergence.md` (2424b829f), committed before the run. It discloses that the stage-1 diagnostic informed the operator choice.
- **Witness:** `dn2m-stage1prime-ladder-y40-convergence.witness.json`. Run time 57 min. Eigenvalue bound 7.1 × 10⁻¹¹ ħω₀.

## Verdict (preregistered): **passes**, `N* = 23`

| Check | Result |
|---|---|
| S1b, shell minima at the 8 corners | rise at every shell, N = 0..32 |
| S1c, ground level | drift over the last two shells < 10⁻⁵ keV |
| S2 at order 6, width 1.2 | first violation through N = 22. **Full maximum over all 9,222 pairs: 0.971 keV at N = 23, 0.650 keV at N = 24.** |
| C1's setting (order 2, width 1.0), report only | 5.86 keV at N = 23, 3.95 keV at N = 24. Not converged. |
| S3 plateau at N* (order 6 through 1.2) | 9,222 / 9,222 |
| `D` sensitivity, report only | `D = 0.020137`: 0.746 / 0.698 keV (N = 23 / 24). `D = 0.025560`: **3.19 / 2.42 keV**, so not converged at 23 at the upper end. |

**Reading.**
- With the bean's operator and the order-6 smoothing at width 1.2, the Strutinsky shell correction is converged to < 1 keV across the C1 grid and scope at `N_max = 23`.
- The margin is thin at N = 23 (0.97 keV).
- Convergence depends on the named choice `D`. At the upper end of the chamber interval it fails at N* by a factor of about 3.

**Stage 2** (scoring against arm_4 on 1,051 `Q_α`, 2,548 B and 1,009 `Q_β⁻`) can now be preregistered on this spectrum: `κ = 1`, `P₂(ρ²Y₄₀)`, order 6 at width 1.2, `N_max = 24`. That is `N* + 1`, where both steps are below 1 keV. This choice is written down here, before any scoring.

---

# Stage 2: C1's `Q_α` arm on the converged shell correction

- **Preregistration:** `PREREGISTRATION_dn2m_stage2_qalpha_converged_shell.md` (8f5e43768), committed before the run.
- **Witness:** `dn2m-stage2-qalpha-converged-shell.witness.json`. The arm_4 reference reproduces production to 4.5 × 10⁻⁸⁴. The `g = 0` spectrum matches arm_4's centroids to 1.8 × 10⁻¹⁵. The convergence certificate is 0.65 keV. The eigenvalue bound is 7 × 10⁻¹¹ ħω₀.

| Median | arm_4 | **c1a** (primary) | c1b (diagnostic) | C1 c1a (κ = 4, unconverged), for reference |
|---|---:|---:|---:|---:|
| `Q_α` 1,051 | 18.436 % | **16.495 %** | 19.204 % | 17.578 % |
| `Q_α` 150–209 | 24.169 % | 19.414 % | 22.614 % | 22.368 % |
| `Q_α` **180–209** (target) | 32.469 % | **16.352 %** | 24.902 % | 22.727 % |
| signed `Q_pred − Q_AME`, 180–209 | −1.259 MeV | **−0.084 MeV** | −1.266 MeV | +0.483 MeV |
| 180–209 by parent: ee / odd-A / oo | 31.9 / 32.4 / 34.4 % | 18.3 / 15.4 / 13.9 % | 24.0 / 24.8 / 26.0 % | 24.7 / 20.3 / 19.7 % |
| binding 2,548 | 0.5560 % | 0.5560 % | 0.5560 % | 0.5561 % |

`Q_β⁻` is unchanged by construction.

**Preregistered outcome.**
- (i) c1a's target band falls from 32.47 % to 16.35 %. **Passes.**
- (ii) Runaway check: 32 of 325 deformed nuclides sit on a grid boundary, fewer than half. **Not fired.**
- No refutation fired. Nothing is promoted; the owner is asked.

**Shapes.**
- ²⁰⁸Pb and ²⁰⁶Pb stay spherical.
- ²⁰⁴Pb: β₂* = 0.05.
- ¹⁹⁶Pt: β₂* = 0.15.
- ¹⁸⁶Os: 0.25 (β₄* = −0.08).
- ¹⁸²W: 0.25 (β₄* = −0.04).
- 8 of 333 nuclides are spherical. β₂* ∈ {0.05, …, 0.30}, mostly 0.15–0.25. γ* = 0° for 213 nuclides, 20° for 91, 40° for 11 and 60° for 18.
- The negative β₄ in W–Os is what qou-9t44 asked for. The triaxial γ* = 20° minima are many; the grid is coarse, and the γ-dependence of the drop is omitted (C1 §1, stated truncation).

**Caveats.**
- `D = 11/500` is a named choice. At the upper end of the chamber interval the shell correction does not converge at N = 23 (stage 1′).
- The scope is C1's (180 ≤ A ≤ 209 and daughters). A full-range arm is a separate preregistration.
- c1b, which uses the full Nilsson–Strutinsky shell in place of arm_4's table, does worse than c1a. c1a was the preregistered primary, and the comparison is reported, not used to select.

---

# Stage 3: the stage-2 arm over the full emitter range

- **Preregistration:** `PREREGISTRATION_dn2m_stage3_full_range_qalpha.md`, committed before the run.
- **Witness:** `dn2m-stage3-full-range-qalpha.witness.json`.
- **Scope `S_full`:** all 1,051 emitters and their daughters (1,190 nuclides, `A ≥ 100`).

| Median | arm_4 | c1a (primary) | c1b (diagnostic) |
|---|---:|---:|---:|
| `Q_α` 1,051 | 18.436 % | **25.895 %** | 21.462 % |
| `Q_α` `A < 150` | 30.227 % | 48.014 % | 31.358 % |
| `Q_α` `A ≥ 150` | 16.401 % | 23.633 % | 20.630 % |
| `Q_α` 150–209 | 24.169 % | 27.871 % | 23.836 % |
| `Q_α` 180–209 | 32.470 % | 16.353 % | 24.903 % |
| binding 2,548 | 0.5561 % | **0.6251 %** | 0.5244 % |
| binding over `S_full` (1,190) | 1.378 % | 1.760 % | 1.292 % |

**Verdict: refuted. Three of the preregistered refutations fired:**
- (i) c1a's 1,051 median, 25.89 %, is above arm_4's 18.44 %;
- (iii) the convergence certificate over `S_full`'s particle numbers is **3.93 keV** at `ħω₀(100)`, above 1 keV. Stage 1′ had certified only `M = 70..127`;
- (iv) c1a's binding median rises from 0.556 % to 0.625 %.

(ii) did not fire: 54 of 1,142 deformed nuclides sit on a grid boundary.

**Reading.**
- c1a's large gain in the 180–209 band (stage 2) does not carry to the rest of the chart. It is paid for by a large loss below `A = 180`.
- c1a mixes arm_4's spherical shell table with the oscillator's deformation change. Where the two disagree on the spherical shell energy, the mixed arm is inconsistent.
- c1b uses the oscillator's own shell energy throughout. It improves binding (0.556 → 0.524 %) and the 150–209 band, but worsens `Q_α` overall. It was the preregistered diagnostic and is not selected.
- The shell correction is converged to < 1 keV only for `M ≥ 70`. Lighter particle numbers need `N_max` > 24.

**Bean status.** The converged ΔN = 2 shell correction exists, which was stage 1′'s question. The C1 deformation-energy arm built on it is refuted over the full range. Nothing goes to production.

---

# Stages 1″, 1‴, 3′: certifying every particle number, then rescoring

| Stage | Particle numbers | Result |
|---|---|---|
| 1″ (`PREREGISTRATION_dn2m_stage1second_light_m_convergence.md`) | `M = 49..69` | passes, `N* = 21` (0.47 / 0.36 keV at `ħω₀(100)`), plateau 3,654 / 3,654 |
| 1′ (above) | `M = 70..127` | passes, `N* = 23` |
| 1‴ (`PREREGISTRATION_dn2m_stage1third_heavy_m_convergence.md`) | `M = 128..160` | passes, `N* = 25` (0.96 / 0.88 keV at `ħω₀(100)`), plateau 5,742 / 5,742 |

1″ rested on a wrong premise: stage 3's uncertified numbers were `M > 127`, not `M < 70`. 1‴ corrects this, and its preregistration says so.

At `N_max = 26` every particle number in `S_full` is certified.

**Stage 3′** (`PREREGISTRATION_dn2m_stage3prime_full_range_certified.md`, witness `dn2m-stage3prime-full-range-certified.witness.json`) is stage 3 at `N_max = 26`. The convergence certificate is 0.878 keV, so (iii) clears. The medians are unchanged at the printed digits:

| Median | arm_4 | c1a | c1b |
|---|---:|---:|---:|
| `Q_α` 1,051 | 18.436 % | 25.894 % | 21.462 % |
| `Q_α` 180–209 | 32.469 % | 16.352 % | 24.902 % |
| binding 2,548 | 0.5560 % | 0.6250 % | 0.5244 % |

**Verdict: still refuted, by (i) and (iv).** Stage 3's refutation was not caused by truncation. Nothing is adopted.

## Stage 4: Lipkin–Nogami pairing on the deformed levels

**Preregistration:** `PREREGISTRATION_dn2m_stage4_deformed_pairing.md`, with amendment A0 (production's fixed LN step counts), committed before the run. **Witness:** `dn2m-stage4-deformed-pairing.witness.json`. Carl tapped "Pairing on deformed levels" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM4FnS23QJBT1wqURBMzgEZY).

**What was added.** A Strutinsky pairing correction `δP = −(E_corr − Ẽ_corr)`. It is computed on the oscillator levels at every grid point, using production arm_4's own LN rule: `Δ̄ = 3·w_tet/√A`, G from the ±10-doublet window, and the uniform-ladder reference. No parameter is new.

**Checks.**
- u_P: on production's inputs, the binary64 LN routine reproduces production's 95-dps LN table to 6.9e-11 (gate 1e-6). Passes.
- LN gap residual after production's fixed steps: max 0.067 Δ̄, median 0.006 Δ̄.
- Shell certificate is unchanged: 0.88 keV.

| Median | arm_4 | c1a | c1b | c1aP | **c1bP** (primary) |
|---|---|---|---|---|---|
| `Q_α` 1,051 | **18.44 %** | 25.89 % | 21.46 % | 20.55 % | 20.07 % |
| `Q_α` `A < 150` | 30.23 % | 48.01 % | 31.36 % | 32.98 % | **27.61 %** |
| `Q_α` `A ≥ 150` | **16.40 %** | 23.63 % | 20.63 % | 18.74 % | 19.13 % |
| `Q_α` 150–209 | 24.17 % | 27.87 % | 23.84 % | 23.94 % | **21.99 %** |
| `Q_α` 180–209 | 32.47 % | **16.35 %** | 24.90 % | 18.61 % | 24.03 % |
| binding 2,548 | 0.556 % | 0.625 % | 0.524 % | 0.548 % | **0.523 %** |
| binding `S_full` | 1.378 % | 1.760 % | 1.292 % | 1.512 % | **1.252 %** |

**Predictions (physics).**
- **P1 holds.** At ²⁰⁸Pb the spherical shell energy goes from −16.28 to −14.32 MeV. At Z = 70, N = 100 it goes from +15.38 to +8.97 MeV, and E_def from −15.45 to −8.50 MeV.
- **P2 holds.** The median |E_def| at A 150–180 drops from 8.24 to 3.29 MeV. By band, the median E_def without → with P is:
  - A 100–130: −3.87 → −1.37 MeV;
  - A 130–150: −2.35 → −0.06 MeV;
  - A 180–210: −4.97 → −0.91 MeV;
  - A 210–300: −6.56 → −3.23 MeV.

**Verdict: c1bP refuted by (i).** Its Q_α 1,051 median (20.07 %) is above arm_4's 18.44 %. (ii) did not fire: binding 0.523 % is below 0.556 %. (iii) did not fire: 10 of 938 deformed nuclides sit on a grid boundary. Nothing is adopted.

**Where the remaining error sits.** Pairing improved every arm and every A band below 210, and c1bP beats arm_4 below A = 150 and at 150–209. The Q_α loss to arm_4 is now at A ≥ 210, the actinides. There c1bP still keeps E_def ≈ −3.2 MeV, and arm_4's spherical table is better.

**Literature.** The methods are standard:
- Strutinsky pairing correction: Brack et al., Rev. Mod. Phys. 44 (1972) 320.
- Lipkin–Nogami: Pradhan, Nogami, Law, Nucl. Phys. A 201 (1973) 357.
- Comparison targets (not inputs) for E_shell, δP and β₂/β₄: FRDM2012 (Möller et al., arXiv 1508.06294). The ²⁰⁸Pb E_shell plateau against oscillator shell count is in Niu et al. 2009 (arXiv 0910.4463).
- Both papers are library entries in PR #13633.
- The "−12 to −14 MeV at ²⁰⁸Pb" quoted in the thread was from memory and is not yet checked against those tables.

## Stage 5 (exploratory, labelled): the l² strength from the corpus well

Carl tapped "A-dependent l·s and l² strengths" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM5tBeTXu2rGkGy1hcpwhMBv). D_N = 11/500 is a chosen point inside the magic-number chamber (0.020137, 0.025560); the nuclear-constants audit labels it chosen. The corpus does have its own radial well: the folded-Yukawa well of `conj:folded-yukawa-shell-term` (`nuclear_shell_term.py`).

**Derivation.** `D_N(A)` is the l(l+1) slope of that well's levels within oscillator shell N, by weighted projection (weights 2l+1), in ħω(A) units. Script: `dn2m_stage5_l2_from_folded_yukawa_exploratory.py`. It reads no data and does no scoring.

- **Bound shells (N = 2..5): D ≈ 0.040–0.047.** This is nearly A-independent: 0.0438 at A = 150 against 0.0434 at A = 240, for shell N = 2 with no added depth. It is about twice 11/500 and outside the chamber, so by the chamber theorem it would lose magic numbers.
- **Fermi shells (N ≥ 5 at A ≥ 150): the levels sit at or above threshold.** The corpus well is only E_F + B/A ≈ 24–32 MeV deep (the D9 "well too shallow" finding), so the projection there is near zero or negative. D cannot be read at the Fermi surface.
- **l·s: both corpus spin-orbit forms are A-independent in ħω units.** These are C_K = ρ(q₀−1)/2 in the oscillator and C = −(q₀−1) in the well (`RadialSpinOrbitReductionHypothesis`). They differ by the factor ρ. An A-dependent l·s would need a new hypothesis, such as a Thomas term from the well's gradient, and that has no corpus normalisation yet.

**Conclusion.** Neither strength gets an A-dependence from the corpus as it stands. The blocker is the well depth: until the depth is derived, the Fermi-shell l² strength is not defined. No scored stage was run, because the chamber theorem already says D ≈ 0.044 breaks the magic numbers.

## Stage 6: the well depth from one radius

**Preregistration:** `PREREGISTRATION_dn2m_stage6_well_depth.md`. **Probe:** `dn2m_stage6_well_depth_probe.py`. **Result:** `dn2m-stage6-well-depth.result.json`. Carl's tap: card cmsg_01CLiYvjTLE97k3bqmy2GDQM4ArqZeqp5Du2tw2zFiZjMZ.

**What changed.** The well now uses the oscillator's own radius, `r0_fcc = 0.829 λ̄_π` = 1.172 fm. That raises E_F from 24.09 to 35.05 MeV. With production's B_pre/A of 7.5–8.0 MeV, V₀ comes to 42.6–43.0 MeV, against the textbook ≈ 50 (information only).

| nuclide | Fermi shell (Z / N) | D_F (Z / N) | top level of the Fermi shell, MeV (Z / N) |
|---|---|---|---|
| ⁴⁸Ca | 2 / 3 | 0.0258 / −0.0053 | −7.9 / +1.5 |
| ⁶⁰Ni | 3 / 3 | 0.0126 / 0.0126 | −1.1 / −1.1 |
| ¹²⁰Sn | 4 / 4 | **0.0239 / 0.0239** | −1.9 / −1.9 |
| ¹⁷⁰Yb | 4 / 5 | 0.0327 / **0.0204** | −7.0 / +0.2 |
| ²⁰⁸Pb | 5 / 6 | 0.0277 / 0.0078 | −2.2 / +3.3 |
| ²³⁸U | 5 / 6 | 0.0306 / 0.0171 | −4.4 / +1.4 |

Bold marks values inside the chamber (0.020137, 0.025560).

- **W1 fails.** The neutron Fermi shells of ⁴⁸Ca, ¹⁷⁰Yb, ²⁰⁸Pb and ²³⁸U are still at or above threshold.
- **W2 fails overall.** D_F is inside the chamber only for ¹²⁰Sn and ¹⁷⁰Yb N.
- **But the bound Fermi shells give D_F ≈ 0.024–0.033.** That is the chamber's scale, not stage 5's 0.044. The l² strength falls with shell number: in ²⁰⁸Pb, D_N = 0.043, 0.040, 0.035, 0.028 for N = 2..5. This is the A- and N-dependence the bean asked for, read from the corpus.
- **Why neutrons fail.** The corpus well uses the symmetric E_F, so a neutron-rich nucleus gets no extra neutron Fermi energy. A species-resolved `E_F,n = E_F·(2N/A)^{2/3}` would deepen the neutron well by about 4.8 MeV at ²⁰⁸Pb. It would also make the proton well shallower, and the corpus well has no Coulomb term to compensate. That would be a new preregistered step, not done here.

Nothing is scored or adopted.

## Stage 6′: species-resolved Fermi energies

**Preregistration:** `PREREGISTRATION_dn2m_stage6prime_species_fermi.md`. **Probe:** `dn2m_stage6prime_species_fermi_probe.py`. **Result:** `dn2m-stage6prime-species-fermi.result.json`. Carl's tap: card cmsg_01CLiYvjTLE97k3bqmy2GDQMJxDzSd5QgoAdU69qwXDWAL.

Each line gives D_F, then the top level of the Fermi shell in MeV, with stage 6's symmetric value in brackets.

| nuclide | protons | neutrons |
|---|---|---|
| ⁴⁸Ca | 0.0274, −3.70 (0.0258, −7.88) | 0.0040, −0.03 (−0.0053, +1.50) |
| ⁶⁰Ni | 0.0200, +2.75 (0.0126, −1.06) | 0.0153, −1.74 (0.0126, −1.06) |
| ¹²⁰Sn | 0.0308, +4.22 (0.0239, −1.86) | 0.0279, −3.88 (0.0239, −1.86) |
| ¹⁷⁰Yb | 0.0392, −1.24 (0.0327, −7.00) | 0.0258, −1.52 (0.0204, +0.18) |
| ²⁰⁸Pb | 0.0357, +5.13 (0.0277, −2.23) | 0.0180, +1.28 (0.0078, +3.25) |
| ²³⁸U | 0.0379, +2.90 (0.0306, −4.37) | 0.0251, −0.37 (0.0172, +1.39) |

- **Neutrons.** Five of six neutron Fermi shells are now bound. ²⁰⁸Pb's is not, at +1.28 MeV. Neutron D_F is 0.015–0.028 away from ⁴⁸Ca, which brackets the chamber (0.0201, 0.0256); only ²³⁸U is inside.
- **Protons.** Proton D_F runs higher, 0.020–0.039. Several proton Fermi shells sit at positive energy, but below the Coulomb barrier: at ²⁰⁸Pb, V_C ≈ 14 MeV at the well edge, so the +5 MeV level is quasi-bound. The preregistered W1 test (top < 0) does not separate quasi-bound from free for charged particles. It is reported as failed, as written, and is not redefined after the fact.
- **W1 and W2 fail as preregistered.**
- **Finding.** The corpus well gives a shell- and species-dependent l² strength whose Fermi-shell values bracket 11/500, but no single clean A-law. Nothing is scored or adopted.

## Stage 6″ (superseded): barrier + box-stability test

The run is recorded in `dn2m-stage6second-quasibound.result.json`. Carl, 20:47Z: "need to derive, not adhoc rules". The test's 0.05 MeV box-stability threshold, and the bound test itself, are ad hoc. The run is kept as a record only; no conclusion is drawn from it. For reference, W1″ failed for ⁴⁸Ca N, ¹²⁰Sn Z, ²⁰⁸Pb N and ²³⁸U N. In ²⁰⁸Pb, the neutron 3s and 2d levels shift by 0.5 MeV with the box, so they are continuum states in this well. Replaced by stage 6‴: resonance energies from the phase shift (Beth–Uhlenbeck), with no threshold.

## Lean: Beth–Uhlenbeck from box counting

The Lean is `folio/quantum-observable-universe/lean/QOU/Nuclear/BethUhlenbeckBoxCount.lean`. It compiles with no `sorry`, and its axioms are only Lean's standard three. Carl's taps: "Yes, Lean lemma on PR 13543" and "can we do over Comm Ring R?".

**Narrative proof.** Enclose the well in a sphere of radius L with u(L) = 0. Outside the well the radial wave is sin(kL − lπ/2 + δ_l), so the allowed momenta satisfy kL − lπ/2 + δ_l(k) = nπ. Measure every phase in units of π. The level index is then θ(k) = kL + d(k) − l/2 with d = δ/π, and the free problem has the same form with d = 0.
- **The box drops out.** Subtracting the free index from the interacting one, the box term kL cancels, leaving d exactly (`phase_sub_free`). This uses only ring axioms, so it holds over any commutative ring R; the half l/2 is just a given element.
- **Beth–Uhlenbeck.** The density of states is the energy derivative of the index, and the m-degeneracy weights each l by 2l+1. So for any derivation D standing for d/dE, the weighted sum of D(θ_l − θ_l^free) equals Σ(2l+1)·D(d_l) (`beth_uhlenbeck_ring`). That is g − g_free = (1/π)Σ(2l+1) dδ_l/dE.
- **The one ordered step.** Turning an index into a count of states needs order. The states with index at most θ are n = 1, …, ⌊θ⌋₊ (`mem_states_iff`, `card_states`). Two counts whose phases differ by d differ by d up to an error of less than one (`count_shift_close`). This holds in any linearly ordered commutative ring with floor, such as ℤ or ℚ.

Levinson's theorem (the E = 0 count) and the Birman–Krein continuum form are cited, not formalised: Beth & Uhlenbeck, Physica 4 (1937) 915; Birman & Krein, Sov. Math. Dokl. 3 (1962) 740.

## Stage 6‴: unbound levels from the phase shift

**Preregistration:** `PREREGISTRATION_dn2m_stage6third_phase_shift_levels.md`. **Probe:** `dn2m_stage6third_phase_shift_levels_probe.py`. **Result:** `dn2m-stage6third-phase-shift-levels.result.json`.

Each entry gives D_F and how the Fermi shell's levels are found: b = bound eigenvalue, r = phase-shift resonance, m = missing.

| nuclide | protons | neutrons |
|---|---|---|
| ⁴⁸Ca | 0.0274 (b b) | 0.0040 (b b) |
| ⁶⁰Ni | 0.0199 (r r) | 0.0153 (b b) |
| ¹²⁰Sn | 0.0309 (r r b) | 0.0279 (b b b) |
| ¹⁷⁰Yb | 0.0392 (b b b) | 0.0258 (b b b) |
| ²⁰⁸Pb | 0.0358 (r r b) | **undefined**: 3s m, 2d r (1.07 MeV, Γ 1.17), 1g r (1.05 MeV, Γ 0.009), 1i b |
| ²³⁸U | 0.0380 (r r b) | **0.0251** (b b b b) |

Bold marks the value inside the chamber (0.020137, 0.025560).

- **Resonance positions.** They agree with stage 6′'s box eigenvalues to within 0.03 MeV, so the D_F values of stage 6′ stand, now with a derived meaning. The r_m-shift check gave 0.000 MeV everywhere.
- **Widths.** Several proton resonances are far narrower than the 0.1 keV refinement step, so their printed Γ is unresolved and is information only. Their positions are not affected.
- **W1‴ fails only at ²⁰⁸Pb neutrons.** Its 3s level has no resonance at all. An s-wave neutron has no barrier, so in this 47 MeV well that state is a virtual state, not a level.
- **W2 fails.** Only ²³⁸U N is inside the chamber; ¹⁷⁰Yb N (0.0258) is just above it.

**Finding.** The l² strength read from the corpus well:
- neutrons: D_F ≈ 0.025–0.028 for A ≥ 120, at the chamber's top edge;
- protons: D_F ≈ 0.031–0.039, above the chamber, made stronger by the Coulomb potential flattening the interior;
- lighter nuclides: D_F is lower.

Nothing is scored or adopted.

## Stage 6⁗: where the proton l² excess comes from

**Preregistration:** `PREREGISTRATION_dn2m_stage6fourth_proton_l2_decomposition.md` (committed by the previous driver before any run). **Probe:** `dn2m_stage6fourth_proton_l2_decomposition_probe.py` (written by the takeover session from the stage 6‴ probe, committed before the run); **result:** `dn2m-stage6fourth-proton-l2-decomposition.result.json`. Run under `flock heavy.lock`, checkpointed per nuclide and variant. A diagnostic attribution only; nothing is a candidate, nothing is selected, no AME value is read. The neutron reference reproduces stage 6‴ (¹²⁰Sn 0.0279, ²³⁸U 0.0251).

| nuclide | neutron D_F | P0 corpus | P1 Coulomb shape removed | P2 one radius |
|---|---|---|---|---|
| ¹²⁰Sn | 0.0279 | 0.0309 | 0.0178 | 0.0358 |
| ¹⁷⁰Yb | 0.0258 | 0.0392 | 0.0297 | 0.0454 |
| ²⁰⁸Pb | undefined (3s virtual) | 0.0358 | 0.0206 | 0.0419 |
| ²³⁸U | 0.0251 | 0.0380 | 0.0256 | 0.0446 |

The chamber is 0.020137 to 0.025560.

- **P1 − P0 (Coulomb shape inside the nucleus):** 0.0131, 0.0095, 0.0152, 0.0124 for Sn, Yb, Pb, U. Removing the shape brings the proton D_F down to the neutron level or below it (¹²⁰Sn P1 0.0178 is below the neutron 0.0279). So the Coulomb shape accounts for essentially all of the proton excess.
- **P2 − P0 (the two corpus radii differing):** +0.0049, +0.0062, +0.0061, +0.0066. Putting the Coulomb ball at the well radius raises D_F further, so the radius mismatch (R_C 8.6–10.8 fm against well 5.8–7.3 fm) is not the cause; it partly offsets the shape effect.
- **In the chamber:** P1 lands in it for ²⁰⁸Pb (0.0206) and at its upper edge for ²³⁸U (0.02566, above 0.02556 by 0.0001).

**Reading (scope a, attribution only).** The proton l² strength runs high because of the shape of the corpus Coulomb potential inside the nucleus, not because of the radius choice. This says nothing about whether the corpus Coulomb ball radius (c = q₀², owner ruling) is right. A model change needs the owner's tap, and none is proposed. Limits: float64 finite-difference levels (declared); ¹²⁰Sn and ¹⁷⁰Yb in P1 are not bracketed by the chamber, so no band claim is made.

## Stage 6''''': finite-size (diffuse) proton Coulomb, F0 / F2 (takeover branch, PR #13734)

**Preregistration:** `PREREGISTRATION_dn2m_stage6fifth_finite_size_proton_coulomb.md`, committed before the probe ran. **Probe:** `dn2m_stage6fifth_finite_size_coulomb_probe.py` (float64 finite-difference solver as in 6'''', declared). **Result:** `dn2m-stage6fifth-finite-size-coulomb.result.json`. Neutron reference reproduced stage 6''' exactly for 120Sn (0.027854, to all digits). Chamber 0.020137-0.025560. `selected = "none"`.

| nuclide | P0 (ball, 6'''') | F0 diffuse at R_C | F2 diffuse at well radius |
|---|---|---|---|
| 120Sn | 0.0309 | 0.0308 | 0.0357 |
| 170Yb | 0.0392 | 0.0391 | 0.0453 |
| 208Pb | 0.0358 | 0.0357 | 0.0418 |
| 238U | 0.0380 | 0.0927 (artefact, see below) | 0.0445 |

**Decision rule (fixed in advance): NEGATIVE, scope (a).** 0 of 4 nuclides inside the chamber for F0 and 0 of 4 for F2.

**What it shows.** Giving the proton charge the corpus diffuse edge at the ruled radius changes D_F by less than 0.0002 (3 nuclides), so the sharp ball edge is not what raises the proton D_F. Moving the radius to the well radius raises it by +0.005 to +0.007, as in P2. The Coulomb potential inside the nucleus matters (P1, no Coulomb, is lower), but its shape at the edge and its radius do not bring D_F into the chamber. This completes the preregistered test; the Coulomb radius ruling c = q0^2 is untouched and nothing is wired.

**Caveat on 238U (important for 6'''' as well).** In the 238U proton spectrum the l = 1 and l = 3 "resonances" the detector picks are not physical: Gamma = 6.8e5 MeV (l = 1) in F0 and, in the stage 6'''' P0 run, Gamma = 1.8e31 MeV at E = 0.67 MeV (l = 3). The F0 value 0.0927 comes from an l = 3 resonance at 17.9 MeV that appears only in this run. The 238U numbers (P0, F0, F2 and P1) are therefore not reliable and the 238U row carries no weight in the conclusion above; the negative stands on the three other nuclides. The resonance detector needs a width cut before 238U can be used; not done here.

**Convergence.** The Poisson profile at dr = 0.01 and 0.005 fm agrees in V_C(0) to 3e-6 relative or better (stored per nuclide, V0_F0/V0_F2). The preregistered D_F agreement at the two resolutions was NOT run (cost); only V_C(0) was compared. Plateau against the numerical grid (NGRID_PER_FM) is inherited from 6'''' and not re-checked.

**Process note.** Background jobs were killed between turns and each case takes 10 to 40 minutes, so the run was held in the foreground in four parallel chunks with per-case checkpoints (`dn2m-stage6fifth.checkpoint.*.json`).

### Stage 6''''' amendment B: second-resolution rerun and screened backups

**Preregistration:** `PREREGISTRATION_dn2m_stage6fifth_amendment_B_backups.md` (committed before the runs). **Result:** `dn2m-stage6fifth-amendmentB.result.json`. 238U excluded throughout (spurious l = 1, 3 resonances).

**B1, D_F at Poisson dr = 0.005 against 0.01.** Preregistered criterion: relative agreement 1e-4. **Not met.** Relative differences: F0 5.4e-4 (120Sn), 2.2e-4 (170Yb), 2.1e-4 (208Pb); F2 1.0e-3, 9.8e-4, 1.2e-3. So by the preregistered rule the F0/F2 values are formally *unconverged*. The absolute shifts are at most 4.5e-5, against a distance of at least 0.005 from the chamber edge, so the NEGATIVE verdict cannot flip on this. Plateau in the radial grid (NGRID_PER_FM) is still inherited and not re-checked.

**B2, screened backups** (ball potential times exp(-r/xi), free matching; xi from earlier preregistered lengths only):

| nuclide | S1 xi = 3 lambda_bar/2 | S2 xi = 2 lambda_bar | chamber |
|---|---|---|---|
| 120Sn | 0.0368 | 0.0366 | 0.0201-0.0256 |
| 170Yb | 0.0479 | 0.0485 | |
| 208Pb | 0.0421 | 0.0427 | |

**Backup verdict: NEGATIVE (scope (a)).** 0 of 3 inside the chamber for both S1 and S2; screening raises D_F further above the chamber than the uniform ball (P0 0.031-0.039), so it moves the wrong way. These are diagnostic variants with no derivation and the screening lengths were not chosen by outcome. Nothing wired; c = q0^2 untouched; `selected = "none"`.

**Net for 6'''''.** None of P0, F0, F2, S1, S2 puts the proton D_F in the chamber; only removing the Coulomb term (P1, 208Pb) does. The proton l^2 excess is tied to the presence of the interior Coulomb potential, and no corpus-length variant of it tested here removes it.
