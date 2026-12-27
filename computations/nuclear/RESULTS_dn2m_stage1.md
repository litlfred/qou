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

## Stage 6⁗: why the proton l² strength runs high

**Preregistration:** `PREREGISTRATION_dn2m_stage6fourth_proton_l2_decomposition.md`. **Probe:** `dn2m_stage6fourth_proton_l2_probe.py`. Carl tapped "Derive why protons run high" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMKR3s1oohudHMnNmyJkyNnW).

The first run was cut off before ²³⁸U, at 23:33Z on Dec 11. ²³⁸U was rerun alone on Dec 18 with the same code (`DN2M_S6_ONLY=92_146`). Both logs are committed as `dn2m-stage6fourth-proton-l2.run1.log` and `dn2m-stage6fourth-proton-l2.run2-U238.log`, and the ²³⁸U result json is `dn2m-stage6fourth-proton-l2-92_146.result.json`.

| proton D_F | ¹²⁰Sn | ¹⁷⁰Yb | ²⁰⁸Pb | ²³⁸U |
|---|---|---|---|---|
| P0 corpus (Coulomb ball at q₀²λ̄_πA^{1/3}) | 0.0309 | 0.0392 | 0.0358 | 0.0380 |
| P1 Coulomb flattened to V_C(0) | 0.0178 | 0.0297 | 0.0206 | 0.0256 |
| P2 Coulomb ball at the well radius | 0.0358 | 0.0454 | 0.0419 | 0.0446 |
| neutron, for reference | 0.0279 | 0.0258 | undefined (3s virtual) | 0.0251 |

**Reading (attribution only):**
- **P1 − P0 ≈ −0.010 to −0.015.** The Coulomb potential's shape inside the nucleus causes the whole proton excess. With the parabola removed, proton D_F (0.018–0.030) falls to the neutron scale.
- **P2 − P0 ≈ +0.005 to +0.006.** Putting the charge at the well radius makes the parabola steeper and the excess larger. So the two corpus radii do not cause the excess.
- **Mechanism.** Inside a charged ball the potential falls outward as a parabola. Added to the flat-bottomed nuclear well, it flattens the interior further, and a flatter well splits l more strongly.
- **Law H** (`docs/audits/2026-12-05-one-radius-law-two-moments.md`, relayed by the Coulomb-radius thread) says c_fcc is the half-density radius for well geometry and q₀² is the rms-equivalent Coulomb moment. A Coulomb potential built from the well's own density would lie near P2, so the proton excess is robust under law H.

**Comparison with main.** Since #15352, production uses the zero-fit Thomas value D_Thomas = (q₀ − 1)/(4q₀²) = 0.02232. That value is A- and species-independent, and it is proved inside the seven-magic chamber.
- The well's neutron D_F (0.025–0.028, A ≥ 120) sits 12–25 % above it.
- The well's proton D_F with Coulomb (0.031–0.039) sits 40–75 % above it.
- Without the Coulomb parabola, the protons (0.018–0.030) bracket it.

**Open question this raises.** Can one species-blind D, together with the chamber built from both species' magic numbers, absorb a Coulomb-driven proton l² term? Or should the proton oscillator carry its own D? The second would be a model change, and needs the owner's tap.

## Stage 6''''': finite-size (diffuse) proton Coulomb, F0 / F2 (takeover branch, PR #13734)

The takeover branch's own rerun of stage 6⁗ (`dn2m_stage6fourth_proton_l2_decomposition_probe.py`, result `dn2m-stage6fourth-proton-l2-decomposition.result.json`, audit `dn2m_stage6fourth_decomposition_check.py`) reproduces the stage-6⁗ table above to every printed digit; it is kept as the reference run for this stage.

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

## Stages 7 and 7′: the Coulomb l² correction at first order

**Preregistrations:** `PREREGISTRATION_dn2m_stage7_coulomb_l2_first_order.md` and `PREREGISTRATION_dn2m_stage7prime_coulomb_depth_first_order.md`. **Probe:** `dn2m_stage7_coulomb_l2_first_order_probe.py`. **Result:** `dn2m-stage7-coulomb-l2-first-order.result.json`. Carl's tap: card cmsg_01CLiYvjTLE97k3bqmy2GDQM8fvwcyxri4sfhUQMtRhpak.

**Stage 7, the parabola alone: C1 fails, with the wrong sign.**
- In a pure oscillator ⟨r²⟩_{n_r l} = b²(N + 3/2), the same for every l, so the parabola gives no l² term.
- In the finite well, the near-threshold low-l levels are the extended ones. The parabola lowers them most, which *reduces* the l splitting: ΔD_C = −0.0071 (Sn), −0.0004 (Yb), −0.0029 (U).

**Stage 7′, the full P0 − P1 perturbation: right sign, and mostly the proton depth.**

| | ¹²⁰Sn | ¹⁷⁰Yb | ²³⁸U |
|---|---|---|---|
| depth term (V_C(0)/ħω)·S_N[⟨f⟩] | +0.0233 | +0.0132 | +0.0223 |
| Coulomb term | −0.0063 | −0.0003 | −0.0028 |
| first order, total | 0.0170 | 0.0129 | 0.0196 |
| measured excess D_P0 − D_P1 | 0.0131 | 0.0095 | 0.0124 |
| miss | +30 % | +35 % | +58 % |

²⁰⁸Pb is undefined: its P1 3p level is unbound.

- **C1′ fails at the ±30 % line.** Sn is borderline at 29.6 %; Yb and U fail. First order overshoots by 1.3–1.6×, so the second-order term, from the wavefunctions changing, is not small.
- **Mechanism, corrected.** The proton excess comes from the corpus depth rule `V_p = E_F,p + B/A + V_C(0)`. To keep the proton Fermi level at −B/A despite the Coulomb potential, the proton nuclear well is deeper by V_C(0) = (3/2)(Z−1)αħc/R_C, which is 12–18 MeV here. A deeper well is more square, so it splits l more. The Coulomb parabola itself works slightly the other way. This is the corpus analogue of the optical model's Coulomb correction to the proton depth.
- **Correction to stage 6⁗.** Stage 6⁗ called P0 − P1 "the Coulomb shape". That difference also contains the depth term, and the depth term is what drives the excess.
- **The closed-form part.** The prefactor V_C(0)/ħω = (3/2)(Z−1)αħc/(R_C·ħω(A)) is a ring expression in Z and A at fixed q₀. The slope S_N[⟨f⟩] is a property of the well, not of the oscillator: in a pure oscillator well its analogue vanishes.

Nothing is wired.

## Stage 8, part 1: c1bP rescored on main (D_Thomas) and wired as a Conditional row (2026-12-18)

Amendment A1 (preregistration, before any scoring run): main merged #15352 and three earlier producer changes (N53 cap dropped, one scored neutron, the βstar_min spherical variational floor), so the stage-8 producer was rebuilt on main's producer, with c1bP removing main's whole shell term `max(sh_sph, sh_d + db_def)`. The arm_4 reference reproduces main's witness exactly (assertion passes).

