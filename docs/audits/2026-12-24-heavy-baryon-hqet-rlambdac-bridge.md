# Zero-Fit Heavy-Baryon HQET Spectroscopy & Exact Zero-Quadrature Isgur–Wise $R(\Lambda_c)$ Bridge (Gap #8 — Wave 10)

**Date:** 2026-12-24  
**Branch:** `antigravity/gap8-wave10-heavy-baryon-hqet-and-rlambdac`  
**Companion Lean 4 Module (Stage-T2):** [`QOU/StandardModel/HeavyBaryonHQETAndRLambdaCBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyBaryonHQETAndRLambdaCBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))  
**Probe & Witness:**
- [`computations/standard_model/heavy_baryon_hqet_rlambdac_bridge_probe.py`](../../computations/standard_model/heavy_baryon_hqet_rlambdac_bridge_probe.py)
- [`computations/standard_model/heavy-baryon-hqet-rlambdac-bridge.witness.json`](../../computations/standard_model/heavy-baryon-hqet-rlambdac-bridge.witness.json)

---

## 1. Executive Summary & Anti-Fit Policy

Extending Gap #8 Wave 9 (`#18990`, heavy-meson leptonic decays & $R(D)/R(D^*)$) into the heavy-baryon ($Q q_1 q_2$) sector, Wave 10 evaluates **heavy-baryon HQET spectroscopy** ($\Lambda_Q, \Sigma_Q, \Sigma_Q^*, \Xi_Q, \Xi_Q', \Xi_Q'^*, \Omega_Q, \Omega_Q^*$ for $Q \in \{c, b\}$) and the **exact zero-quadrature Isgur–Wise semileptonic ratio $R(\Lambda_c) = \Gamma(\Lambda_b \to \Lambda_c \tau \bar\nu)/\Gamma(\Lambda_b \to \Lambda_c \ell \bar\nu)$** with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`), `FLINT_DPS = 120` certified `flint.arb` / `flint.arb_poly` ball arithmetic (serialized at `OUT_DPS = 85`, max ball radius $< 10^{-90}$), zero IEEE-754 `float64` calls, and **zero numerical quadrature**.

All upstream parameters are consumed directly from proton-pinned QOU zero-fit witnesses (`q0Anchor = "proton"`):
- Heavy-quark masses $m_b^{\mathrm{2loop}} = 4678.24\;\mathrm{MeV}$, $m_c^{\mathrm{2loop}} = 1658.40\;\mathrm{MeV}$ (`#18944`),
- Running strong coupling $\alpha_s(m_b) = 0.22371$, $\alpha_s(m_c) = 0.36934$ and Wave-19 zero-fit $M_N, M_\Delta$ (`#18955`),
- Wave-17 Koide-QOU $\tau$ lepton mass $m_\tau^{\mathrm{QOU}} = 1776.969\;\mathrm{MeV}$ (`#18926`).

---

## 2. Pillar 1 — Heavy-Baryon HQET Spectroscopy, Eichten–Hill, Savage & Diquark Laws

In [`HeavyBaryonHQETAndRLambdaCBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyBaryonHQETAndRLambdaCBridge.lean), four exact `[CommRing R]` / `[IsStrictOrderedRing R]` theorems formalize the heavy-baryon HQET mass laws:

1. **Heavy-Quark Mass-Difference Universality (`hqet_heavy_quark_mass_difference_universality`):**
   - $M(\Lambda_b) - M(\Lambda_c) = 3333.14\;\mathrm{MeV}$ vs spin-averaged meson $\bar M_B - \bar M_D = 3338.31\;\mathrm{MeV}$ (**$-0.15\%$**), $\bar\Sigma_b - \bar\Sigma_c = 3329.45\;\mathrm{MeV}$ ($-0.27\%$), $\Xi_b - \Xi_c = 3326.82\;\mathrm{MeV}$ ($-0.34\%$), $\Omega_b - \Omega_c = 3350.90\;\mathrm{MeV}$ ($+0.38\%$).
2. **Eichten–Hill (1990) Chromomagnetic Hyperfine Scaling (`eichten_hill_nf4_exponent_and_double_ratio_invariance`, `eichten_hill_baryon_hyperfine_suppression_strict`):**
   - With $n_f = 4$ ($3\beta_0 = 25$, $\gamma_{\mathrm{mag}} = 6 \implies 9/25$):
     $$\frac{M(\Sigma_b^*) - M(\Sigma_b)}{M(\Sigma_c^*) - M(\Sigma_c)} = \frac{m_c}{m_b}\left(\frac{\alpha_s(m_b)}{\alpha_s(m_c)}\right)^{9/25} = \mathbf{0.29594} \quad \text{vs PDG } \mathbf{0.30082}\;\;(\mathbf{-1.62\%}\text{, zero fits!}).$$
   - Applying this zero-fit ratio to $(\Omega_c^* - \Omega_c) = 70.7\;\mathrm{MeV}$ predicts the unmeasured bottom sextet state **$M(\Omega_b^*) - M(\Omega_b) = 20.92\;\mathrm{MeV} \implies M(\Omega_b^*) = 6067.0\;\mathrm{MeV}$** (in agreement with lattice QCD $\approx 6065\text{–}6070\;\mathrm{MeV}$).
3. **Savage (1995) Sextet Equal-Spacing & Hyperfine Sum Rules (`savage_sextet_equal_spacing_and_hyperfine_sum_rules`):**
   - Charm spin-averaged equal spacing: $\bar\Sigma_c + \bar\Omega_c = 5238.93\;\mathrm{MeV}$ vs $2\bar\Xi_c' = 5246.48\;\mathrm{MeV}$ (**$-0.14\%$**).
   - Charm hyperfine sum rule: $(\Sigma_c^* - \Sigma_c) + (\Omega_c^* - \Omega_c) = 135.29\;\mathrm{MeV}$ vs $2(\Xi_c'^* - \Xi_c') = 134.36\;\mathrm{MeV}$ (**$+0.69\%$**).
4. **Scalar-vs-Axial-Vector Diquark Splitting (`diquark_scalar_axial_two_thirds_delta_n_identity`):**
   - Exact spin-spin colour-hyperfine identity $\bar\Sigma_Q - \Lambda_Q = \frac{2}{3}(M_\Delta - M_N)$ gives $186.16\;\mathrm{MeV}$ (Wave-19 QOU masses) / $195.39\;\mathrm{MeV}$ (PDG $M_\Delta - M_N$) vs PDG $\bar\Sigma_c - \Lambda_c = 210.14\;\mathrm{MeV}$ and $\bar\Sigma_b - \Lambda_b = 206.45\;\mathrm{MeV}$ (HQET-invariant to $1.75\%$ across $c \to b$).

---

## 3. Pillar 2 — Exact Point-by-Point Meson-to-Baryon Identity & Zero-Quadrature $R(\Lambda_c)$

### 3.1 Exact Spin-Summed Meson-to-Baryon Factorization Theorem

In [`heavy_quark_meson_sum_equals_L_times_baryon_identity`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyBaryonHQETAndRLambdaCBridge.lean), we prove purely in `[CommRing R]` for ALL $(r, t)$ with $L = (1 + r)^2 - t = 2 r (w + 1)$:
$$H_{\mathrm{vec}}^2(B \to D) + H_{\mathrm{vec}}^2(B \to D^*) = L(t)\,H_{\mathrm{vec}}^2(\Lambda_b \to \Lambda_c),$$
$$H_{\mathrm{sca}}^2(B \to D) + H_{\mathrm{sca}}^2(B \to D^*) = L(t)\,H_{\mathrm{sca}}^2(\Lambda_b \to \Lambda_c).$$
At zero recoil $t = (1 - r)^2$ (`lambdab_to_lambdac_zero_recoil_isotropy_and_scalar_survival`), $H_{\mathrm{vec}}^2(\Lambda_b \to \Lambda_c) = 12 r(1-r)^2 = 3 H_{\mathrm{sca}}^2(\Lambda_b \to \Lambda_c) > 0$, combining the 3-polarization isotropy of $B \to D^*$ with the nonzero scalar-$\tau$ survival of $B \to D$.

### 3.2 Zero-Quadrature $R(\Lambda_c)$ & Two-Quark Diquark Factorization $\zeta(w) = \xi(w)^2$

Because the $[ud]_0$ diquark carries two light quarks, factorizing the baryon Isgur–Wise function as the product of two meson dipoles gives $\zeta(w) = \xi(w)^2 = (2/(w+1))^4$ ($\rho_\Lambda^2 = 2 \rho_M^2 = 2.0$, zero fitted parameters!). Evaluating all 19 relativistic phase-space integrals via exact linear-pole partial fractions in `flint.arb_poly` (`0` quadrature, partial-fraction residual `0`):

| Baryon Isgur–Wise Arm ($\zeta(w) = (2/(w+1))^n$) | $\rho_\Lambda^2$ | $R(\Lambda_c)$ vs $e$ | $R(\Lambda_c)$ vs $\mu$ | Pull vs SM $0.324(4)$ |
|---|---:|---:|---:|---:|
| $n = 0$ (point-like heavy-quark phase space) | $0.0$ | $0.22529$ | $0.22651$ | $-30.5\%$ |
| $n = 1$ (monopole) | $0.5$ | $0.24862$ | $0.24982$ | $-23.3\%$ |
| $n = 2$ (meson dipole) | $1.0$ | $0.27269$ | $0.27385$ | $-15.8\%$ |
| $n = 3$ (tripole) | $1.5$ | $0.29717$ | $0.29829$ | $-8.3\%$ |
| **$n = 4$ (two-quark diquark $\zeta = \xi^2$)** | **$2.0$** | **$0.32174$ ($-0.70\%$)** | **$0.32281$ ($-0.37\%$)** | **$-0.56\sigma$ / $-0.30\sigma$** |
| LHCb 2022 Experimental / Lattice+HQET SM | — | Exp $0.242(76)$ ($+1.05\sigma$) | SM $0.324(4)$ | — |

The self-consistent spin-summed meson ratio at meson dipole $n = 2$ yields weights $w_D = 0.256, w_{D^*} = 0.744$ (matching Bernlochner–Ligeti–Robinson–Sutcliffe 2018's $0.262, 0.738$ to $0.006$) and $R_{\mathrm{sum}} = 0.2576$ (strictly bounded $R(D^*) < R_{\mathrm{sum}} < R(D) < R(\Lambda_c)$), satisfying the BLRS (2018) normalized heavy-quark sum rule within $2.27\%$.

---

## 4. Literature & Benchmark References

1. A. De Rújula, H. Georgi, & S. L. Glashow, *Hadron Masses in a Gauge Theory*, Phys. Rev. D **12**, 147 (1975).
2. E. Eichten & B. Hill, *Static Effective Field Theory: $1/m$ Corrections*, Phys. Lett. B **243**, 427 (1990).
3. H. Georgi, B. Grinstein, & M. B. Wise, *$\Lambda_b$ Semileptonic Decay Form Factors for $m_c \neq \infty$*, Phys. Lett. B **252**, 456 (1990).
4. N. Isgur & M. B. Wise, *Heavy Baryon Weak Form Factors*, Nucl. Phys. B **348**, 276 (1991).
5. M. J. Savage, *Charmed Baryon Masses in Chiral Perturbation Theory*, Phys. Lett. B **359**, 189 (1995).
6. E. Jenkins, *Heavy Baryon Masses in the $1/m_Q$ and $1/N_c$ Expansions*, Phys. Rev. D **54**, 4515 (1996).
7. M. Karliner & J. L. Rosner, *Baryons with Two Heavy Quarks: Masses, Production, Decays, and Detection*, Phys. Rev. D **90**, 094007 (2014).
8. W. Detmold, C. Lehner, & S. Meinel, *$\Lambda_b \to p \ell^- \bar\nu_\ell$ and $\Lambda_b \to \Lambda_c \ell^- \bar\nu_\ell$ Form Factors from Lattice QCD*, Phys. Rev. D **92**, 034503 (2015).
9. F. U. Bernlochner, Z. Ligeti, D. J. Robinson, & W. L. Sutcliffe, *New Predictions for $\Lambda_b \to \Lambda_c$ Semileptonic Decays and Tests of Heavy Quark Symmetry*, Phys. Rev. Lett. **121**, 202001 (2018); Phys. Rev. D **99**, 055008 (2019).
10. R. Aaij et al. (LHCb Collaboration), *Observation of the Decay $\Lambda_b^0 \to \Lambda_c^+ \tau^- \bar\nu_\tau$*, Phys. Rev. Lett. **128**, 191803 (2022).
11. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).

---

## 5. Verification & QA Summary

- **Lean 4.24.0 (`lean-direct-cone.sh -j 1 QOU.StandardModel.HeavyBaryonHQETAndRLambdaCBridge`):** `done: ok=1`, `9` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `lean-best-practices-lint.py` `critical=0, major=0, minor=0`, `transcendental-boundary-audit` `0` hits.
- **Python 120/85-dps `flint.arb` probe:** `10/10` symbolic identities verified with `0` defects, `10/10` quantitative assertions passed (`allPassed = true`), max `flint.arb` ball radius $< 10^{-90}$, partial-fraction reconstruction residual `0`, `0` numeric quadrature calls, `0` float64 calls, `0` nonexact-compute-audit hits, `fsh-guts-deletion-guard.py` `OK`.
- **Strict 2-step SHA provenance:** `commitSha == scriptCommitSha == STEP1_SHA`, `q0Anchor = "proton"`, `engine = "flint.arb"`.
