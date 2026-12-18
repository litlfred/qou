# Audit Report: Eightfold Way Current Quark Mass Extraction Gates (`4-B`, `4-C`) and Strong Coupling `\alpha_s(\mu)` Running-Scale Reframing (`qou-ha6c`, `qou-qneo`, `qou-5iaz`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-quark-mass-gates-alphas-rg-2026-12-16`
- **Tracking Issue:** `#15291`
- **Beans Addressed:**
  - `qou-ha6c` (*GAP: `m_u, m_d` — only `m_d - m_u` is extractable (`\delta_{\mathrm{QCD}} = \Delta_{pn} + E_{\mathrm{EM}}`); `E_{\mathrm{EM}}` is gating object `4-B`*)
  - `qou-qneo` (*GAP: `m_s, m_c` — `(n, T_3)` separates `s/c`; the mass needs the content-to-hyperbolic-braid map at `H_3(q)` (`4-C`)*)
  - `qou-5iaz` (*GAP: `\alpha_s` — no coupling extraction; single trace ratio is a category error; reframe to `\Lambda_{\mathrm{QCD}}`*)
- **Lean 4 Stage-`T2` Formalisation:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/QuarkMassExtractionGatesAndStrongCouplingScaleReframing.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 Module`, `0 Classical`, `0 noncomputable`, `0 [Field]`, `0 ℝ/ℂ`, `0` empirical literals, `0` instances)
- **85-dps Witness & Producer:**
  - `computations/eightfold_way/eightfold_quark_mass_gates_alphas_scale_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/eightfold_way/eightfold-quark-mass-gates-alphas-scale.witness.json` (`5/5` assertions passed, `allPassed: true`)

---

## 1. Executive Summary

This tranche delivers division-free Stage-`T2` commutative-ring and strict-ordered-ring theorems (`QuarkMassExtractionGatesAndStrongCouplingScaleReframing.lean`) paired with 85-dps proton-pinned measurements (`eightfold-quark-mass-gates-alphas-scale.witness.json`) evaluated at our local ambient patch benchmark $q_0 = 1.10997858275138080759\dots$ (while $q(x) > 1$ varies locally across cosmic patches), resolving the exact structural gates across three Wave-13A Eightfold Way (`qou-8lxd`) derivation-gap beans under `NO FITTING, EXCEPT CAL-1/2/3`:

1. **`qou-ha6c` (Light Current-Quark Mass Extraction Gate `4-B`, Four Simultaneous Exclusions on `E_{\mathrm{EM}}`, & `M6` 1-Bit Sign Orientation):**
   - `light_quark_rank1_shift_and_cal3_circularity` proves over `[CommRing R]` that $(m_u + s, m_d + s)$ leaves $m_d - m_u$ (and hence $\delta_{\mathrm{QCD}} = \Delta_{pn} + E_{\mathrm{EM}}$) identically invariant while shifting $m_u + m_d$ by $2 s$, and that rescaling $(B_0, m_u + m_d) \mapsto (\alpha B_0, \alpha^{-1}(m_u + m_d))$ ($\alpha \cdot \alpha^{-1} = 1$) leaves the Gell-Mann–Oakes–Renner `CAL-3` input $M_\pi^2 = B_0(m_u + m_d)$ invariant while shifting individual quark masses $2 m_u = (m_u + m_d) - (m_d - m_u)$ by $(\alpha^{-1} - 1)(m_u + m_d)$.
   - `four_simultaneous_intra_nucleon_eem_exclusions` unifies four algebraic exclusions on intra-nucleon $E_{\mathrm{EM}}$ over `[CommRing R]`: (i) odd-in-$\bar{\mu}_{123}$ functionals satisfy $2 F(\mu) = 0$ on symmetric ($\mu = -\mu$) nucleon states; (ii) pairwise-linking sums $\sum \alpha_{ij}\mathrm{lk}_{ij}$ vanish on Borromean ($\mathrm{lk}_{ij} = 0$) carriers; (iii) lifting `ChargeQuadraticSumRule.lean` from $\mathbb{Q}$ to `[CommRing R]`, cleared integer charges $(3 q_u, 3 q_d, 3 q_s) = (2, -1, -1)$ give identical $p - n$ gaps $S_9(p) - S_9(n) = 3 = I_9(p) - I_9(n)$ (inability to separate self $A$ from interaction $B$ on the nucleon) and cleared determinant $-3$ ($3 \det = -1$) with explicit `[CommRing R]` inverse $(3 A, 3 B) = (2 u_1 + u_2, u_1 - u_2)$ across $(p - n, \Xi^0 - \Sigma^-)$ (proving the quadratic-charge octet ansatz is a 2-parameter bijection/fit rather than a predictive constraint); and (iv) bar-even symmetrisation kills the bar-odd $\sinh$ channel $(q - q^{-1}) + (q^{-1} - q) = 0$.
   - `m6_np_sign_bit_and_pivotal_ratio` formalises without `Matrix` or `R^\times$ the `M6` 1-bit orientation $w_d - w_u$ (`o = true`: $q^{-1} - q < 0$, $q^2 w_d = w_u$; `o = false`: $q - q^{-1} > 0$, $q^{-2} w_d = w_u$), recording $q_0^2 = 1.232052454167\dots$ vs FLAG $m_d/m_u \approx 2.16$ strictly as a comparison-only non-adoption alongside zero-instance `IntraNucleonSelfChannel4BPremise` (`selected = "none"`).

