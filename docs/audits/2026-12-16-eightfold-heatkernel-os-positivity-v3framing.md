# Audit: Wave-10B Eightfold Way $q$-Heat-Kernel RG Sign, Osterwalder–Schrader Reflection Positivity, and `V3` Framed-Braid Linking (`qou-bwwr`, `qou-jsx5`, `qou-jk6g`)

- **Date:** `2026-12-16`
- **Branch:** `claude/eightfold-heatkernel-rg-os-positivity-v3framing-2026-12-16`
- **Tracking Issue:** `#15252`
- **Beans Addressed (Epic `qou-8lxd`):**
  - `qou-bwwr` (*Research: heat-kernel time as RG time — sign of the colour one-loop coefficient*)
  - `qou-jsx5` (*DERIVE: lattice-QCD works from QOU — $q$-probability + $q$-CLT + O-S reflection positivity*)
  - `qou-jk6g` (*`V3`: $L$ at braid/framing level + check $L = 0$ on a single quark*)
- **Deliverables (4 net-new files only, `0` edits to existing files):**
  1. `folio/quantum-observable-universe/lean/QOU/EightfoldWay/HeatKernelBetaSignReflectionPositivityAndFramingV3.lean` — Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` empirical fitting beyond `CAL-1/2/3`, `selected = "none"`).
  2. `computations/eightfold_way/eightfold_heatkernel_ospos_v3framing_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` numerical quadratures or root-finders.
  3. `computations/eightfold_way/eightfold-heatkernel-ospos-v3framing.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).
  4. `docs/audits/2026-12-16-eightfold-heatkernel-os-positivity-v3framing.md` — this report.

---

## 1. Part I (`qou-bwwr`) — $q$-Heat-Kernel Semigroup Monotonicity vs. Spin-1 Gross–Wilczek–Politzer Antiscreening

`HeatKernelBetaSignReflectionPositivityAndFramingV3.lean` and `eightfold_heatkernel_ospos_v3framing_probe.py` formalize both sides of the `qou-bwwr` derivation boundary across locally varying substrate patches $q(x) > 1$ (where $q_0 \approx 1.10997858275\dots$ is solely our local solar/galactic ambient patch benchmark):

1. **`gwp_threeBetaZero_sign_and_spin1_split`:**
   - Over $\mathbb{Z}$ and `[CommRing R]`, the cleared Gross–Wilczek–Politzer one-loop coefficient $3\beta_0(N_c, n_f) = 11 N_c - 2 n_f$ ($C_A = N_c$, $T_F = 1/2$) evaluates at $(N_c, n_f) = (3, 6)$ to $3\beta_0(3, 6) = 33 - 12 = 21 > 0$ ($\beta_0 = 7$), with strict asymptotic-freedom window $0 < 3\beta_0(3, n_f) \leftrightarrow n_f \le 16$ across all $n_f \in \mathbb{N}$.
   - Decomposing the gauge-boson loop numerator via the cleared Nielsen–Hughes spin-$s$ paramagnetic-minus-diamagnetic factor `clearedSpinLoopFactor(s) = 12 s^2 - 1` separates vector-gluon antiscreening at $s = 1$ ($12 \cdot 1^2 - 1 = +11$, contributing $+11 N_c = +33$) from spin-$0$ scalar/diamagnetic screening at $s = 0$ ($12 \cdot 0^2 - 1 = -1$).
2. **`qLaplacian_heat_step_monotone_and_casimir_screening`:**
   - Over arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, the cleared discrete $q$-Laplacian gap $\Delta_{\mathrm{cl}}(q) = (q - 1)^2$ satisfies $0 < (q_1 - 1)^2 < (q_2 - 1)^2$ across locally varying patches $1 < q_1 < q_2$, and for every proper-time step $\tau > 0$ in the contractive window $\tau (q_2 - 1)^2 < 1$ and step count $m \ge 1$,
     $$0 < \bigl(1 - \tau (q_2 - 1)^2\bigr)^m < \bigl(1 - \tau (q_1 - 1)^2\bigr)^m.$$
     At $\tau = 1/7, m = 4$, $(1 - \tau (q(x) - 1)^2)^4$ decreases strictly across $q(x) \in \{38/37, 41/37, q_0, 8/7, 9/7\}$, passing through `0.993106299648028046302297225564...` at our local ambient patch $q_0$ (`continuum exp = 0.993112236607225269379183909573...`).
   - Conversely, a purely scalar Casimir heat weight $1 - \tau (3 C_2(R))$ satisfies $1 - 9\tau < 1 - 4\tau$ (`exp(-C_A/7) = 0.6514390575... < 0.8265654376... = exp(-C_F/7)` for $C_F = 4/3 < 3 = C_A$): without spin-$1$ vector paramagnetic curvature, higher-Casimir channels decay faster toward larger proper time $\tau$ (IR screening).
