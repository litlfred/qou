# T18 results: Brack minimisation with arm_4's own stiffness

`t18_beta_min.py` → `t18-beta-min.json`. Arms through `../heavy_overbinding_macroscopic/t13_arms.py Rm|Fm` (raw `t13-Rm-raw.json`, `t13-Fm-raw.json`). Scored by `t18_score.py` → `t18-at-beta-min.json`.

**β_min against arm_4's β₂ (medians):**

| Group | Magic-adjacent | Rare earths | Actinides | Pb N 108–122 | Hg N 108–122 |
|---|---|---|---|---|---|
| β_min | 0.05 | 0.30 | 0.20 | 0.10 | 0.10 |
| β₂ (arm_4) | 0.006 | 0.256 | 0.202 | 0.022 | 0.169 |

Over bulk nuclides, Spearman ρ(β₂, β_min) = 0.32. β_min = 0 for 4.4 % of them.

**Arms with the shell term at β_min:**

| Arm | Binding | Q_α | Q_β | Pb Q_α | S | Rare earths | Actinides |
|---|---|---|---|---|---|---|---|
| D0 | 0.556 % | 18.4 % | 9.63 % | −3.43 | +1.43 | +7.6 | +30.1 |
| Rm | 0.789 % | 22.3 % | 10.83 % | +0.70 | −2.87 | +11.7 | +35.3 |
| Fm | 0.823 % | 24.7 % | 14.36 % | −0.66 | −0.57 | +11.5 | +35.4 |

**Verdicts:**
- **P18a fails.** ρ = 0.32, lower than the zero-stiffness 0.53. Adding the stiffness moves β_min *away* from arm_4's β₂.
- **P18b holds.** The magic-adjacent median is 0.05 and the rare-earth median is 0.30.
- **P18c fails.** Pb Q_α is repaired (+0.70 MeV), but Q_α rises to 22.3 % and Q_β to 10.8 %.
- **P18d holds.** 0.823 % < 0.865 %.

**Reading.**
- The stiffness gives sensible shapes: magic nuclei near spherical, rare earths at 0.30, actinides at 0.20. But the shell term at those shapes still costs the decay medians 4 and 1 points.
- So the decay medians are tuned to the *combination* that production uses: the triangular shell table, exp(−θ²) and FCC-polarisation β₂. Replacing any one piece with a more physical one breaks that tuning.
- The honest conclusion is that the decay-median accuracy of arm_4 partly rests on compensation between shell, damping and deformation. A physical deformed-shell term needs the other pieces (pairing, deformation energy sign, the macroscopic part) re-derived together.
- **Open modelling question.** arm_4 adds the Bohr–Wheeler term with a binding-gain sign ("relaxation"). Bohr–Wheeler and Brack treat it as a cost.

Routes left, from the plan:
- (1) a lattice stiffness, ∂²E/∂β² of arm_4's own FCC fill inside R(1 + βY₂₀), averaged over offsets and orientations;
- (2) prove the Bohr–Wheeler spheroid geometry in Lean (Hasse–Myers).

Diagnostic only; nothing wired.

**Sibling result, not run here.** The FCC site-sum Coulomb (branch `claude/coulomb-site-sum-radii-2026-12-14`, `computations/probes/coulomb_fcc_site_radii/sitesum.py`) gives an effective c = 0.877 at A = 208, which matches the c ≈ 0.88 that T4/T9 inferred from the isobar slope. Inside arm_4 it takes κ_C from +0.135 to −0.020 and leaves a bulk gap of g_v −0.86, g_s +2.54 (T10 here: −0.99, +2.47 at c_fcc). Any later stiffness or fissility step should use that Coulomb, not c = 1.

## T19: arm_4 with the proved Bohr–Wheeler quadrupole energy (Addendum 1)

The preregistration was committed at 22dc6a746a2, before any run. The harness is `t19_bw_arms.py`, scored by `t19_score.py`, and the output is `t19-bw-arms.json`. Only arm_4's quadrupole term is changed, to f·(y20/2)·c2_bw·β₂².

| Arm | f | Binding median | Q_α median | Q_β median | Rare-earth median dB | Actinide median dB | A ≥ 150 median dB |
|---|---|---|---|---|---|---|---|
| K0 (production) | +1 | 0.556 % | 18.44 % | 9.627 % | +7.58 MeV | +30.14 MeV | +22.58 MeV |
| K2 (full, gain) | +2 | 0.709 % | **17.13 %** | 9.627 % | +8.86 | +30.80 | +22.84 |
| KS (half, cost) | −1 | 0.681 % | 21.17 % | 9.627 % | +5.00 | +28.83 | +22.18 |
| K2S (proved: full, cost) | −2 | 0.791 % | 22.36 % | 9.627 % | +3.70 | +28.19 | +21.87 |

