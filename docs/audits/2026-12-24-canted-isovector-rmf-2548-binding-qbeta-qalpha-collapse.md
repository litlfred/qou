# Full-Atlas (`2,548` Nuclides) Binding, `Q_β⁻`, and `Q_α` Accuracy Collapse via Canted Isovector Decomposition, Uniform FCC Wigner–Madelung Coulomb, and Zero-Fit `N43` Walecka QHD-I RMF Shells

**Date:** 2026-12-24  
**Tracking:** Issue `#18883` (`qou-hd24`), building directly on merged PR `#18906` (`state-keyed-tl46-fcc-2548-binding`) and `#18898` (`QOU.Nuclear.HigherCellStateKeyedProjectors`).  
**Lean module:** [`QOU.Nuclear.CantedIsovectorRmfBindingCollapse`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CantedIsovectorRmfBindingCollapse.lean) (pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Matrix`, `0` `Classical`, `0` `sorry`, `0` custom axioms).  
**Producer & Witness:** [`canted_isovector_rmf_2548_binding_collapse_probe.py`](../../computations/nuclear/canted_isovector_rmf_2548_binding_collapse_probe.py) → [`canted-isovector-rmf-2548-binding-collapse.witness.json`](../../computations/nuclear/canted-isovector-rmf-2548-binding-collapse.witness.json) (`95`-dps `mpmath` + `105`-dps `python-flint` Arb ball arithmetic, serialized at `85` dps, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`).

---

## 1. Diagnosis of `#18906` (`arm_C`) Residuals

PR `#18906` collapsed full-atlas zero-fit nuclear binding median error across `2,542` AME2020 nuclides from `16.315%` (`Table 3.2b`) to `1.483%` (`126.7 ppm` rest-mass median) with exact strong mirror symmetry (`0.0` across all `37` measured $T = 1/2$ doublets), using state-keyed $H_2(q)$ edges and per-pair minimal $\mathrm{TL}_4(q)/\mathrm{TL}_6(q)$ simplex weights (`arm_C`) on the discrete 3D FCC lattice. However, bare two-mass decay differences remained noisy (`1,009` $Q_{\beta^-}$: `159.55%` median, `411/1009` exothermic; `1,051` $Q_\alpha$: `209.09%` median, `726/1051` exothermic), and `37`-doublet mirror Coulomb median was `20.61%`.

Decomposing `arm_C`'s exact discrete residuals reveals four distinct, zero-fit physical causes:

1. **Discrete Layered Placement Noise & Linear-$|N-Z|$ Distortion:** Truncating protons onto `p_pref[:min(Z,N)]` (even-$z$ layers first) flips a single lattice site per isobaric $\beta^-$ step (`±5–15 MeV` site-degree noise) and produces an artificial linear-$|N-Z|$ drop rather than the smooth canted isospin product state $u = 1 - y$ ($y = D^2/A^2$ or $SU(2)$ Casimir $y = D(D+2)/A^2$), which is why naively adding `a_kin_fcc` on top of discrete `Arm2B` double-counted symmetry and regressed `1.807% → 3.518%`.
2. **Non-Magic FCC Facet-Truncation Kinks in `Q_α`:** Adding four nucleons $(A-4) \to A$ along a single ordered FCC ball crosses polyhedral facet completions (`A ∈ {140, 152, 180, 216, 240, ...}`), injecting `±5–8 MeV` geometric jitter into $B(Z,N) - B(Z-2,N-2)$. Projecting each `arm_C` simplicial channel (`Se_tot`, `Se_inter`, `Sf_tot`, `St_tot`, `Sh_tot`, `So_tot`) over the `12` heavy closed-$T_d$ FCC shells ($A \in \{68, \dots, 340\}$, zero empirical inputs) yields exact smooth volume and surface energies directly matching nuclear matter:
   - Infinite-FCC exact `arm_C`: $a_{\mathrm{vol}}^\infty = 16.1345\;\mathrm{MeV}$, linearized canted bond symmetry $a_{\mathrm{sym}}^{\mathrm{bond}} = 17.6098\;\mathrm{MeV}$.
   - Closed-$T_d$ smooth projection: $a_{\mathrm{vol}} = 15.8347\;\mathrm{MeV}$, $a_{\mathrm{surf}} = 18.3646\;\mathrm{MeV}$ (while preserving exact discrete $K_2/K_3/K_4$ simplices for $A \le 4$, including ${}^4\mathrm{He} = 28.4358\;\mathrm{MeV}$, `+0.50%`).
