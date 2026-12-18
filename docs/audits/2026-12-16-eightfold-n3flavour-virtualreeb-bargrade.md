# Wave-9 Eightfold Way Derivation-Gap Drain Audit: `N_f = 3` Flavour Candidate Screening (`qou-8pl3`), Transient Reeb–Demazure Energy-Plane Breit–Wigner Width (`qou-apma`), and Bar-Degree Flavour Cartan Rank Bound (`qou-10zv`)

- **Date:** 2026-12-16
- **Tracking Issue:** `#15245`
- **Beans Addressed:** `qou-8pl3` (Epic `qou-8lxd`), `qou-apma` (Epic `qou-8lxd`), `qou-10zv` (Epic `qou-8lxd`)
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/FlavourRankThreeVirtualReebAndBarGradeCartan.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `stage = 2`, `t4_hits = 0`, `t3_hits = 0`, `0 sorryAx`, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/field/analytic imports, `0` empirical literals)
- **95/85-dps Exact Probe & Witness:**
  - `computations/eightfold_way/eightfold_n3flavour_virtualreeb_bargrade_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/eightfold_way/eightfold-n3flavour-virtualreeb-bargrade.witness.json`

---

## 1. Executive Summary & Algebraic Results

Note on substrate variation: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic patches (strictly real on observable patches, $\mathrm{Im}(q(x)) = 0$, increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near horizon/conformal boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`).

### 1.1 `qou-8pl3` — Candidate Routes to the `N_f = 3` Light-Flavour Fundamental and `2 + 1` Approximate Flavour Breaking

1. **Hook Quantum Dimensions & Finite/Braid Route Screening (`h3_and_h4_hook_quantum_dimensions_cleared`, `s3_perm_and_s4_hook31_self_dual_sym2_obstructions`, `s5_burnside_no_rank_three_irrep_and_bring_h1_split`):**
   - **$H_3(q)$ standard hook $S^{(2,1)}$:** division-free hook identity $[2]_q \cdot ([3]_q \cdot 1 \cdot 1) = [3]_q!$ gives classical rank $2 \neq 3$, Scope-(b) excluded by the Schur–Weyl row cap ($\binom{2}{3} = 0$, killing the $(1^3)$ singlet).
   - **$S_3$ defining permutation module $\mathbf{1} \oplus S^{(2,1)}$:** classical rank $1 + 2 = 3$, Scope-(b) excluded by reducibility ($\sum_{g \in S_3} \chi(g)^2 = 12 = 2|S_3|$) and two invariant singlets in $\mathrm{Sym}^2(\mathbf{1} \oplus S^{(2,1)})$.
   - **$H_4(q)$ standard hook $S^{(3,1)}$:** division-free hook identity $[3]_q \cdot ([4]_q [2]_q \cdot 1 \cdot 1) = [4]_q!$ gives classical rank $3$ ($\dim_q(3,1) = q^2 + 1 + q^{-2}$), irreducible on $S_4$ ($\sum_{g \in S_4} \chi(g)^2 = 24 = |S_4|$), but **real orthogonal** ($\sum_{g \in S_4} \chi(g^2) = +24 = +|S_4|$, Frobenius–Schur indicator $+1$, carrying $1$ invariant singlet in $\mathrm{Sym}^2$), Scope-(b) excluded from serving as an exact complex non-self-dual $SU(3)$ fundamental.
   - **Bring cohomology $H^1(\mathcal{B})$ under $S_5 = \mathrm{Aut}(\mathcal{B})$:** Burnside sum $1^2 + 4^2 + 5^2 + 6^2 + 5^2 + 4^2 + 1^2 = 120 = 5!$ exhausts all $7$ irreps of $S_5$ with **zero** degree-3 irreps (`2g = 8 = 4 + 4`).
2. **`2 + 1` Composite Light-Flavour `q`-Deformation Symmetry Breaking (`approximate_two_plus_one_flavour_qdim_breaking`):**
   Following the `2026-12-05` owner ruling (where the exact rank-3 volume datum $W$ is the **colour** fundamental while light flavour $(u, d, s)$ is the approximate $2 + 1$ composite of the single-fibre $U_q(\mathfrak{su}_2)$ isospin doublet $V_{\mathrm{iso}}$ of quantum dimension $[2]_q = q + q^{-1}$ plus the generation-two strange singlet $L_s$ of quantum dimension $1$), we prove over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
   $$q^2 \Bigl( [3]_q - \bigl([2]_q + 1\bigr) \Bigr) = (q - 1)^2 (q^2 + q + 1).$$
   Thus $[2]_q + 1$ and $[3]_q$ coincide at the classical $q = 1$ boundary ($3 = 3$) and split strictly across every local cosmic patch $q(x) > 1$ ($\Delta_{\mathrm{flav}}(q_0) = [3]_{q_0} - ([2]_{q_0} + 1) = 0.032809341825399689649527\ldots$, relative breaking $1.07794049680038696663\ldots\%$ at local ambient patch $q_0$). Any putative exact complex-type 3-dimensional multi-fibre groupoid/gerbe flavour fundamental (`qou-y7vg`) is isolated in the zero-instance carrier `FlavourRankThreeIrrepPremise` (`selected = "none"`).

### 1.2 `qou-apma` — Off-Shell Reeb–Demazure Transient Vertex Flow and Real-`q(x)` Energy-Plane Breit–Wigner Width

1. **Demazure Divided-Difference Kernel & Transient Hecke Wronskian (`demazure_hecke_transient_wronskian_gap`):**
   For $(T - q)(T + q^{-1}) = T^2 - (q - q^{-1})T - 1 = 0$ ($q q^{-1} = 1$), symmetric complete-crystal pairs satisfy $\partial_i(a, a) = (0, 0)$, while a 2-channel eigen-superposition $(c_+, c_-)$ has single-step transfer Wronskian $\det[c, T c] = c_+(-q^{-1} c_-) - c_-(q c_+) = -(q + q^{-1}) c_+ c_- = -[2]_q c_+ c_-$. For $q(x) > 0$, this transient flux vanishes iff $c_+ = 0 \vee c_- = 0$ (closed single-eigenmode crystal).
2. **Counit Off-Shell Annihilation & Energy-Plane Cleared Breit–Wigner Norm (`offshell_counit_projection_and_breit_wigner_energy_plane_norm`):**
   Enforcing the `qou-apma` roast correction — observable patch deformation $q(x) > 1$ is strictly real ($\mathrm{Im}(q(x)) = 0$), so resonance decay width $\Gamma$ enters as $\mathrm{Im}(s_{\mathrm{pole}}) = -M \Gamma$ in the complex Mandelstam **energy/$s$-plane** of the non-self-adjoint Demazure-truncated resolvent $R_q(s)$ — we prove over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` via Gaussian energy pairs (`0` complex analytical imports):
   $$\bigl((s - M^2) + i M\Gamma\bigr)\bigl((s - M^2) - i M\Gamma\bigr) = \bigl((s - M^2)^2 + (M\Gamma)^2,\; 0\bigr), \qquad M\Gamma = \rho_{\mathrm{sink}}\, v_{\mathrm{leak}}^2.$$
   When the Demazure off-diagonal decay leak vanishes ($v_{\mathrm{leak}} = 0$, closed complete crystal), the norm collapses to $(s - M^2)^2$; whenever $\rho_{\mathrm{sink}} > 0$ and $v_{\mathrm{leak}} \neq 0$, $(s - M^2)^2 + (M\Gamma)^2 \ge (M\Gamma)^2 > 0$ for every real $s \in R$ (at local patch benchmark $q_0$ with $\mu_0 = [3]_{q_0}$, $v_{\mathrm{leak}} = h_{q_0}$, $\rho_{\mathrm{sink}} = [2]_{q_0}^{-1}$: $M\Gamma = 0.021734684287460075769135\ldots$, peak floor $(M\Gamma)^2 = 4.723965010755639015497\ldots \times 10^{-4} > 0$).

### 1.3 `qou-10zv` — `ℤ₂` Bar-Parity Torsion Obstruction vs Rank-1 Single-Variable Laurent Bar-Shift Bound

1. **`ℤ₂` Bar-Parity Collision & Even-Sublattice Annihilation (`z2_bar_parity_pigeonhole_and_even_sublattice_collapse`):**
   Zero of the $2^3 = 8$ maps $\{u, d, s\} \to \{\pm 1\}$ are injective, and every multiplicative $\mathbb{Z}_2$ character $\varepsilon : \mathbb{Z}^2 \to R$ ($\varepsilon(w_1 + w_2) = \varepsilon(w_1)\varepsilon(w_2)$, $\varepsilon(w)^2 = 1$) annihilates the entire even Cartan sublattice $2\mathbb{Z} \times 2\mathbb{Z}$ ($\varepsilon(2a, 2b) = 1 = \varepsilon(0, 0)$, collapsing the non-zero isospin root $u - d = (2, 0)$ onto $(0, 0)$).
2. **Laurent Endpoint Bar-Involution & Rank-1 Odd-Eigenspace Theorem (`laurent_bar_degree_involution_and_odd_rank_one_bound`):**
   On single-variable Laurent endpoint-degree pairs $(d_{\max}, d_{\min}) \in \mathbb{Z}^2$ of $f(q) \in R[q, q^{-1}]$, the Kazhdan–Lusztig bar involution $\bar{f}(q) = f(q^{-1})$ acts as $(d_{\max}, d_{\min}) \mapsto (-d_{\min}, -d_{\max})$, decomposing into:
   - bar-even span $d_{\mathrm{span}} = d_{\max} - d_{\min} = \deg_q(f) + \deg_q(\bar{f})$ (fixed under bar), and
   - bar-odd shift $d_{\mathrm{shift}} = d_{\max} + d_{\min} = \deg_q(f) - \deg_q(\bar{f})$ (negated under bar).
   Every $\mathbb{Z}$-linear functional $L(d_{\max}, d_{\min}) = a\,d_{\max} + b\,d_{\min}$ satisfying $L(\bar{p}) = -L(p)$ forces $b = a$, so $L = a \cdot d_{\mathrm{shift}}$ has **$\mathbb{Z}$-rank $1$**. Because particle-antiparticle conjugation negates all additive flavour Cartan charges $(2 I_3, S, C) \mapsto (-2 I_3, -S, -C)$ (rank $2$ on $(u, d, s)$, rank $3$ on $(u, d, s, c)$ with cleared Gell-Mann–Nishijima charges $6 Q = (+4, -2, -2, +4)$), single-variable Laurent bar-degree cannot carry the full flavour Cartan lattice without an independent auxiliary strand/topological grading, isolated in `BarGradeFlavourCartanPremise` (`selected = "none"`).

---

## 2. Scope-(a) / Scope-(b) Classification Table

| Bean | Proved Stage-`T2` `[CommRing R]` Result (`0 sorry`, `0` fit) | Epistemic Scope & Zero-Instance Premise Carrier (`selected = "none"`) |
|---|---|---|
| `qou-8pl3` | Hook identities $\dim_q(2,1) = [2]_q$ (rank $2 \neq 3$) & $\dim_q(3,1) = [3]_q$ (rank $3$, real `FS = +1` on $S_4$); $\mathbf{1} \oplus S^{(2,1)}$ reducible ($2$ `Sym²` singlets); $S_5$ Burnside sum $120$ ($0$ rank-3 irreps); $q^2([3]_q - ([2]_q + 1)) = (q-1)^2(q^2+q+1) > 0$ for $q(x) > 1$. | Scope-(b) exclusions on $S^{(2,1)}$, $\mathbf{1} \oplus S^{(2,1)}$, $S^{(3,1)}$, and $S_5$-equivariant $H^1(\mathcal{B})$ for exact complex $SU(3)$; `FlavourRankThreeIrrepPremise` isolates any multi-fibre groupoid/gerbe 3-irrep (`qou-y7vg`). |
| `qou-apma` | $\partial_i(a,a) = (0,0)$; transient Wronskian $\det[c, Tc] = -[2]_q c_+ c_-$ vanishing iff $c_+ = 0 \vee c_- = 0$; counit off-shell annihilation; real-$q(x)$ energy-plane Gaussian clearing $(s - M^2)^2 + (M\Gamma)^2 \ge (M\Gamma)^2 > 0$ for $\Gamma = \rho v^2 > 0$. | Enforces $\mathrm{Im}(q(x)) = 0$ on observable patches (`width = Im(s_pole)` in the energy plane); specific hadronic/electroweak pole residues remain governed by individual channel probes. |
| `qou-10zv` | $\mathbb{Z}_2$ bar-parity pigeonhole collision on $\{u, d, s\}$ and annihilation of $2\mathbb{Z}^2$; Laurent bar-involution $(d_{\max}, d_{\min}) \mapsto (-d_{\min}, -d_{\max})$ has rank-$1$ bar-odd eigenspace $\mathbb{Z} \cdot (d_{\max} + d_{\min})$. | Scope-(b) rank exclusion against pure $\mathbb{Z}_2$ parity or single-variable Laurent bar-degree carrying rank-$\ge 2$ conjugation-odd Cartan charges alone; `BarGradeFlavourCartanPremise` isolates multi-graded extensions. |

---

## 3. Literature Checked

1. **O. W. Greenberg (1964)**, *Spin and unitary-spin independence in a paraquark model of baryons and mesons*, Phys. Rev. Lett. **13**, 598–602 — approximate $SU(3)_F$ light-flavour symmetry on $(u, d, s)$ distinct from exact colour $SU(3)_c$.
2. **M. Demazure (1974)**, *Désingularisation des variétés de Schubert généralisées*, Ann. Sci. Éc. Norm. Supér. (4) **7**, 53–88; Bull. Sci. Math. (2) **98**, 163–172 — Demazure divided-difference operators $\partial_i$ and incomplete sub-crystal modules.
3. **D. Kazhdan and G. Lusztig (1979)**, *Representations of Coxeter groups and Hecke algebras*, Invent. Math. **53**, 165–184, and **G. Lusztig (1989)**, *Affine Hecke algebras and their graded version*, J. Amer. Math. Soc. **2**, 599–635 — Hecke bar involution $\overline{q} = q^{-1}$, $\overline{T_i} = T_i^{-1}$ and Laurent degree filtrations.
4. **G. Breit and E. Wigner (1936)**, *Capture of slow neutrons*, Phys. Rev. **49**, 519–531 — complex energy-plane resonance pole $s_{\mathrm{pole}} = M^2 - i M \Gamma$ and positive cleared denominator $(s - M^2)^2 + M^2 \Gamma^2$ from open-channel decay coupling.
5. **W. Fulton and J. Harris (1991)**, *Representation Theory: A First Course*, GTM **129**, Springer — hook-length dimension formulas, Burnside character-degree sums on $S_3, S_4, S_5$, and Frobenius–Schur real/complex/quaternionic indicators.
