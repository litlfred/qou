# Results: heavy overbinding and the extrapolation step

Preregistration: [PREREGISTRATION.md](PREREGISTRATION.md), committed alone first (`49ba987d163`). The probe is [probe.py](probe.py) and the output is [heavy-overbinding-macroscopic.json](heavy-overbinding-macroscopic.json). It runs production `arm_4`'s own source with read-only hooks, at main `8e94c409b`. The diagnosis is scope (a): nothing is wired.

## T1. Model-internal residual, A·[y(A) − (a_vol − a_surf·A^(−1/3))], in MeV

| A | 68 | 104 | 140 | 180 | 216 | 240 | 276 | 312 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| two-term | +10.0 | −22.2 | −6.4 | +14.0 | −13.4 | +21.9 | −32.2 | +37.9 |

The residuals are large, 10 to 38 MeV at every shell, but they **alternate in sign** from shell to shell. They do not form a trend in u. The model's FCC clusters carry their own shell structure, and two terms cannot follow it.

**P1 fails as stated:** the residuals are large but not systematic.

## T2. Curvature

The three-term fit gives c·A^(1/3) = 437 MeV at A = 208 and 457 MeV at A = 238. That is ≥ 10 MeV, so **P2 holds literally**. But the term is almost degenerate with the volume and surface terms. T3 shows its net effect.

## T3. Comparison only

Swapping in the three-term macroscopic part shifts the bulk binding by these medians:
- A 57–150: −7.1 MeV
- A 151–208: −11.1 MeV
- A > 208: −2.5 MeV

The A > 208 overbinding (+30 MeV) is **not removed**.

## Post-hoc (not preregistered)

The scatter of the eight shells around the two-term line, 0.139 MeV per nucleon rms, gives a 1σ band on the extrapolated macroscopic binding:
- ±7 MeV at A = 40–100
- ±11 MeV at A = 208
- ±14 MeV at A = 238

This band is model-internal and uses no data. The heavy overbinding of +27 to +30 MeV is about 2σ of it.

## Verdict

The extrapolation step is a real source of uncertainty: about ±11–14 MeV at heavy A, coming from the shell sampling of the finite FCC clusters. But it does not explain the systematic heavy overbinding. The next suspects, as preregistered, are the Coulomb term (single-Yukawa sphere at r₀ = λ̄_π) and the 4T(T+2) symmetry half.

## T4. Within-isobar attribution (Addendum 1, with its sign erratum, both committed before the run)

Script: [t4_isobar.py](t4_isobar.py). Output: [t4-isobar.json](t4-isobar.json). The fit uses 1,671 nuclides in 153 isobar chains (A ≥ 100, at least 5 isobars each), with one intercept per A.

| | value | standard error |
|---|---:|---:|
| κ_C (fraction by which the model Coulomb is too weak) | **0.135** | 0.003 |
| κ_S (fraction by which the model symmetry term is too weak) | **0.112** | 0.003 |
| rms after the fit | 1.11 MeV | |

**P4a holds:** κ_C > 0.02. The κ_C·E_C term is 3.6 times the A > 208 median overbinding.

**P4b holds:** κ_S > 0.05.

**Reading.** Across the isobars of one A, the model's mass parabola is too flat. Both Z-dependent terms are about 11–14 % too soft. Across A, the per-A intercepts, which are the volume and surface part, absorb most of the Coulomb shortfall, and what is left is the +16 to +30 MeV heavy overbinding.

A Coulomb term about 13.5 % too weak matches a Coulomb radius about 12 % too large. Production uses r₀ = λ̄_π = 1.414 fm, while the FCC cell radius is 1.172 fm. This is the A13 one-density question, seen on the production arm.

**Caveat.** At fixed A, both terms are quadratics in Z, so κ_C and κ_S are correlated. The robust statement is that the parabola's curvature is about 12 % too small. How that shortfall splits between Coulomb and symmetry is less certain than the standard errors suggest.

