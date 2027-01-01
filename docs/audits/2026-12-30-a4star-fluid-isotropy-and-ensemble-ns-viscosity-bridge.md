# Standing Waves on the Aether & Ensemble Pullback Through $T$: Exact $A_4^*$/FCC 4th-Rank Isotropy & First-Principles Navier–Stokes Viscosity Bridge

- **Date:** 2026-12-30
- **Lean 4 Module (Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/A4StarFluidIsotropyAndEnsembleNSViscosityBridge.lean`
  (registered in `QOU.lean`; `EXIT 0`, `0` errors, `0` warnings, `0` `sorry`, `lean-best-practices-lint 0/0/0`, `pre-transcription = stage 2`, `saddle-exactness = []`)
- **Dual-Engine Certified Probe & Witness (`120-dps python-flint` + `115-dps mpmath` + exact SymPy, `85-dps` output):**
  - `computations/standard_model/a4star_fluid_isotropy_and_ensemble_ns_viscosity_bridge_probe.py`
  - `computations/standard_model/a4star-fluid-isotropy-and-ensemble-ns-viscosity-bridge.witness.json`
- **Policy:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`, `0` raw JSON floats, `0` float64 literals, pure mathematical assertions only (`13/13` passed, `0` symbolic defects, `max |flint - mpmath| = 3.11e-110`, `max arb rel radius = 1.13e-116`).

---

## 1. Executive Summary

A single pure quantum wavefunction obeys Madelung's hydrodynamic equations (continuity + Euler with quantum pressure, zero shear viscosity; Madelung 1927), and QOU's internal single-sector $q$-Navier–Stokes viscosity $\nu_q = (q - 1)/(2q)$ in `folio/meqou-geometry-and-mass/fluid-dynamics/regularity-breakdown.md` collapses identically to $\nu_q(1) = 0$ (inviscid Euler) as $q \to 1^+$.

This work establishes a first-principles derivation of **isotropic, finite-viscosity classical Navier–Stokes hydrodynamics** directly from **standing waves on the aether and ensemble pullback through the QOU transfer operator $T$** ($T^* f = f + \mathcal{C}_q[f]$) on QOU's canonical $A_4^*$ Voronoi and 3D FCC/$T_d$ velocity lattices:

1. **Exact 2nd- and 4th-Rank Velocity-Shell Isotropy (`Theorems 1–7`):**
   - On QOU's 4D $A_4^*$ hyperplane $\sum_{m=0}^{4} u_m = 0$, the `10` shortest Voronoi vectors $S_1(A_4^*)$ and `20` second-shell Voronoi vectors $S_2(A_4^*)$ carry exact opposite 4th-rank anisotropy defects ($+2$ vs $-6$ in `c/5` lattice units, or $+1250$ vs $-3750$ in integer `5c` coordinates).
   - Their unique positive-weight combination **`3 S₁(A₄*) + 1 S₂(A₄*)`** (`30` nonzero vectors, `31`-velocity stencil **`D4Q31`** with weights `(22, 3, 1)/72`, exact Boltzmann inverse temperature $\beta_{A_4^*} = \frac{5}{2}\ln 3 = 2.74653072\dots$) cancels the 4th-rank anisotropy defect identically over ANY `[CommRing R]`:
     $$3 \sum_{c \in S_1} (c\cdot u)^2 + \sum_{c \in S_2} (c\cdot u)^2 = 12 \|u\|^2, \qquad 3 \sum_{c \in S_1} (c\cdot u)^4 + \sum_{c \in S_2} (c\cdot u)^4 = 6 \|u\|^4, \qquad c_s^2 = \frac{C_4}{C_2} = \frac{1}{6}.$$
   - Restricting to the 3D spatial hyperplane $u_4 = 0$ ($\sum_{m=0}^{3} u_m = 0$) projects the `30` Voronoi vectors of $A_4^*$ onto **`12` FCC + `16` BCC + `2` rest** vectors in 3D while preserving exact 2nd- and 4th-rank isotropy identically.
   - Honest single-shell classification in 3D: single-speed cubic $Z^3$ ($\Delta_4 = +2$), FCC ($\Delta_4 = -4$), BCC ($\Delta_4 = -16$), and tetrahedral $T_d$ ($\Delta_4 = -8$, plus parity-odd 3rd-rank octupole skewness $q_3(T_d) = 24 x y z$) each fail 4th-rank isotropy individually; exact 4th-rank isotropy is restored by `D3Q19` (`2 Z³ + 1 FCC`, $c_s^2 = 1/3$, $\beta_{D3Q19} = \ln 2$), `D3Q15` (`8 Z³ + 1 BCC`, $c_s^2 = 1/3$), and 4D `FCHC` ($D_4$, `24` single-speed vectors, Frisch–Hasslacher–Pomeau 1986).
2. **Ensemble Pullback Through $T$, Standing-Wave Zero Modes $\ker \mathcal{C}_q$, & Exact Moment Hierarchy (`Theorems 8–13`):**
   - Under relaxation pullback $T^* f = f + \mathcal{C}_q[f]$ with $\tau_{\mathrm{coll}}\,\mathcal{C}_q[f] = -(f - f^{\mathrm{eq}})$, standing-wave modes satisfy $\mathcal{C}_q[f] = 0 \iff f = f^{\mathrm{eq}} \iff T^* f = f$, with exact discrete conservation of all collisional invariants.
   - Both 3D `D3Q19` ($\times 72$, $c_s^2 = 1/3$) and 4D $A_4^*$ `D4Q31` ($\times 144$, $c_s^2 = 1/6$) reproduce the exact 0th, 1st, and 2nd equilibrium moments $\Pi_{ij}^{\mathrm{eq}} = \rho c_s^2 \delta_{ij} + \rho u_i u_j$ identically over any `[CommRing R]`, whereas cubic $Z^3$ corrupts the convective momentum flux by $-2(u_x u_y v_x v_y + u_x u_z v_x v_z + u_y u_z v_y v_z)$ ($-2 \neq 0$ at $u = v = (1, 1, 0)$).
3. **Conformal Massless Fluid vs Massive Bulk Viscosity & Second-Law Dissipation (`Theorems 14–16`):**
   - Exact stress-energy trace $T^\mu_\mu = \varepsilon(1 - d c_s^2) = 0 \iff c_s^2 = 1/d$ ($c_s^2 = 1/3$ in $d = 3$).
   - Relaxation-time bulk viscosity $\zeta = \frac{\tau_{\mathrm{coll}}}{d^2}(1 - d c_s^2)^2 \varepsilon$ vanishes **identically** ($\zeta = 0$) for conformal massless radiation ($d c_s^2 = 1$) and is **strictly positive** ($\zeta > 0$) for massive particles ($d c_s^2 < 1$).
   - Traceless shear-rate dissipation $\Phi = 2\mu \sum \sigma_{ij}^2 + \zeta \theta^2 \ge 0$ holds identically for all $\mu, \zeta \ge 0$.
4. **Chapman–Enskog Ensemble Shear Viscosity & Three-Regime $q \to 1^+$ Separation (`Theorems 17–23`):**
   - First-order Chapman–Enskog gives $\nu_{\mathrm{ens}} = c_s^2(\tau_{\mathrm{coll}} - \frac{1}{2}\Delta t)$, strictly positive iff $\tau_{\mathrm{coll}} > \frac{1}{2}\Delta t$.
   - Clean three-regime separation as $q \to 1^+$:
     - **Regime 0 (`regularity-breakdown.md` internal quantum viscosity):** $\nu_q = (q - 1)/(2q) = 0.04954086\dots$ at $q_0$ collapses to **$\nu_q(1) = 0$** (inviscid Euler).
     - **Regime 1a (Pure QOU tree photons, `#21806` Abelian neutrality $\mathrm{Ad}_{V_\gamma}(V_\gamma) = V_\gamma$):** $\sigma_{\mathrm{tree}} = 0$, $\tau = \infty$ $\implies$ **collisionless Vlasov** (not Navier–Stokes).
     - **Regime 1b (Pure QOU photons with `#21806` $+h^4$ virtual charged-matter LbL scattering):** $\Gamma_{\gamma\gamma} \propto h^4$ ($h_0^{-4} = 523.49644\dots$ at $q_0$) $\implies$ $\nu_{\gamma\gamma}$ **diverges as $O(h^{-4})$** when $q \to 1^+$.
     - **Regime 2 (General interacting QOU particle ensembles with finite classical cross-section $\Gamma(q) \to \Gamma_1 > 0$):** **$\nu_{\mathrm{ens}}(1) = c_s^2 / \Gamma_1 > 0$** is strictly finite and positive at $q = 1$, resolving `regularity-breakdown.md`'s $\nu_q \to 0$ Euler collapse!
   - **Honest Scope Boundary (`fake_retirements = 0`):** Resolving the $\nu_q \to 0$ Euler collapse derives fixed-viscosity classical Navier–Stokes hydrodynamics on QOU's isotropic lattice, while leaving the classical 3D Navier–Stokes global smoothness problem (Clay Millennium problem) **OPEN**.

---

## 2. Exact 11-Stencil Velocity-Shell 4th-Rank Isotropy Classification

| Stencil | Dim | Nonzero Vectors | $C_2$ (cleared) | $C_{4,\mathrm{iso}}$ | Defect $\Delta_4$ | 3rd-Rank Skew | 4th-Rank Isotropic? | Exact $c_s^2$ |
|---|---:|---:|---:|---:|---:|---:|:---:|:---:|
| Cubic $Z^3$ | 3 | 6 | 2 | 0 | **$+2$** | $0$ | **No** | anisotropic |
| FCC ($D_3$) single-speed | 3 | 12 | 8 | 4 | **$-4$** | $0$ | **No** | anisotropic |
| BCC single-speed | 3 | 8 | 8 | 8 | **$-16$** | $0$ | **No** | anisotropic |
| Tetrahedral $T_d$ | 3 | 4 | 4 | 4 | **$-8$** | **$24xyz$** | **No** | anisotropic & skew |
| **`D3Q19` (`2 Z³ + FCC`)** | 3 | 18 | 12 | 4 | **$0$** | $0$ | **Yes** | **$1/3$** |
| **`D3Q15` (`8 Z³ + BCC`)** | 3 | 14 | 24 | 8 | **$0$** | $0$ | **Yes** | **$1/3$** |
| **4D `FCHC` ($D_4$, FHP 1986)** | 4 | 24 | 12 | 4 | **$0$** | $0$ | **Yes** | **$1/3$** |
| 4D $A_4^*$ $S_1$ (shortest) | 4 | 10 | 2 | 0 | **$+2$** | $0$ | **No** | anisotropic |
| 4D $A_4^*$ $S_2$ (2nd shell) | 4 | 20 | 6 | 2 | **$-6$** | $0$ | **No** | anisotropic |
| **4D $A_4^*$ `D4Q31` (`3 S₁ + S₂`)** | 4 | 30 | 12 | 2 | **$0$** | $0$ | **Yes** | **$1/6$** |
| **3D Slice of $A_4^*$ (`12 FCC + 16 BCC + 2 rest`)** | 3 | 28 | 12 | 2 | **$0$** | $0$ | **Yes** | **$1/6$** |

---

## 3. Three-Regime $q \to 1^+$ Viscosity Scaling (Certified to 120 dps FLINT + 115 dps mpmath)

| Point | $q$ | $h = q - q^{-1}$ | Regime 0: $\nu_q = \frac{q-1}{2q}$ (Euler Collapse) | Regime 1b: $\tau_{\gamma\gamma}/\tau_0 = h^{-4}$ (`#21806` LbL) | Regime 2: $\nu_{\mathrm{ens}}(q)/\nu_{\mathrm{class}} = (1 + h^2)^{-1}$ |
|---|---:|---:|---:|---:|---:|
| Proton pin $q_0$ | `1.10997858...` | `0.20906030...` | `0.04954086...` | `523.496440...` | `0.95812403...` |
| $1 + 10^{-2}$ | `1.01` | `0.01990099...` | `0.00495050...` | `6.375309e+6` | `0.99960411...` |
| $1 + 10^{-3}$ | `1.001` | `0.00199900...` | `0.00049950...` | `6.262503e+10` | `0.99999600...` |
| $1 + 10^{-4}$ | `1.0001` | `0.00019999...` | `4.999500e-5` | `6.251250e+14` | `0.99999996...` |
| $1 + 10^{-6}$ | `1.000001` | `1.999999e-6` | `4.999995e-7` | `6.250013e+22` | `0.999999999996` |
| Classical $q = 1$ | **`1`** | **`0`** | **`0` (Euler)** | **`+∞` (diverges)** | **`1` ($\nu_{\mathrm{ens}}(1) = c_s^2/\Gamma_1 > 0$)** |

---

## 4. Cross-Sector Sibling Bridges

The pure Stage-T2 `[CommRing R]` theorems proved in `A4StarFluidIsotropyAndEnsembleNSViscosityBridge.lean` directly feed three sibling QOU derivations:

1. **Alpha $1/\alpha$ on $A_4^*$ (Worker 2):**
   - `a4star_and_d3q19_discrete_laplacian_o4_rotational_isotropy` proves that the 2nd- and 4th-order Taylor coefficients of the discrete cosine dispersion $\sum w_a(1 - \cos(c_a \cdot k))$ are **strictly $O(4)$-isotropic** on the unique Voronoi shell `3 S₁(A₄*) + S₂(A₄*)` (`30` vectors), eliminating the $O(k^4)$ cubic/simplex shear artifact ($\Delta_4 = 0$) in the $A_4^*$ Wilson–Dirac / lattice-Laplacian dispersion relation.
2. **Cosmology / BBN Radiation vs Massive Fluid (Worker 11):**
   - `conformal_traceless_stress_energy_iff_sound_speed_inv_d` and `conformal_bulk_viscosity_vanishes_vs_massive_strictly_positive` certify that the radiation-era photon fluid obeys $T^\mu_\mu = 0 \iff c_s^2 = 1/3 \iff \zeta = 0$ identically, whereas massive particles ($c_s^2 < 1/3$) develop strictly positive bulk viscosity $\zeta = \tau_{\mathrm{coll}}(1 - 3 c_s^2)^2\varepsilon / 9 > 0$ alongside finite Chapman–Enskog shear viscosity $\nu_{\mathrm{ens}} = c_s^2(\tau_{\mathrm{coll}} - \frac{1}{2}\Delta t) > 0$ across reheating, BBN, and baryon–photon Silk damping.
3. **Nuclear FCC/$T_d$ Hydrodynamics (Workers 1 & 9):**
   - `a4star_3d_spatial_slice_inherits_exact_4th_rank_isotropy` shows that restricting $A_4^*$'s `3 S₁ + S₂` shell to $u_4 = 0$ projects directly onto `12` FCC + `16` BCC + `2` rest vectors in 3D with exact 4th-rank isotropy inherited identically, while `d3q19_exact_0th_1st_2nd_moment_hierarchy` gives exact isotropic acoustic/shear hydrodynamics on `2 Z³ + 1 FCC` ($c_s^2 = 1/3$).
   - `nuclear_td_octupole_cancels_under_centrosymmetric_pairing` proves that a single $T_d$ tetrahedron carries parity-odd 3rd-rank octupole skewness $q_3(T_d) = 24 x y z$, which cancels identically upon centrosymmetric pairing $T_d \cup (-T_d) = \mathrm{BCC}$, yielding parity-even giant-dipole and acoustic standing-wave modes on nuclear FCC/BCC shells.

---

## Literature

- **Frisch, U., Hasslacher, B., & Pomeau, Y. (1986).** *Lattice-Gas Automata for the Navier-Stokes Equation*, Phys. Rev. Lett. **56**, 1505–1508. (Established the 4th-rank velocity-shell isotropy requirement for lattice Navier–Stokes hydrodynamics and introduced the 24-vector 4D face-centered hypercubic $D_4$ lattice.)
- **Chapman, S., & Cowling, T. G. (1970).** *The Mathematical Theory of Non-Uniform Gases* (3rd ed.), Cambridge University Press. (Multi-scale Chapman–Enskog expansion deriving Navier–Stokes shear viscosity $\nu = c_s^2 \tau_{\mathrm{coll}}$ and bulk viscosity from collisional relaxation around local equilibrium.)
- **Madelung, E. (1927).** *Quantentheorie in hydrodynamischer Form*, Z. Phys. **40**, 322–326. (Single-particle quantum hydrodynamic continuity and inviscid Euler equations, establishing why pure non-collisional single-wavefunction dynamics lacks Navier–Stokes shear viscosity.)
- **Cardona, R., Miranda, E., Peralta-Salas, D., & Presas, F. (2021).** *Constructing Turing complete Euler flows in dimension 3*, Proc. Natl. Acad. Sci. **118**(19), e2026818118. (Universality and topological complexity of stationary 3D inviscid Euler flows, underscoring why the $\nu_q \to 0$ Euler endpoint of `regularity-breakdown.md` is qualitatively distinct from fixed-viscosity 3D Navier–Stokes hydrodynamics.)