2. **`qou-qneo` (Strange/Charm `36`-Pair Ordered-Content Injectivity & `H_3(q)` Hyperfine Gate `4-C`):**
   - `flavourGrade_injective` and `ordered_content_injective_and_hyperfine_gate` prove that all $6$ quark grades $(g, 2 T_3)$ and all $6 \times 6 = 36$ ordered meson contents $((-\text{gen}_{\bar{q}}, -2 T_3(\bar{q})), (\text{gen}_q, 2 T_3(q)))$ are strictly injective — separating $c\bar{c}$ `$((-2, -1), (2, +1))$` from $s\bar{s}$ `$((-2, +1), (2, -1))$` whereas their unordered sum collapses both to $(0, 0)$ (confirming zero missing 3rd flavour grade).
   - Proves renormalisation-scheme shift $(Z_2 - Z_1) m_q$ on bare $(m_s, m_c)$ and shows that any spin-blind linear additive constituent functional $\mu(\bar{q}) + \mu(q) + E_0$ gives $0$ hyperfine $J/\psi - \eta_c$ splitting, whereas the 3-strand $H_3(q)$ Jucys–Murphy spin-projector factor $2(q - q^{-1})^2(q + q^{-1})$ is strictly positive for all $q(x) > 1$ (`0.175777355587...` at $q_0$), isolating zero-instance `ContentToHyperbolicBraid4CPremise` and `HeavyQuarkLeptonPairingConventionPremise` (`selected = "none"`).

3. **`qou-5iaz` ("`\alpha_s` = Single Trace Ratio" Category-Error Theorem, Cleared 3-Strand Wedderburn Partitions of Unity, & `\Lambda_{\mathrm{QCD}}` Reframing):**
   - `static_trace_ratio_cannot_equal_running_alpha_s` proves $SU(3)$ asymptotic freedom $3 b_0 = 33 - 2 n_f > 0$ for all $n_f \in \{0, \dots, 6\}$, strict 1-loop running $\mathrm{invAlpha}_1 < \mathrm{invAlpha}_2$ across scales $L_1 < L_2$, impossibility of equating any single scale-free bracket ratio $C_{\mathrm{trace}}$ at local patch benchmark $q_0$ to $\alpha_s(\mu)^{-1}$ at two distinct scales $\mu_1 \neq \mu_2$, and exact RG scale-invariance of $b_0 L(\mu) - \mathrm{invAlpha}(\mu)$ (proving that the RG-invariant confinement mass scale $\Lambda_{\mathrm{QCD}}$, not $\alpha_s$, is the unique type-consistent single-number target).
   - `three_strand_wedderburn_unity_and_free_exponent_antifit` proves cleared 3-strand Wedderburn tower partitions of unity $y_{(3)} + 2 y_{(2,1)} + y_{(1^3)} = 1$ at both level $2$ (`[4]_q + 2[2]_q = [2]_q^3`) and level $3$ (`(q^2 + q^{-2})[5]_q + 2[2]_q[4]_q + 1 = [3]_q^3`), plus strict monotonicity $q^{-1}[9]_q < [9]_q < q[9]_q$ of free-exponent single-bracket ladders, isolating zero-instance `Su3ConfinementScaleExtractionPremise` (`selected = "none"`).