Both κ values are diagnostics. They are not candidate coefficients.

## T5: Coulomb radius arms (Addendum 2), comparison only

Run on the production producer source at this branch (main merged at dbe20d9d36a); `t5_coulomb_arms.py C0..C3`, witnesses `t5-C*.json`. Only r₀ = c·λ̄_π changed. Nothing is wired.

| Arm | c | Binding median (2,548) | Signed ΔB A 57–150 | A 151–208 | A > 208 | Q_α 1051 | Q_β 1009 | κ_C (± se) | κ_S |
|---|---|---|---|---|---|---|---|---|---|
| C0 production | 1 | 0.556 % | +1.9 MeV | +16.2 | +30.1 | 18.4 % | 9.63 % | +0.135 ± 0.003 | 0.112 |
| C1 one-density cell | 0.829 | 6.18 % | −49.0 | −101.4 | −130.6 | 104 % | 48.2 % | −0.051 ± 0.003 | 0.113 |
| C2 q₀² (ruled 2026-12-04) | 1.232 | 6.47 % | +49.9 | +125.5 | +179.4 | 124 % | 48.5 % | +0.390 ± 0.004 | 0.111 |
| C3 (3/2)^(1/3) | 1.145 | 4.48 % | +34.2 | +89.6 | +130.1 | 88 % | 32.9 % | +0.294 ± 0.003 | 0.112 |

Verdicts:
- **P5a holds.** C0 reproduces production (0.5560 %, Q_β 9.6272 %).
- **P5b holds.** Every c ≠ 1 is worse by a factor 8 to 12 (estimates 6.5, 6.7, 4.6 %).
- **P5c holds.** C1 flips A > 208 to −131 MeV; C2 and C3 give +179 and +130 MeV.
- **P5d holds.** κ_C is −0.051, +0.390, +0.294 (predicted −0.06, +0.40, +0.30).
- **P5e holds.** Q_β worsens in every arm. Q_α (reported only) goes from 18 % to 88–124 %; under C2 some WKB benchmark emitters get Q_α < 0, so their half-life is reported as NaN (the WKB benchmark is not scored in T5).

**Reading (as fixed in the addendum).** No single c fixes both the level and the shape. The isobar slope asks for c ≈ 0.88; the overall level asks for c ≈ 1. Neither the one-density cell value nor the ruled q₀² is consistent with production's other terms: with every other term held, both are an order of magnitude worse than c = 1. So production's c = 1 is held in place by compensation from another Z-independent term, and κ_S ≈ 0.11 does not move with c. The next suspects are the symmetry term (both halves) and the Z = 82 shell step. A Coulomb rewire on its own is not a candidate.

## T6: Pb Q_α and the Z = 82 step (Addendum 3)

`t6_pb_shell.py`, witness `t6-pb-shell.json`; inputs copied from the error map (`binding-mass-residuals.csv`, `qalpha-residuals.csv`).

| Set | n | Median dQ | Median dQ′ (slope-corrected) |
|---|---|---|---|
| Pb parents, N = 108–122 | 15 | −3.43 MeV | +0.25 MeV |
| All parents, A ≥ 100 | 1,051 | −0.74 MeV (|·| 0.77) | +2.80 MeV (|·| 2.80) |

Isotonic spike S(N) = dB′(82) − ½[dB′(80) + dB′(84)], MeV:

| N | 104 | 106 | 108 | 110 | 112 | 114 | 116 | 118 | 120 | 122 | 124 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| S | −0.13 | 0.36 | 0.84 | 1.32 | 1.78 | 2.23 | 2.65 | 2.57 | 2.17 | 1.43 | 0.51 |

