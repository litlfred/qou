# Pre-Registration: Whole-Nucleus Colour-Fidelity Slots $k \ge 2$ on $K_2, K_3, K_4$ & Activated-Eigenvalue Spectral Current Multipliers (2026-12-01)

Branch: `claude/k4-colour-tower-slots-k2-probe-20261201` (following `PR #10804` / Bean `qou-94jv`, parent epic `qou-ijm3`, milestone `qou-0uga`).
Written, committed, and pushed **before** evaluating any $k \ge 2$ whole-nucleus binding energies on $K_3, K_4$ or spectral-multiplier combinations (`free_parameters = 0`).

---

## 1. Two Forward Questions Tested (Zero Fitted Parameters)

In `PR #10804` (`computations/probes/symmetry_energy/whole-nucleus-weight-state.witness.json`), evaluating the fundamental slot $k = 1$ of the provisionally adopted colour-fidelity mass tower (`def:mass-tower-colour-fidelity` / `QOU.MTower.ColourFidelity`) on loopy complete-graph $\gamma\gamma$ words $K_A$ ($\beta_1(K_2) = 0$, $\beta_1(K_3) = 1$, $\beta_1(K_4) = 3$) established two exact facts in Cell G ($V^3$ Borromean nucleons):
1. **Shape (`Gap #2`):** Non-abelian $SU_q(2)$ loop holonomy breaks both the classical Kirchhoff concavity ceiling (`Cushion.lean`: $D(3)/D(2) \le 2$, $D(4)/D(2) \le 3$) and naive $\binom{A}{2}$ pairwise edge additivity, giving $B_1(K_3)/B_1(K_2) = 3.6855$ (`over`) / $3.6587$ (`under`) in the $T_z$ weight state (matching `AME2020` mirror mean $3.6411$ to $+1.22\%$ / $+0.48\%$) and $B_1(K_4)/B_1(K_2) = 8.3134$ (`over`) / $8.2136$ (`under`) on 12-strand ${}^4\mathrm{He}$ (`+38.6%` super-pairwise above $6$ edges and $2.77\times$ Kirchhoff $3.0$, **yet $-34.6\%$ short of `AME2020` $12.7196$**).
2. **Scale (`Gap #1`):** In scored unit $Q_\beta(n) = 0.78234\;\mathrm{MeV}$, $B_1(K_2) = 0.00103351\;\mathrm{MeV}$ ($T_z$ weight) and $0.00160798\;\mathrm{MeV}$ (Markov), leaving a dimensionless scale deficit of $2152.4\times$ ($T_z$ weight) / $1383.5\times$ (Markov) against `AME2020` $B({}^2\mathrm{H}) = 2.224566\;\mathrm{MeV}$ ($3293\times$ at ${}^4\mathrm{He}$).

This probe tests two strictly parameter-free forward hypotheses:
- **Question A (Colour-Fidelity Slots $k \ge 2$ on $K_2, K_3, K_4$):**
  1. Does adding spin-$1$ colour slot $k = 2$ ($S^2 V$, and $k = 3$ on $K_2, K_3$) under the adopted colour weights $w_k$ move the chart-free ratio $B_{\le K}(K_4)/B_{\le K}(K_2)$ from $8.313\times$ *closer* to $12.720\times$, hold it flat, or reduce it — and does $B_{\le K}(K_3)/B_{\le K}(K_2)$ stay inside the `AME2020` mirror interval $[3.469, 3.813]$?
  2. By what exact factor $B_{\le K}(K_A) / B_1(K_A)$ does summing slots $1 \le k \le K$ increase absolute binding in Cell G, and does the $\sim 10^3\times$ MeV scale gap persist across higher colour slots (isolating the missing factor to the prefactor / loop-current amplitude $I^2$)?
- **Question B (Spectral Transform / $q$-Averaged Activated-Eigenvalue Multipliers $\mathcal{M}_{\mathrm{spec}}(q_0)$):**
  Does a canonical parameter-free spectral sum over activated ($k \ge 1$) tower modes or Jucys–Murphy content eigenvalues on $H_{3A}(q_0)$ match the missing loop-current amplitude $I^2$ on $B({}^2\mathrm{H})$ and $B({}^3\mathrm{H}, {}^3\mathrm{He}, {}^4\mathrm{He})$ without tuning?

---

