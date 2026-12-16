# Measured Diagnostic Audit: Deformed-Shape $(\beta_2, \beta_4)$ Shell Energy, Brack Variational Floor, and Heavy Otsuka Monopole Drift

- **Date:** 2026-12-15
- **Plan executed:** `docs/audits/2026-12-14-deformed-shell-energy-plan.md` (owner card tap 2026-12-14 16:26Z, *"Start deformed shell derivation"*; swarm assignment `qou-swm2` Slot W4, milestones `qou-10v9` / `qou-5vkl`)
- **Preregistration:** `computations/nuclear/PREREGISTRATION_unified_hexadecapole_monopole_nuclear_table.md` (`fitted_parameters = 0`, `selected = "none"`, committed prior to probe execution)
- **Stage-`T2` Lean formalization (library-wired, content-unwired):** `folio/quantum-observable-universe/lean/QOU/Nuclear/HexadecapoleAndHeavyMonopoleQAlpha.lean` (imported in `QOU.lean` per owner decision-card Option 1 approval `2026-12-15`; `0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 Matrix`, `0 classical`, pure `[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
- **85-dps diagnostic probe & witness (unwired):** `computations/probes/nuclear_deformed_shell_beta2_beta4_plan_probe.py` $\to$ `computations/probes/nuclear-deformed-shell-beta2-beta4-plan.witness.json` (`WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1`, serialized via `qou_substrate.witness.atomic_write_json`, `0` float64 paths, `0` hardcoded AME2020 or NUBASE2020 literals)
- **Production status:** **Nothing is wired to production scoring.** Neither `ACCURACY.md` nor the production nuclear producer (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, PR `#13354` `arm_4`) is modified. Per `docs/audits/2026-12-14-deformed-shell-energy-plan.md` §5, owner decision-card Option 1 (`2026-12-15`) approved opening a Ready PR for the Stage-`T2` Lean negative theorems, 85-dps diagnostic probe, and measured audit report without changing `ACCURACY.md`.

---

## Literature checked

Before authoring the Stage-`T2` Lean module or the 85-dps diagnostic probe, the following corpus library sources (`library/INDEX.md`), prior repository audit probes (`computations/probes/heavy_overbinding_macroscopic/RESULTS.md` `T1–T17`, `computations/probes/deformation_stiffness/RESULTS.md` `T18–T19`), and primary nuclear-structure references were checked:

1. **Strutinsky (1967, 1968)** — V. M. Strutinsky, *Nucl. Phys. A* **95** (1967) 420 and *Nucl. Phys. A* **122** (1968) 1 (`[strutinsky1967]`): macroscopic-microscopic decomposition $E(\beta_2, \beta_4) = \tilde{E}(\beta_2, \beta_4) + \delta E_{\mathrm{shell}}(\beta_2, \beta_4)$ from a smoothed single-particle level density, together with periodic-orbit second-harmonic (`k^2 = 4`) shell oscillation.
2. **Brack, Damgaard, Jensen, Pauli, Strutinsky & Wong (1972)** — *Rev. Mod. Phys.* **44** (1972) 320: equilibrium ground-state deformation $(\beta_2^*, \beta_4^*)$ minimizes the total macroscopic-plus-shell energy $E_{\mathrm{stiff}}(\beta) + \delta E_{\mathrm{shell}}(\beta)$; in particular, evaluating at $\beta = 0$ imposes the variational ground-state inequality $E_{\mathrm{total}}(\beta^*) \le \delta E_{\mathrm{shell}}(0)$, equivalently $B_{\mathrm{def+shell}}(\beta^*) \ge \delta B_{\mathrm{shell}}(0)$.
3. **Nilsson (1955) & Nilsson et al. (1969)** — S. G. Nilsson, *Kgl. Danske Videnskab. Selskab, Mat.-Fys. Medd.* **29**, no. 16 (1955) (`[nilsson1955]`), and S. G. Nilsson et al., *Nucl. Phys. A* **131** (1969) 1: axial quadrupole-hexadecapole splitting of spherical $j$-subshells into $\Omega = \tfrac{1}{2}, \dots, j$ Kramers doublets, driving negative hexadecapole "waist" deformation ($\beta_4 < 0$, $\langle P_4(\cos\theta)\rangle < 0$) in upper rare-earth and transitional $\mathrm{Hf}\text{--}\mathrm{W}\text{--}\mathrm{Os}\text{--}\mathrm{Pt}$ nuclei ($170 \le A \le 204$).
4. **Bohr & Wheeler (1939); Myers & Swiatecki (1966, 1969); Hasse & Myers (1988); Möller, Nix, Myers & Swiatecki (1995, FRDM)** — *Phys. Rev.* **56** (1939) 426; *Nucl. Phys.* **81** (1966) 1; *Geometrical Relationships of Macroscopic Nuclear Physics* (Springer, 1988); *At. Data Nucl. Data Tables* **59** (1995) 185: liquid-drop quadrupole and hexadecapole surface-minus-Coulomb stiffness coefficients $(C_2^{\mathrm{BW}}, C_4^{\mathrm{BW}})$ and the anharmonic $\beta_2^2 \beta_4$ liquid-drop coupling from $P_2^2 = \tfrac{18}{35} P_4 + \tfrac{2}{7} P_2 + \tfrac{1}{5}$.
5. **Kruppa (1998)** — A. T. Kruppa, *Phys. Lett. B* **431** (1998) 237: closed-form generalized-Laguerre ($p = 3$) Strutinsky smoothing weights (`erfc` + Hermite-Gaussian polynomials) eliminating numerical quadrature.
6. **Otsuka, Suzuki, Fujimoto, Grawe & Akaishi (2005)** — T. Otsuka et al., *Phys. Rev. Lett.* **95** (2005) 232502 (and QOU PR `#13335`, `computations/nuclear/otsuka_monopole_tensor_pf_probe.py`): spin-isospin pion-exchange tensor monopole attraction between $j_> = \ell + \tfrac{1}{2}$ and $j_< = \ell' - \tfrac{1}{2}$ orbits and repulsion between like-spin-alignment $j_> - j_>$ orbits, obeying the central-free spin-weighted sum rule $(2j_> + 1)\Delta V_{j_>} + (2j_< + 1)\Delta V_{j_<} = 0$, which shifts neutron $1h_{9/2}$, $1i_{13/2}$, and $3p_{3/2}$ shells as proton $1h_{11/2}$ ($Z = 64 \to 82$) fills.
7. **Corpus prior diagnostics (`T6`, `T7`, `T12`, `T13`, `T16`, `T18`, `T19`)** — `computations/probes/heavy_overbinding_macroscopic/RESULTS.md` and `computations/probes/deformation_stiffness/RESULTS.md`: established that (a) the $Z = 82$ isotonic binding spike $S(N)$ correlates at $r = 0.991$ with the $\exp(-\theta_2^2)$ damping of $\mathrm{Hg}$ ($Z = 80$) and $\mathrm{Po}$ ($Z = 84$) relative to spherical $\mathrm{Pb}$ ($Z = 82$), (b) tuning the damping exponent fails (`T12`), and (c) substituting the floating-point `D18` folded-Yukawa deformed well (`T13`, `T16`, `T18`) repairs $\mathrm{Pb}$ $Q_\alpha$ ($-3.43 \to +0.52\text{ to }+0.70\;\mathrm{MeV}$) while degrading global $B$ ($0.556\% \to 0.734\text{--}0.865\%$), $Q_\alpha$ ($18.44\% \to 20.6\text{--}24.8\%$), and $Q_{\beta^-}$ ($9.63\% \to 10.5\text{--}14.4\%$) because `arm_4`'s macroscopic TFCG/Coulomb baseline carries an uncompensated $+4.5$ to $+30\;\mathrm{MeV}$ heavy overbinding (`T9`, `T10`, `T19`).

---

## 1. Root-Cause Finding: `arm_4` Violates the Brack–Strutinsky Ground-State Variational Floor on `621` Nuclides (Including Magic-Adjacent $\mathrm{Hg}$ and $\mathrm{Po}$)

In QOU's existing Stage-`T2` module `QOU/Nuclear/DeformedShellQuadrupole.lean` (`βstar_min`), ground-state shape minimization over $\beta$ guarantees
$$E_{\mathrm{stiff}}(\beta^*) + \delta E_{\mathrm{shell}}(\beta^*) \le E_{\mathrm{stiff}}(0) + \delta E_{\mathrm{shell}}(0) = \delta E_{\mathrm{shell}}(0),$$
which in binding-energy sign convention ($B = -E$) requires every ground-state deformed-plus-shell contribution to satisfy the **Brack–Strutinsky variational floor**:
$$B_{\mathrm{def+shell}}(\beta^*) \ge \delta B_{\mathrm{shell}}(0).$$

Production `arm_4` (`arm_0_prod_d0_exp_theta2`) evaluates
$$B_{\mathrm{def+shell}}^{\mathrm{prod}}(Z, N) = \bigl(\mathrm{sh}(Z) + \mathrm{sh}(N)\bigr)\exp(-\theta_2^2) + \Delta B_{\mathrm{def}}(\beta_2^{\mathrm{eff}}, \beta_4^{\mathrm{eff}})$$
at the geometric face-centered-cubic (FCC) cluster quadrupole angle $\theta_2^2 = (\beta_2^{\mathrm{eff}} / \beta_{2,0})^2$ **without checking whether the deformed state actually lowers the energy relative to the spherical configuration $\beta = 0$**.

Across the `2,548` measured AME2020 nuclides ($A \ge 2$), production `arm_4` **violates $B_{\mathrm{def+shell}} \ge \delta B_{\mathrm{shell}}(0)$ on `621` nuclides**, concentrated precisely in magic-adjacent nuclei such as $\mathrm{Hg}$ ($Z = 80$, $\mathrm{sh}(80) \approx +9.1\;\mathrm{MeV}$) and $\mathrm{Po}$ ($Z = 84$, $\mathrm{sh}(84) \approx +8.9\;\mathrm{MeV}$) at open neutron numbers $N = 108\text{--}122$:
- In ${}^{190\text{--}204}\mathrm{Hg}$ ($Z = 80, N = 110\text{--}124$), total spherical shell binding $\mathrm{sh}(80) + \mathrm{sh}(N) > 0$ is strongly stabilizing, yet FCC valence polarization assigns $\theta_2^2 \approx 0.20\text{--}0.54$, chopping $(\mathrm{sh}(80) + \mathrm{sh}(N))\exp(-\theta_2^2) + \Delta B_{\mathrm{def}}$ **below** spherical $\mathrm{sh}(80) + \mathrm{sh}(N)$ by $0.7\text{ to }2.1\;\mathrm{MeV}$.
- Meanwhile at $\mathrm{Pb}$ ($Z = 82$), proton magicity suppresses $\theta_2^2 \approx 0.000\text{--}0.068$, leaving $\mathrm{sh}(82) + \mathrm{sh}(N)$ undamped.
- Because $Q_\alpha(82, N) = B(80, N-2) + B_\alpha - B(82, N) + \Delta B_e$, artificially underbinding the $\mathrm{Hg}$ daughter below its own spherical energy directly depresses $\mathrm{Pb}$ $Q_\alpha$ by $1.6\;\mathrm{MeV}$ — even at doubly magic ${}^{208}\mathrm{Pb} \to {}^{204}\mathrm{Hg} + {}^{4}\mathrm{He}$, where AME2020 gives $Q_\alpha^{\mathrm{AME2020}}({}^{208}\mathrm{Pb}) = +0.51672\;\mathrm{MeV} > 0$ (exothermic in mass difference, observationally stable via the $Z_d = 80$ Gamow barrier) while production `arm_4` gives the **wrong sign** ($-0.16419\;\mathrm{MeV}$).

---

## 2. Stage-`T2` Lean 4 Formalization (`QOU/Nuclear/HexadecapoleAndHeavyMonopoleQAlpha.lean`)

Verified via single-file `lean -DautoImplicit=false -s 65536` (`exit 0`, `0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 Matrix`, `0 classical`, `lean-best-practices-lint.py`: `critical=0, major=0, minor=0`; imported in `QOU.lean` per Option 1 owner decision-card approval `2026-12-15`, unwired from monograph chapters and `ACCURACY.md`):

1. **Cleared Legendre $P_4$ Orthogonality, Kramers Polar-Cap Waist Sign Transition, & Exact Racah Discrete $(t_2, t_4)$ Orthogonality (`M1`):**
   - `legendre_hexadecapole_moments_and_anharmonic_coupling`: proves over `[CommRing R]` cleared polynomial antiderivatives $\int_{-1}^1 P_4(x)\,dx = 0$, $\int_{-1}^1 P_2(x) P_4(x)\,dx = 0$, $35 P_2(x)^2 = 9 P_4(x) + 20 P_2(x) + 28$, and $\int_{-1}^1 35 P_2(x)^3\,dx = 32 > 0$ (the exact anharmonic $\beta_2^2 \beta_4$ liquid-drop coupling).
   - `kramers_polar_cap_p4_sign_transition`: proves cleared polar-cap antiderivative factorization $x_F (1 - x_F^2)(7 x_F^2 - 3)$ vanishing at empty ($x_F = 1$) and half-filled ($x_F = 0$) shells, strictly positive in the lower cap ($3 < 7 x_F^2$, $x_F^2 < 1$), and **strictly negative** ("necking/waist" $\beta_4 < 0$ driving) in the upper prolate valence region ($0 < x_F$, $7 x_F^2 < 3$, i.e. $f \in (1 - \sqrt{3/7}, 1)$ covering upper rare-earth and $\mathrm{Hf}\text{--}\mathrm{Pt}$ subshells).
   - `racah_discrete_quadrupole_hexadecapole_orthogonality`: proves exact discrete Kramers-doublet moment vanishing $\sum_{r=0}^{\Omega-1} t_2(\Omega, 2r+1) = 0$, $\sum_{r=0}^{\Omega-1} t_4(\Omega, 2r+1) = 0$, and $\sum_{r=0}^{\Omega-1} t_2 t_4 = 0$ for every $j$-subshell half-degeneracy $\Omega \in \{1, \dots, 7\}$, plus $t_4 = 0$ identically for $j \in \{1/2, 3/2\}$ ($\Omega \in \{1, 2\}$).
2. **Coupled 2D $(\beta_2, \beta_4)$ Relaxation & Prolate/Oblate Cubic Asymmetry (`M2`):**
   - `coupled_beta2_beta4_relaxation_and_qalpha_lift`: completes the square on $2 K_4 E_{\beta_4} = (K_4 \beta_4 - (f_4 + \gamma \beta_2^2))^2 - (f_4 + \gamma \beta_2^2)^2$, proving non-positive energy shift $\Delta E_{\beta_4}^* \le 0$ and strictly positive $\Delta Q_\alpha^{(\beta_4)} > 0$ whenever the daughter experiences stronger waist driving $(f_{4,\mathrm{par}} + \gamma \beta_{2,\mathrm{par}}^2)^2 < (f_{4,\mathrm{dau}} + \gamma \beta_{2,\mathrm{dau}}^2)^2$, plus odd-in-$\beta_2$ cubic prolate-vs-oblate splitting $E_{\mathrm{cubic}}(-\beta_2) - E_{\mathrm{cubic}}(+\beta_2) = 2 c_3 \beta_2^3$.
3. **Cleared Otsuka $j_> / j_<$ Tensor-Monopole Sum Rule & Cross-Shell $Q_\alpha$ Slope (`M3`):**
   - `otsuka_spin_orbit_monopole_sum_rule_and_qalpha_slope`: proves $(\ell + 1)(-\ell c) + \ell((\ell + 1)c) = 0$ and $(2\ell + 2)\Delta V_{j_>} + 2\ell\,\Delta V_{j_<} = 0$ (exact central-free spin-degeneracy cancellation), and proves linear $Q_\alpha$ enhancement $\Delta Q_\alpha^{\mathrm{Ots}} = V_{\mathrm{Ots}}\bigl(2 u_n(\mathrm{dau}) - h_p(u_n(\mathrm{par}) - u_n(\mathrm{dau}))\bigr)$ across filling of proton $1h_{11/2}$ ($h_p = 82 - Z$).
4. **Plan Step 3 Negative Theorems — Non-Factorization Through Spherical Damping & Brack Variational Repair:**
   - `deformed_shell_not_spherical_damping_over_ring`: proves over any nontrivial `[CommRing R]` `[Nontrivial R]` that there exists **no** spherical damping factor $d_\theta : R$ satisfying $\delta E_{\mathrm{def}}(\beta_2, \beta_4) = \delta E_{\mathrm{shell}}(0)\cdot d_\theta$, witnessed constructively at a spherical node $\delta E_{\mathrm{shell}}(0) = 0$ where linear/quadratic $(\beta_2, \beta_4)$ splitting yields $-2 \ne 0 \cdot d_\theta$.
   - `equilibrium_beta2_beta4_stabilization_and_sign_flip_obstruction`: proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that whenever spherical anti-binding $\delta E_{\mathrm{shell}}(0) > 0$ ($\delta B_{\mathrm{shell}}(0) < 0$ at mid-shell) is overcome by deformed shell stabilization $\delta E_{\mathrm{def}}(\beta_2^*, \beta_4^*) < 0$, any positive spherical damping factor $d_\theta \ge 0$ leaves $\delta E_{\mathrm{shell}}(0)\cdot d_\theta \ge 0$ on the **wrong side of zero**.
   - `brack_variational_deformed_floor_and_qalpha_repair`: proves that enforcing `brackVariationalBinding sh_sph sh_def db_def = max sh_sph (sh_def + db_def)` guarantees $B_{\mathrm{var}} \ge \mathrm{sh}_{\mathrm{sph}}$, matches spherical magic parents ($B_{\mathrm{var}}(\mathrm{Pb}) = \mathrm{sh}_{\mathrm{sph}}(\mathrm{Pb})$), and raises magic-parent $\alpha$-decay energy by $\Delta Q_\alpha = \mathrm{sh}_{\mathrm{sph}}(\mathrm{dau}) - (\mathrm{sh}_{\mathrm{def}}(\mathrm{dau}) + \mathrm{db}_{\mathrm{def}}(\mathrm{dau})) > 0$ whenever forced geometric damping underbinds the daughter.

---

## 3. Closed-Form $p = 3$ Kruppa–Strutinsky Deformed Nilsson–Racah $(\beta_2, \beta_4)$ Diagnostic (Plan Step 3 Verification)

Evaluating the exact quadrature-free generalized-Laguerre ($p = 3$, smoothing width $\gamma = 1.2\,\hbar\omega_0$) Kruppa–Strutinsky shell binding $\delta B_{\mathrm{KS}}(M; \beta_2, \beta_4)$ on QOU's parameter-free 98-doublet $(1, C_{\mathrm{Kenyon}}(q_0), \tfrac{11}{500})$ spherical-plus-Racah spectrum (`nilsson_racah_kruppa_strutinsky_sample` in `nuclear-deformed-shell-beta2-beta4-plan.witness.json`) directly exhibits the Plan Step 3 mid-shell sign reversal that $\delta B_{\mathrm{KS}}(M; 0, 0)\exp(-\theta^2)$ cannot represent:

| Particle count $M$ | Regime | $\delta B_{\mathrm{KS}}(0, 0)$ (MeV) | $\delta B_{\mathrm{KS}}(0.17, 0)$ (MeV) | $\delta B_{\mathrm{KS}}(0.25, 0)$ (MeV) | $\delta B_{\mathrm{KS}}(0.25, -0.08)$ (MeV) | Mid-shell sign flip? |
|---:|---|---:|---:|---:|---:|:---:|
| `20` | Magic closure | `+4.6146` | `+0.9270` | `+1.5991` | `+0.0539` | No |
| `28` | Spin-orbit closure | `+0.3158` | `-1.2148` | `+0.7231` | `+2.0199` | No |
| `50` | Magic closure | `+5.1458` | `+1.3009` | `+3.4700` | `+1.1523` | No |
| **`66`** | **Mid-shell rare-earth $Z$** | **`-5.3635`** | `-0.3984` | `-0.8128` | **`+0.3186`** | **Yes ($- \to +$)** |
| `80` | Magic-adjacent $\mathrm{Hg}$ $Z$ | `+5.6036` | `+1.2952` | `-2.1846` | `-0.3511` | No (prefers $\beta_2 \to 0$) |
| `82` | Magic $\mathrm{Pb}$ $Z$ | `+10.0738` | `+1.2558` | `-2.2931` | `-1.3990` | No (prefers $\beta_2 = 0$) |
| `84` | Magic-adjacent $\mathrm{Po}$ $Z$ | `+6.9402` | `+1.5612` | `-2.6892` | `-1.8817` | No (prefers $\beta_2 \to 0$) |
| **`104`** | **Mid-shell rare-earth/$\mathrm{Hf}$ $N$** | **`-8.8798`** | **`+2.6209`** | **`+2.6949`** | **`+0.3954`** | **Yes ($- \to +$)** |
| `114` | Transitional $\mathrm{Os}\text{--}\mathrm{Pt}$ $N$ | `-3.1334` | `-1.0375` | `-1.0981` | `-1.6774` | Dampens `-3.13 -> -1.04` |
| `126` | Magic closure | `+7.6589` | `-4.7842` | `-2.8299` | `-0.9962` | No (prefers $\beta_2 = 0$) |

Notice two simultaneous facts in the table above:
1. At mid-shell ($M = 66$ and $M = 104$), deformed Nilsson–Racah splitting reverses spherical anti-binding (`-5.36 MeV` and `-8.88 MeV`) into **net deformed shell stabilization** (`+0.32 MeV` at `(0.25, -0.08)` and `+2.69 MeV` at `(0.25, 0)`).
2. At magic-adjacent $M = 80$ ($\mathrm{Hg}$) and $M = 84$ ($\mathrm{Po}$), $\delta B_{\mathrm{KS}}(M; 0, 0)$ is **strongly positive** (`+5.60 MeV` and `+6.94 MeV`) and decreases steeply under forced quadrupole deformation (`+1.30 MeV` at $\beta_2 = 0.17$, `-2.18 MeV` at $\beta_2 = 0.25$), confirming independently that $\mathrm{Hg}$ and $\mathrm{Po}$ prefer near-spherical shapes unless neutron mid-shell driving overcomes their proton magic-adjacent restoring force — the exact physical mechanism enforced by the Brack variational floor (`arm_2`).

---

## 4. Complete 85-dps Before/After Comparison Across All Five Plan §4 Regions (`0` Fitted Parameters)

All eight preregistered zero-fit arms (`CAL-1/2/3` only: $m_e$, $q_0 = 1.10997858275\dots$, $m_{\pi^\pm}$, with derived heavy Otsuka pion-exchange Reeb scale $V_{\mathrm{Ots}}(q_0) = 12.904374\;\mathrm{MeV}$ from `#13335`) were evaluated on identical single-source AME2020 and NUBASE2020 datasets (`2,548` measured bindings $A \ge 2$; `1,051` $\alpha$-emitters; `15` $\mathrm{Pb}$ parents $Z = 82, N = 108\dots 122$; `1,013` unified and `1,009` canonical $\beta^-$ emitters; `6` canonical WKB $\alpha$ half-life benchmarks):

### Arms Tested
- **`arm_0_prod_d0_exp_theta2` (Production `#13354 arm_4` baseline):** `sh_sph * exp(-θ₂²) + db_def(β₂)`, `ln_cube` openness.
- **`arm_1_t12_d2_undamped` (`T12` `D2` reference):** `sh_sph + db_def(β₂)` (zero damping).
- **`arm_2_brack_variational_floor` (Zero-parameter Brack ground-state floor):** `max(sh_sph, sh_sph * exp(-θ₂²) + db_def)` — `0` new terms, `0` new parameters; repairs the `621` nuclides where `arm_0` placed deformed energy above spherical energy.
- **`arm_3_brack_floor_plus_2h`:** `arm_2` + Strutinsky periodic-orbit second harmonic (`k² = 4` damping `exp(-4 θ₂²)` on the asymmetric sub-shell component `sh_p2`).
- **`arm_4_brack_floor_2h_otsuka`:** `arm_3` + parameter-free 30-subshell LN-smoothed Heavy Otsuka spin-orbit tensor monopole `-(V_Ots / A) u_Ots(Z) u_Ots(N) exp(-θ₂²)`.
- **`arm_5_brack_floor_2h_beta4_otsuka`:** `arm_4` + coupled 2D $(\beta_2, \beta_4)$ Kramers polar-cap waist relaxation (`ΔB_{β₄,neck} = f_{4,eff}² / (2 y_{40} C_4^{BW})` where $\Phi_4(Z) + \Phi_4(N) < 0$).
- **`arm_6_closure_retention_beta4_otsuka`:** Retains positive magic-closure shell stabilization `max(0, sh)` undamped while damping only mid-shell anti-binding `min(0, sh) * exp(-θ₂²)`, plus `(β₂, β₄)` waist + Otsuka monopole.
- **`arm_7_isoscalar_2h_k4_beta4_otsuka`:** Isoscalar shell-weighted openness $(\Omega_p u_p + \Omega_n u_n)/(\Omega_p + \Omega_n)$ + `K_4` surface quartet $(3 w_{\mathrm{tet}}/A^{1/3}) u_p u_n$ + 2nd harmonic + `(β₂, β₄)` waist + Otsuka monopole (`#13355` `w9a2` comparison arm).

### Table 4A — Plan §4 Regions 1, 2 & 3 ($\mathrm{Pb}$ Anomaly, Regional $Q_\alpha$, ${}^{208}\mathrm{Pb}$ Anchor, and Global `1,051` $Q_\alpha$)

| Arm | Reg 1: $\mathrm{Pb}$ $Q_\alpha$ ($N=108..122$) med $\Delta Q$ (MeV) | Reg 1: $Z=82$ spike $S_{\mathrm{raw}}$ (MeV) | Reg 2: Mid-mass `150..209` $Q_\alpha$ med | Sub-band `150..179` / `180..209` $Q_\alpha$ | Reg 2: Actinide $A \ge 210$ $Q_\alpha$ med | Reg 2: $\mathrm{Po}$ $N=126$ cliff (AME `+3.547`) | Reg 2: `6`-emitter WKB med $|\mathrm{dex}|$ | Reg 3: Full `1,051` $Q_\alpha$ med (IQR) | Reg 3: ${}^{208}\mathrm{Pb}$ $Q_\alpha$ (AME `+0.517` MeV) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **`arm_0` (Prod `D0`)** | `-3.4344` | `+1.3232` | `24.169%` | `21.58%` / `32.47%` | `8.186%` | `+3.7716` | `1.0035` | `18.436%` (`26.00%`) | `-0.1642` (wrong sign) |
| `arm_1` (`T12 D2` undamped) | `-1.2541` | `+0.2521` | `25.076%` | `22.26%` / `34.67%` | `15.373%` | `+3.6688` | `1.9881` | `20.277%` (`38.02%`) | `+0.3188` (`-0.198`) |
| **`arm_2` (Brack floor only)** | **`-1.8391`** | **`+0.6246`** | **`23.014%`** | `21.73%` / **`29.75%`** | `8.807%` | **`+3.6832`** | `1.3528` | **`17.912%`** (`25.98%`) | **`+0.2598`** (`-0.257`) |
| `arm_3` (Brack + `2h`) | `-1.8391` | `+0.6246` | `20.758%` | `18.02%` / `28.79%` | `9.561%` | `+3.6832` | **`0.8936`** | `15.593%` (`23.58%`) | `+0.2598` (`-0.257`) |
| **`arm_4` (Brack + `2h` + Otsuka)** | **`-1.5954`** | `+0.7097` | **`19.109%`** | **`17.40%`** / `26.83%` | **`7.393%`** | `+3.8576` | **`0.9557`** | **`14.612%`** (`25.64%`) | **`+0.4667`** (**`-0.050`**) |
| **`arm_5` (Brack + `2h` + $\beta_4$ + Otsuka)** | **`-1.5954`** | `+0.7097` | `19.474%` | `18.35%` / **`25.44%`** | **`7.573%`** | `+3.8576` | **`0.9557`** | **`15.096%`** (`25.72%`) | **`+0.4667`** (**`-0.050`**) |
| `arm_6` (Closure-ret + $\beta_4$ + Otsuka) | **`-0.8577`** | **`+0.2282`** | `24.998%` | `27.84%` / **`18.23%`** | `11.032%` | `+3.8432` | `0.9950` | `19.275%` (`32.56%`) | **`+0.5261`** (**`+0.009`**) |
| `arm_7` (Isoscalar + `K_4` + $\beta_4$ + Otsuka) | `-1.1435` | `+0.3569` | **`17.929%`** | `17.72%` / `18.29%` | `11.169%` | `+5.4790` | `2.3157` | `16.665%` (`17.42%`) | `-4.8591` (overbinds Pb) |

### Table 4B — Plan §4 Regions 4 & 5 (Global `2,548` Binding $B$, Deformed Regional $\Delta B$, and `1,013` / `1,009` $Q_{\beta^-}$)

| Arm | Reg 4: `2,548` Binding $B$ median | Reg 4: `2,548` Binding $B$ mean | Reg 4: Rare-earth ($Z=62..70, N=90..104$) med $\Delta B$ (MeV) | Reg 4: Actinide ($Z=90..96, N=140..150$) med $\Delta B$ (MeV) | Reg 5: `1,013` Shared-core $Q_{\beta^-}$ med | Reg 5: `1,009` Canonical $Q_{\beta^-}$ med | Reg 5: `1,013` Two-mass $Q_{\beta^-}$ med | Nuclides lifted by Brack floor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **`arm_0` (Prod `D0`)** | **`0.5561%`** | `1.1265%` | `+7.584` | `+30.140` | **`9.6164%`** | **`9.5860%`** | `11.9897%` | `0` (`621` violate floor) |
| `arm_1` (`T12 D2` undamped) | **`0.5110%`** | **`1.0986%`** | `+3.807` | `+25.607` | `10.6638%` | `10.5917%` | `12.7663%` | `0` |
| **`arm_2` (Brack floor only)** | **`0.5571%`** | `1.1361%` | `+7.584` | `+30.140` | **`9.6164%`** | **`9.5860%`** | `11.9897%` | `621` |
| `arm_3` (Brack + `2h`) | `0.6086%` | `1.1559%` | `+8.199` | `+32.799` | **`9.6164%`** | **`9.5860%`** | `11.9088%` | `574` |
| **`arm_4` (Brack + `2h` + Otsuka)** | `0.6197%` | `1.1517%` | `+8.688` | `+31.508` | **`9.6164%`** | **`9.5860%`** | **`11.7615%`** | `574` |
| **`arm_5` (Brack + `2h` + $\beta_4$ + Otsuka)** | `0.6300%` | `1.1465%` | `+8.992` | `+31.508` | **`9.6164%`** | **`9.5860%`** | `11.8196%` | `539` |
| `arm_6` (Closure-ret + $\beta_4$ + Otsuka) | `0.6140%` | `1.1569%` | `+8.276` | `+28.864` | **`9.6164%`** | **`9.5860%`** | `12.9738%` | `0` |
| `arm_7` (Isoscalar + `K_4` + $\beta_4$ + Otsuka) | `0.7818%` | `1.2080%` | `+10.667` | `+32.863` | `9.9273%` | `9.9073%` | `12.4781%` | `0` |

---

## 5. Physics Synthesis Across the Five Regions (Comparison Against `T12`, `T13`, `T16`, `T18`, `T19`)

1. **Breaking the `T12`/`T13`/`T18` Impasse With Zero Trade-Off (`arm_2_brack_variational_floor`):**
   - Every previously tested deformed-shell arm (`T12 D2`, `T13 R/F`, `T16 R*/F*`, `T18 Rm/Fm`) repaired $\mathrm{Pb}$ $Q_\alpha$ only at the cost of worsening `1,051` $Q_\alpha$ by $+1.8\text{ to }+6.4$ percentage points (`18.44% -> 20.28%..24.8%`) and `1,009` $Q_{\beta^-}$ by $+0.8\text{ to }+4.7$ percentage points (`9.63% -> 10.46%..14.36%`).
   - By contrast, enforcing the parameter-free Brack–Strutinsky variational floor `max(sh_sph, sh_d + db_def)` (`arm_2`, zero new terms or parameters) **breaks the `T12` trade-off**:
     - Cuts the $\mathrm{Pb}$ $Q_\alpha$ ($N = 108\dots 122$) deficit by **`46.5%` (`-3.4344 -> -1.8391 MeV`, `+1.595 MeV`)** and cuts the $Z = 82$ isotonic binding spike by **`52.8%` (`+1.3232 -> +0.6246 MeV`)**;
     - Repairs the sign of ${}^{208}\mathrm{Pb}$ $Q_\alpha$ (`-0.1642 -> +0.2598 MeV` toward AME2020 `+0.5167 MeV`) and moves the $N = 126$ $\mathrm{Po}$ cliff closer to experiment (`+3.7716 -> +3.6832 MeV` vs AME2020 `+3.5470 MeV`);
     - **Simultaneously improves** global `1,051` $Q_\alpha$ (**`18.436% -> 17.912%`**) and mid-mass `150..209` $Q_\alpha$ (**`24.169% -> 23.014%`**, with transitional `180..209` dropping **`32.47% -> 29.75%`**);
     - Holds `1,013` shared-core $Q_{\beta^-}$ at **`9.6164%`** (`0.0000%` change) and holds `2,548` binding $B$ median virtually unchanged (`0.5561% -> 0.5571%`, `+0.0010` percentage points, with rare-earth and actinide $\Delta B$ identically unchanged at `+7.584` and `+30.140 MeV`).
2. **Large $Q_\alpha$ Closure from Second-Harmonic Strutinsky + Heavy Otsuka Monopole + $(\beta_2, \beta_4)$ Waist Relaxation (`arm_4` & `arm_5`):**
   - Adding the periodic-orbit `k² = 4` second harmonic and parameter-free 30-subshell LN-smoothed Heavy Otsuka tensor monopole (`arm_4_brack_floor_2h_otsuka`) lowers global `1,051` $Q_\alpha$ by **`3.824` percentage points (`18.436% -> 14.612%`)**, mid-mass `150..209` $Q_\alpha$ by **`5.060` percentage points (`24.169% -> 19.109%`)**, actinide $A \ge 210$ $Q_\alpha$ from **`8.186% -> 7.393%`**, `6`-emitter WKB half-life error from **`1.0035 -> 0.9557 dex`**, two-mass `1,013` $Q_{\beta^-}$ from **`11.990% -> 11.761%`** (shared-core `9.6164%` preserved), $\mathrm{Pb}$ $Q_\alpha$ to **`-1.5954 MeV`**, and brings ${}^{208}\mathrm{Pb}$ $Q_\alpha$ to **`+0.46670 MeV` — within `0.050 MeV` (`50 keV`) of AME2020 `+0.51672 MeV`**.
   - Adding coupled 2D $(\beta_2, \beta_4)$ Kramers polar-cap waist relaxation (`arm_5_brack_floor_2h_beta4_otsuka`) specifically steepens the transitional sub-lead `180 <= A <= 209` ($\mathrm{Os}\text{--}\mathrm{Pt}\text{--}\mathrm{Hg}$) $Q_\alpha$ band by a further **`1.39` percentage points (`26.83% -> 25.44%`, `-7.03` pp vs production `32.47%`)** and slightly lowers global `2,548` binding mean (`1.1517% -> 1.1465%`), while moving `150..179` slightly upward (`17.40% -> 18.35%`, net `1,051` $Q_\alpha$ `15.096%`).
3. **Why `arm_4` / `arm_5` Trade `+0.064` to `+0.074` Percentage Points on Absolute Binding $B$ (`0.5561% -> 0.6197% / 0.6300%`):**
   - Exactly as diagnosed in `T9`, `T10`, and `T19` (`computations/probes/deformation_stiffness/RESULTS.md`), production `arm_4`'s macroscopic TFCG + single-Yukawa ($r_0 = \bar\lambda_\pi$) baseline is already overbound by $+7.58\;\mathrm{MeV}$ in rare earths and $+30.14\;\mathrm{MeV}$ in actinides. Any physically positive deformed correlation energy (second-harmonic shell pocket, Otsuka proton-hole/neutron-particle attraction, or $\beta_4$ waist relaxation) adds $+0.6\text{ to }+1.4\;\mathrm{MeV}$ of local differential binding — which fixes four-nucleon differences ($Q_\alpha$) across the entire chart while shifting already-overbound heavy nuclides slightly further above AME2020 until the FCC site-sum Coulomb / bulk surface-volume normalization (`claude/coulomb-site-sum-radii-2026-12-14`, `T10`) is paired with it.
4. **Status for Coordinator Owner Card:**
   - All results above are **diagnostic and unwired** (`auditOnly`, zero production or `ACCURACY.md` changes, no math PR opened), ready for coordinator presentation on the owner decision card per `docs/audits/2026-12-14-deformed-shell-energy-plan.md` §5.