Verdicts:
- **P6a holds as written.** The Pb median moves 3.7 MeV toward zero. But the same correction moves the median over all 1,051 parents by +3.5 MeV and makes it worse (0.77 → 2.80 MeV). So the isobar slope does not carry over to the Q_α direction (ΔZ = 2, ΔA = 4) as a whole. Measured against the other parents, Pb is still about 3 MeV too low after the correction. The slope does not explain the Pb failure; something specific to Z = 82 does.
- **P6b: inconclusive under the fixed rule.** The median S is 1.43 MeV, just under the 1.5 MeV threshold and above the 1 MeV "not too strong" bound.
- **Post hoc, not preregistered.** S is not flat. It rises from about 0 at N = 104 to 2.6 MeV at N = 116–118 and falls to 0.5 at N = 124. That is the same N window where the Pb Q_α residual is worst (¹⁹⁶⁻²⁰²Pb). The Z = 82 step is too strong by up to about 2.6 MeV in mid-shell N, and about right near N = 104 and N = 126. Because the excess depends on N at fixed Z, the next place to look is the deformation damping exp(−θ²) applied to the Z shell term in Hg and Po against Pb, not the shell amplitude 15·E_td itself.

## T7: shell damping exp(−θ²) (Addendum 4)

`t7_shell_damping.py`, witness `t7-shell-damping.json`. Spike quantities in MeV (Z = 82 minus the mean of Z = 80 and 84, at fixed N):

| N | θ² Hg | θ² Pb | θ² Po | S_sh⁰ undamped | D (damping) | S_def | D_net | T6 spike S |
|---|---|---|---|---|---|---|---|---|
| 104 | — | — | — | 1.95 | 0.13 | −0.44 | −0.32 | −0.13 |
| 108 | 0.54 | 0.068 | 0.37 | 1.95 | 0.68 | −0.46 | 0.22 | 0.84 |
| 112 | 0.47 | 0.027 | 0.29 | 1.95 | 1.42 | −0.44 | 0.98 | 1.78 |
| 116 | 0.36 | 0.004 | 0.19 | 1.95 | 1.87 | −0.36 | 1.51 | 2.65 |
| 118 | 0.29 | 0.001 | 0.14 | 1.95 | 1.81 | −0.30 | 1.51 | 2.57 |
| 120 | 0.21 | 0.000 | 0.09 | 1.95 | 1.52 | −0.22 | 1.30 | 2.17 |
| 124 | 0.035 | 0.000 | 0.011 | 1.95 | 0.31 | −0.04 | 0.27 | 0.51 |

(Every N is in the witness.)

- **P7a holds.** Pearson r(D_net, S) = 0.991 over the 11 values of N.
- **P7b fails narrowly.** The median D_net over N = 112–120 is 1.30 MeV, against a threshold of 1.5.
- **Reading.** The N profile of the excess Z = 82 step is the damping profile. Hg and Po are damped by exp(−θ²) with θ² = 0.2–0.5, while Pb has θ² ≈ 0. The undamped step S_sh⁰ is flat at 1.95 MeV. The deformation back-binding S_def returns only about 0.3–0.45 MeV of what the damping removes.
- **Post hoc, not preregistered.** S ≈ 1.7·D_net across N. So the damping accounts for the shape of the excess and about 60 % of its size. Either θ² in Hg and Po is too large, or the damped shell energy is not returned through db_def. The model does not tell which of the two, and no parameter is chosen here.

## T8: symmetry halves and isobar intercepts (Addendum 5)

`t8_symmetry_intercepts.py`, witness `t8-symmetry-intercepts.json`. 1,671 nuclides in 153 isobar chains, the same as T4.

| Regressor | κ | se |
|---|---|---|
| E_C | +0.139 | 0.003 |
| E_D2 (derived D² half) | −0.213 | 0.049 |
| E_D4 (Reading D(D+4) half) | +0.422 | 0.047 |

Splitting the halves lowers the rms from 1.109 to 1.094 MeV.

| A band | Median isobar intercept α_A |
|---|---|
| 100–150 | −48 MeV |
| 151–208 | −76 MeV |
| > 208 | −103 MeV |

