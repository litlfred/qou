# N-Table Wave 4C (`Closes #15395`): Trap-Fixed `N43` Ring-First Lean Formalization — $D_3$ $K_4$ `mod 8` Pocket & `N48` HCP Exclusion, Bell–Skyrme $O_h$ / Hartree Yukawa Reduction, & $2 \times 2$ Pauli–Dirac Reeb Doubling

**Date:** 2026-12-17  
**Tracking Issue:** `#15395`  
**Zero-Free-Parameter Calibration Discipline:** Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`), operating strictly under the three-constant calibration triple `$(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$` across locally varying spacetime patches $q(x) > 1$ (with $q_0$ denoting solely our local ambient solar/galactic patch benchmark, `q0Anchor = "proton"`).

---

## 1. Executive Summary & Ring-First Theorems Discharged

This audit records the unified pure ring-first Lean 4 formalization (`[CommRing R]`, `[IsStrictOrderedRing R]`, non-commutative `[Ring A]`, $\mathbb{Z}$, and $\mathbb{N}$; `0` unproved goals, `0` custom axioms, `0` $\mathbb{R}/\mathbb{C}$ or analytic continuum imports, `0` `[Field]` binders, `0` coordinate-matrix or module-category imports, `0` classical choice tactics) in:

- `folio/quantum-observable-universe/lean/QOU/Nuclear/ReebBondSpinOrbitD3ProfileN43.lean`

together with the 95/85-dps `mpmath` + `SymPy` witness producer and committed witness:

- `computations/nuclear/ntable_wave4c_reeb_bond_d3_profile_n43_probe.py`
- `computations/nuclear/ntable-wave4c-reeb-bond-d3-profile-n43.witness.json`

### 1.1 Option 1 ($\mathbb{Z}^3$ & `[CommRing R]`): $D_3$ $K_4$-Centroid `mod 8` Shell Quantization, `12`-Site $C_{2v}$ ${}^5\mathrm{He}$ Pocket, `N48` HCP Non-Existence, & Galilean Recoil

1. **Universal `mod 8` $K_4$-Centroid Shell Quantization (`k4OddSq_mod_eight`):**
   Relative to the centroid $C_4 = (\frac{1}{2}, \frac{1}{2}, \frac{1}{2})$ of the core $\alpha$-tetrahedron $K_4 = \{(0,0,0), (1,1,0), (1,0,1), (0,1,1)\} \subset D_3 \subset \mathbb{Z}^3$ ($d_{\mathrm{FCC}}^2 = 2$), every integer lattice point $v = (x, y, z) \in \mathbb{Z}^3$ satisfies
   $$\mathrm{k4OddSq}(v) := (2x - 1)^2 + (2y - 1)^2 + (2z - 1)^2 = \frac{8\,\lVert v - C_4 \rVert^2}{d_{\mathrm{FCC}}^2} \equiv 3 \pmod{8},$$
   quantizing all radial shells around $K_4$ to $\lVert v - C_4 \rVert^2 / d_{\mathrm{FCC}}^2 = (8k + 3)/8$ ($k \in \mathbb{N}$).
2. **Exhaustive $\mathbb{Z}^3$ Classification of $k = 0$ ($K_4$) and $k = 1$ (${}^5\mathrm{He}$ $12$-Site $C_{2v}$ Pocket) (`d3_k4_mod8_shells_and_hcp_face_cap_exclusion`):**
   Combining algebraic coordinate bounds ($\mathrm{k4OddSq}(v) \le 11 \implies x, y, z \in [-1, 2]$) with decidable verification on $[-1, 2]^3$:
   - At $k = 0$ ($\frac{3}{8} d_{\mathrm{FCC}}^2$): $\{v \in D_3 : \mathrm{k4OddSq}(v) = 3\} = K_4$ (exact cardinality `4`, all $6$ pairwise squared distances equal to $2 = 1 \cdot d_{\mathrm{FCC}}^2$).
   - At $k = 1$ ($\frac{11}{8} d_{\mathrm{FCC}}^2$): $\{v \in D_3 : \mathrm{k4OddSq}(v) = 11\}$ has **exact cardinality `12`**, and **every** site in that $12$-site shell has sorted squared-distance multiset $[2, 2, 4, 6] = [1, 1, 2, 3]\,d_{\mathrm{FCC}}^2$ to $K_4$ ($C_{2v}$ octahedral-pocket edge-bridge touching two $K_4$ vertices). (At $k = 2$, $\frac{19}{8} d_{\mathrm{FCC}}^2$, there are `12` single-vertex cap sites with distances $[1, 3, 3, 4]\,d_{\mathrm{FCC}}^2$.)
3. **`N48` FCC-vs-HCP Face-Cap Non-Existence over $\mathbb{Z}^3$ (`n48_hcp_face_cap_nonexistence`):**
   Equating squared distances $(x-1)^2 + (y-1)^2 + z^2 = (x-1)^2 + y^2 + (z-1)^2 = x^2 + (y-1)^2 + (z-1)^2 = 2$ to the three vertices of a $K_4$ face forces $x = y = z$ and $x(3x - 4) = 0$. Over $\mathbb{Q}$, the mirror HCP 3-touching face-cap apex sits at $(4/3, 4/3, 4/3)$ ($8 r^2 / d_{\mathrm{FCC}}^2 = 25/3 < 11$); over $\mathbb{Z}$, $3x = 4$ has **no integer solution**, forcing $v = (0, 0, 0) \in K_4$ and pushing the first admissible $D_3$ valence cap out from $\sqrt{25/24}\,d_{\mathrm{FCC}}$ to $\sqrt{11/8}\,d_{\mathrm{FCC}} = \sqrt{33/24}\,d_{\mathrm{FCC}}$.
4. **Galilean $A$-Body Recoil Cancellation (`galilean_a_body_recoil_cancellation`):**
   Over arbitrary `[CommRing R]` with $A = A_c + 1$ and $A_c v_{\mathrm{core}} + v_v = 0$, $A_c(v_v - v_{\mathrm{core}}) = A v_v$, $(A_c M_N)\bigl(A_c(v_v - v_{\mathrm{core}})\bigr) = (A A_c)(M_N v_v)$, and pairwise bond vectors $(r_v - C) - (r_j - C) = r_v - r_j$ are independent of reference origin $C \in \{C_{A_c}, C_A\}$.

### 1.2 Option 2 (`[CommRing R]`, `char R = 2` Safe): $O_h$ Bulk Gradient Cancellation, Hartree Spin-Paired Core Reduction (`N43(c)`), & Trap-2 Fixed Additive Thomas Ratio

1. **Characteristic-Free $O_h$ Inversion Cancellation (`oh_inversion_shell_gradient_vanishes`):**
   Over **any** `[CommRing R]` (with **zero division by $2$**, valid even when $\mathrm{char}\,R = 2$), for any finite lattice shell $S \subset \mathbb{Z}^3$ closed under $u \mapsto -u$ and any even radial bond weight $w(-u) = w(u)$, `Finset.sum_involution` pairs $u \neq (0,0,0)$ with $-u \neq u$ in torsion-free $\mathbb{Z}^3$ to prove $\sum_{u \in S} w(u)\,u = (0, 0, 0) \in R^3$. Verified across the first $6$ $D_3$ interior coordination shells ($12 + 6 + 24 + 12 + 24 + 8 = 86$ neighbours) to `< 10^{-95}` residual.
2. **3D Hartree Spin-Paired Core Reduction (`hartree_spin_paired_core_yukawa_reduction`):**
   For the Galilean two-body Bell–Skyrme / Scheerbaum bond spin-orbit operator $V_{vj} = (\mathbf{g}_{vj} \times (\mathbf{p}_v - \mathbf{p}_j)) \cdot (\mathbf{s}_v + \mathbf{s}_j)$ over $R^3$:
   - Summing over a spin-paired orbital $(\pm \mathbf{s}_j)$ yields $2\,(\mathbf{g}_{vj} \times (\mathbf{p}_v - \mathbf{p}_j)) \cdot \mathbf{s}_v$, and summing over a 4-state spin- and time-reversal-paired quartet $(\pm \mathbf{p}_j, \pm \mathbf{s}_j)$ yields $4\,(\mathbf{g}_{vj} \times \mathbf{p}_v) \cdot \mathbf{s}_v$.
   - Across any spin-paired core with vanishing net bond-weighted current $\sum_j \mathbf{g}_{vj} \times \mathbf{p}_j = \mathbf{0}$, the two-body Reeb-bond sum collapses identically to $2\,\bigl((\sum_{j \in \mathcal{C}} \mathbf{g}_{vj}) \times \mathbf{p}_v\bigr) \cdot \mathbf{s}_v = 2\,(\nabla\Phi_{D_3}^{(A)}(\mathbf{r}_v) \times \mathbf{p}_v) \cdot \mathbf{s}_v$ — deriving `N43(c)`'s shared $D_3$ Yukawa radial profile even when ambient $\nabla q_0 = 0$.
3. **Trap-2 Fixed Additive Thomas Ratio Identity (`shared_profile_additive_thomas_ratio_defect`):**
   For $\eta_{\mathrm{Reeb}}(A) = \kappa_R I_A$ and $\eta_{\mathrm{Thomas}}(A) = \kappa_T I_A + \epsilon_A$, cleared cross-multiplication yields
   $$\bigl(\eta_{\mathrm{Reeb}}(A) + \eta_{\mathrm{Thomas}}(A)\bigr) I_{133} - \bigl(\eta_{\mathrm{Reeb}}(133) + \eta_{\mathrm{Thomas}}(133)\bigr) I_A = \epsilon_A I_{133} - \epsilon_{133} I_A,$$
   vanishing identically when $\epsilon = 0$.

### 1.3 Option 3 (Trap-1 Fixed): $2 \times 2$ Pauli–Dirac Off-Diagonal Reeb Doubling, Forward $(1 + \beta)/2$ Projection, & Strict $C$-vs-$D_{\mathrm{Thomas}}$ Separation

1. **Non-Commutative Off-Diagonal Kinetic Commutator (`pauli_dirac_off_diagonal_commutator`):**
   Over any non-commutative `[Ring A]`, $(\Pi_0 + \Delta)(\Pi_0 - \Delta) = \Pi_0^2 - (\Pi_0 \Delta - \Delta \Pi_0) - \Delta^2$: both off-diagonal Pauli–Dirac blocks contribute symmetrically to the commutator $-[\Pi_0, \Delta]$.
2. **Forward-Orientation Idempotent Projection & Trap-1 Separation (`pauli_dirac_reeb_forward_projection_and_trap1_separation`):**
   Over `[CommRing R]` with $\beta^2 = 1$, cleared forward/backward projectors $P_2 = 1 + \beta, Q_2 = 1 - \beta$ satisfy $P_2 + Q_2 = 2$, $P_2 Q_2 = 0$, $P_2^2 = 2 P_2$; gating the off-diagonal Reeb tensor frequency onto the forward sector sets $2 f = (q - 1)\omega$ and hence (via `ReebTensorSpinOrbitReading.corpus_value_iff_half_frequency`) $2 c = -(q - 1)\omega$ ($C = -(q - 1)$), while keeping raw-normalised Nilsson orbit–orbit $4 q^2 D_{\mathrm{Thomas}}(q) = q - 1$ (`N50`) strictly separate (conflating their $q^2$ normalisations leaves strictly non-zero defect $-(q - 1)^2 (q + 1) < 0$ for all $q > 1$).

---

## 2. 85-dps Proton-Pinned Numerical Results (`q_0 = q_at(95)`)

### 2.1 $D_3$ `mod 8` $K_4$-Centroid Shell Census & $O_h$ Interior Coordination Cancellation

| Shell / Check | Exact Lattice Count / Structure | Squared Radius / Distances (in $d_{\mathrm{FCC}}^2$ units) | Residual / Note |
| --- | --- | --- | --- |
| $k = 0$ ($\mathrm{k4OddSq} = 3$) | `4` sites ($K_4$ core) | $r^2 / d_{\mathrm{FCC}}^2 = 3/8$; all $6$ pairs at $1$ | Exact over $\mathbb{Z}^3$ |
| Forbidden HCP face-cap ($3x = 4$) | `0` integer sites (`(4/3, 4/3, 4/3) not in Z^3`) | Would sit at $r^2 / d_{\mathrm{FCC}}^2 = 25/24 < 11/8$ | Excluded by `N48` |
| $k = 1$ ($\mathrm{k4OddSq} = 11$, ${}^5\mathrm{He}$ cap) | `12` $C_{2v}$ edge-bridge sites | $r^2 / d_{\mathrm{FCC}}^2 = 11/8$; every site at `[1, 1, 2, 3]` to $K_4$ | Exact over $\mathbb{Z}^3$ |
| $k = 2$ ($\mathrm{k4OddSq} = 19$) | `12` single-vertex cap sites | $r^2 / d_{\mathrm{FCC}}^2 = 19/8$; every site at `[1, 3, 3, 4]` to $K_4$ | Exact over $\mathbb{Z}^3$ |
| First $6$ $D_3$ interior shells ($m = 1 \dots 6$) | `12 + 6 + 24 + 12 + 24 + 8 = 86` neighbours | $\rho^2 / d_{\mathrm{FCC}}^2 \in \{1, 2, 3, 4, 5, 6\}$ | $\lVert \sum \mathbf{g}_{vj} \rVert = 0.0$ (`< 10^{-95}`) |

### 2.2 Arm-L1 Reeb + Scalar Thomas Additivity vs Arm-L3 Double-Counting & TUNL ${}^5\mathrm{He}$ Boundary

| Observable / Ratio | Reeb-Only (`N43(a)+(c)`) | Reeb + Scalar Arm-L1 Thomas | Arm-L3 Multi-Pion Double-Count | Empirical Boundary Benchmark |
| --- | --- | --- | --- | --- |
| ${}^{133}\mathrm{Sn}$ ($1h_{11/2}\text{–}1h_{9/2}$, Kenyon $\hbar\omega_{\mathrm{FCC}}$) | `6.246958 MeV` | **`6.384319 MeV`** (`+2.20%`) | `7.033439 MeV` (`+12.59%` overshoot) | `6.20 MeV` (Jones et al. 2010) |
| ${}^5\mathrm{He}$ ($1p_{3/2}\text{–}1p_{1/2}$, $\hbar\omega_\pi$) | `1.327315 MeV` | **`1.356501 MeV`** (`+2.20%`) | — | `1.20 MeV` (phase-shift); **`1.27 +- 0.05 MeV`** (Tilley et al. 2002 extended $R$-matrix $S$-matrix pole) |
| Shared-Dirac crossover $\mathcal{R}_{5/133}$ ($\epsilon = 0$) | `0.46344158` | **`0.46344158`** ($\Delta\mathcal{R} = 0$) | — | — |
| Bare-$M_N$ Hartree Reeb + $M_{\mathrm{eff}}$ Thomas $\mathcal{R}_{5/133}$ | `0.46510053` | **`0.46506484`** ($\Delta\mathcal{R} = -3.57 \times 10^{-5}$) | — | — |

At the ${}^5\mathrm{He}$ empirical comparison boundary, the bound-cap evaluation sits at `+1.15σ` (Reeb-only) and `+1.73σ` (Reeb + scalar Arm-L1 Thomas) above Tilley et al. (2002)'s extended $R$-matrix $S$-matrix pole splitting `1.27 ± 0.05 MeV`. Because ${}^5\mathrm{He}$ is particle-unbound and the broad $1p_{1/2}$ resonance ($\Gamma = 5.57\text{ MeV}$) samples the exponentially decaying exterior $r > r_{\mathrm{cap}}$ more broadly than the narrow $1p_{3/2}$ resonance ($\Gamma = 0.648\text{ MeV}$), unbound Gamow continuum halo radial dilution acts sign-definitely downward ($\langle r^{-1} \Phi'_{D_3} \rangle_{\mathrm{Gamow}} < \Phi'_{D_3}(r_{\mathrm{cap}})/r_{\mathrm{cap}}$).

---

## 3. Literature Checked

1. **J. S. Bell and T. H. R. Skyrme**, *The nuclear spin-orbit coupling*, Philosophical Magazine **1** (1956), 1055–1068 — Galilean-invariant two-body nuclear spin-orbit interaction and reduction to a single-body core-density gradient operator in spherical nuclei.
2. **R. R. Scheerbaum**, *Spin-orbit splitting in nuclei near closed shells: (I). Contribution of the two-body spin-orbit interaction*, Nuclear Physics A **257** (1976), 77–108 — Hartree–Fock summation over spin-saturated core orbitals deriving the single-particle radial gradient profile from short-range two-body spin-orbit forces.
3. **M. Moshinsky and A. Szczepaniak**, *The Dirac oscillator*, Journal of Physics A: Mathematical and General **22** (1989), L817–L819 — Off-diagonal linear Dirac tensor coupling $(\boldsymbol{\sigma}\cdot(\mathbf{p} \mp i m \omega \mathbf{r}))$ and upper-component commutator doubling $[\Pi_0, \Delta]$.
4. **D. R. Tilley, C. M. Cheves, J. L. Godwin, G. M. Hale, H. M. Hofmann, J. H. Kelley, C. G. Sheu, and H. R. Weller**, *Energy levels of light nuclei $A = 5, 6, 7$*, Nuclear Physics A **708** (2002), 3–163 — TUNL $A = 5$ evaluation comparing conventional $R$-matrix / phase-shift ${}^5\mathrm{He}$ $1p_{3/2}\text{–}1p_{1/2}$ parameters against extended $R$-matrix $S$-matrix complex-energy poles ($E_x(1/2^-) = 1.27 \pm 0.05\text{ MeV}$, widths $\Gamma_{3/2} = 0.648\text{ MeV}$, $\Gamma_{1/2} = 5.57\text{ MeV}$).