## 2. Exact Pre-Registered Definitions (`free_parameters = 0`)

### 2.1 Words, Boundary-Factored Recoupling, and Precision
- **Precision:** Pure `mpmath` at `WORK_DPS = 85` (`>= 80` dps floor; `OUT_DPS = 40` serialized; exact 105-digit fixed-point integer matrix kernel cross-checked to $< 10^{-80}$ against pure `mpmath` and `f6b_colour_tower_probe.J`), zero `float64`, zero `numpy` imports, `q0Anchor = "proton"` (`Q_50_DIGIT_STR`).
- **Words (identical to `PR #10804`):**
  - $K_2$ (${}^2\mathrm{H}$, $n = 6$, $\beta_1 = 0$, 1 bond): slots $k \in \{1, 2, 3\}$ (Cells G and P).
  - $P_3$ ($\beta_1 = 0$, 2 bonds) & $K_3$ (${}^3\mathrm{H}, {}^3\mathrm{He}$, $n = 9$, $\beta_1 = 1$, 3 bonds, `over` & `under`): slots $k \in \{1, 2, 3\}$ in Cell G (and $k \in \{1, 2\}$ in Cell P).
  - $P_4$ ($\beta_1 = 0$, 3 bonds) & 12-strand $K_4$ (${}^4\mathrm{He}$, $n = 12$, $\beta_1 = 3$, 6 bonds, `D+D pairing a` `over` & `under` plus `3H+p` `over` route-invariance check): slots $k \in \{1, 2\}$ in Cell G.
- **Exact Hecke Boundary Factorization:**
  Because $[\text{block}[A-1],\, \text{block}[m]] = 0$ for $0 \le m \le A-2$ in $H_{3A}(q_0)$,
  $$W = \text{block}[0] \cdot \text{block}[A-1] \cdot M_{\mathrm{core}}, \qquad M_{\mathrm{core}} = \text{block}[1]\cdots\text{block}[A-2] \cdot W_{\mathrm{bonds}},$$
  where $M_{\mathrm{core}}$ uses only generators $g \in \{2, \dots, 3A-3\}$ and is strictly block-diagonal in $(j_2, j_{3A-1})$ and independent of $J = j_{3A}$. Exact equality against unfactored sequential recoupling is enforced as a witness assertion (`< 1e-80`).

### 2.2 States and Colour Measures on $V_k^{\otimes n} = \bigoplus_J V_J \otimes \mathcal{M}_J$
- **States $\phi$:**
  1. `markov`: $\omega_J^{\mathrm{Markov}} = [J+1]_{q_0}$ (`def:mass-tower-colour-fidelity`).
  2. `weight`: $\omega_J^{\mathrm{weight}}(w_k) = \mathbf{1}_{J \ge |w_k|,\; J \equiv w_k \pmod 2}$ with cabled weight $w_k = k(Z - N)$ ($w_k = 0$ for ${}^2\mathrm{H}$ and ${}^4\mathrm{He}$ at every $k$; $|w_k| = k$ for ${}^3\mathrm{H}/{}^3\mathrm{He}$, with $w = 0$ parity control also recorded at $k = 2$).
- **Colour Weights $w_k$ ($B_{\le K} = \sum_{k=1}^K w_k B^{(k)}$):**
  1. **Primary (`colour_fidelity`, `ColourFidelity.colourWeight`):** $w_k^{\mathrm{CF}} = \tau(P_k) = \frac{[k+1]_{q_0}}{[2]_{q_0}^k}$ ($w_1 = 1$, $\sum_{k \ge 1} w_k^{\mathrm{CF}} = [2]_{q_0}^2 - 1$).
  2. **Secondary (`molien_onerow`, `F12i` Plancherel weight normalised to $w_1 = 1$):** $\tilde m_k = \frac{m_{(k)}}{m_{(1)}} = \frac{q_0^{-k(k-1)/2}}{[k]_{q_0}!}$ where $m_{(k)} = 1 / P_{S_k}(q_0^2)$.