α_A falls steadily, from −37 at A = 100 to −118 at A = 254.

- **P8a fails as written.** κ₄ = 0.42 ± 0.05 meets its bar, but κ₂ = −0.21 ± 0.05 is not near zero. The two halves differ only by the linear term 4D, so the fit is saying something narrower. The D² part is about 20 % too strong, and the part linear in D is too weak. Only the Reading half carries a linear term, so the defect sits in the Reading half's shape, not just its size.
- **P8b holds.** κ_C = 0.139.
- **P8c holds.** α_A is negative, grows in magnitude with A, and its median is −103 MeV at A > 208.
- **Caution on P8c.** α_A is close to algebra once κ_C is fixed: α_A ≈ mean dB − κ_C·mean E_C − κ_S·mean E_sym. It means "the volume and surface part underbinds by about 100 MeV" only if the whole within-isobar Z-slope really belongs to Coulomb. Within an isobar, near the valley, E_C and a term linear in D are nearly collinear, so part of κ_C may belong to a missing linear-in-D (Wigner-like) term. With binding data alone, the probe cannot separate a weak Coulomb plus a deep bulk underbinding from a missing linear-D term plus a smaller bulk error.

## Where this leaves the heavy overbinding

- The +30 MeV at A > 208 is a small net of larger errors. The within-isobar Z-slope is about 14 % too weak. That slope is carried by the Coulomb term or by a missing term linear in D, which this data cannot tell apart. The Z-independent part compensates it.
- The Coulomb radius cannot fix it: T5 shows every c ≠ 1 is worse, including the ruled q₀².
- The volume and surface extrapolation is not the cause: T1–T3 shift A > 208 by only −2.5 MeV.
- The Pb Q_α failure is the Z = 82 step. Its N-profile is exactly the exp(−θ²) damping of Hg and Po (T7, r = 0.99), which explains about 60 % of the excess.

## T9: Coulomb slope or a term linear in D? (Addendum 6)

`t9_linear_d.py`, witness `t9-linear-d.json`. 1,671 nuclides, 153 isobars.

| Model | rms (MeV) | κ_C | κ_S | κ_L (MeV) |
|---|---|---|---|---|
| M1 {E_C, E_sym} | 1.109 | 0.135 ± 0.003 | 0.112 ± 0.003 | — |
| M2 {E_C, E_sym, D/A} | 1.092 | 0.139 ± 0.003 | 0.104 ± 0.003 | +11.9 ± 1.7 |
| M3 {E_sym, D/A}, no Coulomb | 1.708 (+54 %) | — | −0.034 | −2.2 ± 2.6 |

In M2 the correlation between κ_C and κ_L is 0.18, so the two are well separated.

- **P9b holds; P9a fails.** The within-isobar Z-slope has the Coulomb shape. κ_C stays at 0.139 when a linear term is allowed. Dropping Coulomb rescaling makes the fit 54 % worse. A term linear in D cannot stand in for it.
- **A small linear term is there as well.** κ_L = +11.9 ± 1.7 MeV: the model lacks a binding-reducing term of about 12·|N − Z|/A MeV. That has the sign of the Wigner term a_W|N − Z|/A and is smaller than the literature's a_W. It improves the rms by only 1.6 %, and it does not touch the Coulomb slope.
- **Post hoc, not preregistered.** With the Coulomb attribution, the isobar intercepts of T8 are close to a volume term: α_A/A is −0.38, −0.41, −0.42, −0.42, −0.45 MeV over A = 100–130, 131–160, 161–190, 191–220 and 221–260. That is α_A ≈ −0.43·A, with rms 4.3 MeV, or −0.69·A + 1.53·A^(2/3) with rms 2.0 MeV.

## Where this leaves the heavy overbinding (updated after T9)