---

## 2. Exact Stage-`T2` Identities & 85-dps Witness Measurements

### 2.1 `qou-ha6c`: Gate `4-B`, Quadratic-Charge Octet Bijection, & `M6` Pivotal Orientation at Benchmark $q_0$

| Quantity / Identity | Stage-`T2` `[CommRing R]` Expression | Measured Value at Benchmark $q_0$ (First 30 Digits) | Status |
|---|---|---|---|
| Coulomb/strong ratio $h/[2]_q$ | $(q_0 - q_0^{-1})/(q_0 + q_0^{-1}) = (q_0^2 - 1)/(q_0^2 + 1)$ | `0.103963710052410145676652858536` | Multiplies intra-nucleon EM bond (`4-B`) |
| Cleared $p - n$ self & interaction gaps | $S_9(p) - S_9(n)$ and $I_9(p) - I_9(n)$ | `3` and `3` (cannot separate $A$ from $B$) | Proved (`ring`) |
| Cleared $\Xi^0 - \Sigma^-$ self & interaction gaps | $S_9(\Xi^0) - S_9(\Sigma^-)$ and $I_9(\Xi^0) - I_9(\Sigma^-)$ | `3` and `-6` ($3 \det = -1$, bijection onto $R^2$) | Proved (`ring` + `decide`) |
| `M6` corpus bit `o = true` ($w_d - w_u$) | $q_0^{-1} - q_0 < 0$ | `-0.209060298795639315430846213130` | Comparison-only non-adoption |
| `M6` swapped bit `o = false` ($w_d - w_u$) | $q_0 - q_0^{-1} > 0$ | `+0.209060298795639315430846213130` | Comparison-only non-adoption |
| `M6` pivotal ratio $q_0^{+2}$ / $q_0^{-2}$ | $q_0^2$ and $q_0^{-2}$ | `1.23205245416676393126980451354` / `0.811653754365758058132214822142` | Literature $m_d/m_u \approx 2.16$ (`selected = "none"`) |

### 2.2 `qou-qneo`: Gate `4-C` Ordered-Meson-Content Separation & $H_3(q_0)$ Jucys–Murphy Factor

| Observable / Check | Result / Value at Benchmark $q_0$ | Physical / Mathematical Implication |
|---|---|---|
| Distinct `(gen, 2 T_3)` quark grades | `6 / 6` injective | Separates $s = (2, -1)$ from $c = (2, +1)$ without a 3rd grade |
| Distinct ordered meson contents $6 \times 6$ | `36 / 36` injective | $c\bar{c} = ((-2,-1),(2,1)) \neq ((-2,1),(2,-1)) = s\bar{s}$ |
| Unordered summed quantum numbers on $c\bar{c}, s\bar{s}$ | `(0, 0)` and `(0, 0)` | Explains why multiset/summed content fails while ordered content succeeds |
| Spin-blind linear additive $M(J/\psi) - M(\eta_c)$ | `0.0` | Proves need for $\ge 3$-strand $H_3(q)$ spin-projector braid map (`4-C`) |
| $H_3(q_0)$ Jucys–Murphy factor $2(q_0 - q_0^{-1})^2(q_0 + q_0^{-1})$ | `0.175777355587393124511169665825` | $> 0$ on $S^{(2,1)}$ (`CanonicalMesonFluxTubeThreadingPremise` / `4-C` open) |

### 2.3 `qou-5iaz`: Scale-Invariance vs Running & 3-Strand Wedderburn Weights at Benchmark $q_0$

