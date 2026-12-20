# Tier-2 Standard Model Wall 4 Audit — Light-Quark Cottingham Charge-Square Asymmetry (`4-B`) and `H_3(R, q)` Jucys–Murphy Heavy-Meson Spin-Hyperfine Spectrum (`4-C`)

**Tracking Issue:** `#15331`  
**Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CottinghamChargeSqAndJucysMurphyHyperfine.lean`  
**85-dps Probe & Witness:** `computations/eightfold_way/sm_wall4_cottingham_jm_hyperfine_probe.py` -> `computations/eightfold_way/sm-wall4-cottingham-jm-hyperfine.witness.json`  
**Calibration & Anti-Fit Scope:** $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ only (`fitted_parameters = 0`, `selected = "none"`).

---

## 1. Executive Summary & Measured Claims

Standard Model Wall 4 asks how far pure Stage-`T2` commutative-ring algebra (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, zero division rings, zero continuum analytic imports, zero empirical fits) closes two hadron/quark mass-extraction sub-walls across locally varying spacetime patches $q(x) > 1$ (where $q_0 \approx 1.10997858046$ is solely our local solar/galactic ambient patch benchmark pinned by $\mathrm{Cal}_q$):

1. **Sub-Wall `4-B` (Three-Quark Charge-Square Polarization & Cottingham vs Chiral Strong-Isospin Sign Separation):**
   - **Exact 3-Body Polarization (`three_body_charge_polarization_identity`, `proton_neutron_charge_sq_one_body_and_two_body_asymmetry`):** Using cleared integer quark charges $3 Q_u = +2$ and $3 Q_d = -1$, we separate the cleared-$9$ one-body quark self-energy charge-square sum $S_1 = \sum_{i=1}^3 (3 Q_i)^2$ from the cleared-$9$ two-body pairwise Coulomb product sum $S_2 = \sum_{1 \le i < j \le 3} (3 Q_i)(3 Q_j)$, proving $( \sum_i 3 Q_i )^2 = S_1 + 2 S_2$:
     - Proton word `uud` $(+2, +2, -1)$: $S_1(p) = 4 + 4 + 1 = 9$, $S_2(p) = 4 - 2 - 2 = 0$, $(3 Q_p)^2 = 9 = 9 + 2(0)$.
     - Neutron word `udd` $(+2, -1, -1)$: $S_1(n) = 4 + 1 + 1 = 6$, $S_2(n) = -2 - 2 + 1 = -3$, $(3 Q_n)^2 = 0 = 6 + 2(-3)$.
   - **Unconditional Electromagnetic Sign (`cottingham_em_shift_strictly_negative_on_neutron_minus_proton`):** Both the one-body Cottingham self-energy difference $\Delta_{\text{1-body}}(n - p) = (6 - 9)/9 = -1/3 < 0$ and the two-body pairwise electrostatic difference $\Delta_{\text{2-body}}(n - p) = (-3 - 0)/9 = -1/3 < 0$ are strictly negative. For any non-negative kernels $k_1, k_2 \ge 0$ with $k_1 + k_2 > 0$, $9\,\Delta E_{\mathrm{EM}}(n - p) = -3(k_1 + k_2) < 0$ — electromagnetic effects unconditionally make the proton heavier than the neutron.
   - **Chiral Sign Opposition & Cottingham–Kaplan–Manohar Bridge (`cottingham_strong_isospin_sign_opposition_and_chiral_crossing`, `cleared_cottingham_kaplan_manohar_ratio_bridge`):** On every spacetime patch with $q(x) > 1$ ($q \cdot q^{-1} = 1$), $q(x) - q(x)^{-1} > 0$, driving $(m_d - m_u)_{\mathrm{strong}} > 0$ opposite in sign to $\Delta E_{\mathrm{EM}}(n - p) < 0$. Observing $\Delta m_{np} = (m_n - m_p)_{\mathrm{strong}} + \Delta E_{\mathrm{EM}} > 0$ alongside $\Delta E_{\mathrm{EM}} < 0$ algebraically forces $(m_n - m_p)_{\mathrm{strong}} = \Delta m_{np} + |\Delta E_{\mathrm{EM}}| > \max(\Delta m_{np}, |\Delta E_{\mathrm{EM}}|) > 0$, and couples linearly into the cleared Kaplan–Manohar ellipse via $4 Q_{\mathrm{KM}}^2 (m_d - m_u) = (S^2 - 1)(m_u + m_d)$ ($S = 2 m_s / (m_u + m_d)$) and $(4 Q_{\mathrm{KM}}^2 + S^2 - 1) m_u = (4 Q_{\mathrm{KM}}^2 - S^2 + 1) m_d$ (`85`-dps residual `0.0`).
   - **Diagnostic Zero-Fit Benchmark at $q_0$ (`selected = "none"`):** Evaluating the unselected two-channel abelian Plancherel pion benchmark $\Delta E_{\mathrm{EM}}^{\text{diag}}(n - p) = -\frac{2}{3}\alpha_{\mathrm{EM}}(q_0) m_{\pi^\pm}$ at our local ambient patch benchmark $q_0$ gives $-0.680052218\text{ MeV}$ (compared with Gasser–Leutwyler $-0.76 \pm 0.30\text{ MeV}$ and Borsanyi et al. BMW 2015 $-1.00 \pm 0.16\text{ MeV}$), implying $(m_n - m_p)_{\mathrm{strong}}^{\text{diag}} = +1.973384728\text{ MeV}$ against CODATA 2022 $\Delta m_{np} = +1.29333251(38)\text{ MeV}$ and PDG 2024 $(m_d - m_u)(2\text{ GeV}) = +2.54\text{ MeV}$. Because neither the Cottingham dispersive loop integral nor the nucleon scalar isospin factor $Z_N = (m_n - m_p)_{\mathrm{strong}}/(m_d - m_u)$ is yet derived from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$, `CottinghamIntraNucleonScale4BPremise` remains at `0` instances (`selected = "none"`).

2. **Sub-Wall `4-C` (Commuting `H_3(R, q)` Jucys–Murphy Elements `[J_2, J_3] = 0` & Heavy-Meson Spin-Hyperfine Spectrum):**
   - **Universal Monoid Braid Commutativity (`braid_jucys_murphy_commute`):** Over **any** `[Monoid M]` satisfying the 3-strand Artin braid relation $T_1 T_2 T_1 = T_2 T_1 T_2$, the multiplicative Jucys–Murphy elements $J_2 = T_1^2$ and $J_3 = T_2 T_1^2 T_2$ satisfy $J_2 J_3 = J_3 J_2$ purely from associativity and the braid relation — prior to imposing any quadratic skein relation.
   - **6-Basis Iwahori–Hecke Algebra & Full Centrality (`H3Elem.mul_assoc_and_unital`, `H3Elem.hecke_quadratic_skein_and_braid_relations`, `H3Elem.jucys_murphy_undeformed_limits_and_commute`, `H3Elem.jucys_murphy_sum_and_product_central`):** In the explicit 6-basis algebra $H_3(R, q)$ ($(T_i - q)(T_i + q^{-1}) = 0$), $J_2 = 1 + (q - q^{-1}) T_1$ and $J_3 = 1 + (q - q^{-1})(T_2 + T_{121})$ (whose $\mathcal{O}(q - q^{-1})$ coefficients recover the undeformed $\mathbb{Z}[S_3]$ additive Jucys–Murphy transpositions $X_2 = (12)$ and $X_3 = (23) + (13)$), $[J_2, J_3] = 0$, and both $J_2 + J_3$ and $J_2 J_3$ commute with all 6 basis elements of $H_3(R, q)$.
   - **Denominator-Free Young-Content Eigenvalues (`h3_irreps_are_unital_algebra_homomorphisms`, `jucys_murphy_young_content_spectrum_all_irreps`):** Using explicit unital `[CommRing R]` homomorphisms onto all three $H_3(R, q)$ irreps — including the denominator-free Kazhdan–Lusztig $W$-graph representation $T_1 \mapsto \begin{psmallmatrix} q & 0 \\ 1 & -q^{-1} \end{psmallmatrix}$, $T_2 \mapsto \begin{psmallmatrix} -q^{-1} & 1 \\ 0 & q \end{psmallmatrix}$ on $R \times R$ for $\lambda = (2, 1)$ — both $J_2$ and $J_3$ act lower-triangularly on $(2, 1)$, yielding exact eigenvalues over `[CommRing R]`:
     - $\lambda = (3)$ (`1D` symmetric): $(J_2, J_3) = (q^2, q^4)$, $J_2 + J_3 = q^2 + q^4$, $J_2 J_3 = q^6$;
     - $\lambda = (2, 1)$ (`2D` mixed-symmetry hook): simultaneous eigenvectors $v_+ = (q + q^{-1}, 1) \mapsto (q^2, q^{-2})$ and $v_- = (0, 1) \mapsto (q^{-2}, q^2)$, with $J_2 + J_3 = (q^2 + q^{-2}) I_2$ and $J_2 J_3 = I_2$;
     - $\lambda = (1, 1, 1)$ (`1D` alternating): $(J_2, J_3) = (q^{-2}, q^{-4})$, $J_2 + J_3 = q^{-2} + q^{-4}$, $J_2 J_3 = q^{-6}$.
   - **Vector vs Pseudoscalar Ordering & Wavefunction-at-the-Origin Obstruction (`heavy_meson_hyperfine_gap_ordering_and_cross_ratio`):** Across all 5 tested patches $q(x) \in \{21/20, 27/25, q_0, 8/7, 6/5\}$, the vector-minus-pseudoscalar $J_2$ gap $q^2 - q^{-2} > 0$ (`0.420398700` at $q_0$) and central $J_2 + J_3$ hierarchy $q^{-2} + q^{-4} < q^2 + q^{-2} < q^2 + q^4$ (`1.47043557 < 2.04370621 < 2.75000570` at $q_0$) hold strictly. In cleared De Rújula–Georgi–Glashow cross-ratios (`rel residual = 1.019e-96`), $(q^2 - q^{-2})$ cancels identically; comparing PDG 2024 $\Delta M(J/\psi - \eta_c) = 112.800\text{ MeV}$, $\Delta M(D^{*0} - D^0) = 142.01\text{ MeV}$, and $\Delta M(\Upsilon(1S) - \eta_b(1S)) = 61.70\text{ MeV}$ reveals an observed charmonium-to-bottomonium ratio $112.800 / 61.70 = 1.828201$ versus the constant-wavefunction inverse-mass-squared ratio $(m_b / m_c)^2 = (4.183 / 1.2730)^2 = 10.797393$, proving that $|\psi_{b\bar{b}}(0)|^2 / |\psi_{c\bar{c}}(0)|^2 \approx 5.906021 \neq 1$. Consequently, `HeavyMesonJucysMurphyHyperfine4CPremise` remains at `0` instances (`selected = "none"`).

---

## 2. Five-Patch Varying-$q(x)$ Numerical Summary (85-dps Witness Excerpt)

| Patch Label | $q(x)$ | Chiral Gap $q - q^{-1}$ | JM Gap $q^2 - q^{-2}$ | $(1,1,1)$ $J_2 + J_3$ | $(2,1)$ $J_2 + J_3$ | $(3)$ $J_2 + J_3$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `near_horizon_21_20` | `1.05000000` | `0.09761905` | `0.19547619` | `1.73014174` | `2.00952381` | `2.31800625` |
| `sub_local_27_25` | `1.08000000` | `0.15407407` | `0.30897695` | `1.59202330` | `2.02382442` | `2.52688896` |
| `local_ambient_benchmark_q0` | `1.10997858` | `0.20906026` | `0.42039870` | `1.47043557` | `2.04370621` | `2.75000570` |
| `moderate_cusp_8_7` | `1.14285714` | `0.26785714` | `0.54033801` | `1.35172531` | `2.07190689` | `3.01247248` |
| `deep_cusp_6_5` | `1.20000000` | `0.36666667` | `0.74555556` | `1.17669753` | `2.13444444` | `3.51360000` |

---

## 3. Literature Checked

1. **W. N. Cottingham**, *"The neutron–proton mass difference and electron scattering experiments"*, Annals of Physics **25** (1963) 424–432 — dispersive forward Compton scattering integral expressing $\Delta E_{\mathrm{EM}}(n - p)$ as a negative definite high-$Q^2$ elastic + inelastic self-energy shift.
2. **J. Gasser and H. Leutwyler**, *"Quark masses"*, Physics Reports **87** (1982) 77–169 — Cottingham estimate $\Delta E_{\mathrm{EM}}(n - p) = -0.76 \pm 0.30\text{ MeV}$ and strong-isospin splitting $(m_n - m_p)_{\mathrm{strong}} = +2.05 \pm 0.30\text{ MeV}$ alongside chiral quark-mass ratio $Q_{\mathrm{KM}}$.
3. **Sz. Borsanyi et al. (BMW Collaboration)**, *"Ab initio calculation of the neutron–proton mass difference"*, Science **347** (2015) 1452–1455 — lattice QCD+QED decomposition $\Delta m_{np}^{\mathrm{QCD}} = +2.52(17)(24)\text{ MeV}$ and $\Delta m_{np}^{\mathrm{QED}} = -1.00(07)(14)\text{ MeV}$, confirming opposite signs of strong-isospin and electromagnetic shifts.
4. **D. B. Kaplan and A. V. Manohar**, *"Current-mass ratios of the light quarks"*, Physical Review Letters **56** (1986) 2004–2007 — second-order chiral transformation invariance of the quark-mass ellipse $Q_{\mathrm{KM}}^2 (m_d^2 - m_u^2) = m_s^2 - \hat{m}^2$.
5. **A. De Rújula, H. Georgi, and S. L. Glashow**, *"Hadron masses in a gauge theory"*, Physical Review D **12** (1975) 147–171 — chromomagnetic spin-hyperfine contact Hamiltonian $\Delta M_{\mathrm{hyp}}(Q\bar{q}) \propto |\psi_{Q\bar{q}}(0)|^2 (\vec{S}_Q \cdot \vec{S}_{\bar{q}}) / (m_Q m_{\bar{q}})$.
6. **A. A.-A. Jucys**, *"Symmetric polynomials and the center of the symmetric group ring"*, Reports on Mathematical Physics **5** (1974) 107–112 — commuting transposition sums $X_k = \sum_{i < k} (i\,k)$ generating $Z(\mathbb{Z}[S_n])$.
7. **R. Dipper and G. D. James**, *"Representations of Hecke algebras of general linear groups"*, Proceedings of the London Mathematical Society (3) **52** (1986) 20–52; and **G. E. Murphy**, *"On the representation theory of the symmetric groups and associated Hecke algebras"*, Journal of Algebra **152** (1992) 492–513 — commuting Jucys–Murphy operators in Iwahori–Hecke algebras, symmetric-polynomial centrality, and Young-content eigenvalues.
8. **NIST CODATA 2022** (`qou_substrate.codata`) and **Particle Data Group (PDG 2024)** (`library/pdg-2024/values.json`) — comparison-boundary values for $\Delta m_{np}$, $m_u, m_d, m_s, m_c, m_b$, $J/\psi(1S), \eta_c(1S), D^*(2007)^0, D^0, \Upsilon(1S), \eta_b(1S)$.

---

## 4. Framed Open Modelling Decisions (Zero-Instance Premise Gates)

### Decision 4A — Closing `CottinghamIntraNucleonScale4BPremise` (Sub-Wall `4-B`: Absolute Intra-Nucleon Electromagnetic Shift $\Delta E_{\mathrm{EM}}(n - p)$ and Scalar Charge $Z_N$)

We must decide how (or whether) to instantiate the two missing scale factors connecting the proved $-1/3$ charge-square asymmetry and cleared Cottingham–Kaplan–Manohar ellipse to absolute MeV values for $m_u$ and $m_d$ under $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$.

- **Option 1 (Keep `CottinghamIntraNucleonScale4BPremise` un-instantiated with `selected = "none"` — Default):**
  - *What it means:* Record the exact Stage-`T2` $-1/3$ one-body and $-1/3$ two-body charge-square polarization, sign-opposition theorem, and cleared Cottingham–Kaplan–Manohar ratio bridge without adopting the heuristic $-\frac{2}{3}\alpha_{\mathrm{EM}}(q_0) m_{\pi^\pm} = -0.6801\text{ MeV}$ scale as a derived prediction.
  - *What it costs:* Zero edits to existing chapters or scorecard tables; 4 net-new files already verified in this branch.
  - *What it risks:* Individual light-quark masses $m_u$ and $m_d$ remain open derivation gaps in the Standard Model completeness census rather than scored predictions.
  - *What it commits to:* Preserves strict $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ anti-fit discipline until a genuine QOU form-factor / dispersive-loop derivation produces $\Delta E_{\mathrm{EM}}(n - p)$ and $Z_N$.
- **Option 2 (Attempt a parameter-free Borromean three-strand spatial form-factor derivation of $\Delta E_{\mathrm{EM}}(n - p)$ and $Z_N$ in a follow-up probe):**
  - *What it means:* Derive the nucleon elastic electromagnetic form-factor integral and scalar isospin matrix element $Z_N = \langle p | \bar{u}u - \bar{d}d | p \rangle$ directly from the 3-strand Borromean knot carrier wavefunctions in $H_3(R, q)$ and test whether the $-\frac{2}{3}\alpha_{\mathrm{EM}}(q_0) m_{\pi^\pm}$ coefficient arises without free parameters.
  - *What it costs:* One dedicated follow-up research branch (`~1` new Lean module + `85`-dps probe, `< 1` hour compute).
  - *What it risks:* May yield an order-unity discrepancy against lattice QCD+QED (`-1.00 MeV`), which under the anti-fit rule would honestly refute that spatial ansatz.
  - *What it commits to:* Commits only to measuring the Borromean form-factor integral before any `ACCURACY.md` or Eightfold Way chapter wiring.

**Default if no option is chosen:** Option 1 remains in force (`CottinghamIntraNucleonScale4BPremise` has `0` instances, `selected = "none"`, and `ACCURACY.md` / existing prose blocks are untouched).  
**Blast radius:** Zero existing files, witnesses, or `ACCURACY.md` scorecard rows read `CottinghamChargeSqAndJucysMurphyHyperfine.lean` or `sm-wall4-cottingham-jm-hyperfine.witness.json`; downstream future consumers would be the Eightfold Way light-quark mass section and the 26-parameter Standard Model completeness table.  
**Recommendation (Author Judgement):** Take **Option 1** on this PR (landing the exact ring-first Cottingham + Kaplan–Manohar bridge cleanly) and schedule **Option 2** only as an explicit zero-fit Borromean form-factor falsification test.

### Decision 4B — Closing `HeavyMesonJucysMurphyHyperfine4CPremise` (Sub-Wall `4-C`: Heavy-Meson Origin Density $|\psi_{Q\bar{q}}(0)|^2 / (m_Q m_{\bar{q}})$)

We must decide how to handle the `5.906×` growth in $|\psi_{b\bar{b}}(0)|^2 / |\psi_{c\bar{c}}(0)|^2$ measured between charmonium ($J/\psi - \eta_c = 112.800\text{ MeV}$) and bottomonium ($\Upsilon(1S) - \eta_b(1S) = 61.70\text{ MeV}$) now that the universal $H_3(R, q)$ Jucys–Murphy spin gap $q^2 - q^{-2}$ is proved in `[CommRing R]`.

- **Option 1 (Keep `HeavyMesonJucysMurphyHyperfine4CPremise` un-instantiated with `selected = "none"` — Default):**
  - *What it means:* Publish the exact `[Monoid M]` and $H_3(R, q)$ Jucys–Murphy commutativity, centrality, and $(3)/(2,1)/(1,1,1)$ Young-content spectrum while recording honestly that constant-wavefunction scaling ($|\psi(0)|^2 = \text{const}$) misses $(J/\psi - \eta_c)/(\Upsilon - \eta_b)$ by $5.906\times$.
  - *What it costs:* Zero additional files or runtime beyond this PR.
  - *What it risks:* Heavy-meson vector-minus-pseudoscalar hyperfine splittings remain unscored structural gates rather than numerical scorecard rows.
  - *What it commits to:* Forbids fitting a power-law exponent $m_Q^\alpha$ for $|\psi_{Q\bar{Q}}(0)|^2$ against PDG quarkonium splittings.
- **Option 2 (Derive $|\psi_{Q\bar{q}}(0)|^2$ from the proved discrete plaquette Wilson area-law string-tension potential of `#15235`):**
  - *What it means:* Combine the linear area-law confinement potential $V(r) = \sigma r$ (whose zero-fit scaling gives $|\psi_{Q\bar{Q}}(0)|^2 \propto m_Q \sigma$ by the Schwinger–Quigg–Rosner virial theorem, predicting $\Delta M_{\mathrm{hyp}}(Q\bar{Q}) \propto |\psi(0)|^2 / m_Q^2 \propto \sigma / m_Q$, i.e. $m_b / m_c = 4.183 / 1.2730 = 3.2859$ before short-distance Coulomb enhancement, much closer to the observed $1.8282$!) with the 1-gluon Coulomb short-distance term in a zero-fit Schrödinger/virial probe.
  - *What it costs:* One follow-up heavy-quarkonium Cornell-virial derivation branch (`~1` Lean file + `85`-dps probe, zero free parameters once $\sigma$ is tied to $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$).
  - *What it risks:* Still depends on closing `PhysicalStringTensionScalePremise` (`qou-1jqd`) for the absolute value of $\sigma$.
  - *What it commits to:* Links Sub-Wall `4-C` directly to the Wilson area-law string-tension gate (`qou-1jqd`) rather than introducing any meson-specific constant.

**Default if no option is chosen:** Option 1 remains in force (`HeavyMesonJucysMurphyHyperfine4CPremise` has `0` instances, `selected = "none"`).  
**Blast radius:** Zero existing files or `ACCURACY.md` rows are modified; future consumers are `qou-qneo` (`4-C` strange/charm meson spectrum) and heavy-quarkonium spectroscopy blocks in `predicted-spectra` / `eightfold-way`.  
**Recommendation (Author Judgement):** Keep **Option 1** for this PR, and pursue **Option 2** only after `PhysicalStringTensionScalePremise` (`qou-1jqd`) fixes the string tension $\sigma$ from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$.