The data now support one picture, and every part of it is diagnostic.
1. **Coulomb.** The model's Coulomb energy has the right Z-shape but is about 14 % too weak in strength. Changing only the radius cannot fix this, because it also moves the A-dependence (T5).
2. **Bulk.** The Z-independent part underbinds by about 0.43 MeV per nucleon, nearly uniformly in A. That is roughly 3 % of a_vol.
3. **Net.** 1 and 2 nearly cancel. The +30 MeV at A > 208 is what is left over.
4. **Smaller effects.** A Wigner-like term of about 12·|N − Z|/A is missing, and the Z = 82 shell step is too strong through the exp(−θ²) damping (T7).

None of these is a production candidate without an owner card. Items 1 and 2 are statements about the model's FCC volume energy and Coulomb normalisation, and they need derivations, not fits.

## T10: bulk gap at c_fcc and the vertex classes (Addendum 7)

`t10_bulk_vertex.py`, witness `t10-bulk-vertex.json`. One producer run with r₀ = c_fcc·λ̄_π, as a comparison only.

**Gap.** Under c_fcc, the fit over 2,150 measured bulk nuclides (A ≥ 57) gives dB = g_v·A + g_s·A^(2/3), with:
- g_v = −0.987 ± 0.011 MeV;
- g_s = +2.47 ± 0.06 MeV;
- rms 8.1 MeV.

**Vertex classes.** Bulk per-nucleon contribution v_k to a_vol = 14.76 MeV. The contributions add up exactly (sum/full = 1.000 at all 8 shells), so the energy is linear in the weights.

| b_pair | b_like | w_face | w_tet | w_hinge | oct caps |
|---|---|---|---|---|---|
| 4.489 | 1.769 | 5.326 | 1.577 | 0.484 | 1.115 |

- **P10a fails.** |g_v| = 0.99, outside 0.3–0.7. The first-order estimate missed it because the two-term gap also moves the surface: the model needs about 6.7 % more volume binding **and** about 15 % more surface cost (g_s/a_surf).
- **P10b fails.** None of the 12 candidates is within 2·se = 0.021 MeV of 0.987. The nearest are b_like/2 = 0.884 and the oct caps = 1.115, both about 10 se away. No vertex class counted once too few, or off by a factor ½, explains the gap.
- **Reading.** At c_fcc the bulk needs a change in volume and surface together, not one missing vertex class. A uniform rescaling of the whole FCC cell energy does not fit either: that would need g_s/a_surf = −g_v/a_vol, but the observed ratio is 2.3×. So relaxing c = q₀² to c_fcc is not, on present evidence, offset by a single structural correction to the cell energy. The 12-candidate list is exhausted without a lead.

## T11: the [3,2,1] shape (Addendum 8)

`t11_321_shape.py`, witness `t11-321-shape.json`.

| Model | rms (MeV) | κ_C | Linear term(s) |
|---|---|---|---|
| M2 {E_C, E_sym, D/A} | 1.0918 | 0.139 ± 0.003 | κ_L = 11.9 ± 1.7 |
| M2′ {E_C, E_sym, D(A−1)} | 1.1092 | 0.140 ± 0.006 | κ_L′ = 0.00025 ± 0.00027 (not significant) |
| M4 {E_C, E_sym, D/A, D(A−1)} | 0.775 | 0.72 ± 0.02 | κ_L = 172 ± 4, κ_L′ = 0.026 ± 0.001 |

- **P11a holds.** The [3,2,1] shape D(A − 1) is no better than no linear term at all: rms 1.1092 against M1's 1.1091. D/A is better (1.0918).
- **P11b holds.** κ_C = 0.140 with the [3,2,1] shape included.
- **P11c holds as written, but M4 is degenerate.** In M4 the correlations are C~L′ 0.99, C~L 0.96 and L~L′ 0.96. So κ_C = 0.72 and κ_L = 172 MeV are not physical. The lower rms (0.775) comes from four collinear regressors that make an A-dependent Z-slope flexible, not from any term. It is not evidence for either shape.
- **Reading.** The model's own [3,2,1] channel, with shape (Z − N)(A − 1), is not the missing linear term. It also has zero Markov weight under convention D. The about 12·|N − Z|/A term remains unaccounted for in the corpus; the literature reads it as isovector np pairing (Neergård; Bentley–Frauendorf).

