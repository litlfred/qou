# `F26` Dimensionless `G_N`-Cancellation & Irreducible Micro-Macro / Fefferman Scale Audit

**Date:** 2026-12-26
**Row:** `F26` (`conj:gravitational-coupling-fefferman`, `docs/audits/external-formula-baseline.json` — `11` remaining `F26` probes).
**Formal Artifacts:**
- Stage-`T2` Lean 4: [`QOU.StandardModel.F26DimensionlessGNCancellationAndFeffermanObstructionBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F26DimensionlessGNCancellationAndFeffermanObstructionBridge.lean) (registered in `QOU.lean`; **10** constructive theorems, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 by_contra`, `0` global instances, `0/0/0` lint).
- Dual 400-bit FLINT / 115-dps `mpmath` + exact `SymPy` probe & witness:
  [`f26_dimensionless_gn_cancellation_probe.py`](../../computations/standard_model/f26_dimensionless_gn_cancellation_probe.py),
  [`f26-dimensionless-gn-cancellation.witness.json`](../../computations/standard_model/f26-dimensionless-gn-cancellation.witness.json) (`6/6` pure algebraic assertions, `27/27` SymPy zero defects, `< 1e-110` FLINT-vs-`mpmath`, `0` measurement-based pass/fail gates, `0` measured literals in model expressions, `0` new `F22–F30` tags, `fitted_parameters = 0`, `selected = "none"`).

---

## 1. Summary of Proved `∂/∂G_N = 0` Cancellation Laws (Theorems 1–5)

Under arbitrary rescaling $G_N \mapsto \lambda G_N$ ($\lambda = s^2 > 0$, $\lambda\lambda^{-1} = 1$) over every strictly ordered commutative ring `R`:
1. **Homogeneity Algebra (Theorem 1):** Equal-exponent ratios satisfy $X' Y = X Y'$ ($\partial(X/Y)/\partial G_N = 0$); opposite-exponent products satisfy $U' V' = U V$; unequal exponents strictly break invariance ($X' Y < X Z'$).
2. **TOV Microphysical-EOS Invariance (Theorem 2):** At any fixed QOU nuclear EOS $(\varepsilon, P)$, the rescaling $G' = s^2 G$, $r' = s^{-1} r$, $m' = s^{-3} m$ leaves both TOV ODEs homogeneous and preserves compactness $C = G m/(r c^2)$ ($G' m' r = G m r'$), the Buchdahl bound $9 C \le 4$, I-Love-Q curves, Love numbers $k_2(C)$, and all EOS mass/radius ratios identically (`∂/∂G_N = 0`).
3. **Black-Hole Dimensionless Laws (Theorem 3):** Shadow ratio $(2 b_{\mathrm{crit}})^2 = 27 r_s^2$, photon sphere $2 r_{\mathrm{ph}} = 3 r_s$, ISCO $r_{\mathrm{ISCO}} = 3 r_s$, Smarr First Law $2 T_H S_{\mathrm{BH}} = M c^2$, KSS viscosity-to-entropy $\eta_H / s_H$, eikonal QNM ratios, and Hawking merger area ratios $A_f/(A_1 + A_2)$ all cancel $G_N$ identically.
4. **Stellar-Structure Ratios (Theorem 4):** Under $G' = s^2 G$, $M_{\mathrm{Ch}}, M_{\mathrm{Edd}}, M_{\mathrm{OV}}, M_{\mathrm{HBMM}} \propto s^{-3}$ and $M_{\mathrm{Pl}} \propto s^{-1}$, so $M_{\mathrm{Ch}} / (M_{\mathrm{Pl}}^3 / m_p^2)$, $M_{\mathrm{Ch}}(\mathrm{Fe})/M_{\mathrm{Ch}}(\mathrm{CO}) = 169/196$, $M_{\mathrm{Edd}}/M_{\mathrm{Ch}}$, $M_{\mathrm{OV}}/M_{\mathrm{Ch}}$, $M_{\mathrm{HBMM}}/M_{\mathrm{Ch}}$, $L_{\mathrm{Edd}}(\mathrm{He})/L_{\mathrm{Edd}}(\mathrm{H}) = 2$, and the Salpeter–Eddington product $t_{\mathrm{Salp}} L_{\mathrm{Edd}} = \varepsilon M c^2$ all satisfy $\partial/\partial G_N = 0$.
5. **PPN Solar-$\mu_\odot$, Inflation & Cosmology (Theorem 5):** At fixed orbital $\mu_\odot = G M_\odot$, $G' = \lambda G, M_\odot' = \lambda^{-1} M_\odot$ preserves $G' M_\odot' = G M_\odot$, while the cleared PPN ratio $2 a(1 - e^2)\Delta\phi = 3\pi R_\odot \alpha$ cancels **both** $c^2$ and $\mu_\odot$. All Starobinsky–Higgs Planck-unit ratios ($M_{\mathrm{Star}}/M_{\mathrm{Pl}}$, $H_{\mathrm{inf}}/M_{\mathrm{Pl}}$, $\Lambda_{\mathrm{unit}}/M_{\mathrm{Pl}}$) and duality $3\xi^2 M_{\mathrm{Star}}^2 = \lambda_H M_{\mathrm{Pl}}^2$ satisfy $\partial/\partial G_N = 0$.

