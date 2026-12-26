# Zero-Fit Doubly-Heavy Baryons ($\Xi_{cc}^{++}, \Xi_{bb}, \Xi_{bc}$), Heavy-Heavy $B_c / B_c^*$ Mesons & Heavy Tetraquark ($T_{cc}^+$ vs $T_{bb}^-$) Chromomagnetic Stability (Gap #8 — Wave 11)

**Date:** 2026-12-24  
**Branch:** `antigravity/gap8-wave11-doubly-heavy-baryons-bc-and-tetraquarks`  
**Companion Lean 4 Module (Stage-T2):** [`QOU/StandardModel/DoublyHeavyBaryonsBcAndTetraquarksBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/DoublyHeavyBaryonsBcAndTetraquarksBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))  
**Probe & Witness:**
- [`computations/standard_model/doubly_heavy_baryons_bc_tetraquarks_bridge_probe.py`](../../computations/standard_model/doubly_heavy_baryons_bc_tetraquarks_bridge_probe.py)
- [`computations/standard_model/doubly-heavy-baryons-bc-tetraquarks-bridge.witness.json`](../../computations/standard_model/doubly-heavy-baryons-bc-tetraquarks-bridge.witness.json)

---

## 1. Executive Summary & Anti-Fit Policy

Gap #8 — Wave 11 extends QOU's heavy-flavour HQET chain (`#18990`, `#18997`) to **doubly-heavy baryons** ($\Xi_{cc}^{++}, \Xi_{cc}^*, \Omega_{cc}^+, \Xi_{bb}, \Xi_{bb}^*, \Xi_{bc}$), **heavy-heavy $B_c / B_c^*$ mesons**, and **$I = 0, J^P = 1^+$ heavy tetraquarks** ($T_{cc}^+$ vs $T_{bb}^-$) using **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`), `FLINT_DPS = 110` certified `flint.arb` ball arithmetic (serialized at `OUT_DPS = 85`, max ball radius $< 10^{-90}$), zero IEEE-754 `float64` calls, and zero numeric quadrature.

Upstream inputs are consumed directly from proton-pinned QOU zero-fit witnesses (`q0Anchor = "proton"`):
- Heavy-quark 2-loop pole masses $m_c^{\mathrm{2loop}} = 1658.40\;\mathrm{MeV}$, $m_b^{\mathrm{2loop}} = 4678.24\;\mathrm{MeV}$ (`#18944`),
- Running strong couplings $\alpha_s(m_c) = 0.36934$, $\alpha_s(m_b) = 0.22371$, proton mass $M_p$ ($m_q^{\mathrm{meson}} = M_p/3 = 312.76\;\mathrm{MeV}$), strange shift $\Delta m_s^{\mathrm{QOU}} = (m_K - m_\pi)/2 = 177.05\;\mathrm{MeV}$, and Wave-19 baryon masses (`#18955`).

---

## 2. Pillar 1 — $SU(3)_c$ Color-Casimir Half-Rule, Savage–Wise Theorem & Doubly-Heavy Baryons

In [`DoublyHeavyBaryonsBcAndTetraquarksBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/DoublyHeavyBaryonsBcAndTetraquarksBridge.lean), `su3_color_casimir_diquark_half_rule` and `su3_color_channel_attraction_repulsion_order` prove purely in `[CommRing R]` / `[IsStrictOrderedRing R]` that the $SU(3)_c$ color-interaction eigenvalues satisfy
$$\langle\lambda_i \cdot \lambda_j\rangle_{\mathbf{1}} = -\frac{16}{3} < \langle\lambda_i \cdot \lambda_j\rangle_{\mathbf{3}^*} = -\frac{8}{3} < 0 < \langle\lambda_i \cdot \lambda_j\rangle_{\mathbf{6}} = +\frac{4}{3},$$
establishing the exact **half-rule** $B(Q_1 Q_2)_{\mathbf{3}^*} = \frac{1}{2} B(Q_1 \bar Q_2)_{\mathbf{1}}$ (`B(cc) = 128.03 MeV`, `B(bb) = 278.17 MeV`, `B(bc) = 196.91 MeV` using $m_q^{\mathrm{meson}} = M_p/3$), the Coulombic quarter-rule `4 E_Coul(3*) = E_Coul(1)`, and the **Savage–Wise (1990) heavy-quark–diquark hyperfine theorem** (`savage_wise_heavy_diquark_three_fourths_hyperfine_theorem`):
$$M(\Xi_{QQ}^*) - M(\Xi_{QQ}) = \frac{3}{4}\,\bigl(M(P_Q^*) - M(P_Q)\bigr) \implies \Delta(\Xi_{cc}) = 105.45\;\mathrm{MeV}, \quad \Delta(\Xi_{bb}) = 34.01\;\mathrm{MeV}.$$

| Doubly-Heavy Baryon | Zero-Fit Prediction (PDG $M_N, M_\Delta$ arm) | Zero-Fit Prediction (Wave-19 QOU arm) | Benchmark (LHCb / Lattice QCD) |
|---|---:|---:|---:|
| $M(\Xi_{cc}^{++})$ | **$3596.34\;\mathrm{MeV}$ ($-0.69\%$)** | $3589.47\;\mathrm{MeV}$ ($-0.88\%$) | $3621.40(78)\;\mathrm{MeV}$ (LHCb 2017) |
| $M(\Xi_{cc}^*)$ (Savage–Wise) | **$3701.79\;\mathrm{MeV}$** | $3694.92\;\mathrm{MeV}$ | $\sim 3727\;\mathrm{MeV}$ (Lattice) |
| $M(\Omega_{cc}^+)$ ($+\Delta m_s^{\mathrm{QOU}}$) | **$3773.39\;\mathrm{MeV}$** | $3766.52\;\mathrm{MeV}$ | $3738\text{–}3778\;\mathrm{MeV}$ (Lattice) |
| $M(\Xi_{bb})$ | **$10153.69\;\mathrm{MeV}$ ($+0.11\%$, $+0.36\sigma$)** | $10146.82\;\mathrm{MeV}$ ($+0.13\sigma$) | $10143(30)\;\mathrm{MeV}$ (Lattice) |
| $M(\Xi_{bb}^*)$ (Savage–Wise) | **$10187.70\;\mathrm{MeV}$** | $10180.83\;\mathrm{MeV}$ | $\sim 10178\;\mathrm{MeV}$ (Lattice) |
| $M(\Xi_{bc})$ ($S_{bc} = 0$) | **$6902.52\;\mathrm{MeV}$ ($-0.58\%$)** | $6895.64\;\mathrm{MeV}$ ($-0.68\%$) | $6943(33)\;\mathrm{MeV}$ (Lattice) |

---

## 3. Pillar 2 — Heavy-Heavy $B_c / B_c^*$ Mesons & AM–HM Coulomb Convexity

Because $\mu_{cb} = \frac{m_c m_b}{m_c + m_b} < \frac{m_c + m_b}{4}$ for $0 < m_c < m_b$ (`bc_am_hm_reduced_mass_and_hyperfine_suppression`, `bc_coulomb_convexity_mass_bound`), $B_c$ is strictly less bound than the arithmetic mean of charmonium and bottomonium:
$$2 \bar M(B_c) > \bar M(c\bar c) + \bar M(b\bar b), \qquad 2 M(B_c) - (M(\eta_c) + M(\eta_b)) = +166.34\;\mathrm{MeV} > 0\;\;(\text{PDG}).$$
Simultaneously, the Coulombic wave-function factor suppresses the $B_c$ hyperfine splitting strictly below the geometric mean $\sqrt{\Delta_{c\bar c}\Delta_{b\bar b}} = 83.50\;\mathrm{MeV}$:
$$\Delta(B_c) = \sqrt{\Delta_{c\bar c}\,\Delta_{b\bar b}}\,\left(\frac{2\sqrt{m_c m_b}}{m_c + m_b}\right)^3 = \mathbf{56.74\;\mathrm{MeV}} \quad (\mathbf{+0.91\sigma} \text{ vs HPQCD } 54 \pm 3\;\mathrm{MeV}),$$
giving **$M(B_c^+) = 6240.69\;\mathrm{MeV}$ ($-0.54\%$ vs PDG $6274.47(32)\;\mathrm{MeV}$)** and **$M(B_c^*) = 6297.42\;\mathrm{MeV}$** (AM–HM Coulomb arm; running-$\alpha_s$ arm $6226.64 / 6283.37\;\mathrm{MeV}$).

---

## 4. Pillar 3 — Heavy Tetraquarks ($T_{cc}^+$ vs $T_{bb}^-$) Chromomagnetic Stability

Combining the good $I = 0, S = 0$ light diquark $[ud]_0$ ($M([ud]_0) = (5 M_N - M_\Delta)/6 = 577.10\;\mathrm{MeV}$) with a color-$\mathbf{3}^*$ heavy $S = 1$ diquark $[QQ]$ yields the exact Karliner–Rosner (2017) binding energy relative to the $P_Q P_Q^*$ threshold:
$$\Delta E(T_{QQ}) = M(T_{QQ}) - \bigl(M(P_Q) + M(P_Q^*)\bigr) = C_0 - B(QQ) + \frac{1}{8}\Delta_{Q\bar Q} + \frac{1}{2}\Delta_{P_Q}.$$
In [`DoublyHeavyBaryonsBcAndTetraquarksBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/DoublyHeavyBaryonsBcAndTetraquarksBridge.lean), `karliner_rosner_tetraquark_stability_criterion` proves $\Delta E(T_{QQ}) < 0 \iff C_0 + H_{\mathrm{hf}} < B(QQ)$, and `tetraquark_strict_binding_monotonicity_tbb_lt_tcc` proves strictly $\Delta E(T_{bb}^-) < \Delta E(T_{cc}^+)$ as $B(QQ)$ grows ($128.0 \to 278.2\;\mathrm{MeV}$) while $H_{\mathrm{hf}}$ shrinks ($84.4 \to 30.4\;\mathrm{MeV}$):

| Heavy Tetraquark ($I = 0, J^P = 1^+$) | Zero-Fit $M(T_{QQ})$ | Threshold $P_Q P_Q^*$ | Binding $\Delta E(T_{QQ})$ | Benchmark |
|---|---:|---:|---:|---:|
| **$T_{cc}^+$ ($cc\bar u\bar d$)** | **$3881.92\;\mathrm{MeV}$ ($+0.18\%$)** | $3875.10\;\mathrm{MeV}$ ($D^0 D^{*+}$) | **$+6.82\;\mathrm{MeV}$ (at threshold!)** | LHCb $3874.83\;\mathrm{MeV}$ ($\Delta E = -0.36\;\mathrm{MeV}$); KR17 $3882(12)$ |
| **$T_{bb}^-$ ($bb\bar u\bar d$)** | **$10391.64\;\mathrm{MeV}$** | $10604.47\;\mathrm{MeV}$ ($B^0 B^{*+}$) | **$-212.83\;\mathrm{MeV}$ (deeply bound!)** | KR17 $-215(12)\;\mathrm{MeV}$ ($+0.18\sigma$); Lattice $-143$ to $-190\;\mathrm{MeV}$ |

---

## 5. Literature & Benchmark References

1. H. J. Lipkin, *Triality, Exotics and the Dynamical Basis of the Quark Model*, Phys. Lett. B **45**, 267 (1973).
2. A. De Rújula, H. Georgi, & S. L. Glashow, *Hadron Masses in a Gauge Theory*, Phys. Rev. D **12**, 147 (1975).
3. R. A. Bertlmann & A. Martin, *Inequalities on Heavy Quark–Antiquark Systems*, Nucl. Phys. B **168**, 111 (1980).
4. M. J. Savage & M. B. Wise, *Spectrum of Baryons with Two Heavy Quarks*, Phys. Lett. B **248**, 177 (1990).
5. S. Fleming & T. Mehen, *Doubly Heavy Baryons, Heavy Quark–Diquark Symmetry and NRQCD*, Phys. Rev. D **73**, 034502 (2006).
6. M. Karliner & J. L. Rosner, *Baryons with Two Heavy Quarks: Masses, Production, Decays, and Detection*, Phys. Rev. D **90**, 094007 (2014).
7. M. Karliner & J. L. Rosner, *Discovery of Doubly-Charmed $\Xi_{cc}$ Baryon Implies a Stable ($bb\bar u\bar d$) Tetraquark*, Phys. Rev. Lett. **119**, 202001 (2017).
8. E. J. Eichten & C. Quigg, *Heavy-Quark Symmetry Implies Stable Heavy Tetraquark Mesons $Q_i Q_j \bar q_k \bar q_l$*, Phys. Rev. Lett. **119**, 202002 (2017).
9. R. Aaij et al. (LHCb Collaboration), *Observation of the Doubly Charmed Baryon $\Xi_{cc}^{++}$*, Phys. Rev. Lett. **119**, 112001 (2017); *Observation of an Exotic Narrow Doubly Charmed Tetraquark*, Nature Phys. **18**, 751 (2022).
10. R. J. Dowdall et al. (HPQCD Collaboration), Phys. Rev. D **86**, 094510 (2012); S. Navas et al. (PDG 2024), Phys. Rev. D **110**, 030001 (2024).

---

## 6. Verification & QA Summary

- **Lean 4.24.0 (`lean-direct-cone.sh -j 1 QOU.StandardModel.DoublyHeavyBaryonsBcAndTetraquarksBridge`):** `done: ok=1`, `9` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `lean-best-practices-lint.py` `critical=0, major=0, minor=0`, `transcendental-boundary-audit` `0` hits.
- **Python 110/85-dps `flint.arb` probe:** `10/10` symbolic identities verified with `0` defects, `10/10` quantitative assertions passed (`allPassed = true`), max `flint.arb` ball radius $< 10^{-90}$, `0` numeric quadrature calls, `0` float64 calls, `0` nonexact-compute-audit hits, `fsh-guts-deletion-guard.py` `OK`.
- **Strict 2-step SHA provenance:** `commitSha == scriptCommitSha == STEP1_SHA`, `q0Anchor = "proton"`, `engine = "flint.arb"`.
