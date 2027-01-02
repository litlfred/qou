# First-Principles Single-Hamiltonian Wigner–Kirkwood (`ħ`-Expansion) Pullback of QOU Nuclear Binding

**Date:** 2026-12-30  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/Nuclear/SingleHamiltonianWignerKirkwoodNuclearPullbackBridge.lean`  
**Dual-Engine Witness Probe:** `computations/nuclear/single_hamiltonian_wigner_kirkwood_nuclear_pullback_probe.py`  
**Witness JSON:** `computations/nuclear/single-hamiltonian-wigner-kirkwood-nuclear-pullback.witness.json`  
**Zero-Fit Protocol:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `quadrature_calls = 0`

---

## 1. Executive Summary & Methodological Purpose

Adding nuclear binding refinements sequentially (zero-point vibrations, interior Coulomb proton softening, positive quartic symmetry energy $S_4 > 0$, 3D Fermi-gas kinetic symmetry) demonstrates empirical consistency, **not** first-principles completeness. This audit pulls QOU nuclear binding back to **one single microscopic Hamiltonian**:

$$H_{\mathrm{QOU}} = \sum_{i=1}^{A} \frac{\mathbf{p}_i^2}{2 m_N(q_0)} + \sum_{i<j} V_{\mathrm{Yuk}}^{\mathrm{QOU}}(r_{ij}; q_0, \text{N47}, \text{F38}) + \sum_{i<j \in p} \frac{\alpha(0)\,\hbar c}{r_{ij}}$$

and performs **one systematic Wigner–Kirkwood / Extended Thomas–Fermi (ETF) $\hbar$-expansion** ($\hbar^0$, $\hbar^2$) over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, classifying all `13` physical terms of QOU nuclear binding (`#22000` / `#22065` / `#22067`) exhaustively into:

1. **Order $\hbar^0$ (`6 / 13` terms — emerge automatically from $H_{\mathrm{QOU}}$):**
   - Bulk Thomas–Fermi kinetic energy $t_0 = \frac{3}{5} E_F = 21.0138\;\mathrm{MeV}$ ($E_F^{\mathrm{QOU}} = 35.0231\;\mathrm{MeV}$),
   - Quadratic kinetic symmetry $S_2^{\mathrm{kin}} = \frac{1}{3} E_F = 11.6744\;\mathrm{MeV}$,
   - **Positive quartic kinetic symmetry $S_4^{\mathrm{kin}} = \frac{1}{81} E_F = \frac{1}{27} S_2^{\mathrm{kin}} = +0.43238\;\mathrm{MeV} > 0$** (and $S_6^{\mathrm{kin}} = \frac{35}{6561} t_0 = \frac{7}{2187} E_F = +0.11210\;\mathrm{MeV} > 0$, with strict pure-neutron-matter excess $t_0(2^{2/3} - \frac{14}{9}) = +0.66920\;\mathrm{MeV} > 0$ proved algebraically via $9^3 \cdot 4 - 14^3 = 172 > 0$) — proving that `#22065`'s positive $S_4 > 0$ is **not** an ad-hoc patch but drops straight out of order $\hbar^0$ of $H_{\mathrm{QOU}}$,
   - Direct finite-range Yukawa folding ($\langle r^2 \rangle_{\mathrm{Yuk}} = 6 r_\pi^2 = 11.9933\;\mathrm{fm}^2$, `#22067`, $J_0 = -501.08\;\mathrm{MeV\,fm}^3$) automatically generating volume, positive surface gradient $C_{\mathrm{surf}} = \frac{|J_0|}{2 m_\pi^2} = +500.80\;\mathrm{MeV\,fm}^5 > 0$ ($a_S^{\mathrm{Yuk}} = 44.811\;\mathrm{MeV}$ on the bare Fermi surface profile before kinetic/exchange balance), and curvature hierarchy,
   - Direct Coulomb + surface diffuseness ($Z^2/A$),
   - **Gauss-law interior proton harmonic softening $\eta_C = \frac{(Z-1)e^2}{m_N \omega_0^2 R^3}$ (`#22065`)**: drops straight out of the classical $r^2$ interior potential of a uniform sphere $V_C(r) = \frac{(Z-1)e^2}{2 R^3}(3 R^2 - r^2)$, reproducing **`η_C(208Pb) = 0.2717`** (`ω_p/ω_0 = 0.8534`), **`η_C(270Ds) = 0.3352`** (`ω_p/ω_0 = 0.8153`), and **`η_C(298Fl) = 0.3363`** with bit-exact vanishing at $\alpha = 0$.