Here dB = B_pred − B_AME, so a positive value means overbinding.

**Predictions:**
- **P19a holds.** K0 reproduces production.
- **P19b holds.** K2 raises both regional dB values and worsens the binding median. It does, however, improve the Q_α median by 1.3 points.
- **P19c holds.** The cost sign lowers both regional dB values, and K2S lowers them more than KS.
- **P19d holds.** No arm improves all three headline medians.

**Reading:**
- **Q_β does not depend on db_def.** It is identical in every arm, so the deformation term does not enter the Q_β path.
- **The deformation sign is not the source of the heavy overbinding.** With the proved term as a cost (K2S), the rare-earth excess falls by 3.9 MeV and the actinide excess by 1.9 MeV. Against an A ≥ 150 excess of about 22 MeV, that is 0.7 MeV.
- **Q_α prefers more deformation gain, not less.** K2S costs 3.9 points of Q_α. This repeats the T18 finding that arm_4's decay accuracy relies on compensation among its pieces. The production sign and size of db_def are absorbing part of an error that sits elsewhere, most likely in the bulk and Coulomb terms (T10: g_v −0.99, g_s +2.47).
- **Recommendation: do not wire the proved term alone.** Wiring it is only meaningful together with a fix of the bulk gap. Diagnostic only.

## T20: the proved deformation cost in today's production arm (Addendum 2, 2027-01-02)

The preregistration was committed and pushed before the run. Script `t20_cost_sign.py`, output `t20-cost-sign.json`. Nothing is wired.

| Arm | Binding median / mean | Rest mass median | Q_α median | Q_β median, binding table | Q_β median, composite | Half-life, 6 emitters, median | Bulk nuclei on the spherical floor |
|---|---|---|---|---|---|---|---|
| K0 (production) | 0.5571 % / 1.1365 % | 0.005743 % | 17.886 % | 11.971 % | 9.637 % | 0.853 dex | 621 of 2,477 |
| Q (proved quadrupole cost) | 0.5648 % / 1.1318 % | 0.005036 % | 18.697 % | 11.357 % | 9.637 % | 1.444 dex | 2,043 of 2,477 |
| QH (also the hexadecapole cost, cited) | 0.5644 % / 1.1296 % | 0.005023 % | 19.212 % | 11.288 % | 9.637 % | 1.380 dex | 2,083 of 2,477 |

**Predictions.** All four hold: (a) K0 reproduces the production witness; (b) the composite Q_β does not move; (c) the binding median and Q_α get
worse in Q; (d) no bulk nucleus gains binding, and the largest loss is 4.72 MeV.

**Reading.** With the cost sign, 2,043 bulk nuclei take the spherical value of the floor. The placement fixes β₂ without looking at the energy,
and for these nuclei the deformed shape it gives costs more than it gains. So the plus sign in production hides a disagreement between the
placement and the arm's own energy. These numbers do not decide the sign; prop:quadrupole-axisymmetric-jet-shape-factors does.

**After the run.** The owner switched production to QH on 2027-01-02. The hexadecapole cost is now proved as well (prop:hexadecapole-axisymmetric-jet-shape-factors),
with the same cited Coulomb decomposition. thm:droplet-isobaric-and-davies-nix-slope-laws, item 3, gives a plus sign in another setting: a
shape that balances the stiffness against a linear driving term gains C β². That does not apply here, because β₂ and β₄ come from the placement
and not from such a balance.

## T21 — the proved cost in the 19 older comparison rows (2027-01-02)

Preregistered in Addendum 3. Runner `t21_older_rows.py`, figures `t21-older-rows.json`. K is today's calculation, C has the proved cost, and F has
the cost and the spherical floor of production. Medians in %, half-lives in dex.

