# N-Table Tier 2D Lean 4 Formalization Audit: `N44` FCC Simplicial Dihedral Closure Polynomial, `N47` Simplex vs 3D Spatial Ratios, and `F4` $|S_3| = 6$ Weyl-Chamber Higgs Fold

- **Date:** 2026-12-17
- **Tracking Issue:** `#15369` (companion to merged 85-dps probe/witness `#15364` / `#15354`)
- **Lean 4 Module (`[CommRing R]` / `[IsStrictOrderedRing R]` / `ℕ` / `ℤ`):**
  `folio/quantum-observable-universe/lean/QOU/Nuclear/FccAlphaClusterSimplicialAndDimensionlessRatiosN44N47F4.lean` (`0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/division-ring/analytic imports, `0` empirical literals)
- **Companion Merged 95/85-dps Probe & Stamped Witness (`#15364`):**
  - `computations/nuclear/ntable_tier2_n44_fcc_cluster_n47_f4_probe.py`
  - `computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `allPassed = true`)

---

## 1. Executive Summary & Formally Verified Theorems

Substrate deformation note: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic and gravitational patches (increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near conformal/horizon boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`, calibrated purely from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ with zero fitted parameters).

### 1.1 Section 1 (`N44`): Closed Tetrahedral $D_3$ FCC Layer Polynomials, Asymptotic $(16/3)^{1/3} A_n^{-1/3}$ Surface Constant, and Explicit $2 D_3$ Hafstad–Teller $\alpha$-Cluster Polyhedra

1. **Closed Tetrahedral Layer Nucleon & Edge Tables (`fcc_layer_nucleon_and_edge_table`, `fcc_layer_edge_partition_identity`):**
   - Proves exact divisibility $6 \mid n(n + 1)(n + 2)$ for all $n \in \mathbb{N}$, establishing $3 A_n = 2 n(n + 1)(n + 2)$ and $A_n = 4 N_\alpha(n)$ with $A_n \in \{4, 16, 40, 80, 140\}$, $N_\alpha(n) \in \{1, 4, 10, 20, 35\}$, and $E_n = 2 n(2n - 1)(n + 2) \in \{6, 48, 150, 336, 630\}$ for $n = 1\dots 5$.
   - Proves over any `[CommRing R]` the exact $(t_e, o_e)$ boundary/interior edge partition:
     $$6 + 12(n - 1) + 12 n(n - 1) + E_{n-1} = 2 n(2n - 1)(n + 2) = E_n, \qquad E_{n-1} = 2(n - 1)(2n - 3)(n + 1).$$
2. **Cleared Dihedral Closure Fraction & Strict Monotonicity (`fcc_dihedral_closure_fraction_identities`, `fcc_dihedral_closure_strictly_increasing`):**
   - Proves $\sum_{e \in L_n}(k_e - 1) = 12 n(n - 1) + 3 E_{n-1} = 6(n - 1)^2(2n + 3)$ and $3 E_n = 6 n(2n - 1)(n + 2)$, yielding the exact rational formula
     $$\alpha_{\mathrm{dih}}(L_n) = \frac{(n - 1)^2(2n + 3)}{n(2n - 1)(n + 2)} \in \left\{0,\; \frac{7}{24},\; \frac{12}{25},\; \frac{33}{56},\; \frac{208}{315},\; \dots\right\},$$
     and proves strict cross-multiplied monotonicity across all $n \ge 1$ over any `[IsStrictOrderedRing R]` via the all-positive shifted polynomial $\mathrm{num}(m + 2)\,\mathrm{den}(m + 1) - \mathrm{num}(m + 1)\,\mathrm{den}(m + 2) = 8m^4 + 56m^3 + 136m^2 + 118m + 21 > 0$ ($n = m + 1$, $m \ge 0$).