| arm | binding 2548 med | Q_α 1051 med | Q_α A<150 | Q_α A≥150 | Q_α 150–209 | cert (keV) |
|---|---|---|---|---|---|---|
| arm_4 (main, D_Thomas) | 0.5571 % | 17.93 % | 31.58 % | 15.53 % | 23.01 % | — |
| c1bP, D = 11/500 | 0.5275 % | 20.07 % | 27.60 % | 19.13 % | 21.99 % | 0.88 |
| c1bP, D_Thomas | 0.5275 % | 20.10 % | 29.30 % | 19.22 % | 22.11 % | 0.95 |

Binding improves; Q_α rises 17.9 → 20.1 %, the same error scale (owner rule 2026-12-04). It improves below A = 150 and in 150–209, and loses at A ≥ 210. On Carl's "wire in compute if lean" (2026-12-18), c1bP-Thomas is wired as rows `binding_deformed_level_pairing` and `q_alpha_deformed_level_pairing`, labelled Selected because they keep production's selected pairing constants (1/√A strength, LN window and step counts), stated as conditional on `conj:deformed-level-pairing-shell` (Lean class `QOU.Nuclear.DeformedLevelPairing.DeformedLevelPairingShell`, compiled, no sorry, axioms propext/Classical.choice/Quot.sound). Production is unchanged. The well arm (12 per-bin D sets) follows in part 2.

Lean (`DeformedLevelPairingShell.lean`), in words: cutting an operator to |ΔN| ≤ k keeps it symmetric and leaves anything already in the band alone, and band widths add under products, so the cut removes only the |ΔN| = 4 tail; the ladder-referenced pairing correction vanishes on the ladder; the grid minimum is attained and never positive because the sphere is on the grid at zero liquid-drop cost; so the arm's binding is at least its spherical value (`binding_ge_spherical`), which is main's βstar_min floor restated for the deformed levels.

## Stage 8, part 2: the well-derived D per species (2026-12-18), VOID by (iv), would refute by (i)

| arm | binding 2548 med | Q_α 1051 med | A<150 | A≥150 | 150–209 | deformed / on boundary |
|---|---|---|---|---|---|---|
| arm_4 (main) | 0.5571 % | 17.93 % | 31.58 % | 15.53 % | 23.01 % | — |
| c1bP-11/500 | 0.5275 % | 20.07 % | 27.60 % | 19.13 % | 21.99 % | 938 / 10 |
| c1bP-Thomas | 0.5275 % | 20.10 % | 29.30 % | 19.22 % | 22.11 % | 939 / 10 |
| c1bP-well | 0.5333 % | 22.01 % | 32.42 % | 21.36 % | 20.92 % | 1025 / 34 |

Convergence certificate per set (keV): 11/500 0.88, Thomas 0.95; well neutrons 1.9, 0.19, 9.8, 0.20, 1.9, 12.8; well protons 45, 491, 89, 340, 815, 1504.

- **(iv) fires, so the run is void.** Every proton set and four neutron sets are above 1 keV. The proton D_F values (0.032 to 0.039) lie outside the magic-number chamber (0.02014, 0.02556), where stage 1 had already found that the r²Y40 tail does not converge at N_max = 26. The well's proton l² strength cannot be scored with this oscillator.
- **Not certified, for information only:** (i) would fire (Q_α 22.01 % > 17.93 %), while (ii) and (iii) would not (binding 0.533 % < 0.557 %; 34 of 1025 on the boundary). Only 150–209 improves (20.9 %).
- Nothing changes in production or in the wired c1bP-Thomas row.

## Stage 9: where c1bP loses Q_α above A = 210 (diagnostic, preregistered)

337 emitters with parent A ≥ 210 and both nuclides in S_full. The terms sum exactly to ΔQ = Q(c1bP) − Q(arm_4) (residual 0). Medians in MeV, signed errors as Q_pred − Q_AME.

| band | n | ΔQ | arm_4 err | c1bP err | shell | E_LD | Pauli | pairing |
|---|---|---|---|---|---|---|---|---|
| all | 337 | −0.72 | −0.01 | −0.98 | −0.82 | 0.00 | +0.01 | 0.00 |
| 210–229 | 173 | −1.04 | +0.09 | −1.25 | −1.32 | 0.00 | +0.01 | 0.00 |
| 230–249 | 111 | −0.73 | +0.22 | −0.54 | −0.68 | −0.05 | +0.02 | 0.00 |
| 250+ | 53 | +0.40 | −1.56 | −1.37 | +0.22 | −0.10 | −0.02 | 0.00 |

By neutron number: N 126–127 ΔQ −0.88; N 128–133 −1.30 (shell −1.40); N 134–139 −1.32 (shell −1.87, E_LD +0.50); N ≥ 140 −0.19.

- **Mechanism M1, shell.** The loss comes from the shell term alone. c1bP's shell energy falls off faster than arm_4's as the daughter approaches N = 126, Z = 82, so the daughter gains too much shell binding and Q comes out about 1.3 MeV low for N = 128–139. M2 (boundary), M3 (Pauli and pairing) and M4 (stiffness) are all at or below 0.1 MeV in the median, except E_LD +0.5 in N 134–139, where shapes change.
- 105 of the 337 parents are spherical in c1bP but deformed in arm_4 (θ₂² > 0). Above A = 250, c1bP beats arm_4 (16.1 % against 20.5 %).
- **Reading.** arm_4 damps its spherical table with the selected k_skew = 4 second harmonic, while c1bP's Strutinsky correction on the oscillator has no such damping. The oscillator's N = 126 gap with l² at D_Thomas is too strong for the nuclides just past it. The oscillator is known to be poorest near ²⁰⁸Pb, where Nilsson–Strutinsky calculations use a folded-Yukawa or Woods–Saxon well (Möller et al. FRDM2012, in the library from PR 13633).

## Stage 10 (exploratory, not preregistered): can arm_4's k_skew = 4 be derived?

Carl tapped "Derive arm_4's k² damping" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMWRfbwi1btnYHnLSXe8a4wp). Reading the code: arm_4's table between closures m₀ < m₁ is `amp(f)·[(1 − 6f(1−f)) − k f(1−f)(1−2f)]`, with f = (M − m₀)/(m₁ − m₀) and k = 4 from N = 28 on. The k term is not a damping. It is an odd skew about mid-shell, which is a phase shift of the fundamental shell oscillation (f(1−f)(1−2f) has the zeros of sin 2πf). It makes the shell energy rise faster into a closure and fall faster after it.

Two derived values of the same quantity, each obtained by projecting a curve onto the basis {1 − 6f(1−f), −f(1−f)(1−2f)} with a linear background (a projection of model output, no data):

| shell | k from the Fermi-momentum variable u ∝ M^{1/3} | k_eff of c1bP's own spherical Strutinsky δe (D_Thomas) |
|---|---|---|
| 50–82 | +0.99 (phase −0.19 rad) | −1.66 |
| 82–126 | +0.86 (−0.16 rad) | −0.02 |
| 126–184 | +0.76 (−0.14 rad) | −2.11 (data only up to M = 160) |