3. **`HeatKernelToLogRgBridgePremise` (`0` global instances, `selected = "none"`):** Isolates honestly that bridging substrate proper time $\tau_{\mathrm{heat}}$ to logarithmic RG scale $\ln(\mu/\mu_0)$ with the $+11 N_c$ antiscreening sign requires coupling the $q$-heat semigroup to spin-$1$ vector chromomagnetic background curvature rather than a scalar colour-only Casimir trace.

---

## 2. Part II (`qou-jsx5`) — Osterwalder–Schrader Reflection Positivity Below $\sqrt{\varphi}$ vs. Continuum Limit

1. **`hecke3_plancherel_weights_pos_below_golden`:**
   - Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every local substrate patch $q(x) > 1$ below the golden deconfinement root ($q^4 < q^2 + 1$, i.e. $1 < q(x) < \sqrt{\varphi} = \sqrt{(1 + \sqrt{5})/2} = 1.272019649514068964252422461737...$), all four cleared 3-strand $H_3(q)$ polynomials $q^2 + 1$, $q^4 + q^2 + 1$, $q^4 - q^2 + 1 = (q^2 - 1)^2 + q^2$, and $w_3(q) = q^2 + 1 - q^4$ are strictly positive.
   - At our local ambient patch $q_0$, the deconfinement positivity margin is $q_0^2 + 1 - q_0^4 = 0.714099204348417993722694330759... > 0$ (`simplex` $(p_1, p_2, p_3) = (0.652174..., 0.223634..., 0.124191...)$), whereas above $\sqrt{\varphi}$ at $q = 9/7 \approx 1.28571$, $w_3(9/7) = -191/2401 < 0$ flips sign as predicted.
2. **`os_reflection_positivity_cauchy_schwarz_and_simplex`:**
   - Proves constructively (`lt_trichotomy`, `0` classical choice tokens) for arbitrary positive channel weights $w_1, w_2, w_3 > 0$ that the time-reflection-symmetric transfer bilinear form $\langle \Theta f, g \rangle_w = \sum_{i=1}^3 w_i f_i g_i$ satisfies:
     - Strict reflection positivity $\langle \Theta f, f \rangle_w \ge 0$ with $\langle \Theta f, f \rangle_w = 0 \leftrightarrow (f_1 = 0 \wedge f_2 = 0 \wedge f_3 = 0)$;
     - Exact cleared Cauchy–Schwarz $\langle \Theta f, g \rangle_w^2 \le \langle \Theta f, f \rangle_w \langle \Theta g, g \rangle_w$ via the 3-channel Lagrange identity $\sum_{i < j} w_i w_j (f_i g_j - f_j g_i)^2 \ge 0$ (`max 95-dps residual = 5.85209544337e-98`, `simplex residual = 0.0`);
     - Interior $q$-probability simplex bounds $0 < w_i < w_1 + w_2 + w_3$.
3. **`ContinuumLatticeQcdLimitPremise` (`0` global instances, `selected = "none"`):** Records honestly that discrete Osterwalder–Schrader reflection positivity + $q$-probability conservation establish Hilbert-space reconstruction at fixed lattice spacing, while the $a \to 0$ ($q \to 1^+$) continuum limit with non-zero mass gap / string tension remains an open constructive QFT premise.

---

## 3. Literature Checked

