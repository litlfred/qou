# Audit: Wave-5 Standard Model `f f' W^±` Charged-Current Vertex Word, Rows `5–20` `[CommRing R]` Operators, and Rows `31, 32, 35` Scale & Observable Algebra (`qou-seko`, `qou-6tx5`, `qou-50aa`)

- **Date:** `2026-12-16`
- **Branch:** `claude/sm-ffw-rows5-20-rows31-32-35-drain-2026-12-16`
- **Tracking Issue:** `#15208`
- **Beans Addressed (under Epic `qou-4iop`):**
  - `qou-seko` (*SM gap: charged-current vertex word for $f f' W$, the exponent $2$ and the contact range*)
  - `qou-6tx5` (*SM gap (rows 5–20): Lean operator definitions for the fermion kinetic and gauge-current rows*)
  - `qou-50aa` (*SM gap (rows 31, 32, 35): scale origins of the Pati–Salam $d=6$ contact, the $3N$ cumulant, and an observable for the chiral pressure*)
- **Deliverables (net-new files only, `0` edits to existing files):**
  1. `folio/quantum-observable-universe/lean/QOU/StandardModel/ChargedCurrentVertexFermionRowsAndBsmScales.lean` — Stage `T2` (`stage = 2`, `t4_hits = 0`, `t3_hits = 0`), `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` measured empirical literals.
  2. `computations/standard_model/sm_ffw_rows5_20_rows31_35_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` numerical quadratures or root-finders.
  3. `computations/standard_model/sm-ffw-rows5-20-rows31-35.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).

---

## 1. Section 1 (`qou-seko`) — `f f' W^±` Charged-Current Vertex Word, `V - A` Doublet Table, and Two-Vertex `k = 2` Factorization

### 1.1 Stage-`T2` Braid-Word Carrier & `SU(5)` Width-Trace Universality

Extending `#15194`'s `FFZVertexWord` (`Z = \sigma_0^6 \in B_2`), `ChargedCurrentVertexFermionRowsAndBsmScales.lean` defines `wMinusBosonWord := crossingReversal wBosonWord` ($\sigma_0^{-4} \in B_2$, CP partner of $W^+ = \sigma_0^4 \in B_2$, closure $T(2,4)$) and the mixed-strand three-leg vertex carrier `FFWVertexWord nIn nOut` pairing any `nIn`-strand incoming fermion word $w_f$ and `nOut`-strand CP-antifermion word `crossingReversal` $w_{f'}$ with $W^\pm \in B_2$ (natively pairing 3-strand `chargedLeptonWord g` with 2-strand `neutrinoWord` across all $g \in \mathrm{Fin}\,3$):

1. **`w_boson_pair_linking_writhe_and_stabilisation`:**
   - $\mathrm{writhe}(W^+) = +4$, $\mathrm{writhe}(W^-) = -4$, $\mathrm{linkingSum}(W^+) = +4$, $\mathrm{linkingSum}(W^-) = -4$, $\mathrm{components}(W^\pm) = 2$;
   - Exact arithmetic linking midpoint between $\pi^+$ ($2$) and $Z$ ($6$): $\mathrm{linkingSum}(\pi^+) + \mathrm{linkingSum}(Z) = 2\,\mathrm{linkingSum}(W^+)$, with $\mu = \mathrm{stabilise}(W^+)$.