| Quantity | Value at Local Patch Benchmark $q_0$ (First 30 Digits) | Epistemic / Anti-Fit Status |
|---|---|---|
| Abelian $U(1)$ Plancherel $q_0 [9]_{q_0}[10]_{q_0}$ | `136.823208853582584308046105404` | CODATA `137.035999177` (abelian, scale-slow) |
| Cleared $SU(3)$ $3 b_0 = 33 - 2 n_f$ ($n_f = 0 \dots 6$) | `33, 31, 29, 27, 25, 23, 21` (all $> 0$) | Strict running kills static trace-ratio $\alpha_s$ |
| Level-2 $H_3(q_0)$ Wedderburn $(y_{(3)}, y_{(2,1)}, y_{(1^3)})$ | `(0.505404226504, 0.247297886748, 0.0)` | $y_{(3)} + 2 y_{(2,1)} + y_{(1^3)} = 1$ exact |
| Level-3 $H_3(q_0)$ Wedderburn $(y_{(3)}, y_{(2,1)}, y_{(1^3)})$ | `(0.378370691342, 0.293082487287, 0.035464334084)` | $y_{(3)} + 2 y_{(2,1)} + y_{(1^3)} = 1$ exact |
| Excluded fit-shaped $q_0^{-1}/[7]_{q_0}$ | `0.118147917767965593569603977433` | **Excluded** (category error + unselected scale/bracket, `selected = "none"`) |
| Excluded free-exponent $q_0^p [9]_{q_0}$ ($p = -1, 0, +1$) | `9.336682..., 10.363518..., 11.503283...` | **Excluded** (`p` free parameter, `selected = "none"`) |

---

## 3. Literature Checked

1. **M. Gell-Mann, R. J. Oakes, and B. Renner (1968),** *"Behavior of current divergences under $SU_3 \times SU_3$,"* Phys. Rev. **175**, 2195–2199 — $M_\pi^2 = B_0(m_u + m_d)$ condensate scaling underlying the `CAL-3` circularity theorem in Section 1.
2. **S. Coleman and S. L. Glashow (1961),** *"Electrodynamics and the mass differences of elementary particles,"* Phys. Rev. Lett. **6**, 423–425 — $U$-spin baryon octet electromagnetic splittings and two-parameter saturation formalised over `[CommRing R]` in Section 1.
3. **D. J. Gross and F. Wilczek (1973),** *"Ultraviolet behavior of non-Abelian gauge theories,"* Phys. Rev. Lett. **30**, 1343–1346; **H. D. Politzer (1973),** Phys. Rev. Lett. **30**, 1346–1349 — $1$-loop $SU(N_c)$ asymptotic freedom $b_0 = (11 N_c - 2 n_f)/(12\pi) > 0$ and dimensional transmutation to RG-invariant $\Lambda_{\mathrm{QCD}}$ in Section 3.
4. **Flavour Lattice Averaging Group — Y. Aoki et al. (FLAG 2024),** *"FLAG Review 2024,"* arXiv:2411.04268 — $\overline{\mathrm{MS}}(2\,\mathrm{GeV})$ scheme dependence of current quark masses $(m_u, m_d, m_s, m_c)$ and $m_d/m_u \approx 2.16$ comparison boundary in Sections 1 and 2.
5. **N. Brambilla, A. Pineda, J. Soto, and A. Vairo (2005),** *"Effective-field theories for heavy quarkonium,"* Rev. Mod. Phys. **77**, 1423–1496 — observable heavy-quarkonium hyperfine splitting $M(J/\psi) - M(\eta_c)$ vs scheme-dependent bare charm mass $m_c$ in Section 2.

---

## 4. Open Modelling Decisions

Three governance decisions are isolated by these Stage-`T2` theorems (`selected = "none"` throughout; zero edits to `ACCURACY.md` or existing manuscript files).

### Decision A — Light-quark extraction target (`qou-ha6c`, Gate `4-B`)

A decision is needed on whether light-quark research should target the **intra-nucleon self/interaction EM bond (`4-B`, yielding conditional $m_d - m_u$)** plus observable hadron isospin splittings, or attempt to extract individual $\overline{\mathrm{MS}}$ $(m_u, m_d)$ directly without a condensate derivation.