1. **D. J. Gross and F. Wilczek (1973)**, *Ultraviolet behavior of non-Abelian gauge theories*, Phys. Rev. Lett. **30**, 1343–1346 — one-loop $SU(N_c)$ $\beta_0 = \frac{11}{3} N_c - \frac{2}{3} n_f$ asymptotic-freedom sign and $n_f \le 16$ window for $N_c = 3$.
2. **H. D. Politzer (1973)**, *Reliable perturbative results for strong interactions*, Phys. Rev. Lett. **30**, 1346–1349 — independent derivation of non-Abelian ultraviolet antiscreening.
3. **N. K. Nielsen (1981)**, *Asymptotic freedom as a spin effect*, Am. J. Phys. **49**, 1171–1178 (and **R. J. Hughes (1980)**, Phys. Lett. B **97**, 246–248) — background-field heat-kernel decomposition $11/3 = 4 - 1/3$ (`clearedSpinLoopFactor(s) = 12 s^2 - 1`: $+11$ paramagnetic-minus-diamagnetic vector spin $s = 1$ vs. $-1$ diamagnetic scalar $s = 0$), explaining why a scalar colour-Casimir heat kernel screens while spin-$1$ gluons antiscreen.
4. **K. Osterwalder and R. Schrader (1973, 1975)**, *Axioms for Euclidean Green's functions I & II*, Commun. Math. Phys. **31**, 83–112 and **42**, 281–305 — reflection positivity $\langle \Theta f, f \rangle \ge 0$, GNS null-space quotient, and self-adjoint transfer-semigroup reconstruction.
5. **N. Blitvić (2012)**, *The $(q, t)$-Gaussian process*, J. Funct. Anal. **263**, 3270–3305 — deformed Fock-space positivity and $q$-central limit moment bounds in the positive-kernel regime.
6. **J. Milnor (1954)**, *Link groups*, Ann. of Math. (2) **59**, 177–195 — higher-order link invariants $\bar{\mu}_{123} = \pm 1$ on the 3-component Borromean link (`L6a4`) when all pairwise linking numbers $\mathrm{lk}_{ij} = 0$.

---

## 4. Part III (`qou-jk6g`) — `V3` Framed-Braid Writhe Decomposition, Single-Quark $L = 0$, & Borromean Binding

1. **`framed_writhe_decomp_and_chiral_neutrino_vs_zero_framed`:**
   - Formalizes over `[CommRing R]` and $\mathbb{Z}$ the framed-braid decomposition $\mathrm{writhe}(\beta) = 2(\mathrm{lk}_{12} + \mathrm{lk}_{13} + \mathrm{lk}_{23}) + (L_1 + L_2 + L_3)$, proving reduction to $L_1$ on an unlinked single component and exact vanishing on 0-framed / writhe-balanced words (`[]` and `[\sigma_1, \sigma_1^{-1}]`).
   - Proves `braidLeptonSign(β) = Int.sign(writhe(β))` separates chiral $\nu = [\sigma_1]$ (`L = +1`) from $\bar{\nu} = [\sigma_1^{-1}]$ (`L = -1`) at the framed-braid level even though both close to the topological unknot (`qou-h0zz`).
2. **`borromean_pure_braid_zero_pairwise_and_self_writhe_with_quartic_skein`:**
   - Tracks all three labelled components `(1, 2, 3)` through the 6-crossing Borromean nucleon braid $\beta_{\mathcal{B}_3} = (\sigma_1 \sigma_2^{-1})^3$, proving it is a 3-component pure braid (`end_slot_labels = [1, 2, 3]`) with $2\mathrm{lk}_{12} = 2\mathrm{lk}_{13} = 2\mathrm{lk}_{23} = 0$, $L_1 = L_2 = L_3 = 0$, $\mathrm{writhe}(\beta_{\mathcal{B}_3}) = 0$, and $L(\mathcal{B}_3) = 0$.
   - Proves over arbitrary `[IsStrictOrderedRing R]` that across every locally varying patch $q(x) > 1$, the cleared 3-strand quartic skein cumulant $(q^2 - 1)^4 > 0$ (witnessing Milnor's triple invariant $|\bar{\mu}_{123}| = 1$ at order $(q(x) - q(x)^{-1})^4$, equal to `0.00191023266428829795033657...` at our local ambient patch $q_0$) binds the 3-quark singlet without inducing pairwise linking or lepton self-writhe.
3. **`SingleQuarkBalancedBraidWordPremise` (`0` global instances, `selected = "none"`):** Records honestly (`qou-h0zz` caveat 2) that verifying $L = 0$ on an isolated single quark rests on defining a standalone writhe-balanced single-quark braid word, since quarks appear inside the corpus only as components of composite hadron links (`L_1 = L_2 = L_3 = 0` inside $\beta_{\mathcal{B}_3}$).