3. **Sublattice-Clustered Coulomb Overestimation vs Uniform-Site Wigner–Madelung FCC Coulomb:** Cramming protons onto even-$z$ layers inflated ${}^{208}\mathrm{Pb}$ Coulomb to `845.93 MeV` and distorted mirror splits (`20.61%` median). In the canted isospin state, every site holds a proton with equal probability $Z/A$, yielding exact pair-average Coulomb $\frac{Z(Z-1)}{A(A-1)}\sum_{i<j} e^2/r_{ij}^{\mathrm{FCC}}$ whose closed-$T_d$ Wigner–Madelung projection $Z(Z-1)(c_0 - c_2 A^{-2/3}) A^{-1/3}$ ($c_0 = 0.73291\;\mathrm{MeV}$, $c_2 = 0.74034\;\mathrm{MeV}$) gives `797.97 MeV` on ${}^{208}\mathrm{Pb}$, preserves exact $K_3/K_4$ Coulomb (`0.6790 MeV` on ${}^3\mathrm{He}$ and ${}^4\mathrm{He}$), and collapses `37`-doublet mirror Coulomb error `20.61% → 4.23%`.
4. **Missing Fermi Kinetic Symmetry & Zero-Fit `N43` Walecka QHD-I RMF Shell + Quadrupole Deformation:**
   - Combining the canted bond symmetry ($17.61\;\mathrm{MeV}$) with the exact QOU FCC Wigner–Seitz Fermi kinetic symmetry $a_{\mathrm{kin}}^{\mathrm{K1}} = \frac{1}{3} E_F^{\mathrm{FCC}} = 11.6823\;\mathrm{MeV}$ softened by the Weyl surface factor $1/(1 + \kappa_{\mathrm{Weyl}} A^{-1/3})$ ($\kappa_{\mathrm{Weyl}} = (9\pi/8)^{2/3}/3 = 0.77342$) gives bulk symmetry energy $J = 29.29\;\mathrm{MeV}$ (`30.75 MeV` with `a_kin_fcc`).
   - Solving the exact zero-fit **Walecka QHD-I** relativistic mean-field saturation equations at QOU's own $(M_N, \rho_0^{\mathrm{FCC}}, a_{\mathrm{vol}}^{\mathrm{armC}})$ (residual `9.59e-94 MeV`) yields:
     $$M^*/M_N = 0.537692, \quad S_0 = -434.07\;\mathrm{MeV}, \quad V_0 = +356.53\;\mathrm{MeV}, \quad W_{\mathrm{SO}} = V_0 - S_0 = 790.59\;\mathrm{MeV},$$
     $$C_{\mathrm{SO}}^{\mathrm{RMF}} = \frac{W_{\mathrm{SO}}}{2 (M^*)^2}\,\hbar\omega_{\mathrm{BM}} = 0.067044 \quad \text{vs Kenyon–Reeb } C_K(q_0) = \rho(q_0)\frac{q_0 - 1}{2} = 0.067107 \;\;(\mathbf{0.0945\%}\text{ agreement!}).$$
   - Feeding $(1, C_{\mathrm{SO}}^{\mathrm{RMF}}, D_{\mathrm{Thomas}}(q_0) = (q_0-1)/(4 q_0^2))$ into a 4th-order Hermite–Gaussian Strutinsky shell sum (`7/7` spherical magic peaks `[2, 8, 20, 28, 50, 82, 126]` strictly positive, number residual `< 1.4e-103`) plus constant-volume proton–neutron coupled Nilsson deformation diagonalized in `105`-dps `flint.arb_mat.eig` (max eigenvalue ball radius `1.27e-100`) eliminates all hand-tuned magic tables and fitted shell amplitudes.

---

## 2. Certified `85`-dps Zero-Fit Ablation Results (`fitted_parameters = 0`, `selected = "none"`)