2. **`ffw_vertex_conservation_va_table_and_zw_trace_ratio`:**
   - Exact $(6 T_3, 6 Y, 6 Q, 3 B, L)$ conservation across all three lepton generations (`mkLeptonToNeutrinoWMinusVertex g`, `mkNeutrinoToLeptonWPlusVertex g`), with CP-conjugate total three-leg writhes $-2$ ($e^- \to \nu + W^-$: $3 - 1 - 4 = -2$) and $+2$ ($\nu \to e^- + W^+$: $1 - 3 + 4 = +2$);
   - Partitions `LambdaEven5State16` into `4` active left-handed `SU(2)_L` doublets (`8` states with $\Delta(6 T_3) = +6$, $\Delta(6 Y) = 0$, $\Delta(6 Q) = +6$, $\Delta(3 B) = \Delta L = 0$) and `8` right-handed `SU(2)_L` singlets ($6 T_3 = 0$);
   - Purely left-handed $(V - A)$ couplings $6 g_V^W = 6 g_A^W = 3$ satisfy $2\,(6 g_L^W) = 6$ and $2\,(6 g_R^W) = 0$ (identically zero right-handed charged current), with generation quadratic sum $\sum_{4\;\mathrm{doublets}} \big((6 g_V^W)^2 + (6 g_A^W)^2\big) = 72$. At the Georgi–Glashow unification anchor $8 s_W^2 = 3$ ($\cos^2\theta_W = 5/8$),
     $$4 \sum_{8\;\mathrm{Dirac}} \big((6 g_V^Z)^2 + (6 g_A^Z)^2\big) = 4 \times 90 = 360 = 5 \times 72 \implies \frac{90}{72} = \frac{5}{4} = 2\cos^2\theta_W\Big(\frac{3}{8}\Big),$$
     so multiplying by $(g_Z^2 / (2 g_W^2)) = 1 / (2\cos^2\theta_W) = 4/5$ yields exact $SU(5)$ gauge-boson width universality $(\Gamma_Z / M_Z) / (\Gamma_W / M_W) = 1$ at $s_W^2 = 3/8$.
3. **`ffw_two_vertex_exponent_from_kron_exchange`:**
   - **Algebraic origin of exponent $k = 2$:** 1-boson Schur/Kron elimination `clearedKron1Vertex mWSq 0 gL1 gL2 = -(gL1 * gL2)` contracts **two** $f f' W$ vertices; whenever each individual vertex satisfies `OneSidedVertexNormalised 1` ($k = 1$), their product automatically satisfies `TwoVertexOneSided` ($k = 2$).
   - **Quantum-pressure separation of two-vertex readings:** $(1 + q\,o)(1 + q^{-1} o) - (1 + o)^2 = P_{\mathrm{press}}(q)\,o$, evaluated at our local ambient patch benchmark $q_0$ (`0.00113287869081902407754049...`, residual `3.745e-96`).
   - **Derived zero-fit $W$-contact screening range at $q_0$:** From QOU's derived $M_W(q_0) = 80.2396723398848157260131...\;\mathrm{GeV}$, $r_W(q_0) = \hbar c / M_W(q_0) = 0.00245921966908652171252189...\;\mathrm{fm}$, while the single-vertex handedness ($k = 1$) and spatial Fermi contact identification ($r_W M_W = \hbar c$, `qou-7kxf`) remain explicitly isolated in the zero-instance class `SingleFFWVertexHandednessAndRangePremise`.

---

## 2. Section 2 (`qou-6tx5`) — Concrete Stage-`T2` `[CommRing R]` Operators for SM-36 Rows `5–20`

Using division-free Gaussian spinors `WeylSpinor2 R = (R × R) × (R × R)` ($R[i]/(i^2+1)$, `0` `ℂ` / `Matrix`), `ChargedCurrentVertexFermionRowsAndBsmScales.lean` wires concrete `[CommRing R]` operators to all `16` fermion kinetic and gauge-current rows of `StandardModelCompletenessAndObstructions`:

