# Audit Report: Eightfold Way `K0–K4` Colour-Action Classification, Level-`3` Ocneanu Channel, and Strong-CP Framing Dichotomy (`qou-ni4b`, `qou-pa2f`, `qou-lxh5`, `tqcp`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-su3-k0k4-level3-thetaqcd-2026-12-16`
- **Tracking Issue:** `#15263`
- **Beans Addressed:**
  - `qou-ni4b` (*GAP: `SU(3)` colour action on the QOU three-strand Hecke state space (`K0–K4` classification)*)
  - `qou-pa2f` (*Assess: is the QCD claim `SU(3)` gauge theory or a `3`-label colour index*)
  - `qou-lxh5` (*Build the level-`3` (`SU(3)`) channel and test it against a colour observable*)
  - `tqcp` (*GAP: `\theta_{\mathrm{QCD}}` framing route — `< 10^{-10}` smallness residual + `ColorSectorCPEven` instance*)
- **Lean 4 Stage-`T2` Formalisation:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 Module`, `0 Classical`, `0 [Field]`, `0 ℝ/ℂ`, `0` empirical literals, `0` instances)
- **85-dps Witness & Producer:**
  - `computations/eightfold_way/eightfold_su3_k0k4_level3_thetaqcd_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`)
  - `computations/eightfold_way/eightfold-su3-k0k4-level3-thetaqcd.witness.json` (`5/5` assertions passed, `allPassed: true`, `fitted_parameters = 0`)

---

## 1. Executive Summary

This tranche delivers division-free Stage-`T2` commutative-ring and strict-ordered-ring theorems (`Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean`) paired with 85-dps proton-pinned measurements (`eightfold-su3-k0k4-level3-thetaqcd.witness.json`) at our local ambient patch benchmark $q_0 = 1.10997858275138080759\dots$ (where $q(x) > 1$ varies locally across spacetime patches), resolving the exact algebraic boundary across four Wave-11C Eightfold Way (`qou-8lxd`) derivation-gap beans under `NO FITTING, EXCEPT CAL-1/2/3`:

1. **`qou-ni4b` & `qou-pa2f` (`H_3(q)` Derived-Commutant Bound & `4 × 4` Reduction of the `216`-Dimensional `K4` Yang–Baxter No-Go Theorem):**
   - `h3_wedderburn_and_derived_commutant_bound` proves that the three Specht blocks $(3), (2,1), (1,1,1)$ of $H_3(q)$ have Wedderburn dimension sum $1^2 + 2^2 + 1^2 = 6$, maximum irreducible dimension $2 < 3$, and derived regular-commutant Lie dimension $(1^2 - 1) + (2^2 - 1) + (1^2 - 1) = 3 < 8 = \dim \mathfrak{su}(3)$. Thus $H_3(q)$'s bare regular commutant cannot carry an injective $\mathfrak{su}(3)_c$ Lie action without tensoring an auxiliary colour factor.
   - `k0_fixed_label_preserves_flavour_braid_no_colour_transport` formalises `K0` ($1_c \otimes \check{R}_f$, a fixed-position $3$-label colour index): summing symmetric and antisymmetric colour projectors with identical flavour weights reduces to $(p + p^{-1}) 1_c \otimes \check{R}_f$, whose antisymmetric singlet $\Lambda^3(R^3)$ restricts identically to the nucleon level-$2$ braiding $\check{R}_f$ ($z_D = q^3/(q^2 + 1)$) while carrying zero strand-transported colour holonomy ($1_c \neq s_c - a_c$ even at $p = q = 1$).
   - `k4YangBaxterDefect_entries_exact` and `k4_transported_4x4_yang_baxter_iff_p2_q2_eq_one` compress the $216$-dimensional Gröbner Yang–Baxter elimination of `K4` ($s_c \otimes X + a_c \otimes Y$, transported colour$\otimes$flavour crossing) into a self-contained $4 \times 4$ (`End4 R`) proof on the $(2,1)_c(p) \otimes (2,1)_f(q)$ tensor block. For cleared generators $S_i = (R_c^{(i)} + p^{-1}) \otimes R_f^{(i)} + (p - R_c^{(i)}) \otimes (-R_f^{(i)-1})$, entries $(0,2)$ and $(1,2)$ of $D := S_0 S_1 S_0 - S_1 S_0 S_1$ satisfy the exact Laurent identities
     $$D_{0,2} = (q - q^{-1})^2 (q + q^{-1})(p^2 + 1 + p^{-2}), \qquad D_{1,2} = 2\bigl((p - p^{-1})^2 - (q - q^{-1})^2\bigr),$$
     forcing $S_0 S_1 S_0 = S_1 S_0 S_1 \iff p^2 = 1 \land q^2 = 1$ over any strict ordered commutative ring with $p > 0, q > 0$. `FrameworkNativeSu3ColourActionPremise` is isolated as an honest zero-instance carrier (`selected = "none"`).

2. **`qou-lxh5` (Forced Zero-Freedom Level-`3` `U_q(\mathfrak{sl}_3)` Ocneanu Channel `z_3` vs Level-`2` `z_D`):**
   - `level3_z3_vs_level2_zD_exact_and_ordered` proves that the zero-freedom level-$3$ Ocneanu parameter $z_3 = q^3 / [3]_q = q^5 / (q^4 + q^2 + 1)$ and level-$2$ parameter $z_D = q^2 / [2]_q = q^3 / (q^2 + 1)$ satisfy the exact cleared difference
     $$(q^2 + 1)(q^4 + q^2 + 1)(z_D - z_3) = q^3 \qquad \bigl([2]_q [3]_q (z_D - z_3) = 1\bigr),$$
     certifying $0 < z_3 < z_D$ at every local patch value $q(x) > 1$.
   - `level3_ocneanu_z3_and_borromean_trace_exact` proves the single-crossing moment $s_{(3)}^{(3)} q + s_{(2,1)}^{(3)}(q - q^{-1}) + s_{(1,1,1)}^{(3)}(-q^{-1}) = q^3 [3]_q^2$ ($\mathrm{tr}_M^{(3)}(\sigma_0) = z_3$), the retention of the three-row colour-singlet block ($y_{(1,1,1)}^{(3)}(q_0) = 0.03546433408397676056\dots > 0$, whereas level-$2$ projects $y_{(1,1,1)}^{(2)} = 0$), and the fourth-order Brunnian Borromean identity
     $$[3]_q^3 \bigl(1 - \mathrm{tr}_M^{(3)}(\beta_{\mathrm{Bor}})\bigr) = (q - q^{-1})^4 [2]_q [3]_q [4]_q,$$
     showing that the level-$2$ minus level-$3$ Borromean Markov trace shift enters strictly at order $(q - q^{-1})^4$ ($\Delta \mathrm{tr}_M(\beta_{\mathrm{Bor}}) = 2.66200230170288990042 \times 10^{-4}$ at $q_0$, `selected = "none"`).

3. **`tqcp` (Strong-CP Framing Asymmetry vs Balanced `3 × 3` Singlet & Anti-Laundering):**
   - `single_t29_bar_asymmetric_vs_balanced_3x3_singlet_cp_even` proves without supplying any fiat `ColorSectorCPEven` instance or laundered $\theta = 0$ claim that: (i) a single chiral $T(2,9)$ gluon tube has writhe $+9 \neq 0$ and strictly bar-asymmetric framing $q^{-9} < 1 < q^9$ ($q_0^9 = 2.55759274694359848259\dots \neq 0.39099266339218023264\dots = q_0^{-9}$), while under $H_3$ ribbon singlet normalisation $\nu = q^6$ decuplet $(3) \mapsto q^{12} > 1$ and octet $(2,1) \mapsto q^6 > 1$ break bar-symmetry and only singlet $(1^3) \mapsto q^6 q^{-6} = 1$ is unit; (ii) every `BalancedThreeByThreeTubeConfig` pairing $(w_1, w_2, w_3)$ against $(-w_1, -w_2, -w_3)$ (such as $3\cdot(+3) + 3\cdot(-3) = 0$) cancels summed writhe to $0$ and yields bar-even framing $q^0 = 1$; and (iii) pure-phase bar-symmetry ($\Theta \bar{\Theta} = 1 \land \bar{\Theta} = \Theta$) restricts $\Theta$ only to the discrete pair $(\Theta - 1)(\Theta + 1) = 0$ ($\theta \in \{0, \pi\}$), leaving both `ColorSectorCPEvenPremise` and `StrongCpSmallnessResidualPremise` ($|\bar{\theta}_{\mathrm{QCD}}| = |\theta_{\mathrm{framing}} + \arg\det M_q| < 10^{-10}$) as explicit zero-instance `class` carriers (`selected = "none"`).

---

## 2. Exact Stage-`T2` Identities & 85-dps Witness Measurements

### 2.1 `qou-ni4b` & `qou-pa2f`: `K0–K4` Classification & `4 × 4` Yang–Baxter Obstruction at Benchmark $q_0$

| Quantity / Test Arm | Algebraic Stage-`T2` Expression | 85-dps Value at Local Patch Benchmark $q_0$ (First 30 Digits Shown; Full 85 Digits in Witness) | Status |
|---|---|---|---|
| $H_3(q)$ Wedderburn dimension | $1^2 + 2^2 + 1^2$ | `6` | Proved (`decide`) |
| $H_3(q)$ derived regular-commutant $\dim_{\mathrm{Lie}}$ | $(1^2 - 1) + (2^2 - 1) + (1^2 - 1)$ | `3` ($< 8 = \dim \mathfrak{su}(3)$) | Proved (`decide`) |
| `K0` fixed-strand colour sum $(s_c + a_c) \otimes \check{R}_f$ | $(p + p^{-1}) 1_c \otimes \check{R}_f$ | Preserves $\check{R}_f$ (`z_D`), $0$ colour transport ($1_c \neq P_c$) | Proved (`ring` + `decide`) |
| `K4` cleared $D_{0,2}(p=1, q=q_0)$ | $(q_0 - q_0^{-1})^2 (q_0 + q_0^{-1}) \cdot 3$ | `0.263666033381089686766754498738` | Non-zero ($\neq 0$) |
| `K4` uncleared $\tfrac{1}{8} D_{0,2}(p=1, q=q_0)$ | $\tfrac{3}{8}(q_0 - q_0^{-1})^2 (q_0 + q_0^{-1})$ | `0.0329582541726362108458443123422` (matches `qcd_colour_action/RESULT.md` line 39) | Non-zero ($\neq 0$) |
| `K4` cleared $D_{1,2}(p=1, q=q_0)$ | $-2(q_0 - q_0^{-1})^2$ | `-0.0874124170650439788040386713548` | Non-zero ($\neq 0$) |
| `K4` cleared $D_{0,2}(p=q_0, q=q_0)$ | $(q_0 - q_0^{-1})^2 (q_0 + q_0^{-1})(q_0^2 + 1 + q_0^{-2})$ | `0.267507314260388623350194411462` | Non-zero ($\neq 0$) |
| `K4` cleared $D_{0,2}(p=3/2, q=q_0)$ | $(q_0 - q_0^{-1})^2 (q_0 + q_0^{-1})(9/4 + 1 + 4/9)$ | `0.324699837404490077222021743816` | Non-zero ($\neq 0$) |
| `K4` cleared $D_{1,2}(p=3/2, q=q_0)$ | $2\bigl((5/6)^2 - (q_0 - q_0^{-1})^2\bigr)$ | `1.30147647182384491008485021753` | Non-zero ($\neq 0$) |
| `K4` classical corners $(p, q) \in \{\pm 1\}^2$ | $\max_{i,j} |(S_0 S_1 S_0 - S_1 S_0 S_1)_{i,j}|$ | `0.0` (exact across all $16 \times 4$ entries) | Proved (`iff`) |

### 2.2 `qou-lxh5`: Forced Level-`3` `U_q(\mathfrak{sl}_3)` Ocneanu Channel vs Level-`2` `z_D` at Benchmark $q_0$

| Observable | Level-`2` (`N = 2`, `z_D = q^3/(q^2+1)`) | Forced Level-`3` (`N = 3`, `z_3 = q^5/(q^4+q^2+1)`) | Exact Algebraic Relation / Difference |
|---|---|---|---|
| Ocneanu Markov parameter $z_N(q_0)$ | `0.612688037146465251595829863946` | `0.449304809090207860555151201609` | $z_D - z_3 = \frac{1}{[2]_{q_0}[3]_{q_0}} = 0.163383228056257391040678662337 > 0$ |
| Symmetric weight $y_{(3)}^{(N)}(q_0)$ | `0.556982370541167580982297434793` | `0.378370691342330393967268506215` | $s_{(3)}^{(3)} = (q^2 + q^{-2})[5]_q$ |
| Mixed weight $y_{(2,1)}^{(N)}(q_0)$ (`dim = 2`) | `0.221508814729416209508851282604` | `0.293082487286846422735567697023` | $s_{(2,1)}^{(3)} = [2]_q [4]_q$ |
| Antisymmetric 3-row weight $y_{(1,1,1)}^{(N)}(q_0)$ | `0` (projected out by $N=2$ two-row limit) | `0.0354643340839767605615960997385` ($> 0$) | $s_{(1,1,1)}^{(3)} = 1$, $y_{(1,1,1)}^{(3)} = [3]_q^{-3}$ |
| Borromean trace $\mathrm{tr}_M^{(N)}(\beta_{\mathrm{Bor}})$ | `0.998562163836787265951213135147` | `0.998295963606616976961171491621` | $\Delta = 2.66200230170288990042 \times 10^{-4} = O((q_0 - q_0^{-1})^4)$ |
| Diagnostic muon-pinned $m_p/m_e$ ratio $R_N(q_{\mu})$ | `1836.15222566141989846348076812` ($|\Delta_{\mathrm{CODATA}}| = 0.0004478$) | `1835.65953848963141277563242438` ($|\Delta_{\mathrm{CODATA}}| = 0.493135$) | Diagnostic only (`selected = "none"`, zero channel fitting) |

### 2.3 `tqcp`: Strong-CP Framing Asymmetry vs Balanced `3 × 3` Singlet at Benchmark $q_0$

| Configuration / Sector | Writhe / Ribbon Shift | 85-dps Phase Factor at Benchmark $q_0$ (First 30 Digits) | Bar-Symmetry Verdict |
|---|---|---|---|
| Single chiral $T(2,9)$ gluon tube | $w = +9 \neq 0$ | $q_0^9 = 2.55759274694359848259100250398$ vs $q_0^{-9} = 0.390992663392180232637758708559$ | Strictly bar-asymmetric ($\Delta = 2.16660008355141824995324379542$) |
| $H_3$ ribbon-normalised decuplet $(3)$ ($\nu = q^6$) | $q^6 \cdot q^{+6} = q^{12}$ | `3.49764065925625734960740499941` | Strictly bar-asymmetric ($q_0^{12} > 1$) |
| $H_3$ ribbon-normalised octet $(2,1)$ ($\nu = q^6$) | $q^6 \cdot q^{0} = q^{6}$ | `1.87019802674910801799933088390` | Strictly bar-asymmetric ($q_0^{6} > 1$) |
| $H_3$ ribbon-normalised singlet $(1^3)$ ($\nu = q^6$) | $q^6 \cdot q^{-6} = 1$ | `1.00000000000000000000000000000` | Unit on $(1^3)$ subspace (requires `qou-ni4b` physical singlet projection) |
| Balanced `3 × 3` tube/anti-tube configuration | $\sum w_i + \sum (-w_i) = 0$ | `1.00000000000000000000000000000` | Bar-even ($q^0 = 1$); discrete parity only ($\theta \in \{0, \pi\}$), `|\bar{\theta}_{\mathrm{QCD}}| < 10^{-10}` open |

---

## 3. Literature Checked

1. **M. Jimbo (1986),** *"A $q$-analogue of $U(\mathfrak{gl}(N+1))$, Hecke algebra, and the Yang–Baxter equation,"* Lett. Math. Phys. **11**, 247–252 — Schur–Weyl duality between $U_q(\mathfrak{sl}_N)$ on $V_N^{\otimes n}$ and $H_n(q)$, fixing the level-$3$ weights $y_\lambda^{(3)} = s_\lambda(q^2, 1, q^{-2})/[3]_q^3$ and Ocneanu parameter $z_3 = q^3/[3]_q$ used in Section 2.
2. **V. F. R. Jones (1987),** *"Hecke algebra representations of braid groups and link polynomials,"* Ann. of Math. **126**, 335–388 — Ocneanu trace normalisation on $H_n$ and two-variable HOMFLYPT specialization across levels $N = 2$ ($z_D$) and $N = 3$ ($z_3$).
3. **R. Dipper and G. James (1987),** *"Blocks and idempotents of Hecke algebras of general linear groups,"* Proc. London Math. Soc. (3) **54**, 57–82 — explicit $2 \times 2$ Specht matrices on the $(2,1)$ block of $H_3(q)$ underlying `stdGen0`/`stdGen1` in Section 1.
4. **H. Wenzl (1988),** *"Hecke algebras of type $A_n$ and subfactors,"* Invent. Math. **92**, 349–383 — Young-diagram $N$-row admissibility ($y_{(1,1,1)}^{(2)} = 0$ vs $y_{(1,1,1)}^{(3)} = [3]_q^{-3} > 0$).
5. **N. Reshetikhin and V. G. Turaev (1990),** *"Ribbon graphs and their invariants derived from quantum groups,"* Commun. Math. Phys. **127**, 1–26 — central ribbon framing twist eigenvalues on irreducible quantum-group modules used in Section 3.
6. **D. Kazhdan and H. Wenzl (1993),** *"Reconstructing monoidal categories,"* Adv. Soviet Math. **16**, 111–136 — rigidity of $A_{N-1}$ braided tensor categories, explaining why non-trivial mixed colour$\otimes$flavour crossings $s_c \otimes X + a_c \otimes Y$ cannot satisfy the Yang–Baxter equation away from $p^2 = q^2 = 1$.

---

## 4. Framed Owner Decisions

Two governance decisions are surfaced by these Stage-`T2` results across beans `qou-ni4b`/`qou-pa2f`, `qou-lxh5`, and `tqcp`. Nothing in `ACCURACY.md` or manuscript prose is altered in this branch (`selected = "none"` throughout).

### Decision A — How the manuscript should classify the three-strand colour degree of freedom (`qou-ni4b`, `qou-pa2f`, `qou-lxh5`)

A decision is needed on whether the manuscript should state the current three-strand colour degree of freedom as a **fixed-position $3$-label colour index (`K0`: $1_c \otimes \check{R}_f$) keeping level-$2$ $z_D$ on the antisymmetric singlet**, or **pursue a beyond-Hecke dynamical colour extension / level-$3$ $z_3$ channel migration**. This requires the author because it chooses the model's physical scope claim for Quantum Chromodynamics (`SU(3)_c` gauge transport vs discrete $3$-label antisymmetrisation).

- **Option A1 (Recommended — Judgement): Classify the current three-strand sector honestly as fixed-position `K0` ($1_c \otimes \check{R}_f$) with explicit `FrameworkNativeSu3ColourActionPremise` gap (`selected = "none"`).**
  - **What it means:** State in the Eightfold Way / Standard Model completeness prose that $H_3(q)$'s derived regular commutant has Lie dimension $3 < 8$, that transported `K4` colour$\otimes$flavour crossings fail Yang–Baxter for all $q(x) > 1$, and that the current three-strand hadron sector realises `K0` (a $3$-label antisymmetric singlet $\Lambda^3(R^3)$ preserving $z_D = q^3/(q^2 + 1)$ without strand-transported colour holonomy), keeping dynamical `SU(3)_c` holonomy open under `FrameworkNativeSu3ColourActionPremise`.
  - **What it costs:** One small prose-alignment follow-up PR (`~25` lines in `appendix-standard-model` / `knots-particles-confinement`); zero witness regenerations and zero changes to `ACCURACY.md`.
  - **What it risks:** Exposes transparently to referees that strand-transported non-Abelian colour holonomy is an explicit open premise rather than an already-derived consequence of $H_3(q)$; `100%` reversible when a multi-cable or lattice-link extension is built.
  - **What it commits to:** Keeps the CAL-2 proton/muon tower on level-$2$ $z_D$ while recording level-$3$ $z_3$ (`qou-lxh5`) as a proved structural diagnostic rather than a replacement mass channel.

- **Option A2: Switch the three-strand baryon Markov readout from level-$2$ $z_D$ to forced level-$3$ $z_3 = q^5/(q^4 + q^2 + 1)$ (`qou-lxh5`).**
  - **What it means:** Replace the level-$2$ `TL_3` Ocneanu parameter $z_D$ in the baryon trace readout by the level-$3$ $U_q(\mathfrak{sl}_3)$ parameter $z_3$, activating the three-row $(1,1,1)$ Specht block ($y_{(1,1,1)}^{(3)}(q_0) \approx 0.03546$).
  - **What it costs:** Multi-chapter refactor across `qou-mass`, `mass-theory`, `nuclear-interactions`, and `>40` downstream witnesses plus `ACCURACY.md`.
  - **What it risks:** Moves the Borromean trace by $-2.662 \times 10^{-4}$ ($O((q_0 - q_0^{-1})^4)$), shifting the secondary muon-pinned $m_p/m_e$ ratio from $1836.1522$ to $1835.6595$ ($|\Delta| = 0.4931$) while still leaving `K4` strand-transported colour holonomy obstructed.
  - **What it commits to:** Retiring the level-$2$ Temperley–Lieb trace convention across the baryon mass table.

- **Default (No-Op):** If no selection is made right now, `Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean` and its 85-dps witness stand as net-new Stage-`T2` audit artefacts (`selected = "none"`), `ACCURACY.md` and `qou-mass` remain untouched on level-$2$ $z_D$, and beans `qou-ni4b`/`qou-pa2f`/`qou-lxh5` retain their explicit zero-instance carrier.
- **Blast radius in physics-and-paper terms:** Affects only how the QCD colour-gauge claim is framed in `appendix-standard-model` (`intro-sm-completeness-synopsis.md`) and `knots-particles-confinement`; Option A1 leaves every numerical prediction in `ACCURACY.md` (`m_p/m_e`, nuclear binding, hadron ratios) invariant, whereas Option A2 shifts all baryon Markov-trace observables at $O((q_0 - q_0^{-1})^4)$.
- **Recommendation (Judgement):** Take **Option A1**, because `k4_transported_4x4_yang_baxter_iff_p2_q2_eq_one` proves algebraically that `K4` cannot transport colour on bare 3-strand $H_3(q)$ at $q(x) > 1$, making honest `K0` + open `FrameworkNativeSu3ColourActionPremise` classification strictly faithful to the mathematics.

### Decision B — Strong-CP `\theta_{\mathrm{QCD}}` framing route (`tqcp`)

A decision is needed on how to record the strong-CP framing route in the Standard Model parameter table (`intro-sm-26-parameters.md` / `ColourSingletFramingPhase.lean`), given that a single $T(2,9)$ tube has writhe $+9 \neq 0$ (`q_0^9 \neq q_0^{-9}`) and even a balanced $3 \times 3$ singlet cancellation gives only discrete parity $\theta_{\mathrm{framing}} \in \{0, \pi\}$ without bounding continuous $\arg\det M_q$ to $< 10^{-10}$.

- **Option B1 (Recommended — Judgement): Keep `ColorSectorCPEvenPremise` and `StrongCpSmallnessResidualPremise` uninstantiated (`0` instances) and classify $\bar{\theta}_{\mathrm{QCD}} < 10^{-10}$ as an open derivation gap.**
  - **What it means:** Do not supply a fiat `ColorSectorCPEven` instance; cite `single_t29_bar_asymmetric_vs_balanced_3x3_singlet_cp_even` to separate (a) colour-singlet framing cancellation (gated on `qou-ni4b` / balanced $3 \times 3$ vacuum pairing, yielding discrete $\{0, \pi\}$) from (b) the continuous quark-mass determinant phase residual $|\arg\det M_q| < 10^{-10}$.
  - **What it costs:** Zero runtime compute; keeps the 26-parameter SM accounting strictly honest (`0` laundered parameters).
  - **What it risks:** Leaves $\bar{\theta}_{\mathrm{QCD}}$ counted among open SM parameters rather than derived; completely reversible once both the colour-singlet vacuum projection and chiral quark-mass determinant reality are proved.
  - **What it commits to:** Refusing to claim $\bar{\theta}_{\mathrm{QCD}} = 0$ from framing parity alone until `arg det M_q = 0` (or $< 10^{-10}$) is derived from the Yukawa sector.

- **Option B2: Postulate balanced `3 × 3` vacuum pairing + real Yukawa determinant as a named Reading (`N`-table premise) and derive $\bar{\theta}_{\mathrm{QCD}} = 0$ conditionally.**
  - **What it means:** Add an explicit `N`-table Reading assuming balanced tube/anti-tube vacuum pairing and real tree-level quark mass matrix, discharging $\bar{\theta}_{\mathrm{QCD}} = 0$ conditionally on that Reading.
  - **What it costs:** Adds `+1` row to `intro-named-choices.md` (running against Milestone `qou-nt00`, *N-table to zero*).
  - **What it risks:** Trades an open SM gap for a new `N`-table assumption without explaining why CKM CP violation (`\delta_{\mathrm{CKM}} \neq 0`) fails to feed back into $\arg\det M_q$ below $10^{-10}$.
  - **What it commits to:** Carrying a new named premise in `intro-named-choices.md`.

- **Default (No-Op):** Both `ColorSectorCPEvenPremise` and `StrongCpSmallnessResidualPremise` remain zero-instance `class` carriers (`selected = "none"`), and no `ColorSectorCPEven` instance is added anywhere in `QOU`.
- **Blast radius in physics-and-paper terms:** Governs only the $\bar{\theta}_{\mathrm{QCD}}$ row of `intro-sm-26-parameters.md` and `ColourSingletFramingPhase.lean`; zero downstream numerical consumers read a $\theta_{\mathrm{QCD}}$ witness value.
- **Recommendation (Judgement):** Take **Option B1**, preserving `Milestone qou-nt00` (*N-table to zero*) and preventing strong-CP laundering.
