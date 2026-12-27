# Audit: Gap #9 Wave-20 — Heavy-Quark Expansion (`HQE`) $b$- & $c$-Hadron Lifetime Hierarchy, Cubic $(m_b/m_c)^3$ Pauli-Interference Scaling & Additive 3-Channel $B_c^+$ Lifetime Collapse Bridge

- **Date:** 2026-12-24
- **Branch:** `antigravity/gap9-wave20-hqe-b-and-c-hadron-lifetime-hierarchy-and-bc`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HQEBAndCHadronLifetimeHierarchyBridge.lean` (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, 10 theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Producer:** `computations/standard_model/hqe_b_and_c_hadron_lifetime_hierarchy_probe.py` (115-dps `flint.arb` + `mpmath` cross-check, 85-dps serialization, `0` float64, `0` `import math`, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Witness:** `computations/standard_model/hqe-b-and-c-hadron-lifetime-hierarchy-bridge.witness.json` (14/14 assertions passed)

---

## 1. Executive Summary & Unification Across 5 Merged QOU Witnesses

Wave-20 unites five merged zero-fit QOU witnesses (proton anchor, `fitted_parameters = 0`, `selected = "none"`):

1. **Master Atlas (`master-atlas-80dps.witness.json`):** Proton anchor $q_0$.
2. **`#18997` (`heavy-baryon-hqet-rlambdac-bridge.witness.json`):** QOU $\alpha_s(m_b) = 0.223711$, $\alpha_s(m_c) = 0.369339$, $m_b^{\mathrm{pole,2L}} = 4.67824\;\mathrm{GeV}$, $m_c^{\mathrm{pole,2L}} = 1.65840\;\mathrm{GeV}$, $m_b^{\overline{\mathrm{MS}}} = 4.09656\;\mathrm{GeV}$, $m_c^{\overline{\mathrm{MS}}} = 1.27571\;\mathrm{GeV}$, and Koide $m_\tau = 1.77697\;\mathrm{GeV}$.
3. **Wave-9 (`heavy-meson-leptonic-hqet-bridge.witness.json`):** QOU $\bar\Lambda = M_B - m_b^{\mathrm{pole,2L}} = 0.60117\;\mathrm{GeV}$ and Politzer–Wise $f_B / f_D$.
4. **`#18969` (`weak-running-and-tau-lifetime-bridge.witness.json`):** Promoted `σ = -1` $G_F = 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$ and 2-loop ACFW $M_W = 80.35526\;\mathrm{GeV}$.
5. **Wave-18 Bring-Curve CKM (`bring-curve-cp-and-heavy-quark-bridge.witness.json`):** Stage-3A/3D $|V_{cb}|, |V_{us}|, |V_{ts}| \implies |V_{cs}|$.

### Headline Results

- **Exact QCD Asymptotic-Freedom Pauli-Interference Sign Flip (`N_c = 3`):**
  - Proved over ANY `[CommRing R]` that the color-cleared VSA Pauli-interference factor satisfies $C_1^2 + 6 C_1 C_2 + C_2^2 = 2 C_+^2 - C_-^2$:
    - Free-quark limit ($C_+ = C_- = 1$): $+1 > 0$ (constructive, would make $\tau(B^+) < \tau(B_d)$).
    - QOU RG evolution ($\alpha_s(M_W) = 0.1259 \to \alpha_s(m_b) = 0.2237 \to \alpha_s(m_c) = 0.3693$): flips sign strictly to **`-0.33908` at $m_b$** and **`-1.78186` at $m_c$ (`5.255×` stronger at charm!)**, forcing destructive interference $\tau(B^+) > \tau(B_d)$ and $\tau(D^+) > \tau(D^0)$!