---

## 2. Exact 11-Probe Audit (`docs/audits/external-formula-baseline.json`)

| # | Baseline Probe | Tags | Proved `∂/∂G_N = 0` Dimensionless Subsector | Irreducible `F26` Dimensional Outputs | Drainable? |
|---|---|---|---|---|---|
| 1 | `computations/nuclear/buchdahl_kepler_spin_and_i_love_q_probe.py` | `F26` | $C \le 4/9$, I-Love-Q, $k_2(C)$, $M_{\mathrm{th}}/M_{\mathrm{TOV}}$ | $M_{\mathrm{TOV}}\;[M_\odot]$, $R\;[\mathrm{km}]$, $\nu_K\;[\mathrm{Hz}]$ | No |
| 2 | `computations/nuclear/neutron_star_rmf_eos_tov_probe.py` | `F26` | $C(\varepsilon_c)$, $z_s(C)$, $\tilde\Lambda(C)$, $\omega_f R/c$, $M_1/M_2$, $R_1/R_2$ | $M_{\max}\;[M_\odot]$, $R_{1.4}, R_{2.0}\;[\mathrm{km}]$ | No |
| 3 | `computations/standard_model/black_hole_thermo_qnm_and_n28_ringdown_bridge_probe.py` | `F26` | $b_{\mathrm{crit}}/r_s$, $r_{\mathrm{ph}}/r_s$, $r_{\mathrm{ISCO}}/r_s$, Smarr $2 T_H S_{\mathrm{BH}}/Mc^2$, KSS $\eta/s$, QNM ratios, $A_f/(A_1+A_2)$ | Absolute $S_{\mathrm{BH}}$, $\ell_P, M_{\mathrm{Pl}}$, PBH $M_*$, EHT $\theta_{\mathrm{shadow}}$ | No |
| 4 | `computations/standard_model/chandrasekhar_limit_and_polytrope_stability_bridge_probe.py` | `F26` | Lane–Emden $(\xi_1, \omega_n)$, $\Gamma_1=4/3$, $169/196$, $M_{\mathrm{Ch}}/(M_{\mathrm{Pl}}^3/m_p^2)$, $M_{\mathrm{OV}}/M_{\mathrm{Ch}}$ | Absolute $N_{\mathrm{Ch}} \propto \alpha_G^{-3/2}$, $M_{\mathrm{Ch}}\;[M_\odot]$ | No |
| 5 | `computations/standard_model/cosmology_relic_neutrino_and_recombination_bridge_probe.py` | `F26` | $(T_\nu/T_\gamma)^3 = 4/11$, $n_\nu/n_\gamma = 3/11$, $g_*(N_{\mathrm{eff}})$, equilibrium Saha $X_e(T)$ | $T_{\mathrm{dec}} \propto G_N^{+1/6}$, $\rho_c \propto G_N^{-1}$, $\Omega_\nu h^2$ | No |
| 6 | `computations/standard_model/eddington_luminosity_and_stellar_mass_bounds_bridge_probe.py` | `F26` | $t_{\mathrm{Salp}} L_{\mathrm{Edd}} = \varepsilon M c^2$, $L_{\mathrm{Edd}}(\mathrm{He})/L_{\mathrm{Edd}}(\mathrm{H}) = 2$, $M_{\mathrm{Edd}}/M_{\mathrm{Ch}}$, $M_{\mathrm{HBMM}}/M_{\mathrm{Ch}}$ | $t_{\mathrm{Salp}}\;[\mathrm{Myr}]$, $L_{\mathrm{Edd}}(1\,M_\odot)\;[\mathrm{W}]$, $M\;[M_\odot]$ | No |
| 7 | `computations/standard_model/gr_lensing_einstein_ring_shapiro_and_mercury_probe.py` | `F26` | PPN ratios, $2 a(1-e^2)\Delta\phi = 3\pi R_\odot \alpha$ (cancels even $\mu_\odot$); orbital tests $G_N$-free at fixed $\mu_\odot$ | $r_{g,\odot} = \mu_\odot/c^2\;[\mathrm{m}]$, $T_\odot\;[\mathrm{s}]$, $M_\odot/m_p$ | No |
| 8 | `computations/standard_model/gr_precision_pulsar_and_n28_bounds_bridge_probe.py` | `F26` | $f(e)$, $\nu$, Kerr Vieta $(r_+ + r_-)/r_s = 1$, Smarr; $\dot P_b$ $G_N$-free at fixed $T_\odot$ | $M_{\mathrm{Pl}}, \ell_P$, $S_{\mathrm{BH}}(1\,M_\odot)$, $T_\odot\;[\mathrm{s}]$ | No |
| 9 | `computations/standard_model/inflation_starobinsky_higgs_and_bicep_keck_bridge_probe.py` | `F26` | $n_s, r, \Delta\phi/M_{\mathrm{Pl}}$, $M_{\mathrm{Star}}/M_{\mathrm{Pl}}$, $H_{\mathrm{inf}}/M_{\mathrm{Pl}}$, $\Lambda_{\mathrm{unit}}/M_{\mathrm{Pl}}$, Higgs–Starobinsky duality | Converting $H_{\mathrm{inf}}, M_{\mathrm{Star}}, V^{1/4}$ from $M_{\mathrm{Pl}}$ units to $\mathrm{GeV}$ ($\propto G_N^{-1/2}$) | No |
| 10 | `computations/standard_model/jeans_collapse_virial_and_spherical_tophat_probe.py` | `F26`, `F27` | $\Delta_{\mathrm{vir}} = 18\pi^2$, $\delta_c$, $R_{\mathrm{vir}}/R_{\mathrm{ta}} = 1/2$, $2K + U = 0$ | Jeans mass $M_J\;[M_\odot]$ ($\propto G_N^{-3/2}\rho^{-1/2}$) | No |
| 11 | `computations/standard_model/saha_recombination_peebles_and_silk_damping_probe.py` | `F26`, `F27` | Equilibrium Saha $X_e(T)$ from QOU $B_H$, Peebles $C$-factor structure | Expansion freeze-out $H(z) = \sqrt{8\pi G_N\rho/3}$, $\rho_c$, $\lambda_D\;[\mathrm{Mpc}]$ | No |

