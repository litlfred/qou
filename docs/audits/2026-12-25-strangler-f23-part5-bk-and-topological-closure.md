# External-Formula Strangler Milestone (`#19120`): `F23` Part 5 Closure — First-Principles QOU Kaon Bag Parameter $\hat B_K^{\mathrm{QOU}}$ & Chiral-Large-$N_c$ Topological Susceptibility $\chi_{\mathrm{top}}^{\mathrm{QOU}}$

> **Relabel note (2026-12-25).** The value `m_s/m̂ = 27.1965` used below is the **retired** chiral premise P7, `3(q₀ + 1 + q₀⁻¹)²`, i.e. `3[3]²` in the half-step convention `[n]_{q^{1/2}}`; with the balanced `[3]_{q₀}` of N40 it would be 27.79. The owner retired it on 2026-12-18; the paper now uses the leading-order meson-scheme ratio `ρ = 2[3]_{q₀}[4]_{q₀} − 1 = 24.0173` ([strange ratio from the kaon–pion core](#prop:strange-ratio-from-kaon-pion-core)), itself resting on the Selected core N40. It is not a zero-fit QOU value. The original numbers are kept; rows with the current ρ are added beside them. No production value or paper statement changes. Audit: `docs/audits/2026-12-25-retired-strange-ratio-relabel.md`.


**Date:** 2026-12-25  
**Lane:** W2 — Flagship Final `F23` Closure Keystone (`F23` Part 5)  
**Branch:** `antigravity/strangler-f23-part5-bk-and-topological-closure`  
**Lean Module:** [`QOU.StandardModel.QOUKaonBagParameterBKAndLargeNcBridge`](file:///home/antigravity/qou-worktrees/w2-f23-final/folio/quantum-observable-universe/lean/QOU/StandardModel/QOUKaonBagParameterBKAndLargeNcBridge.lean) (`18` pure Stage-`T2` theorems, `0 sorry`, `0` custom axioms)  
**Bridge Probe & Witness:**
- [`computations/standard_model/qou_kaon_bag_parameter_bk_and_topological_bridge_probe.py`](file:///home/antigravity/qou-worktrees/w2-f23-final/computations/standard_model/qou_kaon_bag_parameter_bk_and_topological_bridge_probe.py)
- [`computations/standard_model/qou-kaon-bag-parameter-bk-and-topological-bridge.witness.json`](file:///home/antigravity/qou-worktrees/w2-f23-final/computations/standard_model/qou-kaon-bag-parameter-bk-and-topological-bridge.witness.json)

---

## 1. Executive Summary

This standalone keystone PR provides the first-principles QOU derivation and certified 115/85-dps witness (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`) for the final two hadronic quantities remaining in the `F23` strangler ledger — the RGI kaon bag parameter $\hat B_K^{\mathrm{QOU}}$ (with 2-loop NDR RGI running and 3-threshold short-distance $\eta_B^{\mathrm{QOU}}, \eta_{tt}^{\mathrm{QOU}}$) and the quenched + unquenched chiral-large-$N_c$ topological susceptibility $\chi_{\mathrm{top}}^{\mathrm{QOU}}$.

Per coordinator instructions, `b_mixing_and_rare_decay_fcnc_bridge_probe.py`, `witten_veneziano_u1a_and_topological_susceptibility_probe.py`, `docs/audits/external-formula-baseline.json`, and `ACCURACY.md` are left completely untouched so this PR merges cleanly without conflicting with `#19130` and `#19133`, unlocking full **`F23` retirement (`13 -> 0 [RETIRED]`)** immediately upon merge.

---

## 2. Part A — First-Principles QOU Kaon Bag Parameter $\hat B_K^{\mathrm{QOU}}$ & Short-Distance $\eta_{tt}^{\mathrm{QOU}}$

### Exact Algebraic Structure (Lean Stage-`T2`)
1. **$SU(N_c)$ Vacuum Insertion vs Strict Large-$N_c$ Limit:**
   $$4 N_c\, B_K^{\mathrm{VIA}}(N_c) = 3(N_c + 1) \iff B_K^{\mathrm{VIA}}(N_c) = \frac{3}{4}\left(1 + \frac{1}{N_c}\right),$$
   proving $B_K^{\mathrm{VIA}}(3) = 1$, strict planar large-$N_c$ limit $B_K^{(\infty)} = \frac{3}{4} = 0.75 < 1$, universal sandwich $\frac{3}{4} < B_K^{\mathrm{VIA}}(N_c) \le \frac{3}{2}$ for all $N_c \ge 1$, and strict monotonic decrease toward $3/4$ with $N_c$.
2. **Sakurai Double-VMD Chiral $1/N_c$ Meson-Loop Dressing:**
   Dressing both $V - A$ weak currents with QOU's own Sakurai vector-meson form factor $F_V(q^2) = M_\rho^2 / (q^2 + M_\rho^2)$ yields the exact closed-form loop integral
   $$I_{\mathrm{VMD2}}(s) = \int_0^s dq^2 \left(\frac{M_\rho^2}{q^2 + M_\rho^2}\right)^2 = \frac{M_\rho^2 s}{s + M_\rho^2},$$
   which satisfies the Lean-certified strict UV-finiteness and IR-softening sandwich $0 < I_{\mathrm{VMD2}}(s) < M_\rho^2$ and $I_{\mathrm{VMD2}}(s) < s$ (midpoint $I_{\mathrm{VMD2}}(M_\rho^2) = \frac{1}{2} M_\rho^2$), strictly lifting $B_K(\mu)$ above the point-like pseudoscalar loop while remaining below $3/4$:
   $$B_K^{\mathrm{bare}}(\mu) < B_K^{\mathrm{VMD2}}(\mu) < \frac{3}{4} < B_K^{\mathrm{VIA}}(3) = 1.$$
3. **Exact 2-Loop NDR RGI Constants (`Q_{ΔS=2}`, $N_c = 3$):**
   From $\gamma_0 = 4$, $\beta_0 = (33 - 2 n_f)/3$, $\beta_1 = (306 - 38 n_f)/3$, $\gamma_1^{\mathrm{NDR}} = -7 + \frac{4}{9} n_f$:
   $$6(33 - 2 n_f)^2 J_{n_f} = 13095 - 1626 n_f + 8 n_f^2 \implies J_3 = \frac{307}{162}, \quad J_4 = \frac{6719}{3750}, \quad J_5 = \frac{5165}{3174},$$
   proving strict flavour ordering $0 < J_5 < J_4 < J_3$ and strict 2-loop RGI enhancement $\mathrm{RGI}_{2\mathrm{L}} > \mathrm{RGI}_{\mathrm{LO}} > 0$.

### Zero-Fit 115/85-dps Predictions (`selected = "none"`, FLINT vs `mpmath` diff `6.32 × 10⁻¹⁰⁹`)

| Arm (`fitted_parameters = 0`) | $B_K(\mu)$ | $\mathrm{RGI}_{2\mathrm{L}}$ | $\hat B_K^{\mathrm{QOU}}$ | Pull vs FLAG 2024 (`0.7625 ± 0.0097`) |
|---|---|---|---|---|
| Arm 1: Strict Large-$N_c$ exact | `0.750000` | — | **`0.750000`** | **`-1.29σ` (`-1.64%`)** |
| Arm 2: Double-VMD at $\sqrt{s_0^{\mathrm{SVZ,QOU}}} = 1.3878\;\mathrm{GeV}$ | `0.546452` | `1.360880` | **`0.743655`** | **`-1.94σ` (`-2.47%`)** |
| Arm 3: Double-VMD at $M_\rho^{\mathrm{KSRF,QOU}} = 0.8261\;\mathrm{GeV}$ | `0.612168` | `1.288644` | **`0.788866`** | **`+2.72σ` (`+3.46%`)** |
| Arm 4: Single-VMD at $M_\rho^{\mathrm{KSRF,QOU}}$ | `0.558924` | `1.288644` | `0.720254` | `-4.36σ` (`-5.54%`) |
| Arm 5: Bare pseudoscalar (no VMD) at $M_\rho^{\mathrm{KSRF,QOU}}$ | `0.474336` | `1.288644` | `0.611250` | `-15.59σ` (VMD necessity!) |

Note that the two canonical QOU Double-VMD scales ($\sqrt{s_0^{\mathrm{SVZ,QOU}}}$ and $M_\rho^{\mathrm{KSRF,QOU}}$) strictly bracket FLAG 2024: **`0.7437 < 0.7625 < 0.7889`**!

**Pure-QOU Short-Distance RG Factors (from QOU 4-loop $\alpha_s(m_t, m_b, m_c)$):**
- $\eta_B^{\mathrm{LO,QOU}} = \alpha_s(m_t)^{6/23} = \mathbf{0.560122}$ (`+1.66%` vs NLO benchmark `0.5510`),
- $\eta_{tt}^{\mathrm{LO,3-thresh,QOU}} = \alpha_s(m_t)^{6/23}\alpha_s(m_b)^{6/25-6/23}\alpha_s(m_c)^{2/9-6/25} = \mathbf{0.587672}$ (`+1.94%` vs NLO benchmark `0.5765`),
- $\eta_{tt}^{\mathrm{NLO-RG,QOU}} = \mathbf{0.599529}$ (before finite 1-loop top-box matching).

---

## 3. Part B — Pure-QOU Chiral-Large-$N_c$ Topological Susceptibility $\chi_{\mathrm{top}}^{\mathrm{QOU}}$

1. **Quenched (Pure Yang–Mills) via QOU Borromean Cavity & FKS $\eta-\eta'$ Nonet (`#18962`, zero external meson inputs):**
   - $\chi_{\mathrm{top}}^{\mathrm{quenched,QOU}} = \frac{(f_\pi^{\mathrm{QOU}})^2}{6}\bigl((m_{\eta'}^{\mathrm{QOU}})^2 + (m_\eta^{\mathrm{QOU}})^2 - 2 (m_K^{\mathrm{QOU}})^2\bigr)$
   - $(\chi_{\mathrm{YM}}^{\mathrm{QOU}})^{1/4} = \mathbf{180.933\;\mathrm{MeV}}$ (**`-0.508σ`** vs Ce et al. 2015 `185.3 ± 8.6 MeV`; **`+0.187σ`** vs Bonati et al. 2016 `180.0 ± 5.0 MeV`!).
2. **Unquenched (Full QCD) Leutwyler–Smilga via QOU $f_\pi = \hbar_q M_p$, $m_\pi^{\mathrm{Cal3}}$, and QOU Quark-Mass Ratios (`#18962`):**
   - Exact Lean-certified AM-GM isospin ceiling $4\chi_{2f} \le f_\pi^2 m_\pi^2$ (strict inequality whenever $m_u \neq m_d$, vanishing at $m_u = 0$),
   - Exact Lean-certified 3-flavor strange-quark screening $0 < \chi_{3f} < \chi_{2f}$,
   - Exact Lean-certified quenched-vs-unquenched screening bound $2\chi_{\mathrm{full}}\Delta_{\mathrm{WV}} \le 3\chi_{\mathrm{YM}} m_\pi^2 \implies 20\chi_{\mathrm{full}} < \chi_{\mathrm{YM}}$:
   - QOU doublet arm (`z = 0.4779`, `m_s/m_hat = 27.1965`): $(\chi_{3f}^{\mathrm{QOU}})^{1/4} = \mathbf{77.596\;\mathrm{MeV}}$ (**`+1.00σ`** vs Borsanyi et al. 2016 `75.6 ± 2.0 MeV`, exact **`29.56×`** chiral light-quark topological screening!). With the current ρ = 24.0173 (relabel note) the same formula gives `77.555 MeV` (`+0.98σ`), recomputed from this probe's witness in `computations/probes/retired_rho_relabel_2026_12_25/`.

---

## 4. Literature References

1. W. A. Bardeen, A. J. Buras & J.-M. Gérard, *The $B$ Parameter Beyond the Leading Order of the $1/N$ Expansion*, Phys. Lett. B **211**, 343 (1988).
2. A. J. Buras & J.-M. Gérard, *Upper Bounds on $\varepsilon'/\varepsilon$ Parameters $B_6^{(1/2)}$ and $B_8^{(3/2)}$ from Large $N$ QCD and Other News*, Eur. Phys. J. C **74**, 2871 (2014), [arXiv:1403.4920].
3. A. J. Buras, M. Jamin & P. H. Weisz, *Leading and Next-to-Leading QCD Corrections to $\varepsilon$-Parameter and $B^0-\bar B^0$ Mixing in the Presence of a Heavy Top Quark*, Nucl. Phys. B **347**, 491 (1990).
4. E. Witten, *Current Algebra Theorems for the $U(1)$ "Goldstone Boson"*, Nucl. Phys. B **156**, 269 (1979); G. Veneziano, *$U(1)$ Without Instantons*, Nucl. Phys. B **159**, 213 (1979).
5. H. Leutwyler & A. Smilga, *Spectrum of Dirac Operator and Role of Winding Number in QCD*, Phys. Rev. D **46**, 5607 (1992).
6. Y. Aoki et al. (FLAG Collaboration), *FLAG Review 2024*, [arXiv:2411.04268]; S. Borsanyi et al., *Calculation of the Axion Mass Based on High-Temperature Lattice Quantum Chromodynamics*, Nature **539**, 69 (2016); M. Cè et al., Phys. Rev. D **92**, 074502 (2015); C. Bonati et al., JHEP **03** (2016) 155; M. Gorghetto & G. Villadoro, JHEP **03** (2019) 033.