## T12: bracketing the shell damping (Addendum 9)

`t12_damping_bracket.py D0|D1|D2` (raw dumps `t12-D*-raw.json`), scored by `t12_score.py` into `t12-damping-bracket.json`.

| Arm | Binding median | Q_α 1051 | Q_β 1009 | Pb Q_α (N 108–122) | Z = 82 spike S | Rare earths ΔB | Actinides ΔB |
|---|---|---|---|---|---|---|---|
| D0 exp(−θ²), production | 0.556 % | 18.44 % | 9.63 % | −3.43 MeV | 1.43 | +7.6 | +30.1 |
| D1 exp(−θ²/2) | 0.528 % | 19.37 % | 9.94 % | −2.52 | 0.95 | +6.1 | +28.1 |
| D2 undamped | 0.511 % | 20.28 % | 10.52 % | −1.25 | 0.35 | +3.8 | +25.6 |

- **P12a holds.** D2 brings S to 0.35 MeV and Pb Q_α to −1.25 MeV.
- **P12b fails, and the direction is reversed.** Undamping makes rare earths (−3.8 MeV) and actinides (−4.5 MeV) *less* overbound, and the binding median improves (0.556 → 0.511 %). The reason is that the production shell table is negative at mid-shell (amp·(1 − 6f(1 − f)) = −amp/2 at f = ½). In deformed mid-shell nuclei the damping was suppressing an anti-binding term, not a binding one.
- **P12c holds.** D1 lies between D0 and D2 on every column.
- **Reading.** The damping exponent is pulled two ways:
  - Absolute binding, the Pb Q_α and the Z = 82 spike all want less damping.
  - The decay medians want more: Q_α worsens from 18.4 to 20.3 %, and Q_β from 9.6 to 10.5 %.

  No single exponent satisfies both, so a deformed-shape shell energy (Strutinsky at the deformed spectrum) remains the derivation to build. A tuned exponent would be a fit, and none is selected.

## T14: U_q(3) ⊃ SO_q(3) q-oscillator shells (Addendum 11)

`t14_q_oscillator.py`, witness `t14-q-oscillator.json`. Model-internal; no measured value enters.

| q | 10 largest gaps (particle number) | Nuclear magic hits | δB ²⁰⁸Pb | δB ¹³²Sn |
|---|---|---|---|---|
| q₀ (primary) | 2, 58, 34, 8, 132, 106, 90, 18, 154, 178 | 2, 8 | −4.3 MeV | −9.2 MeV |
| q₀^(1/2) (secondary, not selected) | 2, 8, 20, 92, 164, 50, 58, 114, 28, 138 | 2, 8, 20, 28, 50 | +0.02 MeV | +6.6 MeV |

- **P14a fails at q₀.** Only 2 of 7 nuclear magic numbers appear. The q₀ gaps at 58, 34, 132, 106, 90 and 18 are the **metal-cluster** pattern, which is what the q-oscillator was built to describe. At q₀^(1/2), 5 of 7 appear, but 82 and 126 do not.
- **P14b fails.** δB(²⁰⁸Pb) = −4.3 MeV at q₀, with the wrong sign and outside 8–16 MeV.
- **Reading.** Without a spin–orbit term much stronger than the corpus C = −(q₀ − 1) ≈ −0.11ħω, a u_q(3) oscillator gives cluster magic numbers, not nuclear ones. This agrees with the literature: the cluster fits omit spin–orbit, and the nuclear paper adds its own.
- **Staging.** Per the addendum, no arm_4 comparison arm is built. Whether a q-deformed spin–orbit term, in the so_q(3) Casimir, could supply the missing strength is open. The nuclear formula of Raychev et al. (1998) would be needed first.