- **Full Beauty & Charm Lifetime Hierarchy Across 3 Transparent QOU Mass Schemes (`selected = "none"`):**
  - **$\tau(B^+) / \tau(B_d)$:** VSA `1.0316–1.0380` and Kirk–Lenz–Rauh HQET bag benchmark `1.1090–1.1313` bracket HFLAV 2024 **`1.076 ± 0.004`**.
  - **$\tau(\Lambda_b) / \tau(B_d)$:** Exact $1/m_b^2$ chromomagnetic splitting ($\mu_G^2(B_d) = 0.3603\;\mathrm{GeV}^2$, $\mu_G^2(\Lambda_b) = 0$ spin-0 light diquark) + $1/m_b^3$ baryon weak scattering gives **`0.96731` (`-0.28σ`)** at QOU `pole2L` and **`0.96393` (`-0.85σ`)** at QOU kinetic midpoint vs HFLAV 2024 **`0.969 ± 0.006`**!
  - **Cubic $(m_b / m_c)^3$ Amplification (`22.45×–33.11×`) to $\tau(D^+) / \tau(D^0)$:** Combined with the `5.255×` stronger QCD Wilson factor at $m_c$, yields **`27.4×–50.7×`** Pauli-interference amplification over $B^+$, producing a zero-fit VSA bracket **`[1.865 (pole2L), 2.925 (MSbar)]`** (kinetic midpoint `2.256`) enclosing PDG 2024 **`2.536 ± 0.017`**!
  - **Partonic Charm Width Benchmark:** Zero-fit QOU $m_c^{\mathrm{pole,2L}} = 1.6584\;\mathrm{GeV}$ gives $\Gamma_c^{\mathrm{free}} = \mathbf{2.460\;\mathrm{ps}^{-1}}$ vs PDG $\Gamma(D^0) = 2.437\;\mathrm{ps}^{-1}$ (**`+0.9%` zero-fit match!**).
- **Additive 3-Channel $B_c^+ (\bar b c)$ Lifetime Collapse ($\Gamma_{B_c} = \Gamma_{\bar b} + \Gamma_c + \Gamma_{\mathrm{WA}}$):**
  - Strict sub-minimum $\tau(B_c^+) < \min(\tau_{\bar b}, \tau_c)$ and exact harmonic-sum ceiling $\tau(B_c^+) < \tau_{\bar b}\tau_c / (\tau_{\bar b} + \tau_c)$ certified across all 3 arms.
  - Zero-fit QOU bracket **`[0.332 (pole2L), 0.800 (MSbar)] ps`** encloses PDG `0.510 ± 0.009 ps`, with the zero-fit pole/MSbar kinetic midpoint hitting **`tau(B_c^+) = 0.5248 ps` (`+1.65σ`, `+2.9%` vs PDG)** and **`63.5%` charm-decay dominance** (`76.2%` at `pole2L`)!

---

## 2. Quantitative Table Across QOU Mass-Scheme Arms (`selected = "none"`, `fitted_parameters = 0`)

| QOU Mass-Scheme Arm | $(m_b/m_c)^3$ | $\tau(B^+)/\tau(B_d)$ (VSA / KLR) | $\tau(\Lambda_b)/\tau(B_d)$ | $\tau(D^+)/\tau(D^0)$ (VSA, amp) | $\tau(B_c^+)$ [ps] ($c$-frac) |
| :--- | ---: | ---: | ---: | ---: | ---: |
| `arm1_qou_pole_2loop` (`4.678 / 1.658 GeV`) | `22.45×` | `1.0316` / `1.1090` | **`0.9673` (`-0.28σ`)** | `1.865` (`27.4×`) | `0.332` (`76.2%`) |
| `arm3_qou_kinetic_midpoint` (`4.387 / 1.467 GeV`) | `26.75×` | `1.0346` / `1.1195` | **`0.9639` (`-0.85σ`)** | `2.256` (`36.3×`) | **`0.525` (`+1.65σ`, `63.5%`)** |
| `arm2_qou_msbar` (`4.097 / 1.276 GeV`) | `33.11×` | `1.0380` / `1.1313` | `0.9598` (`-1.53σ`) | `2.925` (`50.7×`) | `0.800` (`46.2%`) |
| **HFLAV / PDG 2024** | — | **`1.076(4)`** | **`0.969(6)`** | **`2.536(17)`** | **`0.510(9)`** |