- **Neither gives 4.** Writing the shell oscillation as periodic in the Fermi momentum (k_F R ∝ M^{1/3}, the periodic-orbit variable) gives a skew of the right sign but 4–5 times too small. The derived oscillator levels give no skew, or a skew of the opposite sign.
- So k_skew = 4 stays a selected constant: no derivation found here. It is also not something c1bP lacks, because c1bP computes its shell energy from levels and has no table to damp. The heavy Q_α gap between the two arms is the gap between arm_4's selected skew and what the derived levels give.
- These runs were exploratory and were not preregistered. A scored use of the derived k ≈ 0.8 needs a preregistration first.

## Stage 11: arm_4 with the shell profile in the Fermi-momentum variable (preregistered)

All other parts are main's arm_4. The ref arm reproduces main exactly.

| arm | skew | binding 2548 | Q_α 1051 | Q_α A≥150 | Q_α 150–209 | Q_β 1013 | WKB 6 emitters | ²¹⁰Po WKB |
|---|---|---|---|---|---|---|---|---|
| ref (main) | selected k = 4 | 0.5571 % | 17.93 % | 15.53 % | 23.01 % | 9.631 % | 1.35 dex | 0.51 dex |
| **u (derived)** | symmetric in u ∝ M^{1/3} | 0.6027 % | 19.73 % | 18.64 % | 23.86 % | 9.646 % | 5.39 dex | 16.6 dex |
| kproj | per-shell projection of u | 0.6020 % | 20.00 % | 18.67 % | 23.84 % | 9.631 % | 5.54 dex | 16.5 dex |
| k0 | none | 0.6193 % | 20.13 % | 19.77 % | 23.84 % | 9.631 % | 6.57 dex | 23.8 dex |

- **Reading (a) holds for binding and Q_α.** The derived u profile stays on main's error scale (Q_α 19.73 % < 1.25 × 17.93 %). It recovers about a third of what k = 4 gains over no skew (binding 0.619 → 0.603 against 0.557; Q_α 20.13 → 19.73 against 17.93). u and its polynomial stand-in agree.
- **The α half-lives break.** The WKB median goes from 1.35 to 5.4 dex, and ²¹⁰Po from 0.5 to 16.6 dex. Just past N = 126, k = 4 sets a Q_α that the derived profile does not reproduce, and the half-life is exponentially sensitive to it. This was not among the preregistered readings, and it is reported as found.
- Conclusion: k_skew = 4 is still a selected constant. The Fermi-momentum variable explains part of its sign and size, not the N = 126 behaviour. Nothing is adopted, and production is unchanged.

## Stage 12: shell profile between oscillator closures, shifted by the spin-orbit intruders (preregistered)

| arm | binding 2548 | Q_α 1051 | Q_α A≥150 | Q_α 150–209 | Q_β 1013 | WKB 6 | ²¹⁰Po WKB |
|---|---|---|---|---|---|---|---|
| ref (main, k = 4) | 0.5571 % | 17.93 % | 15.53 % | 23.01 % | 9.631 % | 1.35 dex | 0.51 dex |
| u (stage 11) | 0.6027 % | 19.73 % | 18.64 % | 23.86 % | 9.646 % | 5.39 dex | 16.6 dex |
| **uHO (intruder-shifted)** | 0.6008 % | 19.31 % | 18.58 % | 23.83 % | 9.655 % | 5.22 dex | 16.0 dex |

- **Reading (b).** Binding and Q_α stay on scale, but the WKB median of 5.22 dex is above 2 × 1.35, so (a) fails. The intruder shift moves every column slightly toward ref (Q_α 19.73 → 19.31 %), but it does not supply the N = 126 behaviour: ²¹⁰Po stays at 16 dex.
- Two derived profiles (stages 11 and 12) both reproduce binding and Q_α on main's scale and both lose the α half-lives. What k = 4 carries is concentrated at the ²¹⁰Po Q_α, which neither profile reproduces. k_skew = 4 stays a selected constant, and production is unchanged.

## Stage 13: Q_α(²¹⁰Po) between the selected (k = 4) and the derived (uHO) shell tables (preregistered diagnostic)

²¹⁰Po (84, 126) → ²⁰⁶Pb (82, 124). Both nuclides are spherical in both arms (θ₂² ≤ 1.3 × 10⁻⁵), and the floor takes the spherical branch, so the attenuation/floor part is 0.

| term (MeV) | ref k = 4 | uHO | contribution to ΔQ = Q_uHO − Q_ref |
|---|---|---|---|
| table at Z = 84 (parent) | 4.032 | 4.838 | −0.806 (Z side, 41 %) |
| table at N = 124 (daughter) | 8.440 | 7.268 | −1.172 (N side, 59 %) |
| table at Z = 82, N = 126 | 6.806, 9.528 | same | 0 |
| shell part of Q | +1.685 | −0.292 | **−1.977** |

- **Carrier: the table shape right at the doubly magic closure, on both sides.** k = 4 makes the shell energy rise faster into a closure (N = 124 is 1.17 MeV higher) and fall faster just past it (Z = 84 is 0.81 MeV lower). The derived profiles are smooth in M (or M^{1/3}) and cannot make that cusp. The floor and the deformation play no part.
- A cusp at a closure is what a single-particle gap does: the first pair past a closure goes above the gap. The corpus derives those gaps: `n50_thomas_in_seven_magic_chamber` (Lean) gives every magic gap at (1, C_K, D_Thomas), and main's witness records `seven_magic_closure_gaps_over_hw`. A derived cusp, the gap times the pair count within one pair of the closure, is the next candidate.

## Stage 14: shell cusp at the magic numbers from the derived gaps (preregistered)

The derived gaps at (1, C_K, D_Thomas), in ħω: 28 → 0.357, 50 → 0.447, 82 → 0.536, 126 → 0.352, 184 → 0.106. At A = 208, ħω = 7.30 MeV, so the gaps at 82 and 126 are 3.91 and 2.57 MeV.

| arm | binding 2548 | Q_α 1051 | Q_α A≥150 | Q_α 150–209 | Q_β 1013 | WKB 6 | ²¹⁰Po WKB |
|---|---|---|---|---|---|---|---|
| ref (main, k = 4) | 0.5571 % | 17.93 % | 15.53 % | 23.01 % | 9.631 % | 1.35 dex | 0.51 dex |
| uHO (stage 12) | 0.6008 % | 19.31 % | 18.58 % | 23.83 % | 9.655 % | 5.22 dex | 16.0 dex |
| **gapHO** | 0.5973 % | 20.52 % | 18.40 % | 26.12 % | 9.631 % | 3.82 dex | 3.95 dex |
| gapF | 0.6107 % | 20.77 % | 18.68 % | 26.42 % | 9.631 % | 3.92 dex | 3.95 dex |

- **Reading (b).** The WKB median of 3.82 dex is above 2 × 1.35, so (a) fails. With the derived gap cusp, ²¹⁰Po goes from 16 dex to 3.95 dex, and the WKB median from 5.2 to 3.8 dex. But Q_α in 150–209 worsens (23.8 → 26.1 %), and the 1051 median goes to 20.5 %, still under the same-scale bound (22.4 %).
- The derived cusp supplies most of the ²¹⁰Po effect that k = 4 carries, without any selected constant, at a cost in mid-mass Q_α. k_skew = 4 stays selected, and production is unchanged.

