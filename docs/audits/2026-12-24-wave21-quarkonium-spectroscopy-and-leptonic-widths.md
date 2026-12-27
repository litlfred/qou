# Wave 21 Audit: Zero-Fit Charmonium & Bottomonium Spectroscopy, Fine-Structure $R_\chi$ Ratio & Van Royen–Weisskopf Leptonic Widths

- **Date:** 2026-12-24
- **Scope:** Zero-fit heavy quarkonium spectroscopy (`J/ψ, ψ(2S), ψ(3S), χ_{c0,1,2}, Υ(1S,2S,3S), χ_{b0,1,2}(1P,2P)`), exact $1P$ spin-orbit + tensor Breit–Fermi fine-structure ratio $R_\chi$ (Thomas-precession scalar-confinement proof), Cornell virial & Quigg–Rosner $2S-1S$ crossover, and Barbieri–Gatto–Kögerler–Kunszt (BGKK) NLO-QCD Van Royen–Weisskopf leptonic widths $\Gamma(V \to e^+e^-)$.
- **Lean module (Stage `T2`, `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `transcendental-boundary` hits):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/QuarkoniumSpectroscopyAndLeptonicWidthBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/QuarkoniumSpectroscopyAndLeptonicWidthBridge.lean)
- **85-dps certified probe & witness (`python-flint` 384-bit `flint.arb` / `flint.arb_mat.eig()` + `mpmath` 100-dps `mp.eigh()` cross-check, `q0Anchor = "proton"`, zero quadrature):**
  [`computations/standard_model/quarkonium_spectroscopy_and_leptonic_width_bridge_probe.py`](../../computations/standard_model/quarkonium_spectroscopy_and_leptonic_width_bridge_probe.py) → `computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json`
- **Epistemic protocol:** `free_parameters = 0`, `selected = "none"`, zero fitted Cornell potential parameters (uses ONLY QOU's own `m_c^{1L}`, `m_b^{2L}`, 2-loop `α_s(μ)`, Wilson string tension `σ_{S3}, σ_{S5b}` from `#sm8w`, and Form C `α` from Dyson resummation), zero float64 arithmetic, zero numerical quadrature.

---

## 1. Executive Summary

### 1.1 Exact $1P$ Triplet Fine Structure & Thomas-Precession Scalar-Confinement Dichotomy
1. **Exact Center-of-Gravity & Breit–Fermi Inversion (`triplet_1P_center_of_gravity_exact`, `triplet_1P_splittings_and_inversion`):**
   - Proves over `[CommRing R]` that `M_0 + 3 M_1 + 5 M_2 = 9 M_cog`, `12 a_LS = 5 M_2 - 3 M_1 - 2 M_0`, and `72 b_T = 5 (3 M_1 - 2 M_0 - M_2)`.
2. **Sharp Scalar vs Lorentz-Vector Confinement Dichotomy (`r_chi_thomas_precession_identity`, `r_chi_scalar_confinement_dichotomy`):**
   - Proves the exact cleared identity $4(M_1 - M_0) - 5(M_2 - M_1) = 6\,(6 b_T - a_{\mathrm{LS}}) = 6\,s_{\mathrm{TP}}$, establishing over `[IsStrictOrderedRing R]`:
     - Pure vector Coulomb ($\sigma = 0 \implies s_{\mathrm{TP}} = 0$): $R_\chi = \frac{M_2 - M_1}{M_1 - M_0} = \frac{4}{5} = 0.800$;
     - **Lorentz-scalar linear confinement ($s_{\mathrm{TP}} > 0$, negative Thomas-precession spin-orbit shift):** $R_\chi < \frac{4}{5}$ (iff!);
     - **Lorentz-vector linear confinement ($s_{\mathrm{TP}} < 0$):** $R_\chi > \frac{4}{5}$ (strictly ruled out!).
   - PDG 2024 exact extraction:
     - $\chi_c(1P)$: $M_{\mathrm{cog}} = 3525.29\;\mathrm{MeV}$ ($h_c - M_{\mathrm{cog}} = +0.08\;\mathrm{MeV}$!), $s_{\mathrm{TP}} = +26.06\;\mathrm{MeV} > 0$, $R_{\chi_c} = 0.4742 < 0.80$;
     - $\chi_b(1P)$: $M_{\mathrm{cog}} = 9899.87\;\mathrm{MeV}$, $s_{\mathrm{TP}} = +6.04\;\mathrm{MeV} > 0$, $R_{\chi_b(1P)} = 0.5828 < 0.80$;
     - $\chi_b(2P)$: $M_{\mathrm{cog}} = 10260.24\;\mathrm{MeV}$, $s_{\mathrm{TP}} = +4.32\;\mathrm{MeV} > 0$, $R_{\chi_b(2P)} = 0.5745 < 0.80$.
   - Exact `ξ = s_TP / (6 b_T)` parameterization (`r_chi_xi_parameterization_and_monotonicity`, `r_chi_strictly_decreasing_in_xi`) proves normal multiplet ordering $M_0 < M_1 < M_2 \iff \xi < 4/5$ and strict monotonicity $R_\chi(\xi_1) > R_\chi(\xi_2) \iff \xi_1 < \xi_2$, algebraically explaining $R_{\chi_c} < R_{\chi_b}$.

### 1.2 Exact Zero-Quadrature Laguerre–Cornell Spectroscopy (`N = 18`) & BGKK Leptonic Widths
Solving $H = \frac{p^2}{m_Q} - \frac{4\alpha_s}{3r} + \sigma r$ in exact closed-form orthonormal Laguerre radial bases ($L_n^{(2)}$ for $S$-waves, $L_n^{(4)}$ for $P$-waves; zero quadrature; 384-bit `flint.arb_mat.eig()` vs 100-dps `mp.eigh()` max diff `4.73e-90`, eigenvector residual `8.05e-100`):

| Zero-Fit QOU Arm (`selected = "none"`) | `2S - 1S` (MeV) | Rel. err | `3S - 1S` (MeV) | Rel. err | `1P - 1S` (MeV) | Rel. err | `R_χ(1P)` | `Γ(1S)` (keV) | `Γ(2S)/Γ(1S)` |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **PDG 2024 Charmonium** | **589.20** | — | **942.70** | — | **428.39** | — | **0.4742** | **5.53** | **0.421** |
| Charm (`m_c^{1L}`, `α_s(m_c)`, `σ_{S3}`) | 622.85 | `+5.71%` | 1084.5 | `+15.1%` | 434.73 | **`+1.48%`** | 0.4234 | 3.46 | 0.494 |
| Charm (`m_c^{1L}`, `α_s(m_c)`, `σ_{S5b}`) | 584.92 | **`-0.72%`** | 1016.5 | `+7.83%` | 410.63 | `-4.14%` | 0.4450 | 3.24 | 0.487 |
| **PDG 2024 Bottomonium** | **563.00** | — | **894.70** | — | **439.47** | — | **0.5828** | **1.340** | **0.457** |
| Bottom (`m_b^{2L}`, `α_s(m_b)`, `σ_{S3}`) | 456.12 | `-18.98%` | 780.60 | `-12.75%` | 333.81 | `-24.04%` | **`0.5571`** (`-4.4%`) | 0.688 | 0.555 |
| Bottom (`m_b^{2L}`, Bohr `α_s(β_1)`, `σ_{S3}`) | 554.96 | **`-1.43%`** | 906.50 | **`+1.32%`** | 446.29 | **`+1.55%`** | 0.6827 | **`1.451`** (`+8.3%`) | **`0.423`** (`-7.5%`) |

Key zero-fit structural highlights:
- **Charmonium `σ_{S5b}`–`σ_{S3}` bracket** cleanly straddles BOTH `ψ(2S) - J/ψ = 589.2 MeV` (`[584.9, 622.9] MeV`) AND `χ_c(1P) - J/ψ = 428.4 MeV` (`[410.6, 434.7] MeV`)!
- **Bottomonium at self-consistent Bohr scale** $\mu = \beta_1 = 1.4206\;\mathrm{GeV}$ (`α_s(β_1) = 0.3478`) predicts ALL THREE radial/orbital splittings to **~1.5%** (`Υ(2S)-Υ(1S) = -1.43%`, `Υ(3S)-Υ(1S) = +1.32%`, `χ_b(1P)-Υ(1S) = +1.55%`), while `[μ = m_b, μ = β_1]` cleanly straddles PDG `R_{χ_b(1P)} = 0.5828` (`[0.557, 0.683]`), `Γ(Υ(1S)) = 1.340 keV` (`[0.688, 1.451] keV`), and `Γ(Υ(2S))/Γ(Υ(1S)) = 0.457` (`[0.423, 0.555]`)!
- **Exact Cornell Virial & Coulomb–Linear Wavefunction Bracketing:** Every arm certifies `1/8 < |R_{2S}(0)|² / |R_{1S}(0)|² < 1` (`0.475`–`0.700`), exact `1S` variational cubic virial residual `< 1e-95`, and `N = 18` virial convergence `< 1.3e-15`.

---

## 2. Literature & Corpus References

1. E. Eichten, K. Gottfried, T. Kinoshita, K. D. Lane, and T. M. Yan, *Charmonium: The model*, Phys. Rev. D **17** (1978) 3090–3117; *Charmonium: Comparison with experiment*, Phys. Rev. D **21** (1980) 203–233.
2. E. Eichten and F. Feinberg, *Spin-dependent forces in QCD*, Phys. Rev. D **23** (1981) 2724–2744.
3. C. Quigg and J. L. Rosner, *Quarkonium level spacings*, Phys. Lett. B **71** (1977) 153–157; *Quantum mechanics with applications to quarkonium*, Phys. Rept. **56** (1979) 167–235.
4. R. Van Royen and V. F. Weisskopf, *Hadron decay processes and the quark model*, Nuovo Cim. A **50** (1967) 617–645.
5. R. Barbieri, R. Gatto, R. Kögerler, and Z. Kunszt, *Meson hyperfine splittings and leptonic decays*, Phys. Lett. B **57** (1975) 455–459.
6. W. Kwong, J. L. Rosner, and C. Quigg, *Heavy quark systems*, Ann. Rev. Nucl. Part. Sci. **37** (1987) 325–382.
7. N. Brambilla et al. (Quarkonium Working Group), *Heavy quarkonium physics*, CERN-2005-005, hep-ph/0412158.
8. Particle Data Group (S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001.
9. QOU antecedents: `#18944` (`heavy-quark-unification-rg`), `alpha-em-tree-curl-s5-period-dyson-resummation.witness.json`, `sm8w-strong-cp-string-tension`, `#18955` (Wave 19), and `#18962` (Wave 20).