### 2.3 Pre-Registered Spectral-Current Multipliers $\mathcal{M}_{\mathrm{spec}}(q_0)$ (`free_parameters = 0`)
Each closed-form spectral sum over activated ($k \ge 1$) modes is verified against direct high-precision series summation (`< 1e-75`) and multiplied into both $B_1(K_A)$ and $B_{\le 2}(K_A) / \sum_{k=1}^2 w_k^{\mathrm{CF}}$ (normalised tower average) in scored unit $Q_\beta(n)$:
1. **`S1_reeb_casimir_back`:** $\sum_{k=1}^\infty k^2 q_0^{-(k-1)} = \frac{1 + q_0^{-1}}{\hbar_q^3}$, $\hbar_q = 1 - q_0^{-1}$.
2. **`S2_reeb_casimir_fwd`:** $q_0 \sum_{k=1}^\infty k^2 q_0^{-(k-1)} = \frac{1 + q_0}{\hbar_q^3}$.
3. **`S3_twostrand_casimir`:** $\sum_{k=1}^\infty k^2 q_0^{-2(k-1)} = \frac{1 + q_0^{-2}}{(1 - q_0^{-2})^3}$.
4. **`S4_qint_casimir_q3`:** $\sum_{k=1}^\infty [k]_{q_0}^2 q_0^{-3(k-1)} = \frac{1}{h^2}\bigl(\frac{q_0^2}{1 - q_0^{-1}} - \frac{2}{1 - q_0^{-3}} + \frac{q_0^{-2}}{1 - q_0^{-5}}\bigr)$ (minimal integer-exponent convergent Reeb damping for $[k]_{q_0}^2 \sim q_0^{2k}/h^2$).
5. **`S5_su2_casimir_reeb`:** $\sum_{k=1}^\infty \frac{k(k+2)}{3} q_0^{-(k-1)} = \frac{3 - q_0^{-1}}{3\hbar_q^3}$ ($SU(2)$ spin-$k/2$ Casimir normalised to $1$ at $k = 1$).
6. **`S6_hecke_jm_content_avg`:** Two-row $H_{3A}(q_0)$ Jucys–Murphy activated quadratic content average $\langle \sum_{\square \in \lambda} [c(\square)]_{q_0}^2 \rangle_\phi$ across $A = 2, 3, 4$ relative to $A$ free nucleons.