## Stage 15: exact closure slopes from the smooth Fermi level λ̃ (2026-12-18)

Preregistration `PREREGISTRATION_dn2m_stage15_fermi_level_closure_slopes.md` (Carl's tap, card cmsg_01CLiYvjTLE97k3bqmy2GDQMVKNMBRepnFHqAvZQ48QPe2; q-spherical arm per Carl's msg cmsg_01CLiYvjTLE97k3bqmy2GDQM9S8nRAmKWmtHY2Zba24den). Modes lamA, lamQ of `dn2m_stage11_arm4_fermi_momentum_skew_probe.py`; witnesses `dn2m-stage11-arm4-skew-lam{A,Q}.witness.json`.

λ̃(m_c) (order 6, width 1.2 ħω, spherical subshells N = 0..16), in ħω; pos = (λ̃ − e_below)/gap (stage 14 assumed 0.5):

| m_c | lamA gap | lamA pos | lamQ gap | lamQ pos |
|---|---|---|---|---|
| 28 | 0.3574 | 0.494 | 0.3685 | 0.485 |
| 50 | 0.4466 | 0.495 | 0.4764 | 0.482 |
| 82 | 0.5359 | 0.570 | 0.5993 | 0.530 |
| 126 | 0.3519 | 0.418 | 0.3490 | 0.275 |
| 184 | 0.1061 | **−0.444** | not a closure | — |

- lamA's gaps equal the 30-subshell derived gaps (check). At 184 the smooth Fermi level lies *below* the last filled level, so the slope below 184 has the wrong sign: 184 is not a closure of the smooth density at this width. In the q-spherical spectrum 184 is not a closure at all (order changes above N = 6). 28–126 stay closures in both.

arm_4 (stage-11 table; ref = main 0.5571 %, 17.93 %, 1.348 dex, ²¹⁰Po 0.509):

| mode | B2548 | Qα1051 | A≥150 | 150–209 | WKB6 | ²¹⁰Po dex |
|---|---|---|---|---|---|---|
| gapHO (st. 14) | 0.5973 % | 20.52 % | — | 26.12 % | 3.82 | 3.95 |
| lamA | 0.6174 % | 22.93 % | 20.63 % | 29.96 % | 1.80 | 4.65 |
| lamQ | 0.6582 % | 22.38 % | 19.86 % | 32.99 % | 3.51 | −2.60 |

Reading **(b)** for both (lamQ Qα 22.38 % is inside 1.25 × 17.93 = 22.41 %, but WKB 3.51 > 2.70). The exact λ̃ moves the slopes off mid-gap mainly at 126 (λ̃ sits low in the gap, more so in q) and 184 (no closure). k_skew = 4 stays selected; nothing wired.

## Stage 16: full q-sphere centroids (orbit-orbit and l·s through J_q²), chamber check (2026-12-18)

Requested by Carl's tap "Also q-CG quadrupole split" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMHSka71WJGU16WaU19d9tgi), which covers stage 16 then 17. **Not preregistered as a scored run:** the spectrum was computed first, as the chamber check the stage-15 preregistration already states for q-spherical spectra; nothing was scored.

Centroids e = N − C_K·(J_q²(j) − J_q²(l) − J_q²(½)) − D_Thomas·(J_q²(l) − ⟨J_q²(l)⟩_N), q = q₀, N = 0..9:

- Spin-orbit through J_q² is much stronger at high l (l = 6, j = 13/2: 8.43 against the classical 6).
- **The 126 closure collapses:** gap 0.0925 ħω (classical 0.352). The largest gaps above 82 are now at **152 (0.311)** and 142 (0.21); 184 is not a closure. Order differs from the production 30-subshell chamber list from N = 4 upward.
- The orbit-only q-sphere (stage 15 lamQ) keeps 2…126 and adds a gap at 164 (0.346).

Reading: with C_K as derived (against the classical l·s), the full q-sphere spectrum fails the 7-magic chamber, so it is not scored; the producer's fixed chamber order would not even apply. Whether C_K should be read against J_q² is a derivation question, not a probe.

## Stage 17: q-CG quadrupole split in arm_4 (2026-12-18)

Preregistration `PREREGISTRATION_dn2m_stage17_qcg_quadrupole_split.md`; modes cg1, qcg; CG from `dn2m_qcg_rank2.py`.

- The q-CG works as built: at q = 1 A_j·G₁ reproduces the rank-2 part of production's F_cl (ratio 0.92–1.09); at q₀ the split is strongly reshaped at high j (j = 13/2: F/F_cl 0.08–0.92; j = 15/2: one doublet changes sign).
- **Every arm scores identically to ref in both modes** (arm_4 B 0.5571 %, Qα 17.930 %, WKB 1.3476 dex, ²¹⁰Po 0.5088). Reason: production computes `q_split_unit` and never reads it. The only consumer (`lvls_sph_98`) discards it (`_qs_u`), and deformation enters only through the macroscopic y20/y40 surface terms. This is the same dead variable stage 1 found ("arm_4's q_split_unit is computed but never read").
- Reading: neither (a) nor (b) can be read, because the probe is inert in arm_4. A q-CG quadrupole split can only act where levels are actually split by Y20: the c1bP arm, whose ΔN ≤ 2 operator r²Y20 has classical CG matrix elements (`deformed_oscillator_dn2.py`).

## Stage 18: C_K against J_q² (derivation + chamber scan, 2026-12-18)

Requested by Carl's tap "Derive C_K against J_q²" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMEePfofQaT4J1vtc15bjZbK). No scoring; a spectrum scan, exploratory (script `dn2m_stage18_qsphere_chamber_scan.py`).

**Where C_K's l-dependence comes from.** prop:framing-spin-orbit-belt-scale item 1: the ribbon-twist ratio of the two spin channels is θ_{2l+1}/θ_{2l−1} = q^{2l+1} exactly. An energy is the log of a multiplicative twist eigenvalue (the twist is the exponential of the *classical* Casimir), so the doublet splitting is C·(2l+1): classical l·s, the Casimir sitting in the exponent. C_D = (q−1)/2 and C_K = ρ·C_D are first-order coefficients of that reading.

**The J_q² reading.** For j± = l ± ½: [j₊][j₊+1] − [j₋][j₋+1] = [2l+1]_q (from [a+1] − [a−1] = q^a + q^−a and [x](q^x + q^−x) = [2x]; checked numerically). So "l·s through J_q²" replaces 2l+1 by the quantum dimension [2l+1]_q. The two agree to first order in ln q, so the first-order coefficient C is unchanged. No re-derivation of C turns (2l+1) into [2l+1]_q: the difference is the l-dependence, not the strength.

**Chamber scan** (zero-false-positive order of the 30 production subshells, cumulative ≤ 184):