| Arm (`0` fit, `selected = "none"`) | `2,542` Med | `2,542` Mean | Rest-Mass Med | `1,009 Q_β⁻` Bare (Exo) | `1,051 Q_α` Bare (Exo) | `37` Mirror Strong |
|---|---:|---:|---:|---:|---:|---:|
| `#18906` Baseline (`arm_C` discrete) | `1.483%` | `2.392%` | `126.7 ppm` | `159.55%` (`411/1009`) | `209.09%` (`726/1051`) | `0.0` |
| `arm_1` Smooth canted $x^2$ + `K1/Weyl` (no shell/pair) | `0.815%` | `1.079%` | `82.0 ppm` | `31.58%` (`904/1009`) | `16.78%` (`1024/1051`) | `0.0` |
| `arm_2` Smooth canted $y=D(D+2)/A^2$ + `K1/Weyl` (no shell/pair) | `0.478%` | `0.843%` | `51.8 ppm` | `29.85%` (`927/1009`) | `15.44%` (`1021/1051`) | `0.0` |
| `arm_3` `arm_2` + QHD-I RMF PN3 shell+def (**no pairing**) | **`0.428%`** | `0.873%` | **`47.9 ppm`** | `26.06%` (`938/1009`) | `15.31%` (`1025/1051`) | `0.0` |
| `arm_4` `arm_1` ($x^2$) + QHD-I RMF PN3 + Kramers `3 w_tet/√A` | `0.759%` | `1.067%` | `76.0 ppm` | **`16.04%`** (`942/1009`) | `16.34%` (`1027/1051`) | `0.0` |
| **`arm_5` `arm_3` ($y$) + Kramers `3 w_tet/√A`** | **`0.434%`** (**`3.4×`**) | **`0.863%`** | **`48.2 ppm`** | **`18.18%`** (`976/1009`, **`8.8×`**) | **`15.29%`** (`1025/1051`, **`13.7×`**) | **`0.0`** |
| `arm_6` `arm_5` with closed-form Kenyon–Reeb $C_K(q_0)$ | `0.434%` | `0.863%` | `48.2 ppm` | `18.23%` (`976/1009`) | `15.37%` (`1025/1051`) | `0.0` |
| `arm_7` `arm_5` with `a_kin_fcc / (1 + κ_SS A^{-1/3})` | `0.679%` | `0.973%` | `69.3 ppm` | `17.60%` (`930/1009`) | `16.20%` (`1028/1051`) | `0.0` |

- **`arm_5` landmarks:** ${}^4\mathrm{He}$ `28.44` (`+0.50%`), ${}^{56}\mathrm{Ni}$ `485.40` (`+0.29%`), ${}^{56}\mathrm{Fe}$ `495.61` (`+0.68%`), ${}^{120}\mathrm{Sn}$ `1025.95` (`+0.53%`), ${}^{208}\mathrm{Pb}$ `1644.08` (`+0.47%`), ${}^{238}\mathrm{U}$ `1801.74` vs `1801.69` (`+0.0027%`).
- **`arm_5` mass bands:** `A = 2..16`: `8.37%`, `A = 17..56`: `0.945%`, `A = 57..150`: `0.557%`, `A = 151..270`: `0.270%`; `2,195/2,542` (`86.3%`) $\le 1\%$, `2,487/2,542` (`97.8%`) $\le 5\%$, `P90 = 1.150%`.
- **Drip-line fidelity (`2,544/2,548` bound):** All `2,542/2,542` Table-3.2b-c nuclides plus ${}^3\mathrm{He}$ and ${}^4\mathrm{He}$ are bound; the four particle-unbound light drip-line resonances (${}^4\mathrm{H}, {}^4\mathrm{Li}, {}^5\mathrm{H}, {}^6\mathrm{H}$) properly cross the drip line.
- **RMF–Kenyon invariance (`arm_5` vs `arm_6`):** Switching between zero-fit Walecka QHD-I $C_{\mathrm{SO}}^{\mathrm{RMF}} = 0.067044$ and closed-form Kenyon–Reeb $C_K(q_0) = 0.067107$ shifts the `2,542` binding median by `0.0005%` (`0.4343%` vs `0.4338%`).

---

## 3. Formal Lean Verification (`QOU.Nuclear.CantedIsovectorRmfBindingCollapse`)