- **Option A1 (Recommended — Judgement): Target the intra-nucleon electromagnetic bond (`IntraNucleonSelfChannel4BPremise`, Gate `4-B`) and observable hadron splittings while keeping individual $(m_u, m_d)$ marked scheme-dependent/open (`selected = "none"`).**
  - **What it means:** Focus derivation work on fixing the intra-nucleon electromagnetic energy $E_{\mathrm{EM}}$ from a non-bar-projected refined trace (bypassing the four proved exclusions) so $\delta_{\mathrm{QCD}} = \Delta_{pn} + E_{\mathrm{EM}}$ becomes parameter-free, while refusing to back-solve $B_0$ from `CAL-3` ($m_\pi$).
  - **What it costs:** Zero file changes in `ACCURACY.md`; keeps `qou-ha6c` cleanly scoped to `4-B` (`qou-bn8e`) and the owner's `M6` sign-bit card.
  - **What it risks:** Leaves individual $(m_u, m_d)$ rows open in the 26-parameter SM table until both `4-B` and a non-`CAL-3` chiral condensate $B_0$ exist.
  - **What it commits to:** Zero circularity against `CAL-3` and zero fitting to octet EM splittings.

- **Option A2: Adopt the pivotal strand-mass reading $\mu_d/\mu_u = q_0^{\mp 2} \approx 1.232$ as a current-quark ratio.**
  - **What it means:** Equate pivotal strand weights $w_d/w_u$ directly to current-quark $m_d/m_u$.
  - **What it costs:** Requires resolving the `M6` sign bit (`o = true` vs `o = false`) and overriding the `2026-12-05` non-adoption note.
  - **What it risks:** Conflates dressed/pivotal strand weights ($1.232$) with $\overline{\mathrm{MS}}$ current-quark masses ($\approx 2.16$, a $\sim 43\%$ discrepancy).
  - **What it commits to:** Identifying pivotal Hecke strand weights with bare short-distance QCD current masses.

- **Default (No-Op):** `IntraNucleonSelfChannel4BPremise` remains zero-instance (`selected = "none"`), the `M6` pivotal reading remains un-adopted, and `ACCURACY.md` is unchanged.
- **Blast radius in physics-and-paper terms:** Affects only the $(m_u, m_d)$ rows of `intro-sm-26-parameters.md` and `NPSplittingSignOrientation.lean`; zero production nuclear or hadron scorecard rows change.
- **Recommendation (Judgement):** Take **Option A1**.

### Decision B — Strange/charm observable framing & heavy-quark/lepton pairing bit (`qou-qneo`, Gate `4-C`)

A decision is needed on two points for `qou-qneo`: (1) framing $(m_s, m_c)$ via scheme-free charmed/strange hadron observables ($M_K, M_D, M_{\eta_c}, M_{J/\psi}$) gated on `ContentToHyperbolicBraid4CPremise` (`4-C`), and (2) the open 1-bit pairing convention (`b \leftrightarrow \mu` vs `c \leftrightarrow \tau`, `qou-ypl2`).

- **Option B1 (Recommended — Judgement): Frame $(m_s, m_c)$ exclusively through hadron pole observables ($M_K, M_D, M_{\eta_c}, M_{J/\psi}$) gated on `ContentToHyperbolicBraid4CPremise`, leaving `HeavyQuarkLeptonPairingConventionPremise` unselected until `4-C` produces a braid map (`selected = "none"`).**
  - **What it means:** Record `ordered_content_injective_and_hyperfine_gate` as closing the "missing 3rd flavour grade" question (`36/36` ordered pairs already separate) and require any `4-C` candidate map from $(-\kappa_{\bar{q}}, +\kappa_q)$ into $H_3(q)$ to pass ONE joint zero-parameter check on $M_D$ and $(M_{J/\psi}, M_{\eta_c})$ before selecting the heavy-quark pairing bit.
  - **What it costs:** Zero changes to `ACCURACY.md` or `N`-table count.
  - **What it risks:** Defers $(m_s, m_c)$ closure until the `4-C` braid map (`qou-qpj9` / colored-Jones volume bound) is constructed.
  - **What it commits to:** Refusing to pick a 3-strand braid from the census merely because its volume lands near $1865$ or $3097\,\mathrm{MeV}$ (`4%` random hit rate).

- **Option B2: Fix the `HeavyQuarkLeptonPairingConventionPremise` bit (`b \leftrightarrow \mu` vs `c \leftrightarrow \tau`) now as an `N`-table Reading prior to `4-C`.**
  - **What it means:** Add a 1-bit convention row to `intro-named-choices.md` selecting one of the two heavy-quark/lepton pairings.
  - **What it costs:** `+1` row in `intro-named-choices.md` (running against `Milestone qou-nt00`).
  - **What it risks:** Committing to a pairing bit before the `4-C` content-to-braid functor determines whether either pairing is dynamically realised.
  - **What it commits to:** Carrying an extra `N`-table row with zero immediate numerical payoff.

