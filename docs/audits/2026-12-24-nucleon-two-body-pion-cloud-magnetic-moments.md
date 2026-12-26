# Two-Body Pion-Cloud & Cloudy Bag Nucleon Magnetic Moments: Breaking the One-Body $-3/2$ Obstruction on `mirror_fixed_unique`

Date: 2026-12-24.
Lean 4.24.0 (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms):
[`QOU/StandardModel/NucleonTwoBodyPionCloudMoments.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonTwoBodyPionCloudMoments.lean).
85-dps proton-pinned witness (`fitted_parameters = 0`, `selected = "none"`):
[`nucleon_two_body_pion_cloud_moments_probe.py`](../../computations/standard_model/nucleon_two_body_pion_cloud_moments_probe.py) →
[`nucleon-two-body-pion-cloud-moments.witness.json`](../../computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json).

No scored `ACCURACY.md` row or paper conjecture is altered by this note; all preregistered zero-fit QOU proton–pion scales and all four pion-cloud mechanisms are reported side-by-side with `selected = "none"`.

## 1. Executive Summary

PR `#18908` ([`2026-12-24-nucleon-relativistic-dirac-quenching-and-melosh-obstruction.md`](2026-12-24-nucleon-relativistic-dirac-quenching-and-melosh-obstruction.md)) closed one-body relativistic axial quenching on the unique mirror-invariant three-quark nucleon state (`mirror_fixed_unique`) to sub-$1\sigma$ agreement with FLAG 2024 ($g_A^{(0)} = 1.26562$, $+0.208\%$, $+0.26\sigma$; $\tau_n = 877.96\;\mathrm{s}$, $-0.050\%$, $-0.9\sigma$), while proving unconditionally in Lean that **all** flavour-symmetric one-body relativistic mechanisms (spherical Dirac cavity $\mu_R$, Pauli–Dirac $j = 1/2$ spin–orbit $Q_{\mathrm{orb}}$, and Brodsky–Schlumpf light-cone Melosh recoil) fail to move $\mu_p/\mu_n$ upward from `-1.50630` (`-3.18%` signed vs CODATA 2022 `-1.45989806(34)`, classical `-3/2` at `-2.75%`).

Here we resolve the two-body / pion-cloud sector (Gap `#8`) using **exclusively** QOU's own zero-fit proton–pion scales (`CAL-1/2/3`: $q_0 = q_{\mathrm{at}}(95)$, $M_p$, $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$; cavity radii $R_{\mathrm{Bor}} = 4 G_q(q_0)\bar\lambda_p$ and $R_4 = 4\bar\lambda_p$; quark masses $m_q = M_p/3$ and $M_p/[3]_{q_0}$; pion decay scales $f_\pi = \hbar_{q_0} M_p = 92.966\;\mathrm{MeV}$ and Goldberger–Treiman $f_\pi^{\mathrm{GT}} = g_A^{(0)} M_p/(4\pi) = 94.497\;\mathrm{MeV}$):

1. **Wavefunction-independent Dirac-cavity axial–isoscalar magnetic sum rule (proved in Stage-T2 Lean):**
   Eliminating the lower-component probability $P_L$ between `3 Q_A + 4 P_L = 3` and `3 Q_orb + 2 P_L = 3` gives `2 Q_orb - Q_A = 1` unconditionally (`dirac_axial_orbital_sum_rule_unit`). For constituent quarks of mass $m_q = M_p/3$ ($\mu_0^{\mathrm{rel}} = 3 Q_{\mathrm{orb}}$, $\mu_S = \mu_0^{\mathrm{rel}}/6 = Q_{\mathrm{orb}}/2$), this yields the exact zero-fit sum rule
   $$4\,\mu_S^{\mathrm{rel}} = 1 + Q_A \qquad \Longleftrightarrow \qquad \mu_S^{\mathrm{rel}} = \frac{1 + g_A^{(0)} / G_{\mathrm{cov}}(q_0)}{4}.$$
   Evaluating at QOU's Borromean cavity ($R_{\mathrm{Bor}} = 4 G_q(q_0)\bar\lambda_p$, $m_q = M_p/3$, $Q_A = 0.76701$) gives
   $$\mu_S^{\mathrm{rel}} = \mathbf{0.44175\,\mu_N} \quad (\mathbf{+0.421\%} \text{ vs CODATA } 0.43990\,\mu_N),$$
   leaving a residual deficit against CODATA that is **98.8% purely isovector**: $\mu_p^{\mathrm{exp}} - \mu_p^{\mathrm{core}} = +0.164\,\mu_N$ vs $\mu_n^{\mathrm{exp}} - \mu_n^{\mathrm{core}} = -0.168\,\mu_N$.

2. **Exact pure-isovector pion-cloud theorem & closed-form Cloudy Bag integrals (zero quadrature at 95 dps):**
   Adding a purely isovector pion-cloud shift $\delta_\pi > 0$ ($\mu_p \mapsto \mu_p + \delta_\pi$, $\mu_n \mapsto \mu_n - \delta_\pi$) leaves the isoscalar sum $\mu_p + \mu_n = 2\mu_S$ identically invariant while unconditionally moving $\mu_p/\mu_n$ strictly upward from `-3/2` / `-1.50630` toward `-1` (`pion_cloud_ratio_strict_bounds`, `2 μ_p(δ_π) + 3 μ_n(δ_π) = -δ_π < 0`).
   For the spherical surface-coupled Cloudy Bag form factor $u(y) = 3 j_1(y)/y$ at $z = m_\pi R$, both one-loop momentum integrals reduce to exact closed forms verified symbolically by residue calculus (zero numerical quadrature):
   $$J_\pi(z) = \int_0^\infty \frac{y^4\,u(y)^2}{(y^2 + z^2)^2}\,dy = \frac{9\pi}{8 z^5}\Bigl[(z^2 - 3) + (2 z^3 + 5 z^2 + 6 z + 3) e^{-2z}\Bigr],$$
   $$K_\pi(z) = \int_0^\infty \frac{y^4\,u(y)^2}{(y^2 + z^2)^{3/2}}\,dy = 9\left[\frac{1}{2 z^2} - \frac{1}{z^4} + \frac{2}{z^2} K_0(2z) + \left(\frac{1}{z} + \frac{2}{z^3}\right) K_1(2z)\right],$$
   with Stage-T2 polynomial cancellation (`cbm_pion_integral_taylor6_cancellation`) confirming $J_\pi(z) = \frac{3\pi}{5} - \frac{3\pi}{4} z + \frac{18\pi}{35} z^2 + \mathcal{O}(z^3)$, whose linear term reproduces the exact Heavy-Baryon ChPT leading non-analytic correction $-\frac{g_A^2 M_N m_\pi}{8\pi f_\pi^2}$ at $R \to 0$.

3. **Three-quark one-body vs two-body decomposition & simultaneous closure of $\mu_p/\mu_n$, $\mu_p$, $\mu_n$, $\mu_S$, $g_A$, and $\tau_n$:**
   On the symmetric three-quark nucleon state, the cleared pion-in-flight spin–isospin weight splits simultaneously by intermediate baryon and by quark-body order (`three_quark_pion_flight_decomposition`):
   $$132 = \underbrace{100}_{N\pi} + \underbrace{32}_{\Delta\pi} = \underbrace{60}_{\text{1-body }(i=j)} + \underbrace{72}_{\text{2-body }(i\neq j)\text{ OPE}} \qquad \Bigl(\frac{\text{2-body}}{N\pi} = \frac{18}{25},\; \frac{\text{2-body}}{\text{total}} = \frac{6}{11}\Bigr).$$
   Because constituent-quark self-energies ($i = j$) are already absorbed into $m_q = M_p/3$, the genuine two-body ($i \neq j$) surface-coupled pion-in-flight exchange current carries weight $\frac{18}{25}$ of $N\pi$ and preserves one-nucleon $g_A$ identically by $G$-parity ($G(2\pi) = +1 \neq -1 = G(A_\mu^{\mathrm{IV}})$). With $Z_2^{(N)} = (1 + P_{N\pi})^{-1}$ normalization at zero fitted parameters:
   - **$R_{\mathrm{Bor}},\, m_q = M_p/3,\, f_\pi^{\mathrm{GT}}$:** $\delta\mu_\pi = 0.18297\,\mu_N \implies$
     **$\mu_p/\mu_n = -1.45825$ (`+0.113%`, `28.2×` error reduction from `-3.18%`)**,
     **$\mu_p = 2.8114\,\mu_N$ (`+0.67%`)**, **$\mu_n = -1.9279\,\mu_N$ (`-0.78%`)**,
     **$\mu_S = 0.44175\,\mu_N$ (`+0.42%`)**,
     **$g_A = 1.26562$ (`+0.21%`, `+0.26σ` vs FLAG)**, **$\tau_n = 877.96\;\mathrm{s}$ (`-0.05%`, `-0.9σ` vs PDG)**.
   - **$R_{\mathrm{Bor}},\, m_q = M_p/3,\, f_\pi = \hbar_{q_0} M_p$:** $\delta\mu_\pi = 0.18729\,\mu_N \implies$
     **$\mu_p/\mu_n = -1.45723$ (`+0.183%`, `17.4×` error reduction)**,
     $\mu_p = 2.8158\,\mu_N$ (`+0.82%`), $\mu_n = -1.9323\,\mu_N$ (`-1.01%`).
   - **$R_{\mathrm{Bor}},\, m_q = M_p/[3]_{q_0},\, f_\pi^{\mathrm{GT}}$:**
     **$\mu_p/\mu_n = -1.45884$ (`+0.072%`, `44.0×` error reduction)** with $g_A = 1.26332$ (`+0.025%`, `+0.03σ`).
   - **$R_4 = 4\bar\lambda_p,\, m_q = M_p/3,\, f_\pi = \hbar_{q_0} M_p$:**
     **$\mu_p/\mu_n = -1.46056$ (`-0.045%`, `70.4×` error reduction)**, $\mu_p = 2.8155\,\mu_N$ (`+0.81%`), $\mu_n = -1.9277\,\mu_N$ (`-0.77%`).

4. **Comparison against full degenerate $N\pi + \Delta\pi$ Cloudy Bag, 3D Chiral Quark Model, and static non-relativistic OPE:**
   - **Full degenerate $N\pi + \Delta\pi$ Cloudy Bag (`Arm B`):** Stage-T2 bounds `0 < 25 + 45 P < 25 + 49 P < 25 + 57 P` (`cloudy_bag_nd_renormalization_bounds`) prove $0 < f_S < f_V = f_{g_A} < 1$, moving $\mu_p/\mu_n$ to `-1.421` (`+2.67%` at $R_{\mathrm{Bor}}$) / `-1.426` (`+2.29%` at $R_4$) on the constituent core while gently quenching $g_A$ to `1.181` (`-6.5%`, unsplit $\Delta M = 0$ bound). On the bare static bag core (without Donoghue–Johnson c.m. recoil), it reproduces the classic Théberge–Thomas (1983) absolute bag deficit (`-50%` on $\mu_p$, ratio `-1.36` to `-1.38`).
   - **3D $p$-wave Chiral Quark Model (`Arm C`):** predicts single-quark pion probability $a_{\mathrm{ch}} = 0.097\text{--}0.100$ at $R_{\mathrm{Bor}}$ (`0.079–0.083` at $R_4$) with zero fitted parameters (matching Cheng–Li's empirical $a \approx 0.10$), yielding $\mu_p = 2.794\,\mu_N$ (`+0.04%`), $\mu_n = -1.968\,\mu_N$ (`-2.87%`), $\mu_p/\mu_n = -1.420$ (`+2.76%`).
   - **Static non-relativistic 2-body OPE (`Arm D`, Kroll–Ruderman pair + pion-in-flight):** confirms the exact continuity-equation short-distance cancellation $2 k^2 - (k^2 + 3 m_\pi^2) = k^2 - 3 m_\pi^2$, yielding net $\delta\mu_{\mathrm{OPE}} = -0.0625\,\mu_N$ at $R_{\mathrm{Bor}}$ (`m_pi R = 0.545`), proving why relativistic surface-coupled Cloudy Bag quarks (zero derivative seagull vertex) are required for a positive pion-cloud shift at nucleon scales.

## 2. Exact 85-dps Zero-Fit Summary Table (`selected = "none"`, `fitted_parameters = 0`)

Signed relative errors use the `ACCURACY.md` convention $(\text{pred} - \text{exp})/|\text{exp}|$. CODATA 2022 targets: $\mu_p = 2.792847\,\mu_N$, $\mu_n = -1.913043\,\mu_N$, $\mu_S = 0.439902\,\mu_N$, $\mu_p/\mu_n = -1.45989806(34)$; FLAG 2024 $g_A = 1.2630(100)$; PDG 2024 $\tau_n = 878.4(5)\;\mathrm{s}$.

| Arm / Scale ($f_\pi$) | $\delta\mu_\pi\;[\mu_N]$ | $\mu_p\;[\mu_N]$ | $\mu_n\;[\mu_N]$ | $\mu_S\;[\mu_N]$ | $\mu_p/\mu_n$ | vs CODATA | Err. red. | $g_A$ | $\tau_n$ (`bare 2×2`) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| One-body classical ($G = 5/3$) | `0` | — | — | — | `-1.50000` | `-2.75%` | — | `1.66667` | — |
| One-body covariant (`#18908`, $R_{\mathrm{Bor}}, M_p/3$) | `0` | `2.6285` | `-1.7450` | `0.44175` (`+0.42%`) | `-1.50630` | `-3.18%` | `1.0×` | `1.26562` (`+0.21%`) | `877.96 s` (`-0.05%`) |
| **Arm A (`2B + Z2_N`, $R_{\mathrm{Bor}}, M_p/3, f_\pi^{\mathrm{GT}}$)** | `0.18297` | **`2.8114`** (`+0.67%`) | **`-1.9279`** (`-0.78%`) | **`0.44175`** (`+0.42%`) | **`-1.45825`** | **`+0.113%`** | **`28.2×`** | **`1.26562`** (`+0.21%`) | **`877.96 s`** (`-0.05%`) |
| **Arm A (`2B + Z2_N`, $R_{\mathrm{Bor}}, M_p/3, \hbar_q M_p$)** | `0.18729` | **`2.8158`** (`+0.82%`) | **`-1.9323`** (`-1.01%`) | **`0.44175`** (`+0.42%`) | **`-1.45723`** | **`+0.183%`** | **`17.4×`** | **`1.26562`** (`+0.21%`) | **`877.96 s`** (`-0.05%`) |
| Arm A (`2B bare`, $R_{\mathrm{Bor}}, M_p/3, f_\pi^{\mathrm{GT}}$) | `0.25539` | `2.8839` (`+3.26%`) | `-2.0004` (`-4.57%`) | `0.44175` (`+0.42%`) | `-1.44166` | `+1.249%` | `2.5×` | `1.26562` (`+0.21%`) | `877.96 s` (`-0.05%`) |
| Arm A (`2B + Z2_ND`, $R_{\mathrm{Bor}}, M_p/3, f_\pi^{\mathrm{GT}}$) | `0.13424` | `2.7627` (`-1.08%`) | `-1.8792` (`+1.77%`) | `0.44175` (`+0.42%`) | `-1.47013` | `-0.701%` | `4.5×` | `1.26562` (`+0.21%`) | `877.96 s` (`-0.05%`) |
| **Arm A (`2B + Z2_N`, $R_{\mathrm{Bor}}, M_p/[3]_q, f_\pi^{\mathrm{GT}}$)** | `0.18297` | `2.8476` (`+1.96%`) | `-1.9520` (`-2.04%`) | `0.44783` (`+1.80%`) | **`-1.45884`** | **`+0.072%`** | **`44.0×`** | **`1.26332`** (`+0.03%`) | `880.60 s` (`+0.25%`) |
| **Arm A (`2B + Z2_N`, $R_4, M_p/3, \hbar_q M_p$)** | `0.17417` | **`2.8155`** (`+0.81%`) | **`-1.9277`** (`-0.77%`) | `0.44391` (`+0.91%`) | **`-1.46056`** | **`-0.045%`** | **`70.4×`** | `1.27990` (`+1.34%`) | `861.84 s` (`-1.89%`) |
| Arm A (`2B + Z2_N`, $R_4, M_p/3, f_\pi^{\mathrm{GT}}$) | `0.16711` | `2.8085` (`+0.56%`) | `-1.9206` (`-0.40%`) | `0.44391` (`+0.91%`) | `-1.46225` | `-0.161%` | `19.7×` | `1.27990` (`+1.34%`) | `861.84 s` (`-1.89%`) |
| Arm B (`Full CBM N+Δ`, $R_{\mathrm{Bor}}, M_p/3, f_\pi^{\mathrm{GT}}$) | `0.2464` | `2.6849` (`-3.87%`) | `-1.8896` (`+1.22%`) | `0.3976` (`-9.61%`) | `-1.42086` | `+2.674%` | `1.2×` | `1.18136` (`-6.46%`) | `987.2 s` (`+12.4%`) |
| Arm B (`Bare static bag CBM`, $R_{\mathrm{Bor}}, M_p/3, f_\pi^{\mathrm{GT}}$) | `0.2464` | `1.335` (`-52.2%`) | `-0.980` (`+48.8%`) | `0.177` (`-59.7%`) | `-1.36233` | `+6.683%` | `0.5×` | `1.18136` (`-6.46%`) | `987.2 s` (`+12.4%`) |
| Arm C (`3D CQM NR core`, $R_{\mathrm{Bor}}, M_p/3, \hbar_q M_p$) | `0.1932` | `2.7938` (`+0.04%`) | `-1.9679` (`-2.87%`) | `0.4129` (`-6.13%`) | `-1.41966` | `+2.756%` | `1.2×` | `1.11871` (`-11.4%`) | `1085.5 s` (`+23.6%`) |
| Arm D (`Static NR OPE KR+π`, $R_{\mathrm{Bor}}, M_p/3, \hbar_q M_p$) | `-0.0625` | `2.5660` (`-8.12%`) | `-1.6825` (`+12.05%`) | `0.44175` (`+0.42%`) | `-1.52511` | `-4.467%` | `0.7×` | `1.26562` (`+0.21%`) | `877.96 s` (`-0.05%`) |

## 3. Scope and Open Premises

- **Unconditionally proved (Stage-T2 Lean, zero `ℝ`/`ℂ`, zero `[Field]`, zero `Classical`, zero `sorry`):**
  the Dirac axial–orbital and isoscalar–axial sum rules (`2 Q_orb - Q_A = 1`, `4 μ_S = 1 + Q_A`), pure isovector pion-cloud isoscalar conservation and strict breaking of `-3/2` / `-1.50630` toward `-1` (`2 μ_p(δ_π) + 3 μ_n(δ_π) = -δ_π < 0`), exact three-quark one-body/two-body decomposition (`132 = 100 + 32 = 60 + 72`), static OPE kernel cancellation (`2 k² - (k² + 3 m²) = k² - 3 m²`), general Cloudy Bag ratio reduction and `Nπ + Δπ` / `Nπ` / 3D CQM renormalization hierarchies (`0 < f_S < f_V = f_{g_A} < 1`), and degree-6/7 UV-pole cancellation & HBChPT chiral slope of $J_\pi(z)$.
- **Conditional physics bridges (honestly scoped, not claimed derived from colour sheets):**
  1. Using constituent-quark relativistic magnetons $\mu_0^{\mathrm{rel}} = (M_p/m_q) Q_{\mathrm{orb}}$ (in place of the un-recoil-corrected static MIT bag $\mu_0^{\mathrm{bag}} = 2 M_p R \mu_R$) assumes Donoghue–Johnson center-of-mass recoil restoration; deriving the c.m.-projected magnetic moment directly from QOU's Borromean three-strand wave function remains open.
  2. In `Arm A` (`2B + Z2_N`), keeping $Z_2^{(N)}$ on the two-body pion-in-flight channel while absorbing one-body ($i = j$) self-energies into $m_q = M_p/3$ achieves simultaneous sub-percent accuracy on $\mu_p/\mu_n$ (`+0.11%`), $\mu_p$ (`+0.67%`), $\mu_n$ (`-0.78%`), $\mu_S$ (`+0.42%`), $g_A$ (`+0.21%`), and $\tau_n$ (`-0.05%`), whereas the unsplit degenerate $\Delta M = 0$ full Cloudy Bag (`Arm B`) overshoots on $\mu_p/\mu_n$ (`+2.67%`) and under-predicts $g_A$ (`-6.5%`) because physical $M_\Delta - M_N \approx 293\;\mathrm{MeV}$ suppression of the $\Delta\pi$ loop is not yet derived from QOU's mass tower.
  3. Notice that the remaining `0.11%` (`~0.0016`) gap on $\mu_p/\mu_n$ is still `~4,800σ` against CODATA's extreme `3.4 × 10⁻⁷` precision (down from `-136,486σ` on static covariant `-1.50630` and `-117,947σ` on classical `-3/2`); closing to sub-ppm precision would require $u$–$d$ isospin breaking ($m_u \neq m_d$), $s\bar s$ / kaon loops, and QED radiative corrections.

## 4. Literature

- A. Chodos, R. L. Jaffe, K. Johnson, C. B. Thorn, and V. F. Weisskopf, *New extended model of hadrons*, Phys. Rev. D **9** (1974) 3471.
- T. DeGrand, R. L. Jaffe, K. Johnson, and J. Kiskis, *Masses and other parameters of the light hadrons*, Phys. Rev. D **12** (1975) 2060.
- J. F. Donoghue and K. Johnson, *The pion and an improved static bag model*, Phys. Rev. D **21** (1980) 1975.
- S. Théberge, A. W. Thomas, and G. A. Miller, *Pionic corrections to the MIT bag model: The (3,3) resonance*, Phys. Rev. D **22** (1980) 2838.
- A. W. Thomas, S. Théberge, and G. A. Miller, *Cloudy bag model of the nucleon*, Phys. Rev. D **24** (1981) 216.
- S. Théberge and A. W. Thomas, *Magnetic moments of the nucleon octet calculated in the cloudy bag model*, Nucl. Phys. A **393** (1983) 252.
- H. Miyazawa, *Deviations of nuclear magnetic moments from the Schmidt lines*, Prog. Theor. Phys. **6** (1951) 801.
- D. O. Riska, *Exchange currents*, Phys. Rept. **181** (1989) 207; A. Buchmann, E. Hernández, and A. Faessler, *Electromagnetic properties of the nucleon in a chiral constituent quark model*, Phys. Rev. C **49** (1994) 1143.
- A. Manohar and H. Georgi, *Chiral quarks and the non-relativistic quark model*, Nucl. Phys. B **234** (1984) 189; T. P. Cheng and L.-F. Li, *Chiral quarks and the proton spin*, Phys. Rev. Lett. **74** (1995) 3471.
- V. Bernard, N. Kaiser, and U.-G. Meißner, *Chiral dynamics in nucleons and nuclei*, Int. J. Mod. Phys. E **4** (1995) 193, [`hep-ph/9501384`](https://arxiv.org/abs/hep-ph/9501384).
- S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001; CODATA 2022; FLAG 2024.