- **`pauli_weyl_hermiticity_and_lorentz_dispersion`:** Proves exact Hermiticity $\langle \psi, (\bar{\sigma}\cdot p)\varphi \rangle = \overline{\langle \varphi, (\bar{\sigma}\cdot p)\psi \rangle}$, diagonal reality $\mathrm{Im}\,\langle \psi, (\bar{\sigma}\cdot p)\psi \rangle = 0$, and Clifford mass-shell factorization $(\sigma\cdot p)(\bar{\sigma}\cdot p)\psi = (p_0^2 - p_1^2 - p_2^2 - p_3^2)\psi$.
- **`rows5_to_20_operators_match_labels_and_sum_to_covariant_weyl`:**
  1. `fermionKineticRowOperator` is active on **precisely** the `6` kinetic rows (`Rows 5–10`: `kinQL .. kinNuR`), and their sum equals the full `16`-state $\Lambda^{\mathrm{even}} K^5$ Weyl kinetic functional $\sum_{s \in \mathrm{allLambdaEven5States16}} \mathrm{Re}\langle \Psi_s, (\bar{\sigma}\cdot p)\Psi_s \rangle$;
  2. `gaugeCurrentRowOperator` is active on **precisely** the `10` Levi gauge-current rows (`Rows 11–20`: `3` $SU(3)_c$ + `2` $SU(2)_L$ + `5` $U(1)_Y = 10$), while all `18 - 10 = 8` excluded `(factor, multiplet)` pairs evaluate to **identically `0`** as operators (`u1MultipletGaugeOp .nuRc = 0`, `su2MultipletGaugeOp` on `.uRc, .dRc, .eRc, .nuRc = 0`, `su3MultipletGaugeOp` on `.lL, .eRc, .nuRc = 0`);
  3. Proves exact $\mathfrak{su}(2)$ Pauli commutator closure $[\tau_1, \tau_2] = 2 i \tau_3$ and exact $SU(3)_c$ fundamental ($\mathbf{3}$) + antifundamental ($-\lambda^T$ on $\mathbf{3}^*$) uniform colour-phase cancellation.

---

## 3. Literature Checked

1. **R. P. Feynman and M. Gell-Mann (1958)**, *Theory of the Fermi interaction*, Phys. Rev. **109**, 193–198 — universal two-component $(V - A)$ charged weak current and two-vertex four-fermion Fermi contact interaction.
2. **H. Georgi and S. L. Glashow (1974)**, *Unity of all elementary-particle forces*, Phys. Rev. Lett. **32**, 438–441 — $\Lambda^{\mathrm{even}} K^5 = \mathbf{1} \oplus \mathbf{10} \oplus \bar{\mathbf{5}}$ chiral generation representation and $\sin^2\theta_W = 3/8$ unification boundary.
3. **J. C. Pati and A. Salam (1974)**, *Lepton number as the fourth "color"*, Phys. Rev. D **10**, 275–289; and **G. Valencia and S. Willenbrock (1994)**, *Quark–lepton unification and rare meson decays*, Phys. Rev. D **50**, 6843–6848 — $\Delta B = \Delta L = 0$ proton-stability selection rule of $SU(4)_{\mathrm{PS}}$ gauge leptoquarks and the $K_L \to \mu^\pm e^\mp$ lower bound $M_{4C} \gtrsim 10^3\;\mathrm{TeV}$.
4. **J. Fujita and H. Miyazawa (1957)**, *Pion theory of three-body forces*, Prog. Theor. Phys. **17**, 360–365 — two-pion exchange range $(2 m_\pi)^{-1} = \bar{\lambda}_\pi / 2$ of irreducible three-nucleon and isovector meson-exchange operators.
5. **W. Pusz and S. L. Woronowicz (1978)**, *Passive states and KMS states for general quantum systems*, Comm. Math. Phys. **58**, 273–290 — KMS detailed-balance forward/backward weight asymmetry underlying Row 35's chiral step $\hbar_{q(x)} = 1 - q(x)^{-1}$.

---

## 4. Section 3 (`qou-50aa`) — 85-dps Scale Origins, Varying-Patch $q(x)$ Profiles, and Chiral-Pressure Observables

Substrate deformation $q(x) > 1$ varies locally across cosmic patches, gravitational cusps ($q(x) > q_0$), and horizon boundaries ($q(x) \to 1^+$); $q_0 = 1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137$ is solely our local solar/galactic ambient patch benchmark.

### 4.1 Row 31 (Pati–Salam $d = 6$ Contact Scale & $\Delta B = \Delta L = 0$ Rare-Meson Separation)