3. **Surface Complement & Exact Degree-9/Degree-8 Asymptotic Cancellation $c_{\mathrm{surf}}^3 = 16/3$ (`fcc_surface_complement_and_asymptotic_16_over_3`):**
   - Proves $\mathrm{den}(n) - \mathrm{num}(n) = 4n^2 + 2n - 3$ ($E_n - 2\,\mathrm{num}(n) = 2(4n^2 + 2n - 3)$), and proves that in the cleared cubic product $(4n^2 + 2n - 3)^3 (3 A_n)$ vs $16\,\mathrm{den}(n)^3$ (encoding $3(1 - \alpha_{\mathrm{dih}}(L_n))^3 A_n \to 16 \iff c_{\mathrm{surf}}^3 = 16/3$), **both** the $128 n^9$ leading terms and the $O(n^8)$ subleading terms cancel identically:
     $$(4n^2 + 2n - 3)^3 \cdot 2n(n + 1)(n + 2) = 16\bigl(n(2n - 1)(n + 2)\bigr)^3 + 160 n^7 + 256 n^6 - 576 n^5 - 580 n^4 + 686 n^3 + 54 n^2 - 108 n.$$
4. **Explicit $2 D_3$ Hafstad–Teller $\alpha$-Cluster Bond Sequence & ${}^{20}\mathrm{Ne}$ $D_{3h}$ Twin (`hafstad_teller_2d3_alpha_polyhedra_and_ne20_twin`):**
   - Kernel-certifies (`by decide`, zero `native_decide`) all $10$ explicit vertex-disjoint $2 D_3$ $\alpha$-cluster polyhedra ($N_\alpha = 1\dots 10$, ${}^4\mathrm{He}\dots {}^{40}\mathrm{Ca}$), proving every nucleon site lies in $D_3$, all $4 N_\alpha$ sites are distinct, and both the $2 D_3$ centre-pair contact sequence ($\mathrm{dist}^2 = 8$) and inter-$K_4$ nucleon hinge sequence ($E_{\mathrm{total}} - 6 N_\alpha$ at $\mathrm{dist}^2 = 2$) equal $(0, 1, 3, 6, 8, 12, 15, 18, 21, 24)$, while the $\{111\}$-reflected $D_{3h}$ trigonal bipyramid twin for ${}^{20}\mathrm{Ne}$ ($N_\alpha = 5$, cleared $3\times$ apex $(8, 8, 8)$) has exact inter-$\alpha$ bond count $9$.

### 1.2 Section 2 (`N47`): Regular Tetrahedron $1/4$ Altitude vs $1/3$ Spatial Ratios & $\mu \bar{\lambda}_\pi = 2$

1. **Regular Tetrahedron Ratios (`regular_tetrahedron_quarter_and_third_ratios`):**
   On the cube-inscribed regular tetrahedron $\{(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)\}$ over any `[CommRing R]`:
   - All $6$ distinct vertex pairs have squared edge length $8$, and all $4$ vertices have squared circumradius $R_{\mathrm{circ}}^2 = 3$;
   - Cleared opposite-face centroid $3 f_0 = (-1, -1, -1)$ has $\|3 f_0\|^2 = 3 = R_{\mathrm{circ}}^2$ ($9 r_{\mathrm{in}}^2 = R_{\mathrm{circ}}^2 \iff r_{\mathrm{in}} / R_{\mathrm{circ}} = 1/3$);
   - Cleared altitude $3(v_0 - f_0) = (4, 4, 4)$ has $\|3(v_0 - f_0)\|^2 = 48 = 16 \|3 f_0\|^2$ ($16 r_{\mathrm{in}}^2 = H_{\mathrm{alt}}^2 \iff r_{\mathrm{in}} / H_{\mathrm{alt}} = 1/4$);
   - Outward face normals $n_0 = (-1, -1, -1)$ and $n_1 = (-1, 1, 1)$ satisfy $3(-n_0 \cdot n_1) = \|n_0\|^2 = 3$ ($\cos\theta_T = 1/3$);
   - 3-axis isotropic directional projection satisfies $(u \cdot e_0)^2 + (u \cdot e_1)^2 + (u \cdot e_2)^2 = \|u\|^2$ for all $u \in R^3$ ($1/d_{\mathrm{spatial}} = 1/3$).