---

## 3. Formal Lean 4.24.0 Certification (`QOU.StandardModel.HQEBAndCHadronLifetimeHierarchyBridge`)

All 10 theorems in `folio/quantum-observable-universe/lean/QOU/StandardModel/HQEBAndCHadronLifetimeHierarchyBridge.lean` compile over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 sorry`, `0` custom axioms, `0/0/0` lint):

1. `pauli_interference_wilson_identity`, `pauli_interference_free_quark_constructive`, `qcd_flips_pauli_interference_destructive`, `destructive_pauli_interference_lengthens_lifetime`: Exact `N_c = 3` identity `C_1^2 + 6 C_1 C_2 + C_2^2 = 2 C_+^2 - C_-^2`, free-quark constructive sign `+1 > 0`, QCD destructive flip `2 C_+^2 < C_-^2 => tau(Q^+) > tau(Q^0)`.
2. `cubic_pauli_interference_scaling_identity`, `charm_vs_beauty_lifetime_ratio_hierarchy`: Exact cubic $(m_b/m_c)^3$ amplification and strict hierarchy `1 < tau(B^+)/tau(B_d) < tau(D^+)/tau(D^0)`.
3. `bc_additive_three_channel_collapse`, `bc_charm_decay_dominance`: Strict sub-minimum `tau(B_c) < min(tau_b, tau_c)`, exact harmonic-sum ceiling `tau(B_c)*(tau_b + tau_c) < tau_b*tau_c`, and `> 50%` charm dominance.
4. `chromomagnetic_baryon_meson_lifetime_splitting`, `wave20_concrete_witness`: Exact $1/m_b^2$ spin-0 diquark theorem forcing `tau(Lambda_b) < tau(B_d)` and concrete `ℤ` witness.

---

## 4. Literature References

1. I. I. Bigi, N. G. Uraltsev & A. I. Vainshtein, *"Nonperturbative Corrections to Inclusive Beauty and Charm Decays: QCD Versus Phenomenological Models"*, Phys. Lett. B **293**, 430–436 (1992).
2. M. Neubert & C. T. Sachrajda, *"Spectator Effects in Inclusive Decays of Beauty Hadrons"*, Nucl. Phys. B **483**, 339–370 (1997), hep-ph/9603202.
3. M. Beneke & G. Buchalla, *"The $B_c$ Meson Lifetime"*, Phys. Rev. D **53**, 4991–5000 (1996), hep-ph/9601249.
4. E. Franco, V. Lubicz, F. Mescia & C. Tarantino, *"Lifetime Ratios of Beauty Hadrons at the Next-to-Leading Order in QCD"*, Nucl. Phys. B **633**, 212–236 (2002).
5. A. Lenz, *"Lifetimes and Heavy Quark Expansion"*, Int. J. Mod. Phys. A **30**, 1543005 (2015), arXiv:1405.3601.
6. M. Kirk, A. Lenz & T. Rauh, *"Dimension-Six Matrix Elements for Meson Mixing and Lifetimes from Sum Rules"*, JHEP **12** (2017) 068, arXiv:1711.02100.
7. J. Aebischer & J. Gratrex, *"The $B_c$ Lifetime Revisited"*, JHEP **09** (2021) 021, arXiv:2106.04593.
8. A. Lenz, M. L. Piscopo & A. V. Rusov, *"Disintegration of Beauty: A Precision Study"*, JHEP **01** (2023) 004, arXiv:2208.02643.
9. Y. Amhis et al. (HFLAV Collaboration), Phys. Rev. D **107**, 052008 (2023) & 2024 updates.
10. S. Navas et al. (Particle Data Group), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
