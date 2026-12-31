# Discrete $A_4^*$ Horizon Entropy, Bekenstein–Hawking $A/(4\ell_{\mathrm{Pl}}^2)$ Matching, Kerr–Newman Smarr / First Law, & Hawking Merger / Graybody Bounds

**Date:** 2026-12-30  
**Policy:** Zero-fit (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`); `F26` ($G_N / M_{\mathrm{Pl}}$) remains strictly **OPEN**.  
**Lean `v4.35.0` Stage-`T2` Module:** [`QOU.Gravity.A4StarHorizonEntropyAndHawkingBoundsBridge`](../../folio/quantum-observable-universe/lean/QOU/Gravity/A4StarHorizonEntropyAndHawkingBoundsBridge.lean) (pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, compiled locally with `-DautoImplicit=false -DwarningAsError=true`: `EXIT 0`, `lean-best-practices-lint --fail-on minor`: `0/0/0`, `0` forbidden tokens, `nonexact-compute-audit`: `{}`).  
**Certified Dual-Engine Witness:** [`a4star-horizon-entropy-and-hawking-bounds.witness.json`](../../computations/standard_model/a4star-horizon-entropy-and-hawking-bounds.witness.json) (`115`-dps `mpmath` cross-certified against `384`-bit `python-flint` `arb`, `max |FLINT - mpmath| = 8.12 × 10⁻¹¹⁵`, `18/18` exact SymPy Stage-`T2` identities with `0` defects, `5/5` assertions passed, `0` raw JSON floats, `witness-parity.py --run`: `PASS` `exit 0`).

---

## 1. Executive Summary

Building directly on PR `#21872`'s exact 4D $A_4^*$ Voronoi permutohedron $\Pi_4$ 2-face geometry ($A_{\mathrm{I}}^* = \frac{3\sqrt{3}}{25}a^2$ on hexagons, $A_{\mathrm{II}}^* = \frac{2}{25}a^2$ on squares, `2 : 3` bulk orbit ratio, exact `3 : 1` Hodge-star ratio) and PR `#21825`'s generic gravity pullback, we derive and dual-certify four pillars of discrete horizon thermodynamics:

1. **$A_4^*$ Punctured-Face Horizon Microstate Entropy & Bekenstein–Hawking $1/4$ Matching (`selected = "none"`):**
   - For any macroscopic 2D horizon slice tiled by punctured $A_4^*$ Voronoi 2-faces (`2 : 3` bulk orbit patch area $A_{\mathrm{patch}} = 2 A_{\mathrm{I}}^* + 3 A_{\mathrm{II}}^* = \frac{6(1 + \sqrt{3})}{25}a^2$, mean face area $\bar{A}^* = 0.131138\,a^2$, squared face-area ratio $4(A_{\mathrm{I}}^*)^2 = 27(A_{\mathrm{II}}^*)^2$), matching $S_{\mathrm{micro}}/A = \frac{\sum n_i \ln d_i}{\sum n_i A_i^*}$ to Bekenstein–Hawking $\frac{1}{4\ell_{\mathrm{Pl}}^2}$ uniquely fixes the required lattice-to-Planck length ratio $a/\ell_{\mathrm{Pl}}$ (and cell scale $\ell_{\mathrm{cell}}/\ell_{\mathrm{Pl}} = 5^{-1/8} a/\ell_{\mathrm{Pl}}$):
     - Uniform spin-$1/2$ `[2]_{q_0}` punctures (`V1`): $a/\ell_{\mathrm{Pl}} = 4.6161$, $\ell_{\mathrm{cell}}/\ell_{\mathrm{Pl}} = 3.7749$.
     - Orbit-matched `[3]_{q_0}` on hexagons / `[2]_{q_0}` on squares (`V2`, mirroring `#21872`'s `3 : 1` Hodge-star hierarchy): $a/\ell_{\mathrm{Pl}} = 5.1347$, $\ell_{\mathrm{cell}}/\ell_{\mathrm{Pl}} = 4.1990$ (`+0.527%` above classical $d_{\mathrm{I}} = 3, d_{\mathrm{II}} = 2$ `V3`: $5.1078$).
     - QOU aether cell entropy $S_{\mathrm{cell},4}(q_0) = 0.0088445$ per face (`V6`) or $\hbar_{q_0}^2 = 0.0098172$ per face (`V7`): $a/\ell_{\mathrm{Pl}} = 0.5194$ ($\ell_{\mathrm{cell}}/\ell_{\mathrm{Pl}} = 0.4247$) or $0.5472$ ($0.4475$) — **explicitly `~9×` smaller in length (`~79×` smaller entropy per face)** than $\ln[2]_{q_0} = 0.6986$.
   - Across Barbero–Immirzi spin-network area-quantization laws (Ashtekar–Baez–Corichi–Krasnov 1998; Meissner 2004; Domagala–Lewandowski 2004; Ghosh–Mitra 2005), QOU's $SU_q(2)$ quantum dimensions shift the single-spin matching values by only `+0.058%` for spin-$1/2$ ($\gamma_{1/2}^{q_0} = 0.127458$ vs classical $\ln 2/(\pi\sqrt{3}) = 0.127384$) and `-0.316%` for spin-$1$ ($\gamma_1^{q_0} = 0.123247$ vs classical $\ln 3/(2\pi\sqrt{2}) = 0.123637$), while preserving the $\gamma$-independent spectroscopic area-squared lift $([3]_{q_0}^2 - 1)/([2]_{q_0}^2 - 1) = 2.71516$ (`+1.818%` above classical `8/3`).
   - **Honest `F26` Verdict (`fake_retirements = 0`):** Matching $S_{\mathrm{micro}}/A = 1/(4\ell_{\mathrm{Pl}}^2)$ determines the dimensionless normalization $\ell_{\mathrm{cell}}/\ell_{\mathrm{Pl}}$ or $\gamma_{\mathrm{QOU}}$ for each chosen microstate law; it does **not** fix Newton's constant $G_N$, so `F26` remains strictly **OPEN**.
2. **Logarithmic Area Corrections ($-\frac{3}{2}$ vs $-\frac{1}{2}$):**
   - Full `SU(2)` Gauss-law projection ($\sum \vec{J}_i = 0$, 3 constraints; Kaul–Majumdar 2000; Meissner 2004) yields $S = \frac{A}{4\ell_{\mathrm{Pl}}^2} - \frac{3}{2}\ln(A/\ell_{\mathrm{Pl}}^2) + O(1)$, whereas a single `U(1)` constraint ($J_z = 0$) yields $-\frac{1}{2}\ln(A/\ell_{\mathrm{Pl}}^2)$ (exact algebraic rank split $c_{\mathrm{SU(2)}} - c_{\mathrm{U(1)}} = -1$). For `GW150914`, $-\frac{3}{2}\ln(A/\ell_{\mathrm{Pl}}^2) = -280.3$ (`-7.79 × 10⁻⁷⁹` relative to $S_{\mathrm{BH}} = 3.600 \times 10^{80}$), vs `-12.78` (`-1.02%`) at $10\,M_{\mathrm{Pl}}$.
3. **Exact `[CommRing R]` Kerr–Newman Christodoulou–Ruffini, Smarr, & Variational First Law:**
   - Proved purely over `[CommRing R]` from $r_+^2 - 2 M r_+ + a_K^2 + Q_e^2 = 0$: full Christodoulou–Ruffini $(4 M_{\mathrm{irr}}^2 + Q_e^2)^2 + 4 J^2 = 16 M_{\mathrm{irr}}^2 M^2$, cleared Smarr $R_{s2}(\kappa R_{s2} + 2\Omega_H J + \Phi_H Q_e) = R_{s2} M$, and cleared variational First Law $8 M R_{s2}(\delta M - \Omega_H \delta J - \Phi_H \delta Q_e) = 4 M R_{s2}\kappa\,\delta R_{s2}$.
4. **Hawking Binary Merger Area-Theorem Ceiling ($\eta_{\mathrm{GW}} \le 1 - 1/\sqrt{2}$) & LIGO/Virgo `GW150914` Benchmark:**
   - Proved over `[LinearOrder R] [IsStrictOrderedRing R]` for ALL unequal-mass Schwarzschild mergers ($M_1, M_2 > 0$): $M_1^2 + M_2^2 \le M_f^2 \implies 1 \le 2(1 - \eta_{\mathrm{GW}})^2$ ($\eta_{\mathrm{GW}} \le 29.2893\%$, strictly $< 30\%$), saturated iff $M_1 = M_2$ and $A_f = A_1 + A_2$.
   - **LIGO/Virgo `GW150914` (`M_1 = 35.6`, `M_2 = 30.6`, `M_f = 63.1 M_sun`, `χ_f = 0.69`):** Radiated energy $3.1\,M_\odot$ (`4.6828%` vs equal-mass Hawking ceiling `29.2893%` and unequal-mass Schwarzschild ceiling `29.0879%`, `6.25×` headroom); Schwarzschild area ratio `1.8068`, Kerr spin-corrected area ratio **`A_f(χ_f)/(A_1 + A_2) = 1.5573 > 1`** (`+55.73%` entropy increase); remnant irreducible mass $M_{\mathrm{irr}} = 58.581\,M_\odot$, rotational energy $4.519\,M_\odot$, Kerr Hawking temperature $T_K = 0.8212\;\mathrm{nK}$ ($T_K/T_H = 0.8398$).
5. **Kerr Hawking Temperature & Photon-Sphere Geometric-Optics Graybody Ratios:**
   - Proved $0 \le T_K \le T_H$ ($T_K = 0 \iff \chi = 1$, $T_K = T_H \iff \chi = 0$) and exact photon-sphere graybody ratios $16\,\sigma_{\mathrm{geo}} = 27\,A_H$ and $4\,A_{\mathrm{eff}} = 27\,A_H$, evaluated alongside Page (1976) graybody channels across 4 mass benchmarks from $10\,M_{\mathrm{Pl}}$ to `M87*`.

---

## 2. Non-Fitted $A_4^*$ Voronoi & Barbero–Immirzi Horizon Matching Census (`selected = "none"`)

### Table A: Barbero–Immirzi Spin-Network Matching Arms

| Arm | Quantization Law | Required $\gamma$ (12-digit, `FLINT` = `mpmath` to $8.1 \times 10^{-115}$) | Shift vs Classical $j = 1/2$ |
|---|---|---:|---:|
| `BI1_LQG_classical_SU2_j_half` | $\ln(2) / (\pi\sqrt{3})$ | `0.127384023141` | `0%` |
| `BI2_LQG_classical_SU2_j_one` | $\ln(3) / (2\pi\sqrt{2})$ | `0.123637321077` | `-2.941%` |
| `BI3_Meissner_DomagalaLewandowski_2004` | $2\sum_{k\ge 1} e^{-\pi\gamma\sqrt{k(k+2)}} = 1$ | `0.237532957966` | `+86.47%` |
| `BI4_GhoshMitra_2005_full_2j_plus_1` | $\sum_{k\ge 1} (k+1) e^{-\pi\gamma\sqrt{k(k+2)}} = 1$ | `0.274066858233` | `+115.15%` |
| `BI5_QOU_SUq2_j_half_q2` | $\ln([2]_{q_0}) / (\pi\sqrt{[2]_{q_0}^2 - 1})$ | `0.127457507946` | `+0.058%` |
| `BI6_QOU_SUq2_j_one_q3` | $\ln([3]_{q_0}) / (\pi\sqrt{[3]_{q_0}^2 - 1})$ | `0.123246866221` | `-0.316%` (vs `BI2`) |

### Table B: $A_4^*$ Voronoi 2-Face Punctured-Horizon Microstate Arms

| Arm | $A_4^*$ Voronoi Horizon Assignment | $S / a^2$ | $4 S / a^2$ (at $a = \ell_{\mathrm{Pl}}$) | Required $a / \ell_{\mathrm{Pl}}$ | Required $\ell_{\mathrm{cell}} / \ell_{\mathrm{Pl}}$ |
|---|---|---:|---:|---:|---:|
| `V1_A4star_2to3_uniform_q2` | `2:3` hex+sq, uniform `[2]_{q_0}` | `5.32705` | `21.3082` | `4.61608` | `3.77487` |
| `V2_A4star_2to3_orbit_q3_hex_q2_sq` | `2:3` hex (`[3]_{q_0}`) + sq (`[2]_{q_0}`) | `6.59135` | `26.3654` | `5.13472` | `4.19900` |
| `V3_A4star_2to3_classical_3_hex_2_sq` | Classical `2:3` hex (`3`) + sq (`2`) | `6.52237` | `26.0895` | `5.10779` | `4.17697` |
| `V4_A4star_pure_hex_q3` | Pure hexagon slice, `[3]_{q_0}` | `5.35529` | `21.4212` | `4.62830` | `3.78486` |
| `V5_A4star_pure_sq_q2` | Pure square slice, `[2]_{q_0}` | `8.73226` | `34.9290` | `5.91008` | `4.83306` |
| `V6_A4star_2to3_aether_S_cell4_per_face` | `2:3` faces with $S_{\mathrm{cell},4}(q_0)$ nats/face | `0.06744` | `0.26978` | `0.51940` | `0.42475` |
| `V7_A4star_2to3_aether_hbar_q0_sq_per_face` | `2:3` faces with $\hbar_{q_0}^2$ nats/face | `0.07486` | `0.29944` | `0.54722` | `0.44749` |

---

## 3. Hawking Temperature, Logarithmic Corrections, & Photon-Sphere Graybody Benchmarks

| Benchmark | Mass / Spin | $S_{\mathrm{BH}}$ | $-\frac{3}{2}\ln(A/\ell_{\mathrm{Pl}}^2)$ (`SU(2)`) | $-\frac{1}{2}\ln(A/\ell_{\mathrm{Pl}}^2)$ (`U(1)`) | $T_K$ (K) | $P_{\mathrm{geo}}$ (1 boson pair, W) |
|---|---|---:|---:|---:|---:|---:|
| Planck $10\,M_{\mathrm{Pl}}$ | $2.176 \times 10^{-7}\;\mathrm{kg}$, $\chi = 0$ | `1.257e+3` | `-12.784` (`-1.02%`) | `-4.261` | `5.637e+29` | `5.075e+46` |
| PBH threshold | $5.00 \times 10^{11}\;\mathrm{kg}$, $\chi = 0$ | `6.632e+39` | `-139.62` | `-46.54` | `2.454e+11` | `9.616e+9` |
| **`GW150914` remnant** | **$63.1\,M_\odot$, $\chi_f = 0.69$** | **`3.600e+80`** | **`-280.31`** | **`-93.44`** | **`8.212e-10`** | **`7.595e-32`** |
| `M87*` (EHT) | $6.5 \times 10^9\,M_\odot$, $\chi = 0$ | `4.432e+96` | `-335.88` | `-111.96` | `9.493e-18` | `1.439e-47` |

*(Note: Geometric-optics $P_{\mathrm{geo}} = \sigma_{\mathrm{SB}} \frac{27}{4} A_H T_K^4$ is the high-frequency $\omega R_s \gg 1$ upper envelope; exact low-frequency wave-scattering graybody transmission suppresses actual spin-$1$ photon, spin-$1/2$ neutrino, and spin-$2$ graviton emission as computed by Page 1976, with $\alpha_\gamma = 3.36 \times 10^{-5}$, $\alpha_\nu = 8.19 \times 10^{-5}$, $\alpha_g = 3.85 \times 10^{-6}$ in natural units $P = \alpha \hbar c^6 / (G_N^2 M^2)$. All temporal rates are expressed in physical observer time / Reeb clock / modular time.)*

---

## Literature

Checked QOU's internal corpus (`folio/quantum-observable-universe/lean/QOU/Gravity/N28F26BlackHoleThermoKssAndAreaSpectrumBridge.lean`, `docs/audits/2026-12-26-n28-f26-bh-thermo-kss-area-spectrum-audit.md`, `#21825`, `#21872`) and primary black-hole thermodynamics & quantum-geometry literature:

1. **J. D. Bekenstein (1973):** *Black holes and entropy*, Phys. Rev. D **7**, 2333–2346 (1973).
2. **S. W. Hawking (1971, 1975):** *Gravitational radiation from colliding black holes*, Phys. Rev. Lett. **26**, 1344–1346 (1971) (Area Theorem & $1 - 1/\sqrt{2}$ merger bound); *Particle creation by black holes*, Commun. Math. Phys. **43**, 199–220 (1975).
3. **J. M. Bardeen, B. Carter, and S. W. Hawking (1973):** *The four laws of black hole mechanics*, Commun. Math. Phys. **31**, 161–170 (1973); **L. Smarr (1973):** *Mass formula for Kerr black holes*, Phys. Rev. Lett. **30**, 71–73 (1973).
4. **D. Christodoulou (1970) & D. Christodoulou and R. Ruffini (1971):** *Reversible and irreversible transformations in black-hole physics*, Phys. Rev. Lett. **25**, 1596–1597 (1970); *Reversible transformations of a charged black hole*, Phys. Rev. D **4**, 3552–3555 (1971).
5. **A. Ashtekar, J. Baez, A. Corichi, and K. Krasnov (1998):** *Quantum geometry and black hole entropy*, Phys. Rev. Lett. **80**, 904–907 (1998), gr-qc/9710007.
6. **K. A. Meissner (2004) & M. Domagala and J. Lewandowski (2004):** *Black-hole entropy in loop quantum gravity*, Class. Quant. Grav. **21**, 5245–5252 (2004), gr-qc/0407052; *Black-hole entropy from quantum geometry*, Class. Quant. Grav. **21**, 5233–5244 (2004), gr-qc/0407051.
7. **R. K. Kaul and P. Majumdar (2000) & A. Ghosh and P. Mitra (2005):** *Logarithmic correction to the Bekenstein–Hawking entropy*, Phys. Rev. Lett. **84**, 5255–5257 (2000), gr-qc/0002040; *An improved lower bound on black hole entropy in the quantum geometry approach*, Phys. Lett. B **616**, 114–117 (2005), gr-qc/0411035.
8. **D. N. Page (1976):** *Particle emission rates from a black hole: Massless particles from an uncharged, nonrotating hole*, Phys. Rev. D **13**, 198–206 (1976).
9. **LIGO Scientific & Virgo Collaborations (`GW150914`, 2016 / GWTC-1, 2019):** B. P. Abbott et al., *Observation of gravitational waves from a binary black hole merger*, Phys. Rev. Lett. **116**, 061102 (2016); *GWTC-1*, Phys. Rev. X **9**, 031040 (2019) ($M_1 = 35.6\,M_\odot$, $M_2 = 30.6\,M_\odot$, $M_f = 63.1\,M_\odot$, $\chi_f = 0.69$).
10. **J. H. Conway and N. J. A. Sloane (1999):** *Sphere Packings, Lattices and Groups* (3rd ed.), Springer (1999), Ch. 4 & 21 ($A_4^*$ Voronoi permutohedron $\Pi_4$).
11. **CODATA 2022:** E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. **97**, 025002 (2025).
12. **QOU Internal Precedents:** PR `#21798` (`SU_q(2)` strand foundations), PR `#21825` (generic $d$-dim gravity/Planck pullback), PR `#21872` (exact 4D $A_4^*$ Voronoi 2-face geometry & `3 : 1` Hodge-star ratio), and `N28F26BlackHoleThermoKssAndAreaSpectrumBridge.lean`.