2. **Two-Pion Compton-Diameter Screening & Homothety Invariance (`yukawa_two_pion_compton_diameter_invariants`):**
   Given $2 a = \bar{\lambda}_\pi$, $2 d = 3 \bar{\lambda}_\pi$, and $\mu \cdot a = 1$ over `[CommRing R]`, proves $2 d = 6 a$, $\mu \cdot \bar{\lambda}_\pi = 2$, and $2(\mu \cdot d) = 6$, invariant under every invertible spatial homothety $\kappa \cdot \kappa_{\mathrm{inv}} = 1$.

### 1.3 Section 3 (`F4`): $|S_3| = 6$ Weyl-Chamber Higgs Fold

1. **Constructive $|S_3| = 6$ Closure (`s3_weyl_chambers_order_six_and_braid`):**
   Verifies the $6$ distinct Weyl chambers generated by adjacent braid transpositions $s_1 = (0\;1)$ and $s_2 = (1\;2)$ together with $s_1 \circ s_2 \circ s_1 = s_2 \circ s_1 \circ s_2$.
2. **Cleared Higgs Fold Identities & Strict $q > 1$ Ordering (`f4_weyl_fold_higgs_identities_and_positivity`):**
   For $6 m_H = (q + 1 + qi) v$ and $6 m_H^{\mathrm{Pl}} = (q^2 + 1 + qi^2) v$ with $q \cdot qi = 1$:
   - $6 m_H - 3 v = (q - 1)(1 - qi) v$ and $6 m_H^{\mathrm{Pl}} = (3 + (q - qi)^2) v$;
   - $(q^2 + 1 + qi^2)^2 - 9 = (q - qi)^2 (6 + (q - qi)^2)$ and $6 m_H^{\mathrm{Pl}} - 6 m_H = (q - 1)(1 - qi)(q + qi + 1) v$;
   - At $q = qi = 1$, $2 m_H = 2 m_H^{\mathrm{Pl}} = v$; for all $1 < q$ and $0 < v$ in `[IsStrictOrderedRing R]`, $v < 2 m_H < 2 m_H^{\mathrm{Pl}}$.

---

## 2. Verification Summary

- **Single-Threaded Lean 4 Compile & Axiom Check:** `FccAlphaClusterSimplicialAndDimensionlessRatiosN44N47F4.lean` compiled with `0` errors, `0` warnings, `0` `sorryAx`, and `0` custom axioms.
- **Best-Practices & Strangler Ratchets:** `lean-best-practices-lint.py --diff` (`critical=0, major=0, minor=0`), `strangler-ratchet-diff.py --base origin/main` (`14/14` clean), `kg-update-check.sh --check` (`KG-UPDATE: PASS`).

---

## 3. Literature Checked

1. **L. R. Hafstad and E. Teller (1938)**, *The Alpha-Particle Model of the Nucleus*, Phys. Rev. **54**, 681–692 — close-packed $\alpha$-cluster bond numbers $B_\alpha(N_\alpha)$ for $4N$ nuclei from ${}^4\mathrm{He}$ through ${}^{40}\mathrm{Ca}$ ($2 D_3$ FCC $C_{4v}$ square-pyramid $8$-bond vs $D_{3h}$ trigonal-bipyramid $9$-bond twin at $N_\alpha = 5$).
2. **K. Ikeda, N. Takigawa, and H. Horiuchi (1968)**, *The Systematic Structure-Change into the Molecule-like Structures in the Self-Conjugate $4n$ Nuclei*, Prog. Theor. Phys. Suppl. **E68**, 464–475 — molecule-like $\alpha$-cluster polyhedral regime vs bulk lattice closure.
3. **N. D. Cook and V. Dallacasa (1987)**, *Face-centered-cubic solid-phase theory of the nucleus*, Phys. Rev. C **35**, 1883–1890 — closed tetrahedral FCC nucleon shell counts $A_n = \frac{2}{3}n(n + 1)(n + 2)$.
4. **H. S. M. Coxeter (1973)**, *Regular Polytopes* (3rd ed., Dover) — regular 3-simplex ($K_4$) and 3-orthoplex dihedral angles ($\theta_T + \theta_O = \pi$), inradius-to-altitude ratio $1/(d + 1) = 1/4$, and inradius-to-circumradius ratio $1/d = 1/3$.
