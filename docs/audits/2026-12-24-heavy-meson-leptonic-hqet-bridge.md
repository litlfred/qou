# Zero-Fit Heavy-Meson Leptonic Decays, Politzer–Wise HQET Scaling & Exact Isgur–Wise $R(D)/R(D^*)$ Universality (Gap #8 — Wave 9)

**Date:** 2026-12-24  
**Branch:** `antigravity/gap8-wave9-heavy-meson-leptonic-and-rd-hqet`  
**Companion Lean 4 Module (Stage-T2):** [`QOU/StandardModel/HeavyMesonLeptonicAndHQETBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyMesonLeptonicAndHQETBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))  
**Probe & Witness:**
- [`computations/standard_model/heavy_meson_leptonic_hqet_bridge_probe.py`](../../computations/standard_model/heavy_meson_leptonic_hqet_bridge_probe.py)
- [`computations/standard_model/heavy-meson-leptonic-hqet-bridge.witness.json`](../../computations/standard_model/heavy-meson-leptonic-hqet-bridge.witness.json)

---

## 1. Executive Summary & Anti-Fit Policy

Gap #8 — Wave 9 bridges QOU's light/strange hadronic sector (`#18924`–`#18982`) into the heavy-flavour ($c, b$) weak sector with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`), `FLINT_DPS = 110` certified `flint.arb` / `flint.arb_poly` ball arithmetic (serialized at `OUT_DPS = 85`, max ball radius $< 10^{-90}$), zero IEEE-754 `float64` calls, and **zero numerical quadrature** (computing all 18 relativistic $B \to D^{(*)} \ell \bar\nu$ phase-space integrals analytically via exact linear-pole partial fractions in the rationalizing $v$-variable).

All upstream inputs are loaded directly from proton-pinned QOU zero-fit witnesses (`q0Anchor = "proton"`):
- Promoted custodial $\sigma = -1$ Fermi constant $G_F$ (`#18946`, `electroweak-vev-custodial-closure.witness.json`),
- Wave-15 Bring-curve ribbon-framed $|V_{cd}| = 0.22583$, $|V_{cs}| = 0.97334$, $|V_{ub}| = 0.003790$, $|V_{cb}| = 0.040068$ (`#18921`, `bring-curve-ckm-closure.witness.json`),
- Wave-17 Koide-QOU $\tau$ lepton mass $m_\tau^{\mathrm{QOU}} = 1776.969\;\mathrm{MeV}$ (`+0.44\sigma` vs PDG `1776.93 MeV`, `#18926`, `muon-lepton-radiative-bridge.witness.json`),
- Running strong coupling $\alpha_s(m_b) = 0.22371$, $\alpha_s(m_c) = 0.36934$ (`#18955`) and heavy-quark pole/$\overline{\mathrm{MS}}$ masses $m_b^{\mathrm{2loop}} = 4678.24\;\mathrm{MeV}$, $m_c^{\mathrm{2loop}} = 1658.40\;\mathrm{MeV}$ (`#18944`).

---

## 2. Pillar 1 — Exact Hadron-Free Lepton Universality & Heavy-Meson Leptonic Decays

In $\Gamma(P^+ \to \ell^+ \nu_\ell) = \frac{G_F^2 |V_{qq'}|^2 f_P^2}{8\pi} M_P m_\ell^2 (1 - m_\ell^2/M_P^2)^2$, [`heavy_meson_lepton_universality_cancellation`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyMesonLeptonicAndHQETBridge.lean) proves exact cancellation of $G_F^2, |V_{qq'}|^2, f_P^2, 8\pi$ in
$$R_{\tau/\mu}^P \equiv \frac{\Gamma(P^+ \to \tau^+\nu_\tau)}{\Gamma(P^+ \to \mu^+\nu_\mu)} = \left(\frac{m_\tau}{m_\mu}\right)^2 \left(\frac{M_P^2 - m_\tau^2}{M_P^2 - m_\mu^2}\right)^2,$$
and `heavy_meson_lepton_universality_mass_ordering` proves strict monotonicity $R_{\tau/\mu}^{D^+} < R_{\tau/\mu}^{D_s^+} < R_{\tau/\mu}^{B^+}$.

| Observable (using QOU Koide $m_\tau$, promoted $G_F$, Bring-curve $|V_{qq'}|$) | QOU Prediction | PDG 2024 | Pull |
|---|---:|---:|---:|
| $R_{\tau/\mu}(D_s^+)$ (hadron-free, exact) | **$9.7369$** | $9.67(40)$ | **$+0.69\%$ ($+0.17\sigma$)** |
| $R_{\tau/\mu}(D^+)$ (hadron-free, exact) | **$2.6616$** | $3.21(74)$ | **$-0.74\sigma$** |
| $R_{\tau/\mu}(B^+)$ (hadron-free, exact) | **$222.57$** | SM $222.6$ | **$0.00\%$** |
| $\mathrm{BR}(D_s^+ \to \tau^+\nu)$ (with FLAG $f_{D_s}$) | **$5.19\%$** | $5.32(11)\%$ | **$-1.21\sigma$** |
| $\mathrm{BR}(D_s^+ \to \mu^+\nu)$ (with FLAG $f_{D_s}$) | **$5.33 \times 10^{-3}$** | $5.43(15) \times 10^{-3}$ | **$-0.69\sigma$** |
| $\mathrm{BR}(D^+ \to \mu^+\nu)$ (with FLAG $f_D$) | **$4.04 \times 10^{-4}$** | $3.74(17) \times 10^{-4}$ | **$+1.75\sigma$** |
| $\mathrm{BR}(B^+ \to \tau^+\nu)$ (with FLAG $f_B$) | **$0.915 \times 10^{-4}$** | $1.09(24) \times 10^{-4}$ | **$-0.73\sigma$** |

---

## 3. Pillar 2 — Politzer–Wise (1988) HQET $f_P\sqrt{M_P}$ Scaling

Between $m_c$ and $m_b$ ($n_f = 4$, $\beta_0 = 25/3$, $\gamma_0 = -4$), the leading-log Politzer–Wise (1988) / Voloshin–Shifman (1987) anomalous-dimension scaling is
$$\frac{f_B \sqrt{M_B}}{f_D \sqrt{M_D}} = \left(\frac{\alpha_s(m_b)}{\alpha_s(m_c)}\right)^{-6/25} = 1.127865.$$
In [`HeavyMesonLeptonicAndHQETBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyMesonLeptonicAndHQETBridge.lean), `politzer_wise_exponent_and_fB_lt_fD_criterion` proves that $C_{\mathrm{PW}}^2 M_D < M_B$ ($1.272 < 2.824$) forces **$f_B < f_D$ strictly despite $M_B > 2.8 M_D$**, while `heavy_quark_nlo_matching_exceeds_unity` proves that Broadhurst–Grozin (1991) 1-loop QCD matching $C_{\mathrm{NLO}} = \frac{1 - 2\alpha_s(m_b)/(3\pi)}{1 - 2\alpha_s(m_c)/(3\pi)} = 1.03353 > 1$ strictly boosts $f_B/f_D$. Adding QOU's zero-fit HQET binding-energy $1/m_Q$ shift ($\bar\Lambda = M_B - m_b^{\mathrm{2loop}} = 601.17\;\mathrm{MeV}$):

| Ratio | Politzer–Wise LL | LL + Broadhurst–Grozin NLO | NLO + QOU $1/m_Q$ ($\bar\Lambda = 601\;\mathrm{MeV}$) | FLAG 2024 |
|---|---:|---:|---:|---:|
| $f_B / f_D$ | $0.6712$ ($< 1$) | $0.6937$ ($< 1$) | **$0.9484$ ($+5.8\%$)** | $0.8962$ ($190.0/212.0$) |
| $f_{B_s} / f_{D_s}$ | $0.6830$ ($< 1$) | $0.7059$ ($< 1$) | **$0.9652$ ($+4.7\%$)** | $0.9216$ ($230.3/249.9$) |

Both FLAG 2024 ratios lie cleanly inside the zero-fit `[NLO static, NLO + 1/m_Q]` bracket.

---

## 4. Pillar 3 — Exact Closed-Form Isgur–Wise $R(D)$ and $R(D^*)$ (Zero Quadrature)

In the exact heavy-quark symmetry limit (Isgur–Wise 1989; Neubert 1994; Fajfer–Kamenik–Nišandžić 2012), [`isgur_wise_helicity_mirror_identity`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyMesonLeptonicAndHQETBridge.lean) and `isgur_wise_zero_recoil_isotropy_and_scalar_contrast` prove:
1. Exact supersymmetric helicity mirror between $B \to D$ and $B \to D^*$: $t(H_0^D)^2 = t(H_t^{D^*})^2 = (1+r)^2 \lambda$ and $t(H_t^D)^2 = t(H_0^{D^*})^2 = (1-r)^2 ((1+r)^2 - t)^2$.
2. At zero recoil $t = (1-r)^2$ ($w = 1$), $D^*$ has exact 3-polarization isotropy ($H_+^2 = H_-^2 = H_0^2 = 16 r^2$) and vanishing scalar-$\tau$ amplitude ($H_t^{D^*} = 0$), whereas $B \to D\tau\nu$ retains $t(H_t^D)^2 = 16 r^2(1-r)^2 > 0$, directly explaining why $R(D) > R(D^*)$.
3. Under $t = 1 + r^2 - r(v + 1/v)$ (`v_substitution_perfect_square_and_kallen_identity`), $\sqrt{\lambda} = r(v^2 - 1)/v$ and $\xi(w) = (2/(w+1))^n = (4v/(v+1)^2)^n$ become **pure rational functions of $v$** whose only poles are the four linear poles $v \in \{0, -1, r, 1/r\}$. Exact partial fractions in `flint.arb_poly` yield elementary closed-form antiderivatives (`0` numerical quadrature, partial-fraction residual $< 10^{-100}$):

| Isgur–Wise Form-Factor Arm ($\xi(w) = (2/(w+1))^n$) | $R(D)$ vs $e$ / vs $\mu$ | $R(D^*)$ vs $e$ / vs $\mu$ |
|---|---:|---:|
| $n = 0$ ($\xi(w) = 1$, $\rho^2 = 0$, point-like phase space) | $0.20889$ / $0.21018$ | $0.20035$ / $0.20154$ |
| $n = 1$ ($\rho^2 = 1/2$, Bjorken–Voloshin midpoint) | $0.24706$ / $0.24832$ | $0.22298$ / $0.22416$ |
| **$n = 2$ ($\rho^2 = 1$, zero-fit canonical dipole)** | **$0.29098$ / $0.29215$ ($-2.35\%$ / $-1.96\%$ vs SM)** | **$0.24616$ / $0.24731$ ($-3.09\%$ / $-2.63\%$ vs SM)** |
| HFLAV 2024 SM / Experimental Average | SM $0.298(4)$ / Exp $0.342(26)$ | SM $0.254(5)$ / Exp $0.287(12)$ |

---

## 5. Literature & Benchmark References

1. M. B. Voloshin & M. A. Shifman, *On Annihilation Constants of Mesons Consisting of a Heavy and a Light Quark*, Sov. J. Nucl. Phys. **45**, 292 (1987).
2. H. D. Politzer & M. B. Wise, *Leading Logarithms of Heavy Quark Masses in Processes with Light and Heavy Quarks*, Phys. Lett. B **206**, 681 (1988).
3. N. Isgur & M. B. Wise, *Weak Decays of Heavy Mesons in the Static Quark Approximation*, Phys. Lett. B **232**, 113 (1989); Phys. Lett. B **237**, 527 (1990).
4. J. D. Bjorken, *New Symmetries in Heavy Flavor Physics*, SLAC-PUB-5278 (1990); M. B. Voloshin, Phys. Rev. D **46**, 3062 (1992).
5. D. J. Broadhurst & A. G. Grozin, *Matching QCD and HQET Heavy–Light Currents at Two Loops and Beyond*, Phys. Lett. B **267**, 105 (1991); X. Ji & M. J. Musolf, Phys. Lett. B **257**, 409 (1991).
6. M. Neubert, *Heavy-Quark Symmetry*, Phys. Rep. **245**, 259 (1994).
7. I. Caprini, L. Lellouch, & M. Neubert, *Dispersive Bounds on the Shape of $\bar B \to D^{(*)} \ell \bar\nu$ Form Factors*, Nucl. Phys. B **530**, 153 (1998).
8. S. Fajfer, J. F. Kamenik, & I. Nišandžić, *On the $B \to D^* \tau \bar\nu_\tau$ Sensitivity to New Physics*, Phys. Rev. D **85**, 094025 (2012).
9. Y. Amhis et al. (HFLAV Collaboration), *Averages of $b$-Hadron, $c$-Hadron, and $\tau$-Lepton Properties* (2024 update).
10. Y. Aoki et al. (FLAG Collaboration), *FLAG Review 2024*, arXiv:2411.04268; S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).

---

## 6. Verification & QA Summary

- **Lean 4.24.0 (`lean-direct-cone.sh -j 1 QOU.StandardModel.HeavyMesonLeptonicAndHQETBridge`):** `done: ok=1`, `9` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `lean-best-practices-lint.py` `critical=0, major=0, minor=0`, `transcendental-boundary-audit` `0` hits.
- **Python 110/85-dps `flint.arb` probe:** `10/10` symbolic identities verified with `0` defects, `10/10` quantitative assertions passed (`allPassed = true`), max `flint.arb` ball radius $< 10^{-90}$, partial-fraction reconstruction residual $< 10^{-100}$, `0` numeric quadrature calls, `0` float64 calls (`probe-float64-guard.py --strict --diff`), `0` nonexact-compute-audit hits, `fsh-guts-deletion-guard.py` `OK`.
- **Strict 2-step SHA provenance:** `commitSha == scriptCommitSha == STEP1_SHA`, `q0Anchor = "proton"`, `engine = "flint.arb"`.
