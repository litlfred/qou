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