| spectrum | (C, D) chamber |
|---|---|
| classical (production) | C 0.062–0.074, D 0.020–0.024 (contains C_K, D_Thomas) |
| q-orbit only, D·J_q²(l) | **empty** for every (C, D) scanned |
| q-l·s only, C·[2l+1]_q | C 0.0445–0.057, D 0.0178–0.0205 (C_D = (q−1)/2 = 0.0550 inside; D_Thomas 0.0223 outside) |
| full q-sphere | **empty** for every (C, D) scanned |

Reading: the full q-sphere Nilsson spectrum has no magic chamber at any spin-orbit strength, so C_K cannot be re-derived to rescue it; the obstruction is the q orbit-orbit term. The q-l·s alone has a window containing the bare Dirac C_D but needs D below D_Thomas; no derived D is in that window (not searched, and not to be chosen by fit). Production keeps the classical (log-twist) reading.

## Stage 19: c1bP scored on Q_β⁻ (2026-12-25), VOID by the convergence certificate

Preregistration `PREREGISTRATION_dn2m_stage19_c1bp_qbeta.md` (2f4de1f00a). Probe `dn2m_stage19_c1bp_qbeta_probe.py`. Witness `dn2m-stage19-c1bp-qbeta.witness.json`. Tables rebuilt with D_Thomas for the extended domain: 982 bulk Q_β⁻ pairs were added, so the domain grows from 1,190 to 2,134 nuclides, with particle numbers from 5 to 160.

- **Checks.** arm_4 reproduces main's witness (assertion passed), including both two-mass Q_β medians. c1bP's Q_α 1051 is unchanged at 20.10 %.
- **Certificate: 1.714 keV, above the 1 keV rule, so the run is VOID.** The extension reaches light particle numbers that stage 8's domain (A ≥ 100) never certified.

What the run gave anyway, recorded only:

| two-mass Q_β⁻ | 1013 | 1009 | c1bP domain (1009, n = 982) |
|---|---|---|---|
| arm_4 | 12.05 % | 11.98 % | 11.97 % |
| c1bP (D_Thomas) | 14.63 % | 14.61 % | 14.61 % |

- The c1bP/arm_4 ratio is 1.22, inside reading (a)'s 1.25, but the run is void so no reading is taken.
- On the extended domain c1bP's binding median is 0.708 % (arm_4 0.557 %). Stage 8 gave 0.528 % on the Q_α domain. Applying c1bP to the extra, lighter bulk nuclei costs binding accuracy.
- Main's headline Q_β (9.63 %) is the separate Hellmann–Feynman form and is not comparable.

Next, which needs an amendment because the run is void: certify at N_max 28 against 27, or restrict the domain to the particle numbers that stage 8 already certified, decided by the certificate alone.

### Stage 19, amendment A1: certified domain Z, N ≥ 49 (2026-12-25), reading (a)

Witness `dn2m-stage19-c1bp-qbeta-mmin49.witness.json`. Domain: 1,481 nuclides. **Certificate 0.949 keV** (< 1 keV, valid). arm_4 still reproduces main.

| two-mass Q_β⁻ | 1013 | 1009 | c1bP domain (1009, n = 452) |
|---|---|---|---|
| arm_4 | 12.05 % | 11.98 % | 13.93 % |
| c1bP (D_Thomas) | **11.81 %** | **11.75 %** | **13.50 %** |

- **Reading (a): c1bP is better than arm_4 on Q_β⁻** (ratio 0.98, inside the 1.25 scale). B 2548 is 0.564 % (arm_4 0.557 %, on scale) and Q_α 1051 is 20.10 % (unchanged from stage 8).
- **qou-dn2m's done criterion is met.** A preregistered arm with a converged (< 1 keV) shell correction has now been scored on Q_α 1051, B 2548 and Q_β⁻ 1009 against arm_4.
- Nothing new is wired. The existing Selected rows (binding/q_alpha_deformed_level_pairing) stand. A Q_β row would need its own card.

### Stage 19 checks (2026-12-25, after the A1 run; diagnostics, not preregistered)

1. **Same set.** Both arms are scored on main's 1,013/1,009 lists. A transition uses c1bP's B only when both nuclei are in the domain; every other transition is arm_4's on both sides, so the two arms differ only on the domain transitions.

   | domain | n (1009) | arm_4 median | c1bP median |
   |---|---|---|---|
   | run 1 (all bulk, **void**: certificate 1.714 keV) | 982 | 11.97 % | 14.61 % |
   | A1 (Z, N ≥ 49; certificate 0.949 keV) | 452 | 13.93 % | 13.50 % |

   The A1 cut was decided by the certificate, but it was set after run 1 had been seen. In the void run c1bP was worse, through the light particle numbers. That is the region A1 removes, so the A1 result holds only for Z, N ≥ 49.
2. **Paired comparison on the A1 domain (n = 452).**
   - c1bP is closer on 257 transitions and arm_4 on 195.
   - The median of the per-transition differences (c1bP − arm_4) is **−1.23 points**, 95 % bootstrap interval **[−2.42, −0.48]** (4,000 resamples, seed fixed). This difference is more than noise.
   - The difference of the two medians is −0.43 points, interval [−2.52, +1.33]. That is not resolved.
   - By band (median, arm_4 → c1bP):

     | A | n | arm_4 → c1bP | c1bP closer on |
     |---|---|---|---|
     | 98–150 | 153 | 10.83 → 11.29 % | 85 |
     | 150–200 | 159 | 12.75 → 11.95 % | 84 |
     | ≥ 200 | 140 | 20.19 → 15.95 % | 88 |

     The gain is in the heavy region.
   - On the whole 1,009 list the gap is 0.23 points, because 557 transitions are identical in the two arms.

   Script and per-transition dumps: `/mnt/project-files/dn2m-stage19-2026-12-25/` (the bootstrap is random, so it is kept out of compute).
3. **Physical faithfulness.** arm_4's shell term is an interpolated table between magic-number amplitudes, with a selected skew k = 4 and a separate exp(−θ²) deformation damping. c1bP computes the shell and pairing energies from the single-particle levels of the model's own deformed Hamiltonian (C_K, D_Thomas, ΔN ≤ 2), minimised over shape. That removes the selected skew and table. It still inherits production's pairing gap 3w_tet/√A and the LN window, which is why its rows are labelled Selected, not Conditional.

## Stage 20: the LN pairing tables at their fixed point (qou-11j1)

Preregistered in `PREREGISTRATION_dn2m_stage20_ln_fixed_point.md` (commit 001907c2a7, before any stage-20 number).
Probe `dn2m_stage20_ln_fixed_point_probe.py` (the stage-19 scorer with `DN2M_LN_FP`, `DN2M_LN_MW`), c1bP tables
from `dn2m_stage20_ln_tables.py` (pairing only, shell corrections kept from stage 19). Witnesses
`dn2m-stage20-ln-{p10,fp,fp-mw8,fp-mw12,fp-mw14,fp-mw16}.witness.json`. Scored on the stage-19 A1 sets.

**Neither arm's LN table is at its fixed point on main.** After the fixed 10 damped outer steps, the last step still
moves Δ or λ₂ by up to 0.071 Δ̄ in production arm_4 and 0.068 Δ̄ in c1bP. P10 (the code on main) reproduces the
stage-19 witness to 5e-84. Iterated to a change below 1e-40 Δ̄, every arm_4 entry converges (at most 1710 steps at
mw = 10; 5993 at mw = 16).