## T15: Hahn–Exton q-Bessel well (Addendum 12 and its erratum)

`t15_q_bessel_well.py`, witness `t15-q-bessel-well.json`. The first run, with no argument scale, is kept as `t15-first-run-invalid-scale.json` and is not a test. The scale is kR = 2x/(1 − p), from the classical limit.

| Base p | 10 largest gaps (particle number) | Nuclear magic hits |
|---|---|---|
| q₀^(−2) = 0.812 (primary) | 2, 44, 26, 8, 94, 150, 18, 14, 64, 110 | 2, 8 |
| q₀^(−1) = 0.901 (secondary, not selected) | 104, 70, 2, 8, 18, 142, 148, 28, 34, 180 | 2, 8, 28 |

- **P15a fails.** The q-Bessel zeros, with the corpus spin–orbit, do not produce 20, 50, 82 or 126 at either base.
- Per the staging, no Strutinsky δB and no arm_4 arm are built.
- **Reading for T14 and T15 together.** Neither q-native spectrum gives nuclear shells at q₀ with the corpus spin–orbit C = −(q₀ − 1). Both give cluster-like or scrambled gaps. The binding constraint in both is spin–orbit strength: nuclear magic numbers past 20 need the high-j intruder pushed down by about 1ħω, while C ≈ −0.11ħω does about a fifth of that. A q-native shell model would first need a derived spin–orbit term (for example from the so_q(3) Casimir or the Raychev et al. nuclear form). The q-structure of the central potential is not what is missing.

## T13: the deformed folded-Yukawa shell energy at arm_4's shape (Addendum 10)

`t13_pass1_betas.py` → `t13-betas.json`. `t13_de_table.py` (4 chunks) → `t13-dE-*.json`. `t13_arms.py D0|R|F` → `t13-*-raw.json`. Scored by `t13_score.py` into `t13-deformed-well.json`. All 2,477 nuclides had a table entry, with no fallback. The ratio arm used R = 1 for 301 nuclides where |δE(0)| < 0.5 MeV.

| Arm | Binding median | Q_α 1051 | Q_β 1009 | Pb Q_α (N 108–122) | Z = 82 spike S | Rare earths ΔB | Actinides ΔB |
|---|---|---|---|---|---|---|---|
| D0, production exp(−θ²) | 0.556 % | 18.44 % | 9.63 % | −3.43 MeV | +1.43 | +7.6 | +30.1 |
| R, ratio δE(β)/δE(0) | 0.734 % | 21.34 % | 10.46 % | +0.52 | −0.37 | +10.3 | +34.5 |
| F, full −δE(β) | 0.775 % | 20.60 % | 13.07 % | +0.13 | −1.75 | +10.3 | +34.9 |

- **P13a holds.** R brings Pb Q_α to +0.52 MeV and S to −0.37 MeV, overshooting slightly.
- **P13b fails.** Under R, Q_α worsens to 21.3 % (bar 18.94 %) and Q_β to 10.5 % (bar 10.13 %).
- **P13c holds.** F's binding median is worse than D0's (0.775 %).
- **Reading.** The deformed-well shell energy does fix the Pb problem: Pb, nearly spherical, keeps its shell energy, while Hg and Po get the well's deformed value. But at arm_4's deformations it makes rare earths and actinides 3–5 MeV *more* overbound, and the decay medians get worse. So the fault is not only in the damping function. The deformations it is applied at are also suspect. arm_4's β₂ comes from the FCC polarisation profile, while the well selects its own β* (rare-earth median 0.35 in D18). Plan step 2 (arm_4's β₂ against the well's β*) is now the deciding test: if the two disagree in the rare earths, the deformation source is the next fault to fix.

## T16: arm_4's deformation against the well's own (Addendum 13)