### 2.4 Pre-Registered Non-Abelian Yekutieli Stokes Tetrahedron-to-Facet ($K_4 = \Delta^3 \to \Delta^2$) Candidates (`free_parameters = 0`)
Added prior to any $A = 4$ numerical run (`qou-rmkn` owner addendum, testing whether 2-complex Yekutieli facet holonomy or Kron apex-folding frustration closes the $K_4$ 1-skeleton gap $8.3134\times \to 12.7196\times$ while leaving $K_3 = \Delta^2$ untouched):
1. **`Y1a_facet_over_cycle_4_3`:** Pure 2-skeleton facet-to-1-cycle ratio $\frac{F(\partial\Delta^3)}{\beta_1(K_4)} = \frac{4}{3}$ applied to $B_1(K_4)/B_1(K_2)$ (leaving $K_3$ invariant since $F(\Delta^2)/\beta_1(K_3) = 1/1 = 1$).
2. **`Y1b_fourth_facet_holonomy_add`:** Adding the 4th (closed-surface $\pi_2(\partial\Delta^3)$) triangular facet holonomy excess $\frac{1}{3}\bigl(B_1(K_4) - 6\,B_1(K_2)\bigr)$ to $B_1(K_4)$ (`6` edges $+ 4$ facet holonomies vs `6` edges $+ 3$ cycle holonomies).
3. **`Y1c_12strand_4kite_surface_word`:** Direct 12-strand slot-1 evaluation $B_1(W_{\partial\Delta^3}) / B_1(K_2)$ on the 4-plaquette Yekutieli boundary word $W_{\partial\Delta^3} = \text{free}_{12}\cdot (\partial F_0)(\partial F_1)(\partial F_2)(\partial F_3)$ (`over` and `under`), where each of the 4 triangular faces of $\Delta^3$ is traversed once (each edge of $K_4$ traversed twice across its two incident faces).
4. **`Y2a_hoefsmit_v21_kron_frustration` (`Guard 1` quadratic Frobenius norm):** Eliminating apex $v_0$ ($d_0 = 3$) of unit-conductance $K_4$ onto base $\Delta^2$ yields parallel Schur-complement conductance $g_{\mathrm{apex}} = \frac{1}{3}$ alongside $g_{\mathrm{dir}} = 1$, with harmonic frustration weight $\kappa_{K_4} = \frac{1 \cdot (1/3)}{1 + 1/3} = \frac{1}{4}$ per base edge ($\sum_{(i,j)\in\partial\Delta^2} \kappa_{K_4} = \frac{3}{4}$, and $0$ on $K_2, K_3$). On the 2-dimensional orthogonal Hoefsmit module $V_{(2,1)}(q_0)$ ($k = 1, n = 3, J = 1$), we evaluate $\mathcal{E}_{\mathrm{Kron}}^{(2,1)} = \sum_{(i,j)\in\partial\Delta^2}\frac{1}{4}\|I_2 - K_{ij}\|_F^2$ for both the framed elementary commutator $K_{ij} = \tilde\sigma_0\tilde\sigma_1\tilde\sigma_0^{-1}\tilde\sigma_1^{-1}$ and the Borromean $V^3$ holonomy, mapping into the slot-1 tower chart via $\Delta M_{\mathrm{Kron}} = f(1/(1 + \frac{1}{2}\mathcal{E}_{\mathrm{Kron}}^{(2,1)})) - f(1)$.
5. **`Y2b_9strand_gg_kite_kron_frustration` (`Guard 1` on 9-strand $\gamma\gamma$ lateral kite):** Evaluates the exact normalised quadratic Frobenius frustration $\mathcal{F}_{\triangle}^{\gamma\gamma} = \frac{1}{\phi(1)}\|I - \rho_9(\text{bond}_{01}\text{bond}_{12}\text{bond}_{02})\|_F^2$ on the $T_z$ weight space of $V_1^{\otimes 9}$ (multiplied by $\sum_{\partial\Delta^2}\kappa_{K_4} = \frac{3}{4}$), alongside the macroscopic folded-facet sum $\bigl(B_1(K_4) + \frac{3}{4}\,B_1(K_3)\bigr)/B_1(K_2)$.
6. **`Y3_hinge_fold_q_tetrahedron` (Hinge-fold $\Delta_q^3 \xrightarrow{e_{12}} \Delta_q^2$ onto `[1, 2, 2]` facet):** Folding $F_1 = [v_0, v_1, v_2]$ over hinge $e_{12} = (v_1, v_2)$ onto $F_2 = [v_3, v_1, v_2]$ merges unit $K_4$ into the `[1, 2, 2]` single facet whose wing conductance jumps by $\frac{8/3}{2} = \frac{4}{3}\times$, while merging the two pairs of wing edges with parallel weight $\frac{1\cdot 1}{1+1} = \frac{1}{2}$ each and trapping the non-abelian Yekutieli Stokes holonomies of the two collapsed cheek facets $K_L = U_{13}U_{30}U_{01}$ and $K_R = U_{32}U_{20}U_{03}$ ($H_1 = K_L^{-1} K_R^{(v_1)} H_2$, $\Delta E_{\mathrm{hinge}} = \frac{1}{2}(\|I - K_L\|_F^2 + \|I - K_R\|_F^2) \ge \frac{1}{4}\|I - H_1 H_2^{-1}\|_F^2$). We evaluate: (a) wing conductance jump $\frac{4}{3}\frac{B_1(K_4)}{B_1(K_2)}$ alone and plus the trapped cheek facet loop-holonomy excess ($1\times$ and $2\times$ per-facet excess $\Delta_{\triangle}$); (b) exact 12-strand `[1, 2, 2]` hinge-folded $\gamma\gamma$ word ($V^3$ on hinge $e_{12}$, doubled $V^6$ on merged wings); and (c) microscopic Hoefsmit $V_{(2,1)}(q_0)$ ($B_4 \twoheadrightarrow B_3$) and $H_4(q_0)$ $V_{(2,2)}, V_{(3,1)}$ hinge-fold Frobenius energies $\Delta E_{\mathrm{hinge}}$.

---

## 3. Reporting & Anti-Fit Rules
- All `AME2020` binding energies and `Cushion.lean` Kirchhoff ceilings enter **strictly after** derivation as unit-free `Predicted / Measured` ratios, `%` errors, and honest epistemic verdict buckets (`Derived`, `Conditional`, `Discrepant` / `Open`).
- No candidate is selected post-hoc into scored production rows without an owner ruling; both positive hits and negative misses are recorded verbatim in the witness and audit document.