c1bP: 48 entries in the scored domain (40 to 72 across windows) stop at the 20 000-step cap with a change of at
most 1e-6 Δ̄. They sit at the N = 82 closure, with Δ/Δ̄ between 0.016 and 2e-5. There the gap equation has only the
collapsed solution, and the damped map creeps towards it. This is the slow approach to a zero gap, not a cycle.
Outcome (c) applies to these entries.

Medians (%), fixed point at windows ±8 to ±16 (mw = 10 is main's window):

| arm | observable | P10 (main) | FP mw 10 | FP 8 | FP 12 | FP 14 | FP 16 | FP spread 8–16 |
|---|---|---|---|---|---|---|---|---|
| arm_4 | B 2548 | 0.557 | 0.557 | 0.557 | 0.557 | 0.557 | 0.558 | 0.001 |
| arm_4 | Q_α 1051 | 17.931 | 17.934 | 17.837 | 18.005 | 18.051 | 18.072 | 0.235 |
| arm_4 | Q_α A < 150 | 31.584 | 31.611 | 31.684 | 31.265 | 30.983 | 30.855 | 0.829 |
| arm_4 | Q_β 1009 two-mass | 11.983 | 11.966 | 11.895 | 11.979 | 11.972 | 12.005 | 0.110 |
| arm_4 | Q_β, 452 domain | 13.927 | 13.927 | 13.771 | 14.099 | 14.222 | 14.263 | 0.493 |
| c1bP | B 2548 | 0.564 | 0.559 | 0.559 | 0.560 | 0.561 | 0.561 | 0.002 |
| c1bP | Q_α 1051 | 20.102 | 20.068 | 19.959 | 19.763 | 19.751 | 19.904 | 0.317 |
| c1bP | Q_α A < 150 | 29.303 | 29.084 | 28.376 | 30.683 | 29.842 | 29.829 | 2.307 |
| c1bP | Q_β 1009 two-mass | 11.748 | 11.746 | 11.736 | 11.937 | 11.830 | 11.758 | 0.202 |
| c1bP | Q_β, 452 domain | 13.497 | 13.475 | 13.534 | 13.396 | 13.475 | 13.419 | 0.138 |

**Reading.** This is outcome (b): production's Q_β 1009 moves by −0.016 points and its Q_α for A < 150 by +0.027;
c1bP's Q_α for A < 150 moves by −0.22. Moving production to the fixed point changes numbers of record, so it goes to
Carl on a card. The FP numbers solve the stated LN equations; P10 does not.

The window is the larger systematic. Across ±8 to ±16, production's Q_α median spans 0.24 points and its Q_β domain
median 0.49; c1bP's Q_α for A < 150 spans 2.3. G is renormalised in the same window, but that does not make the
results window-independent. The window stays at ±10 here, and none was chosen by its score. Deriving the window, or
removing it, is the next premise on this line. It sits next to the pairing strength 3w_tet/√A (qou-r6r0) and to the
⁴He double-count question (issue #18788).

## Stage 21: no limit as the LN window widens (outcome N)

Preregistered in `PREREGISTRATION_dn2m_stage21_ln_window.md` (commit 7893f23bc6), on Carl's tap "Fixed point, and derive
the window" (2026-12-26). LN at its fixed point throughout. G is renormalised in each window by the uniform-ladder sum
at the Strutinsky spacing, as in production. Windows wider than the spectrum are clipped at its ends
(`deformed_oscillator_dn2.pairing_corrections` now does this, as production's spherical table always has). mw = 98
covers every level of production's 98-doublet table. For c1bP, mw = 98 is the widest window run: the full N_max = 26
spectrum (thousands of levels × up to 20 000 steps per grid point) is out of reach. Witnesses
`dn2m-stage20-ln-fp-mw{16,20,24,32,40,48,98}.witness.json`; mw 10 is stage 20's `dn2m-stage20-ln-fp`.

Medians (%):

| arm | observable | mw 10 | mw 16 | mw 20 | mw 24 | mw 32 | mw 40 | mw 48 | mw 98 |
|---|---|---|---|---|---|---|---|---|---|
| production | B 2548 | 0.557 | 0.558 | 0.558 | 0.558 | 0.558 | 0.558 | 0.558 | 0.559 |
| production | Q_α 1051 | 17.934 | 18.072 | 18.086 | 18.229 | 18.333 | 18.396 | 18.443 | 18.367 |
| production | Q_α A < 150 | 31.611 | 30.855 | 30.867 | 30.913 | 30.977 | 30.995 | 31.098 | 31.235 |
| production | Q_β 1009 two-mass | 11.966 | 12.005 | 12.023 | 11.983 | 12.013 | 12.009 | 11.992 | 12.001 |
| production | Q_β, 452 domain | 13.927 | 14.263 | 14.235 | 14.227 | 14.212 | 14.201 | 14.193 | 14.187 |
| c1bP | B 2548 | 0.559 | 0.561 | 0.561 | 0.560 | 0.558 | 0.561 | 0.566 | 0.595 |
| c1bP | Q_α 1051 | 20.068 | 19.904 | 19.996 | 19.920 | 19.998 | 19.956 | 19.773 | 20.284 |
| c1bP | Q_α A < 150 | 29.084 | 29.829 | 30.634 | 30.743 | 29.247 | 29.757 | 30.072 | 31.425 |
| c1bP | Q_β 1009 two-mass | 11.746 | 11.758 | 11.763 | 11.768 | 11.774 | 11.711 | 11.781 | 11.979 |
| c1bP | Q_β, 452 domain | 13.475 | 13.419 | 13.384 | 13.465 | 13.659 | 13.509 | 13.817 | 14.447 |

Change of c1bP's pairing correction δP between successive windows, over the table for M ≥ 48, in Δ̄ units:

| step | median | 95th percentile | max |
|---|---|---|---|
| 16 → 20 | 0.022 | 0.086 | 0.263 |
| 20 → 24 | 0.017 | 0.047 | 0.096 |
| 24 → 32 | 0.034 | 0.102 | 0.249 |
| 32 → 40 | 0.035 | 0.108 | 0.199 |
| 40 → 48 | 0.040 | 0.113 | 0.201 |
| 48 → 98 | 0.154 | 0.424 | 0.632 |

Production particle numbers clipped at the bottom (of 94 even M): 14, 18, 22, 30, 38, 46, 94 for mw = 16…98. In the
scored domain (M ≥ 48): 0, 0, 0, 8, 16, 24, 72.

**Reading: outcome (N).** δP does not converge. Each widening moves it by a median of 0.02–0.04 Δ̄, and that step
does not shrink. Going from 48 to 98 moves it by 0.15 Δ̄. Production's Q_α median rises from 17.93 % (mw 10) to 18.44 %
(mw 48), then falls to 18.37 % (all levels). c1bP's B and Q_β domain medians jump at mw 98 (0.566 → 0.595 %,
13.82 → 14.45 %). So the window does not drop out of this renormalisation, and taking the limit does not remove it.
Outcome (C) does not explain this: the drift is already there at mw 16–24, where no scored particle number is
clipped.

**Why, and the next premise.** The reference in δP is a uniform ladder at the Strutinsky spacing d̃ taken at the
Fermi surface. The real levels' density changes across a wide window. Far from the Fermi surface the discrete and
reference sums therefore do not cancel, and the mismatch grows with the window. The renormalisation of G uses the same
uniform ladder. Möller–Nix eq. (24) instead integrates the Strutinsky-smoothed density over the window for both G and
the smooth reference. Whether that version has a window limit is the next preregistered question. The ±10 window stays
in production; nothing here is adopted.

## Stage 22: a density-following reference (outcome P)

Preregistered in `PREREGISTRATION_dn2m_stage22_ln_smooth_reference.md` (commit 303fde6f3c, before any number). The
reference levels are the quantiles e_j of the smoothed doublet-counting function, Ñ(e_j) = j + ½. Ñ uses the same
Gaussian and width as g̃. G is renormalised on them by 1/G = ½ Σ_j 1/√((e_j − λ̃)² + Δ̄²). On a flat spectrum this is
exactly the uniform ladder (checked: |e_j − ε_j| < 4e-14 on a 400-level ladder, δP ≈ 1e-13). The switch is
DN2M_LN_REF=quantile. LN at its fixed point, stage-21 clipping. Witnesses `dn2m-stage20-ln-fp[-mwXX]-q.witness.json`.

Medians (%):

| arm | observable | mw 10 | mw 16 | mw 24 | mw 32 | mw 40 | mw 48 | mw 98 |
|---|---|---|---|---|---|---|---|---|
| production | B 2548 | 0.557 | 0.558 | 0.558 | 0.559 | 0.558 | 0.558 | 0.558 |
| production | Q_α 1051 | 17.933 | 18.031 | 18.179 | 18.292 | 18.337 | 18.323 | 18.289 |
| production | Q_α A < 150 | 31.684 | 30.753 | 30.675 | 30.754 | 30.796 | 30.821 | 30.854 |
| production | Q_β 1009 two-mass | 11.953 | 11.987 | 11.972 | 11.976 | 11.991 | 12.003 | 11.981 |
| production | Q_β, 452 domain | 13.882 | 14.262 | 14.352 | 14.329 | 14.304 | 14.292 | 14.293 |
| c1bP | B 2548 | 0.571 | 0.576 | 0.578 | 0.579 | 0.579 | 0.580 | 0.581 |
| c1bP | Q_α 1051 | 19.900 | 19.793 | 19.760 | 19.656 | 19.618 | 19.569 | 19.600 |
| c1bP | Q_α A < 150 | 26.535 | 26.821 | 25.950 | 25.666 | 25.966 | 25.905 | 25.556 |
| c1bP | Q_β 1009 two-mass | 11.520 | 11.482 | 11.328 | 11.320 | 11.347 | 11.319 | 11.222 |
| c1bP | Q_β, 452 domain | 13.163 | 13.048 | 12.512 | 12.581 | 12.618 | 12.324 | 12.353 |

Median change of c1bP's δP between successive windows (M ≥ 48, Δ̄ units), against stage 21's uniform ladder:

| step | stage 21 (uniform) | stage 22 (quantile) | 95th pct (22) | max (22) |
|---|---|---|---|---|
| 10 → 16 | 0.039 | 0.045 | 0.241 | 0.728 |
| 16 → 24 | 0.037 | 0.019 | 0.079 | 0.310 |
| 24 → 32 | 0.034 | 0.012 | 0.058 | 0.193 |
| 32 → 40 | 0.035 | 0.009 | 0.039 | 0.087 |
| 40 → 48 | 0.040 | 0.006 | 0.016 | 0.076 |
| 48 → 98 | 0.154 | 0.016 | 0.061 | 0.107 |

**Reading: outcome (P), partial.** For every step from mw 16 on, the δP change is at most half of stage 21's at the
same step. It is a quarter to a tenth from 24 on, and the 48 → 98 jump falls from 0.154 to 0.016 Δ̄. The first step
(10 → 16) does not shrink. So the density-variation diagnosis is supported: a reference that follows the smoothed
density removes most of the drift. (L) is not met. The 48 → 98 median δP change is 0.016 Δ̄ (> 0.01), and medians
still move by more than 0.01 points between 40, 48 and 98 (c1bP Q_β domain 12.62, 12.32, 12.35; production Q_α
18.34, 18.32, 18.29). Production's Q_α median rises from 17.93 to 18.34 % over mw 10–40, about as much as in stage 21,
before levelling. Nothing is adopted. The ±10 window stays the named constant in production. The quantile reference
also changes c1bP at mw 10 (B 0.559 → 0.571 %, Q_β domain 13.48 → 13.16 %). These are reported only: by the
preregistration, the miss against data plays no part in choosing between the references.

## Stage 23: the 1/mw tail law fails narrowly (outcome X)

Preregistered in `PREREGISTRATION_dn2m_stage23_ln_tail_law.md` (commit 6f8cab35a8, before any number). The derivation
there predicted δP(mw) = δP∞ + c/mw, from the shell oscillation of the levels about the smoothed counting function
in the gap equation. New c1bP tables at mw = 56, 64, 80 and 128 (quantile reference, LN at its fixed point). Tests are
on per-entry δP/Δ̄, M ≥ 48. The script is `dn2m_stage23_tail_law_tests.py`.

| pair (a, b) | median abs step (Δ̄) | s(a, b) = step / (1/a − 1/b) | vs median s |
|---|---|---|---|
| (40, 48) | 0.0055 | 1.3231 | -19.7% |
| (48, 56) | 0.0045 | 1.5002 | -8.9% |
| (56, 64) | 0.0036 | 1.5992 | -2.9% |
| (64, 80) | 0.0053 | 1.6941 | +2.9% |
| (80, 98) | 0.0044 | 1.9340 | +17.5% |
| (98, 128) | 0.0053 | 2.2216 | +34.9% |

- **T1 (tail law): FAIL.** s must stay within ±30 % of its median. It rises steadily from 1.32 to 2.22, and the last
  pair is at +34.9 %. The log-divergence alternative predicts a factor of about 3.2 over this range. The observed
  factor is 1.68, roughly s ∝ mw^0.45. So the drift falls off faster than the uniform ladder's log mw, but slower than
  the derived 1/mw.
- **T2 (limit): PASS.** The median |δP∞(64, 98) − δP∞(98, 128)| is 0.0062 Δ̄ (95th percentile 0.027, max 0.064).
  The raw 98 → 128 step is 0.0053 Δ̄.

**Reading: outcome (X).** The preregistered rule puts T1 first, so the 1/mw derivation is not confirmed. T2's pass
does not rescue it, because the extrapolation assumes that law. Step 2 of the derivation needs the offsets δ_j to be
bounded and to have a stable mean. The steady growth of s suggests they are not, at these j. Two candidate reasons,
neither tested here, are: (i) above the Fermi surface the spectrum leaves the shell regime, as the N_max = 26 basis
thins out; (ii) from mw ≈ jf the window is clipped at the bottom, so only the upper side grows. The window limit is
recorded as it stands. With the density-following reference, the drift per step is ≈ 0.005 Δ̄ at mw 40–128, against
0.035–0.04 Δ̄ with the uniform ladder. Nothing is adopted; production keeps ±10.

## Stage 24: a smooth cutoff one shell period wide (outcome X)

Preregistered in `PREREGISTRATION_dn2m_stage24_ln_smooth_cutoff.md`, on the owner's card of 2026-12-26 16:10Z, *"Try deriving the window again"*.

The method weights each level's gap by f = ½ erfc((|ξ| − mw·d̃)/γ), with γ the width of g̃, on both sides of δP. The run uses the quantile reference and LN at its fixed point. Builder: `DN2M_LN_CUT=smooth`. Tables /tmp/s24-mw{24,32,40,48,64,80,98,128}, built for M ≥ 48 only (`DN2M_S24_MMIN=48`, the tested domain). Script: `dn2m_stage24_smooth_cutoff_tests.py`.

| pair | 24→32 | 32→40 | 40→48 | 48→64 | 64→80 | 80→98 | 98→128 |
|---|---|---|---|---|---|---|---|
| s(a, b) | 1.53 | 1.70 | 1.91 | 2.26 | 2.72 | 3.57 | 5.14 |
| median raw step (Δ̄) | 0.016 | 0.011 | 0.008 | 0.012 | 0.009 | 0.008 | 0.012 |

- **T1 fails.** s runs from −32 % to +128 % of its median. Unlike stage 23, s now rises steadily, without the shell oscillation. The smooth edge did remove the oscillation, which is what the derivation predicted it would do. What it exposes underneath is not a 1/mw tail: the step per window ratio stays near constant, about 0.01 Δ̄, which is the shape of a slow logarithmic drift.
- **T2 fails**, at a median of 0.018 Δ̄ against the 0.01 limit.
- For information, the median |smooth − sharp| is 0.038 Δ̄ at mw 40 and 0.050 Δ̄ at mw 98.

**Outcome X.** The cutoff smoothing does not derive the window away. The leftover drift is smooth and roughly logarithmic, which points at a residual density mismatch between the discrete spectrum and the quantile reference far from λ, not at the edge. The window stays a named constant (±10) in production, and nothing is adopted.

## Stage 25: order-6 quantile reference against the log drift (outcome N)

Preregistered in `PREREGISTRATION_dn2m_stage25_ln_far_reference.md`, with amendments A1 and A2, which narrowed the void check to the solved quantile range before any δP was computed. This is the coordinator's follow-up to stage 24; the window is not tuned. The reference levels solve N₆(e_j) = j + ½ with Strutinsky's order-6 curvature-corrected count, at the same width γ = 1. Everything else is as in stage 24: the smooth cutoff, LN at its fixed point, and c1bP on the Thomas set with M ≥ 48. Builder: `DN2M_LN_REF=quantile6`, with tables /tmp/s25-mw{40,64,98}. Scripts: `dn2m_stage25_far_reference_tests.py` and `dn2m_stage25_localisation_info.py`.

| step | stage 24 (order 0): median \|step\| / signed / L | stage 25 (order 6): median \|step\| / signed / L |
|---|---|---|
| 40→64 | 0.0198 / −0.0141 / 0.0421 | 0.0144 / +0.0040 / 0.0306 |
| 64→98 | 0.0167 / −0.0129 / 0.0391 | 0.0119 / +0.0017 / 0.0278 |

(L(a, b) = median |δP(b) − δP(a)| / ln(b/a), in units of Δ̄.)

- **L1 fails.** L(64, 98) is 0.712 of its stage-24 value, against a bar of 1/3. Since L1 needs both pairs, its failure at (64, 98) fixes the outcome.
- **Deviation:** the mw 128 table (38 of 174 rows after about 2 h) and the 24/32/48/80 tables were not completed, because none of them can change the outcome. So L(98, 128), T2 and the repeated T1 are not evaluated.
- **Information, localisation** (`dn2m_stage25_localisation_info.py`, every sixth deformation point; medians over the deformation points and M groups of the mean (q_j − e_j)/d̃):

| reference | near below | near above | far below | far above |
|---|---|---|---|---|
| order 0 | −2.03 | −1.68 | −2.97 | −1.29 |
| order 6 | −0.05 | +0.07 | +0.03 | −0.00 |

- **Information:** the median |δP(order 6) − δP(order 0)| is 0.118, 0.137 and 0.152 Δ̄ at mw 40, 64 and 98.

**Outcome N.** The order-0 reference sits about two level spacings low, near λ and far from it alike. The order-6 count removes that offset everywhere (to below 0.07 spacing), and the signed median step collapses from about −0.013 Δ̄ to about +0.003 Δ̄. The per-entry step, however, falls only to 0.71 of its old size. So the far-level mean-density bias is not the cause of the drift that the test measures. What remains is entry-by-entry movement with no common sign, which is consistent with the shell fluctuation of the discrete levels about any smooth reference, and no smooth reference can remove it. Premise W (the ±10 window) stays a named constant, and premise G with it. Nothing is adopted, and production is unchanged.

## Stage 26: does c1bP lean on the gap premise Δ? (outcome I, with S1 at the edge)

Preregistered in `PREREGISTRATION_dn2m_stage26_surface_gap.md`. Möller and Nix's r_mac = 4.80 MeV was fitted to odd–even mass differences, and the corpus cannot fix a pair strength (docs/audits/2026-12-11-derived-pairing-gap.md). So the surface gap r_mac/M^{1/3} (with B_s = 1) is an **exploratory arm with a labelled measured input**, not a derived gap. Only the LN gap on the deformed levels changes; production and its odd–even term do not. Builder: `DN2M_GAP=surface`, with tables /tmp/s26-fp. The witness is `dn2m-stage20-ln-fp-gs.witness.json`, and the baseline is main's `dn2m-stage20-ln-fp.witness.json`. The surface gap is 0.83 to 1.63 times the production gap, with median 1.36.

| test | production gap | surface gap | change (points) | limit |
|---|---|---|---|---|
| S1, Q_α median, 1051 | 20.068 % | 19.077 % | −0.991 | 1.0 |
| S2, binding median, 2548 | 0.5592 % | 0.5460 % | −0.0132 | 0.05 |
| S3, two-mass Q_β median, Z, N ≥ 49 domain | 13.475 % | 12.887 % | −0.588 | 1.0 |

- Information: the Q_α change splits by mass. It is −0.63 for A ≥ 150, −1.44 for 150–209 and +1.10 for A < 150. The deformation energies move by up to +2.9 MeV in the heaviest bin (from −11.0 to −8.1 MeV for A 250–271).

**Outcome I.** All three changes are inside the preregistered limits, so the c1bP medians do not hinge on the A^{−1/2} shape of the gap. S1, however, is at the edge (0.991 against 1.0), and the subsets and deformation energies move more than the full-set medians. The surface arm is not ranked by its miss and is not adopted. Premise Δ stays named, because its strength is still not derived either way; production is unchanged.