`t16_beta_star.py` → `t16-beta-star.json`. `t13_arms.py Rs|Fs` (shell term at β*) → `t16_score.py` → `t16-at-beta-star.json`.

| Group | n | Median β₂ (arm_4, FCC polarisation) | Median β* (well, zero stiffness) |
|---|---|---|---|
| Magic-adjacent | 58 | 0.006 | 0.05 |
| Rare earths | 128 | 0.256 | 0.35 |
| Actinides | 66 | 0.202 | 0.25 |
| Hg, N 108–122 | 15 | 0.169 | 0.15 |
| Pb, N 108–122 | 15 | 0.022 | 0.10 |
| Po, N 108–122 | 15 | 0.127 | 0.15 |

Over 2,150 bulk nuclides, Spearman ρ(β₂, β*) = 0.53. 12 % of β* values sit at the grid edge, 0.55.

| Arm | Binding median | Q_α | Q_β | Pb Q_α | S | Rare earths ΔB | Actinides ΔB |
|---|---|---|---|---|---|---|---|
| D0 | 0.556 % | 18.4 % | 9.63 % | −3.43 | +1.43 | +7.6 | +30.1 |
| R* | 0.826 % | 22.2 % | 11.95 % | +0.70 | −2.87 | +12.2 | +35.4 |
| F* | 0.865 % | 24.8 % | 13.04 % | −0.66 | −0.62 | +11.8 | +35.4 |

- **P16a holds.** In the rare earths, β* − β₂ = 0.094.
- **P16b holds.** ρ = 0.53.
- **P16c holds.** F* rare earths are at +11.8 MeV, compared with +10.3 under F.
- **P16d holds.** R* Pb Q_α is +0.70 MeV.
- **Reading.** The two deformation sources disagree materially. Using the shell's own zero-stiffness preference makes everything worse, because β* maximises the shell binding with nothing to oppose it. A consistent deformed-shell treatment therefore needs a **stiffness**: a macroscopic deformation energy minimised together with δE(β) (Brack et al. 1972). The corpus has no derived surface or Coulomb stiffness (`DeformedShellQuadrupole.lean` §1; `bw-mass-decomposition-dictionary`). That missing derivation, not the damping function or the well, is what blocks the deformed-shell route.

## T17: q-deformed spin–orbit (Addendum 14), and the corrected T14/T15 reading

`t17_q_spin_orbit.py`, witness `t17-q-spin-orbit.json`. κ = (q₀ − 1)/2 = 0.0550.

| Spectrum | 10 largest gaps | Magic hits |
|---|---|---|
| Raychev eq. 48 at q₀ | 2, 106, 8, 58, 34, 154, 132, 178, 90, 18 | 2, 8 |
| Control: oscillator + C·ℓ·s, no q-terms | 2, 8, 20, 40, 70, 112, 168, 6, 144, 94 | 2, 8, 20 |

- **P17a holds.** At q₀ the q-deformed spin–orbit does not repair the cluster-like ordering.
- **P17b fails.** The control gives only 2, 8 and 20; the others are oscillator closures 40, 70, 112, 168. Spin–orbit alone at the corpus strength does not make 28 and above in an oscillator. It needs an l² flattening as well, as in Nilsson's μ term or a realistic well.
- **Corrected joint reading for T14, T15 and T17.** This replaces the earlier "five times too weak" line, which was wrong.
  - The corpus C is 70–85 % of the Nilsson spin–orbit strength.
  - In the folded-Yukawa well, C already produces 28, 50, 82 and 126.
  - What fails in the q-native spectra is the size of the q-induced l(l + 1) term at q₀: τ = 0.104, about 5× the τ ≈ 0.022 that Raychev et al. matched near ²⁰⁸Pb. In the q-Bessel well, the cause is instead the geometric spacing of the Hahn–Exton zeros.
  - So a q-native shell model at q₀ fails on its central potential, not on spin–orbit. No other τ is tried here, because that would be a fit.