| Row | Figure | K | C | F |
|---|---|---:|---:|---:|
| Davies–Nix, prolate | binding | 1.052 | 0.816 | – |
| Davies–Nix, lower-energy shape | binding | 1.057 | – | 0.678 |
| Davies–Nix, prolate | Q_β | 24.43 | 21.39 | – |
| Davies–Nix, lower-energy shape | Q_β | 24.06 | – | 19.85 |
| Davies–Nix, prolate | Q_α all / A ≥ 150 | 18.58 / 16.37 | 27.52 / 26.26 | – |
| Davies–Nix, lower-energy shape | Q_α all / A ≥ 150 | 19.83 / 17.17 | – | 28.73 / 27.36 |
| Nilsson attenuation | binding | 1.018 | 0.861 | 0.959 |
| Nilsson attenuation | Q_β, skewed / symmetric shell | 11.32 / 11.15 | 13.46 / 13.01 | 11.51 / 10.60 |
| Two-harmonic + Nilsson, skewness 4 | Q_α A ≥ 150 | 21.19 | 22.47 | 19.66 |
| Two-harmonic + Nilsson, skewness 4 | half-life | 1.653 / 1.599 | 2.083 / 1.796 | 1.858 / 1.796 |
| Shared A−4, single Yukawa | binding | 0.561 | 0.835 | 0.573 |
| Shared A−4, single / double Yukawa | Q_α all | 18.77 / 22.71 | 23.55 / 24.88 | 20.65 / 21.20 |
| Shared A−4, single / double Yukawa | half-life | 1.420 / 0.692 | 2.232 / 2.001 | 2.117 / 1.949 |
| Atlas weld | binding | 0.560 | 0.818 | 0.562 |
| Atlas weld | rest mass | 0.00571 | 0.00721 | 0.00504 |
| Atlas weld | composite Q_β (binding quoted beside it) | 9.705 (0.560) | 9.705 (0.818) | 9.705 (0.562) |
| Signed Landé–Nordheim | composite Q_β (binding quoted beside it) | 9.727 (0.562) | 9.727 (0.834) | 9.727 (0.567) |
| Hellmann–Feynman Nilsson | Q_β, parabola arm / single-Yukawa arm | 15.63 / 9.986 | 14.90 / 9.986 | 14.90 / 9.986 |
| 3D Landé–Nordheim, six emitters | Q_β | 63.88 | 63.88 | 63.88 |
| Hartree–Thomas–Fermi–Scott | Q_β | 9.725 | 9.725 | 9.725 |
| Hartree–Thomas–Fermi–Scott | Q_α, A ≥ 220 / half-life | 6.239 / 0.687 | 11.77 / 2.057 | 12.31 / 1.993 |
| Second harmonic + K₄ quartet | Q_α all / A 150–209 | 15.59 / 19.45 | 16.98 / 25.79 | 14.52 / 21.45 |
| `c1bP` | binding | 0.528 | – | 0.621 |
| `c1bP` | Q_α | 20.07 | – | 20.07 |
| `c1bP` | two-mass Q_β | 11.75 | – | 10.75 |

The `c1bP` calculation has the floor already, so its C run stands in the last column.

**Predictions.** (a) holds: K reproduces the committed witness of all eight calculations; the fast ones agree in every recorded figure, `c1bP` in every
median. (b) holds. (c) holds by construction, since C₂ and C₄ are bounded below by 0. (d) holds: the `c1bP` bindings inside its own domain and its Q_α do not change.

**Reading.**
- Three rows do not depend on the deformation energy of the binding at all: 3D Landé–Nordheim, Hartree–Thomas–Fermi–Scott Q_β and `c1bP` Q_α.
  The choice should not be listed on them.
- The energy from the proof is not uniformly better or worse. In F, binding and Q_β improve most for Davies–Nix, Q_α goes both ways, and every half-life median gets worse.
- Several producers assert an improvement as a pass condition, such as a Davies–Nix Q_α median below 18 %. In C and F such assertions fail in every calculation
  except `c1bP` (and isobaric in C). They would have to be restated as reported numbers if the rows change.
- `c1bP` runs on a copy of production from before the pairing at each nucleus's own mass number (2027-01-01). That copy was left as it is.
- The Nilsson and isobaric calculations have no β₄, so they get only the quadrupole cost.

**Afterwards (2027-01-02, 14:29Z).** The owner chose column F. The producers now hold it in their own source: `davies_nix_droplet_qalpha_slope`,
`nilsson_oddodd_qbeta_and_translead_qalpha`, `isobaric_qbeta_wigner_tfs`, `shared_alpha_octupole_and_gm_spin_qbeta`, `unified_2548_nuclide_topological_atlas_weld`,
`surface_symmetry_skin_and_alpha_quartet`, `dn2m_stage8_species_d_scored`, `dn2m_stage20_ln_fixed_point` (all in `computations/nuclear/`) and
`computations/standard_model/coupled_qou_beyond_sm_predictive`. Three things go beyond column F so that all variants follow one rule: every Nilsson and isobaric
variant carries the cost, the Davies–Nix half-lives use the lower-energy shape (median 6.863 dex), and the Davies–Nix sign-trap control keeps the old sign, labelled as a control.
The pass conditions that no longer hold are reported in each witness under `conditions_reported_not_required`.