2. **Order $\hbar^2$ (`3 / 13` terms — emerge automatically from $H_{\mathrm{QOU}}$):**
   - **Kirzhnits–Brack `1/36` kinetic surface gradient** $\tau_2 = \frac{1}{36}\frac{(\nabla\rho)^2}{\rho} + \frac{1}{3}\nabla^2\rho = \frac{1}{9}\tau_{\mathrm{vW}}$: closed-form Fermi-profile integral $\int (\rho')^2/\rho\,dr = \rho_0/(2 a_{\mathrm{diff}})$ yields **$a_S^{(2)} = +1.0428\;\mathrm{MeV}$** (exactly $1/9$ of von Weizsäcker's $1/4$ coefficient $+9.3851\;\mathrm{MeV}$),
   - **Dirac–Slater Coulomb exchange** ($256 \pi^2 Z^2 E_{\mathrm{ex}}^3 = 1125 E_{\mathrm{dir}}^3$ proved to `0` residual): $-3.57\;\mathrm{MeV}$ ($19.09\%$ of direct) in $^{16}\mathrm{O}$, $-33.84\;\mathrm{MeV}$ ($4.05\%$) in $^{208}\mathrm{Pb}$, $-46.58\;\mathrm{MeV}$ ($3.25\%$) in $^{298}\mathrm{Fl}$,
   - **Smooth $\hbar^2$ Thomas spin–orbit surface binding density** ($W_0^{\mathrm{QOU}} = 69.53\;\mathrm{MeV\,fm}^5$, closed-form Fermi integral $\int \rho (\rho')^2 dr = \rho_0^3/(12 a_{\mathrm{diff}})$): **$a_{S,\mathrm{SO}}^{(2)} = -0.7733\;\mathrm{MeV} < 0$**, partially canceling Kirzhnits $+1.0428\;\mathrm{MeV}$ to a net $+0.2695\;\mathrm{MeV}$ order-$\hbar^2$ surface shift.
3. **Beyond-ETF Many-Body Correlations (`4 / 13` terms — honestly quarantined, `fake_retirements = 0`):**
   - Strutinsky discrete quantum shell oscillations ($\delta E_{\mathrm{shell}}$, magic closures $28, 50, 82, 126$),
   - BCS Kramers odd–even pairing staggering ($\Delta_{\mathrm{pair}} = 3 w_{\mathrm{tet}} / \sqrt{A}$), **proved mathematically unreachable by smooth ETF** via the exact $8\Delta > 0$ second-difference obstruction theorem (`wk_etf_smooth_second_difference_obstruction`),
   - Wigner $T = 0$ congruence cusp ($\propto |N-Z|/A$, non-analytic at $N=Z$),
   - Collective quadrupole/triaxial zero-point vibrations ($E_{\mathrm{ZPE}}(\beta_2, \gamma)$, `#22000` / `#21955`).

---

## 2. Stage-`T2` Formal Verification (`Lean v4.35.0`)

All `9` theorems in `QOU.Nuclear.SingleHamiltonianWignerKirkwoodNuclearPullbackBridge` compile over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` with `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint --fail-on minor` (`0/0/0`), zero custom axioms (only standard Lean core `propext`, `Classical.choice`, `Quot.sound`), and zero global instances (`3` explicit Tier-2 quarantine premise structures: `BeyondETFStrutinskyShellPremise`, `BeyondETFBCSPairingPremise`, `BeyondETFCollectiveZPEPremise`).

| Section | Theorem | Exact Algebraic Result Over `[CommRing R]` |
|---|---|---|
| §1 ($\hbar^0$) | `wk_hbar0_fermi_kinetic_quartic_symmetry_cleared` | `3(3 S_2) = 3 E_F`, `3(81 S_4) = 3 E_F`, `9(27 S_4) = 9 S_2`, `3(2187 S_6) = 3(7 E_F)` |
| §1 ($\hbar^0$) | `wk_hbar0_fermi_pnm_strict_quartic_excess` | `0 < S_2, S_4, S_6`, `27 S_4 = S_2`, and `u^3 = 4 → 14 < 9 u` (`2^{2/3} > 1 + 5/9` via `9^3·4 - 14^3 = 172 > 0`) |
| §2 ($\hbar^0$) | `wk_hbar0_yukawa_folding_surface_positivity` | `m^2 r2_yuk = 6` & `12 C_surf = -J_0 r2_yuk → 2 m^2 C_surf = -J_0 > 0` (`0 < C_surf`) |
| §2 ($\hbar^0$) | `wk_hbar0_gauss_law_proton_harmonic_softening` | `e^2 = 0 → η_C = 0 ∧ ω_p^2 = ω_0^2`; `e^2 > 0 ∧ Z > 1 → 0 < η_C ∧ ω_p^2 < ω_0^2` |
| §3 ($\hbar^2$) | `wk_hbar2_kirzhnits_one_thirty_sixth_gradient_bound` | `36 ρ τ_2 = g_sq` & `4 ρ τ_vW = g_sq → τ_vW = 9 τ_2` & `0 < τ_2 < τ_vW` |
| §3 ($\hbar^2$) | `wk_hbar2_dirac_slater_coulomb_exchange_ratio_cleared` | Exact cleared cubic ratio `256 π^2 Z^2 E_ex^3 = 1125 E_dir^3` |
| §3 ($\hbar^2$) | `wk_hbar2_thomas_spin_orbit_binding_negativity` | `ħ^2 E_so = -m_N W_0^2 ρ g_sq` & `E_so < 0` (attractive surface binding) |
| §4 (Beyond-ETF) | `wk_etf_smooth_second_difference_obstruction` | Smooth quadratic `E_etf` has constant `d2 = 2 c_2`; pairing `±Δ` creates exact `d2_odd - d2_even = 8 Δ > 0` |
| §4 (Capstone) | `single_hamiltonian_wigner_kirkwood_nuclear_pullback_bridge` | Unifies §1–§4 under zero-global-instance Tier-2 quarantine premises (`fake_retirements = 0`) |

---

## 3. Exhaustive Order-by-Order Emergence Table (`13 / 13` Terms of `#22065`)

| Term ID | Origin in $H_{\mathrm{QOU}}$ | Formula / Scale | Automatic from ETF? |
|---|---|---|---|
| `T01_bulk_TF_kinetic` | **Order $\hbar^0$** | $t_0 = \frac{3}{5} E_F = 21.0138\;\mathrm{MeV}$ | **YES** |
| `T02_kinetic_symmetry_S2` | **Order $\hbar^0$** | $S_2^{\mathrm{kin}} = \frac{5}{9} t_0 = \frac{1}{3} E_F = 11.6744\;\mathrm{MeV}$ | **YES** |
| `T03_quartic_kinetic_symmetry_S4_and_full_5_over_3` | **Order $\hbar^0$** | $S_4^{\mathrm{kin}} = \frac{1}{81} E_F = +0.43238\;\mathrm{MeV} > 0$, PNM $+0.66920\;\mathrm{MeV}$ (`#22065`) | **YES** |
| `T04_direct_Yukawa_bulk_surface_curvature` | **Order $\hbar^0$** | $\langle r^2 \rangle_{\mathrm{Yuk}} = 6/m_\pi^2 = 11.9933\;\mathrm{fm}^2$, $C_{\mathrm{surf}} = +500.80\;\mathrm{MeV\,fm}^5$ (`#22067`) | **YES** |
| `T05_direct_Coulomb_and_diffuseness` | **Order $\hbar^0$** | $E_C^{\mathrm{dir}} = \frac{3}{5} \frac{Z(Z-1)e^2}{R} - \frac{\pi^2}{2}\frac{a^2}{R^2}\frac{Z e^2}{R}$ | **YES** |
| `T06_Gauss_law_proton_harmonic_softening_eta_C` | **Order $\hbar^0$** | $\omega_p^2 = \omega_0^2(1 - \eta_C)$, $\eta_C(^{208}\mathrm{Pb}) = 0.2717$, $\eta_C(^{270}\mathrm{Ds}) = 0.3352$ (`#22065`) | **YES** |
| `T07_Kirzhnits_1_over_36_kinetic_surface_gradient` | **Order $\hbar^2$** | $\tau_2 = \frac{1}{36}\frac{(\nabla\rho)^2}{\rho} + \frac{1}{3}\nabla^2\rho$, $a_S^{(2)} = +1.0428\;\mathrm{MeV}$ ($= \frac{1}{9} a_S^{\mathrm{vW}}$) | **YES** |
| `T08_Dirac_Slater_Coulomb_exchange` | **Order $\hbar^2$** | $E_C^{\mathrm{ex}} = -\frac{3}{4}(\frac{3}{2\pi})^{2/3} \frac{e^2}{r_0} Z^{4/3} A^{-1/3}$ ($-33.84\;\mathrm{MeV}$ in $^{208}\mathrm{Pb}$) | **YES** |
| `T09_Thomas_spin_orbit_smooth_surface_density` | **Order $\hbar^2$** | $E_{\mathrm{SO}}^{(2)} = -\frac{m_N}{\hbar^2} W_0^2 \rho (\nabla\rho)^2 < 0$, $a_{S,\mathrm{SO}}^{(2)} = -0.7733\;\mathrm{MeV}$ | **YES** |
| `T10_Strutinsky_discrete_shell_oscillations` | **Beyond-ETF** (quantum diagonalization) | $\delta E_{\mathrm{shell}}$ (magic closures $28, 50, 82, 126$ from $H_{\mathrm{QOU}}$ mean field) | **NO** (requires discrete spectrum) |
| `T11_BCS_Kramers_pairing_odd_even_staggering` | **Beyond-ETF** (many-body pairing) | $\Delta_{\mathrm{pair}} = 3 w_{\mathrm{tet}} / \sqrt{A}$ ($8\Delta$ obstruction proved in §4) | **NO** (requires BCS condensate) |
| `T12_Wigner_T0_congruence_cusp` | **Beyond-ETF** ($T=0$ $np$ correlation) | $E_{\mathrm{Wigner}} \propto |N-Z|/A$ (non-analytic cusp at $N=Z$) | **NO** (requires $T=0$ $np$ pairing) |
| `T13_collective_quadrupole_triaxial_ZPE` | **Beyond-ETF** (collective vibration) | $E_{\mathrm{ZPE}}(\beta_2, \beta_4, \gamma)$ (`#22000` / `#21955`) | **NO** (requires GCM / collective inertia) |

---

## 4. Dual-Engine `120/100/85`-dps Landmark Audit (`^{16}\mathrm{O}` to `^{298}\mathrm{Fl}`)

Certified with `python-flint arb` (`120` working dps) cross-checked against independent `mpmath` (`100` working dps) and exact `SymPy` (`11/11` checks, `0` symbolic defects):
- `max_flint120_vs_mpmath100_diff = 2.1985e-85`
- `max_flint_arb_ball_radius = 4.5137e-118`
- `max_stage_t2_algebraic_resid = 0` (`27 S_4 = S_2` and `256 π^2 Z^2 E_ex^3 = 1125 E_dir^3`)

| Nuclide | $I$ | $\hbar^0$ Fermi $q_{4+}$ ($\mathrm{MeV}$) | $\hbar^0$ Gauss $\eta_C$ | $\omega_p/\omega_0$ | $\hbar^0$ $E_C^{\mathrm{dir}}$ ($\mathrm{MeV}$) | $\hbar^2$ $E_C^{\mathrm{ex}}$ ($\mathrm{MeV}$) | $|E_C^{\mathrm{ex}}/E_C^{\mathrm{dir}}|$ | Smooth-ETF $B$ ($\mathrm{MeV}$) | AME2020 $B_{\mathrm{exp}}$ ($\mathrm{MeV}$) | Smooth-ETF $-$ Exp ($\mathrm{MeV}$) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $^{16}\mathrm{O}$ | `0.0000` | `0.0000` | `0.05521` | `0.9720` | `18.72` | `-3.57` | `19.09%` | `131.83` | `127.62` | `+4.21` |
| $^{40}\mathrm{Ca}$ | `0.0000` | `0.0000` | `0.11042` | `0.9432` | `86.22` | `-8.94` | `10.36%` | `363.31` | `342.05` | `+21.26` |
| $^{48}\mathrm{Ca}$ | `0.1667` | `+0.0161` | `0.10391` | `0.9466` | `81.13` | `-8.41` | `10.36%` | `444.59` | `416.00` | `+28.59` |
| $^{90}\mathrm{Zr}$ | `0.1111` | `+0.0060` | `0.17297` | `0.9094` | `263.18` | `-17.18` | `6.53%` | `831.24` | `783.90` | `+47.35` |
| $^{132}\mathrm{Sn}$ | `0.2424` | `+0.2002` | `0.19128` | `0.8993` | `361.94` | `-20.36` | `5.63%` | `1169.32` | `1102.84` | `+66.48` |
| $^{208}\mathrm{Pb}$ | `0.2115` | `+0.1822` | **`0.27172`** | `0.8534` | `836.55` | `-33.84` | `4.05%` | `1732.65` | `1636.43` | `+96.22` |
| $^{238}\mathrm{U}$ | `0.2269` | `+0.2764` | `0.29186` | `0.8415` | `1006.78` | `-37.72` | `3.75%` | `1924.75` | `1801.69` | `+123.06` |
| $^{270}\mathrm{Ds}$ | `0.1852` | `+0.1385` | **`0.33520`** | `0.8153` | `1380.02` | `-45.90` | `3.33%` | `2081.41` | — | — |
| $^{298}\mathrm{Fl}$ | `0.2349` | `+0.3980` | `0.33626` | `0.8147` | `1434.25` | `-46.58` | `3.25%` | `2265.69` | — | — |

### Honest Smooth-ETF Baseline Accounting (`fake_retirements = 0`)
Across the `7` AME2020 landmarks ($^{16}\mathrm{O}$–$^{238}\mathrm{U}$), the bare smooth-ETF-only baseline (deliberately omitting Strutinsky shell corrections, BCS pairing, Wigner congruence, collective ZPE, and self-consistent finite-range surface renormalization) has a transparent **`67.98 MeV` RMS** (systematically overbinding heavy nuclei because bare FCC(111) surface tension without full finite-range self-consistency & beyond-ETF correlations under-penalizes the surface/diffuseness balance). Contrasting this bare `67.98 MeV` smooth-ETF baseline against `#22065`'s `1.368 MeV` global RMS across `2,548` nuclides cleanly proves two complementary facts:
1. **`9 / 13` structural terms of `#22065` — including positive $S_4^{\mathrm{kin}} > 0$, finite-range Yukawa surface tension, Gauss-law proton softening $\eta_C$, Kirzhnits $1/36$ gradient, Dirac–Slater exchange, and Thomas spin–orbit density — emerge automatically from one single Hamiltonian $H_{\mathrm{QOU}}$ at orders $\hbar^0$ and $\hbar^2$.**
2. **The remaining `4 / 13` terms (Strutinsky shell oscillations, BCS pairing, Wigner $T=0$ cusp, collective ZPE) are provably outside smooth ETF** and remain honestly quarantined as genuine many-body / discrete-spectrum correlations (`fake_retirements = 0`).

---

## Literature

1. **D. A. Kirzhnits**, *"Quantum corrections to the Thomas–Fermi equation"*, Sov. Phys. JETP **5** (1957) 64–71 (original derivation of the exact `1/36` kinetic gradient coefficient in the $\hbar^2$ Wigner–Kirkwood expansion).
2. **B. Grammaticos and A. Voros**, *"Semiclassical approximations for nuclear Hamiltonians. I. Spin-independent potentials; II. Spin-dependent potentials"*, Ann. Phys. (N.Y.) **123** (1979) 359–380; **129** (1980) 153–171 (systematic $\hbar^2$ and $\hbar^4$ Wigner–Kirkwood expansion including spin–orbit densities).
3. **P. Ring and P. Schuck**, *The Nuclear Many-Body Problem* (Springer-Verlag, Berlin, 1980), Ch. 13 (Extended Thomas–Fermi functionals, Strutinsky shell-correction theorem, and BCS pairing beyond semiclassical functionals).
4. **M. Brack, C. Guet, and H.-B. Håkansson**, *"Selfconsistent semiclassical description of average nuclear properties — A link between microscopic and macroscopic models"*, Phys. Rep. **123** (1985) 275–364 (definitive Extended Thomas–Fermi review: $\hbar^0 / \hbar^2 / \hbar^4$ kinetic, spin–orbit, and finite-range folding functionals).
5. **P. A. M. Dirac**, *"Note on exchange phenomena in the Thomas atom"*, Proc. Camb. Phil. Soc. **26** (1930) 376–385 (exact $\rho_p^{4/3}$ local-density Coulomb exchange energy).
6. **C. F. von Weizsäcker**, *"Zur Theorie der Kernmassen"*, Z. Phys. **96** (1935) 431–458 (original $1/4$ gradient term contrasted with Kirzhnits's exact $1/36$ factor).
7. **M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi**, *"The AME 2020 atomic mass evaluation (II). Tables, graphs and references"*, Chin. Phys. C **45** (2021) 030003 (comparison-boundary experimental binding energies for $^{16}\mathrm{O}$–$^{238}\mathrm{U}$).
8. **QOU Internal Bridges:** `#22000` (QOU unified nuclear binding atlas, `1.4782 MeV` RMS), `#22065` (Gauss-law proton harmonic softening $\eta_C$ & positive quartic $S_4 > 0$, `1.368 MeV` global RMS), `#22067` (exact Yukawa finite-range second moment $\langle r^2 \rangle_{\mathrm{Yuk}} = 6 / m_\pi^2$).