---

## 3. Irreducible `F26` Obstruction & Honest Verdict (`fake_retirements = 0`)

- **Micro-to-Macro Injectivity (Theorem 6):** For any $0 < G_1 < G_2$, every dimensional channel ($r_{g,p}$, $\alpha_G$, $M_{\mathrm{Pl}}^2$, $M_{\mathrm{Ch}}^2$, $R_{\mathrm{NS}}^2$, $t_{\mathrm{Salp}}$, $\rho_c$, $T_{\mathrm{dec}}^6$) strictly separates $G_1$ from $G_2$.
- **41-Decade Aether Gap & Fefferman Fibre Underdetermination (Theorem 7):** On QOU's proton-pinned bracket $1109/1000 < q_0 < 1110/1000$, aether gravity satisfies $G_q = q_0^2/(q_0 - 1)^4 \approx 8421.6410 > 8000$, placing $G_q > 8 \times 10^{41}\alpha_G$ for every $\alpha_G < 10^{-38}$. Meanwhile, Fefferman null-fibre matching ($2 G_{KK} = 1, g_{KK} = 0$) rules out $T_{KK} = 0$ and leaves $\kappa$ strictly underdetermined by $2\kappa T_{\mathrm{fib}} = 1$ until $T_{\mathrm{fib}}$ is independently derived.
- **Verdict:** **`F26` remains honestly `Open`** (`11` probes retained in `docs/audits/external-formula-baseline.json`, `0` fake retirements, no edits to `scripts/named-choices-baseline.json` or `intro-named-choices.md`). All `11/11` probes have their `∂/∂G_N = 0` dimensionless subsectors certified `F26`-free, while their dimensional micro-to-macro outputs remain cleanly isolated behind `conj:gravitational-coupling-fefferman`.