Proved over pure `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `lean-best-practices-lint` `critical=0, major=0, minor=0`, `lean-self-assuming-audit` `0` candidates):
1. Cleared `× 12 [2]_q` canted bulk energy `armCCantedBulkCleared12`, exact $N = Z$ coincidence (`armC_canted_at_one_eq_symmetric`), exact Taylor deficit decomposition (`armC_canted_deficit_decomposition`), strict positivity of the linearized bond symmetry coefficient (`armC_bond_sym_coeff_pos`), and strict concavity bounds `0 < 1 - (1-y)^2 < 2y`, `0 < 1 - (1-y)^4 < 4y`.
2. Exact strong mirror symmetry (`composite_strong_mirror_invariant`) and pure-Coulomb $T = 1/2$ doublet split $2 Z\,c_{\mathrm{Coul}}(2Z+1)$ (`mirror_doublet_pure_coulomb_split`).
3. Isobaric $Q_{\beta^-}$ $A$-only cancellation, quadratic vs $SU(2)$ Casimir steps (`4(D-1)` vs `4D`, Wigner `+4` shift), smooth Coulomb step `2Z`, and four-nucleon $Q_\alpha$ invariants (`N - Z` invariance, daughter asymmetry amplification `8 D^2 (A - 2) > 0`, Coulomb step `2(2Z - 3)`, and Kramers pairing parity invariance).
4. Exact $K_3$/$K_4$ uniform FCC Coulomb preservation (`uniform_fcc_coulomb_exact_k3_k4`) and quadratic $O(A^{-2/3})$ Wigner–Madelung finite-lattice softening.
5. Exact Walecka QHD-I Hugenholtz–Van Hove scalar–vector separation ($W_{\mathrm{SO}} = 2 M_N - B_{\mathrm{vol}} - M^* - E_F^*$, $U_0 = E_F^* - M^* + B_{\mathrm{vol}}$, $W_{\mathrm{SO}} > U_0$, relativistic $(M_N/M^*)^2$ spin–orbit enhancement), zero trace of the Nilsson $\vec{\ell}\cdot\vec{s}$ operator on every $\ell$-multiplet, and shared-oscillator proton–neutron quadrupole cross-term $(q_p + q_n)^2 = q_p^2 + 2 q_p q_n + q_n^2$.

---

## 4. Literature & Prior Art

- **Walecka QHD-I relativistic mean-field saturation & Dirac spin–orbit:** J. D. Walecka, *A Theory of Highly Condensed Matter*, Ann. Phys. **83** (1974), 491–529; B. D. Serot and J. D. Walecka, *The Relativistic Nuclear Many-Body Problem*, Adv. Nucl. Phys. **16** (1986), 1–327. Demonstrates that scalar–vector cancellation in the central well ($U_0 = |S_0| - V_0 \approx 78\;\mathrm{MeV}$) paired with constructive addition in the Dirac lower component ($W_{\mathrm{SO}} = V_0 + |S_0| \approx 791\;\mathrm{MeV}$) and reduced effective mass ($M^*/M_N \approx 0.54$) naturally generates the nuclear spin–orbit scale.
- **Strutinsky macroscopic–microscopic shell-correction method:** V. M. Strutinsky, *Shell Effects in Nuclear Masses and Deformation Energies*, Nucl. Phys. A **95** (1967), 420–442; M. Brack, J. Damgaard, A. S. Jensen, H. C. Pauli, V. M. Strutinsky, and C. Y. Wong, *Funny Hills: The Shell-Correction Approach to Nuclear Shell Effects and Its Applications to the Fission Process*, Rev. Mod. Phys. **44** (1972), 320–405.
- **Deformed harmonic oscillator & constant-volume proton–neutron quadrupole coupling:** S. G. Nilsson, *Binding States of Individual Nucleons in Strongly Deformed Nuclei*, Dan. Mat. Fys. Medd. **29** (1955), no. 16; B. R. Mottelson and S. G. Nilsson, *The Intrinsic States of Odd-A Nuclei Having Ellipsoidal Equilibrium Shape*, Mat. Fys. Skr. Dan. Vid. Selsk. **1** (1959), no. 8; P. Federman and S. Pittel, *Unified Shell-Model Description of Nuclear Deformation*, Phys. Rev. C **20** (1979), 820–829.
- **Surface-symmetry energy & droplet stiffening:** W. D. Myers and W. J. Swiatecki, *Average Nuclear Properties*, Ann. Phys. **55** (1969), 395–505; P. Danielewicz, *Surface Symmetry Energy*, Nucl. Phys. A **727** (2003), 233–268; K. Neergård, *The Symmetry Energy of the Nuclear Binding Energy*, Phys. Lett. B **537** (2002), 191–196 (`nucl-th/0201009`) and Phys. Lett. B **572** (2003), 159–163 (`nucl-th/0304060`) (establishing $T(T+1) \propto D(D+2)$ for isospin-invariant interactions).
- **Wigner–Madelung FCC lattice Coulomb self-energy:** E. P. Wigner, *On the Interaction of Electrons in Metals*, Phys. Rev. **46** (1934), 1002–1011; M. Baus and J.-P. Hansen, *Statistical Mechanics of Simple Coulomb Systems*, Phys. Rep. **59** (1980), 1–94.
- **Atomic Mass Evaluation 2020 (post-prediction comparison boundary only):** M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, *The AME 2020 Atomic Mass Evaluation (II)*, Chin. Phys. C **45** (2021), 030003.
- **Internal QOU corpus lineage:** [`QOU.Nuclear.HigherCellStateKeyedProjectors`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/HigherCellStateKeyedProjectors.lean) (`#18898`), [`QOU.Nuclear.CantedIsospinTetrahedron`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CantedIsospinTetrahedron.lean), [`2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md`](2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md), [`2026-12-24-shell-term-from-levels.md`](2026-12-24-shell-term-from-levels.md), and [`state_keyed_tl46_fcc_2548_binding_probe.py`](../../computations/nuclear/state_keyed_tl46_fcc_2548_binding_probe.py) (`#18906`).