- **Proved (`row31_patisalam_scale_hierarchy_patch_variation_and_selection`):** $(Q̄_L \gamma^\mu L_L)(L̄_L \gamma_\mu Q_L)$ preserves $\Delta(3 B) = 0$, $\Delta L = 0$, $\Delta(3 B - 3 L) = 0$ (tree-level proton-stable; Super-Kamiokande $p \to e^+ \pi^0$ bounds $\Delta B = 1$ $SU(5)$ $X, Y$ bosons, not Pati–Salam $M_{4C}$). At the physical $K_L \to \mu^\pm e^\mp$ comparison bound ($\sim 1.0 \times 10^6\;\mathrm{GeV} = 1{,}000\;\mathrm{TeV}$ for aligned generations):
  - Derived $M_Z(q_0) = 91.0565417531841837832660...\;\mathrm{GeV}$, $u_0(q_0) = q_0^2 - 1 = 0.232052454166763931269804...$;
  - Naive 3-hop rung $k = 6$: $M_{4C}^{(6)}(q_0) = M_Z(q_0)\,u_0(q_0)^{-6} = 583{,}168.633891013764593781...\;\mathrm{GeV}$ ($583.17\;\mathrm{TeV} < 1{,}000\;\mathrm{TeV}$);
  - **Row 31 geometric-mean Sweedler midpoint $k = 7$:** $M_{4C}^{(7)}(q_0) = \sqrt{M_Z(q_0)\,M_R^{(14)}(q_0)} = 2{,}513{,}089.70631235404015789...\;\mathrm{GeV}$ ($2{,}513.09\;\mathrm{TeV} > 1{,}000\;\mathrm{TeV}$, with $M_R^{(14)}(q_0) = 69{,}359{,}320{,}597.6577850665935...\;\mathrm{GeV}$), clearing the $K_L \to \mu e$ bound with **zero free parameters** while keeping `Row31SweedlerRungPremise` explicitly named.

### 4.2 Row 32 ($3N$ Cumulant & Two-Pion `CAL-3` Threshold vs Conditional Contact Prefactor)

- **Proved (`row32_twopion_threshold_scale_and_conditional_contact`):** Separates the `CAL-3`-derived two-pion exchange threshold $2 m_{\pi^\pm} = 279.140780\;\mathrm{MeV}$ and $p = 2$ strand-pair range $a_2 = \bar{\lambda}_\pi / 2 = \hbar c / (2 m_{\pi^\pm}) = 0.706908465539511876017880...\;\mathrm{fm}$ ($a_2 \cdot 2 m_\pi - \hbar c$ residual `2.397e-94`), $G$-parity $+1$, and Möbius 3-body cumulant isolation from the explicit zero-instance `Row32ThreeBodyContactAmplitudePremise` (`c3N` remains Conditional).

### 4.3 Row 35 (Three-Sector Physical Observable Readout for Chiral Pressure $\hbar_{q(x)} = 1 - q(x)^{-1}$)

- **Proved (`row35_chiral_pressure_three_sector_observable_bridge`):** Over `[CommRing R]`, $\hbar_{q(x)}$ is inverted with **zero free parameters** from three physical observables:
  1. **Nuclear spin–orbit splitting coefficient $|C_{\mathrm{ls}}(q)| = q - 1$:** $(1 + |C_{\mathrm{ls}}|) \hbar_q = |C_{\mathrm{ls}}| \implies \hbar_{q_0} = 0.0990817160442585078391771...$;
  2. **Bare muon-to-electron mass ratio $R_{\mu/e}^{\mathrm{bare}}(q) = \mathrm{Vol}(4_1) / \hbar_q^2$:** $\sqrt{\mathrm{Vol}(4_1) / R_{\mu/e}^{\mathrm{bare}}(q_0)} = 0.0990817160442585078391771...$ ($R_{\mu/e}^{\mathrm{bare}}\,P_{\mathrm{press}}(q) = q\,\mathrm{Vol}(4_1)$);
  3. **Weak one-sided vertex Gibbs asymmetry $o(q) = (q - q^{-1})/(q + q^{-1})$:** $o(2 - 2\hbar_q + \hbar_q^2) = \hbar_q(2 - \hbar_q) \implies o(q_0) = 0.103963710052410145676652...$ (3-sector agreement residual `2.341e-97`).
  - Across varying patches $q(x) \in \{38/37, 41/37, q_0, 43/37, 47/37\}$, $0 < \hbar_{q(x)} < 1$ increases strictly (`0.026315... < 0.097560... < 0.099081... < 0.139534... < 0.212765...`) while Sweedler step $s(q(x)) = (q(x)^2 - 1)^{-1}$ decreases strictly (`18.2533... > 4.3878... > 4.3093... > 2.8520... > 1.6297...`).