- **Default (No-Op):** Both `ContentToHyperbolicBraid4CPremise` and `HeavyQuarkLeptonPairingConventionPremise` remain zero-instance (`selected = "none"`).
- **Blast radius in physics-and-paper terms:** Scoped to the $(m_s, m_c)$ rows of `intro-sm-26-parameters.md` and charmed-meson exploratory probes; zero existing `ACCURACY.md` predictions are affected.
- **Recommendation (Judgement):** Take **Option B1**.

### Decision C — Strong coupling `\alpha_s(\mu)` vs `\Lambda_{\mathrm{QCD}}` target (`qou-5iaz`)

A decision is needed on retiring single-point bracket candidates for $\alpha_s$ ($q_0^{-1}/[7]_{q_0} \approx 0.11815$ and $q_0^p [9]_{q_0}$) in favour of the RG-invariant confinement scale $\Lambda_{\mathrm{QCD}}$ (`Su3ConfinementScaleExtractionPremise`).

- **Option C1 (Recommended — Judgement): Formally exclude all single-point scale-free bracket ratios for $\alpha_s$ as category errors and gate $\alpha_s(\mu)$ strictly on deriving $\Lambda_{\mathrm{QCD}}$ after `qou-ni4b` + `qou-jsx5` (`selected = "none"`).**
  - **What it means:** Use `static_trace_ratio_cannot_equal_running_alpha_s` to bar `q^{-1}/[7]_q` and free-exponent `q^p [9]_q` from ever being wired as $\alpha_s(M_Z)$, and set $\Lambda_{\mathrm{QCD}} / m_\pi$ (`Su3ConfinementScaleExtractionPremise`) as the sole admissible single-number target once `FrameworkNativeSu3ColourActionPremise` (`qou-ni4b`) is discharged.
  - **What it costs:** Zero edits to `ACCURACY.md` (where $\alpha_s$ is already scored Conditional/open).
  - **What it risks:** Forgoes a tempting $0.13\%$ numerical coincidence ($q_0^{-1}/[7]_{q_0} = 0.11815$ vs $\alpha_s(M_Z) = 0.1180$); `100%` required by `NO FITTING, EXCEPT CAL-1/2/3`.
  - **What it commits to:** Deriving $\Lambda_{\mathrm{QCD}}$ as a dimensionful confinement scale and obtaining $\alpha_s(M_Z)$ only via derived RG running from $\Lambda_{\mathrm{QCD}}$ to $M_Z$.

- **Option C2: Wire $q_0^{-1}/[7]_{q_0} = 0.11815$ as a conditional Reading pinned by fiat to $\mu = M_Z$.**
  - **What it means:** Assert by an `N`-table Reading that the local patch benchmark $q_0$ evaluates $\alpha_s(\mu)$ specifically at the electroweak $Z$-boson pole $\mu = M_Z$.
  - **What it costs:** `+2` `N`-table premises (selecting bracket $q^{-1}/[7]_q$ AND asserting $\mu = M_Z$ despite $q_0$ being pinned at the proton scale).
  - **What it risks:** Severe referee rejection for scale conflation ($q_0$ is proton-pinned at $\sim 1\,\mathrm{GeV}$ where $\alpha_s \approx 0.4$–$0.5$, not $M_Z = 91.2\,\mathrm{GeV}$) and post-hoc bracket hunting (`CAL-4` violation).
  - **What it commits to:** Defending an un-derived bracket coincidence.

- **Default (No-Op):** `Su3ConfinementScaleExtractionPremise` remains zero-instance (`selected = "none"`), and neither $q_0^{-1}/[7]_{q_0}$ nor $q_0^p [9]_{q_0}$ is wired anywhere.
- **Blast radius in physics-and-paper terms:** Governs the $\alpha_s(M_Z)$ entry of `intro-sm-26-parameters.md` and `docs/beta-decay-handoff.md`; zero derived rows in `ACCURACY.md` depend on $\alpha_s(M_Z)$.
- **Recommendation (Judgement):** Take **Option C1**.
