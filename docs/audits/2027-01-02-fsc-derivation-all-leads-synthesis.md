# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation: Complete Audit & Synthesis of Leads A–E

Date: 2027-01-02. Branch: `claude/fsc-derivation-leads-2027-01-02`. Work item: `qou-vwl3`.
Pre-registration commit: `a84486fb34a` (`docs/audits/2027-01-02-fsc-all-leads-preregistration.md`), committed **before** any symbolic or numerical script was executed.
Status: **Research synthesis (no paper pages or `ACCURACY.md` modified).**

---

## 0. Executive Summary & Classification Table

Every pre-registered lead (A1–A3, B1–B4, C1–C3, D1–D3, E) was evaluated using exact symbolic algebra over $\mathbb{Q}(q)$ (`sympy` / `DomainMatrix`, zero `float64`) and 70-digit `mpmath` at the proton-pinned $q_0 = 1.1099785827513808\ldots$ (`CODATA 2022` $1/\alpha_{\mathrm{EM}} = 137.035999177(21)$).

| Lead | Construction / Mechanism Tested | Verdict | Exact Key Identity / Obstruction |
|---|---|---|---|
| **A1** | Photon jet $W = \operatorname{span}\{\sigma_0,\sigma_1,V\}$ Frobenius/star Gram in $H_3(q)$ | **NO-GO PROVED** | $\det G_W^{\mathrm{rev}} = \frac{(q^4+1)^2[3]_q^2}{q^2[2]_q^6}$, $\det C_W^{\mathrm{rev}} = \frac{[3]_q^4}{[2]_q^8}$; finite $k(1) > 0$, bar-even, relative action weight unfixed |
| **A2** | Curvature 2-form $F(x,y)=[x,y]$ on $W \wedge W$ + Dirac $\mathcal{D}$ coupling law | **NO-GO PROVED** | $K_{\mathrm{rev}} > 0$, $\operatorname{tr}(K_{\mathrm{rev}}) = \frac{2[3]_q^2}{[2]_q^2}$, $\det(K_{\mathrm{rev}}) = \frac{2[3]_q^4}{[2]_q^6}$; $1/\alpha \sim k(1)(q-1)^{-1\text{ or }-2} \to \infty$ as $q \to 1$; 3 distinct eigenvalues; relative action weight unfixed |
| **A3** | Two-strand Koszul Dirac bicomplex $K_M(V)\otimes K_N(W)$ torsion | **NO-GO PROVED** | **Universal Vanishing Theorem:** $E_q(K_M(V)\otimes K_N(W)) = E_q(V)\chi_q(W) + \chi_q(V)E_q(W) \equiv 0$ for ALL $M,N \ge 1$ and all $(d,e)$ |
| **B1** | Electron word $e^- = \sigma_0\sigma_1\sigma_0$ × photon $\gamma(\varphi)$ in $H_3(q)$ | **NO-GO PROVED** | $\operatorname{tr}_{(2,1)}(e^-) = 0 \implies e^-$ projects 100% onto spin-$3/2$; $\operatorname{tr}_M(e^- V)/\operatorname{tr}_M(e^-) \equiv 1$ for all $q$ |
| **B2** | Two-electron braided exchange in $H_6(q)$ (single-strand, full 18-crossing Hopf link $C_{3,3}^2$, seam vertex) | **NO-GO PROVED** | **Exact Collapse Theorem:** $\mathcal{A}_{\mathrm{Hopf}}(q) = q^9\frac{[16]_q}{[4]_q^2}$, $\mathcal{A}_{\sigma_2^2}(q) = q\frac{[4]_q}{[2]_q^2}$, $\mathcal{A}_{V_{\mathrm{seam}}}(q) = \frac{q^3}{[4]_q}$; no $\Phi_9,\Phi_{18},\Phi_5,\Phi_{10},\Phi_{20}$ factor ever appears; $1/(\mathcal{A}_{\mathrm{framed}}-1) \sim (q-1)^{-1}$ |
| **B3** | Backup trefoil exchange in $H_4(q)$ & ribbon $S$-matrix | **NO-GO PROVED** | Trefoil $\sigma_1^2$ equals 3-strand electron $\sigma_2^2$; ribbon $S_{\mathrm{norm}}-1 \sim O((q-1)^2)$ ($1/(S_{\mathrm{norm}}-1) \in \{61.29, 12.13, 2.22\}$ at $q_0$) |
| **C1** | Connes Dixmier trace / spectral zeta residue ($f_0 = 1$) in `thm:generic-qou-completeness` item 5 | **NO-GO PROVED** ($f_0=1$); **REDUCED TO 1 EXACT GAP** (general $f_0$) | $f_0=1$ gives $1/\alpha(0) = 27.33$ (Reading A, $5.01\times$ miss) or $30.73$ (Reading B, $4.46\times$ miss). General spectral action reduces $\alpha_{\mathrm{EM}}$ cleanly to **1 gap:** $f_0 \approx 16.655$ (Reading B) or $33.310$ (Reading A) at $\mu_{12}$ |
| **C2** | Cutoff-free $q$-Dirac monopole energy $E_q(n)$ on $S^2_q = SU_q(2)/U(1)$ | **NO-GO PROVED** | $h_{\mathrm{Haar}}(1)=1$ eliminates $l_0$, but $E_q(n)/E_q(1) = [n]_q^2$ or $[n]_{q^{-2}}^2$ violates $Q^2$ scaling ($4.044$ or $3.282$ vs $4$ at $n=2$), $E_q(1) = O(1)$, and 2D $\to$ 4D fails N4 |
| **C3** | Analytic / Quillen torsion Hessian on Bring's surface $\Sigma_4$ | **NO-GO PROVED** | Cutoff-free Quillen curvature $= -\frac{i}{2\pi}\omega_\Theta$ on flat $U(1)$ bundles $J(\Sigma_4)$, but topological 2D (Chern number $1$, $O(1)$), fails 4D N4 |
| **D1** | Spin-1/2 + Spin-1 ($W^\pm$) EM vacuum-polarization cancellation | **NO-GO PROVED** | **Exact Parity Theorem:** $\beta_0^{\mathrm{EM}} = 0 \iff 2N_g(r_V+1)^2 = 21r_V$, impossible for every odd $r_V$ and $N_g \in \mathbb{Z}$! For SM, $\beta_0^{\mathrm{EM}} = +\frac{11}{6\pi} > 0$ (screening even with $W^\pm$!) |
| **D2** | Pre-registered QOU bare cutoff scales $\mu_1\dots\mu_7$ vs SM RG & bare candidates | **NO-GO PROVED** (all 5 canonical $\nu$); **TIGHT WINDOW** for `#22858`/`#22869` | Required $1/\alpha_{\mathrm{bare}}(\mu) \in [105.12, 136.72]$ for $\mu \in [m_e/\hbar_{q_0}, M_{\mathrm{Pl}}]$. Landau pole at $10^{97.3}\text{ GeV}$. All canonical $\nu \in \{1,2,\pi,2\pi,4\pi\}$ ruled out! Forces $\nu \in [8.23, 10.70]$ ($f \in [0.0467, 0.0608]$) |
| **D3** | Yekutieli holonomy on Bring's 240-(2,4,5) tiling vs $\mu_1 = 1/(8\pi)$ | **NO-GO PROVED** | Triangle area $\pi/20$, $\mathrm{Area}(\Sigma_4)=12\pi$; ratio $(1/(8\pi))/(\pi/20) = 5/(2\pi^2)$; $\mu_1$ requires Clause A ($a_0=1/(4\pi)$) + $\Phi$ (`GermPeriodShare`) |
| **E** | Structural audit of $q[9]_q[10]_q$ vs axiom-derived functionals | **ROUTE 1: SELECTED IR ANSATZ**; **ROUTE 2: 2 EXACT PORTALS** | 11 independent obstructions isolate $q[9]_q[10]_q$ as a selected IR ($q^2=0$) ansatz; first-principles derivation collapses to exactly **2 irreducible 1-gap portals** (§6) |

---

## 1. Lead A — Photon Jet $W$, Frobenius/Curvature Gram, and Two-Strand Koszul Bicomplex

Script: [`docs/audits/scripts/fsc_lead_a_photon_jet_koszul.py`](scripts/fsc_lead_a_photon_jet_koszul.py) (exact over $\mathbb{Q}(q)$ + 70-dps `mpmath`; all internal Hecke, braid, Markov-cyclicity, `PhotonJet.lean`, and `frobenius-gram-matrix.md` cross-checks pass identically).

### 1.1 Exact Star-Involution Clarification & Gram Matrices on $W = \operatorname{span}\{\sigma_0, \sigma_1, V\}$ (A1)

- **Algebraic clarification:** Over $\mathbb{Q}(q)$ with $q$ fixed, the linear map $\sigma_i \mapsto \sigma_i^{-1}$ is **not** an algebra anti-homomorphism of $H_3(q)$ for $h = q - q^{-1} \neq 0$, because $(\sigma_i^{-1})^2 = -h\sigma_i^{-1} + 1 \neq h\sigma_i^{-1} + 1$. The two genuine anti-automorphisms of $H_3(q)$ are:
  1. the $\mathbb{Q}(q)$-linear **word reversal** $T_w^{\mathrm{rev}} = T_{w^{-1}}$ (which fixes $1, \sigma_0, \sigma_1, e^-$ and swaps $L_+ \leftrightarrow L_-$; used in `markov-gram-star-positive-proof.md`), and
  2. the **bar-semilinear inverse** $\beta\rho$ ($q \mapsto q^{-1}$, $\sigma_i \mapsto \sigma_i^{-1}$).
- Under Convention D ($z = q^3/(q^2+1)$) and word-reversal $T_w^{\mathrm{rev}}$, the $3\times 3$ photon Gram $G_W^{\mathrm{rev}}(x,y) = \operatorname{tr}_M(x^{\mathrm{rev}} y)$ and connected variance $C_W^{\mathrm{rev}}(x,y) = \operatorname{tr}_M(x^{\mathrm{rev}} y) - \operatorname{tr}_M(x^{\mathrm{rev}})\operatorname{tr}_M(y)$ are **strictly positive-definite** for all real $q > 0$, with exact closed forms (writing $[3]_q = q^2 + 1 + q^{-2} = (q^4+q^2+1)/q^2$ and $[2]_q = q + q^{-1}$):
  $$\operatorname{tr}(G_W^{\mathrm{rev}}) = \frac{(q^4+1)(3q^4+2q^2+1)}{q^2(q^2+1)^2} \xrightarrow{q\to 1} 3, \qquad \det(G_W^{\mathrm{rev}}) = \frac{(q^4+1)^2[3]_q^2}{q^2[2]_q^6} \xrightarrow{q\to 1} \frac{9}{16},$$
  $$\operatorname{tr}(C_W^{\mathrm{rev}}) = \frac{[3]_q(q^8+3q^6+5q^4+3q^2+1)}{(q^2+1)^4} \xrightarrow{q\to 1} \frac{39}{16}, \qquad \det(C_W^{\mathrm{rev}}) = \frac{[3]_q^4}{[2]_q^8} \xrightarrow{q\to 1} \frac{81}{256}.$$
- On the 2-dimensional centered photon subspace $W_0 = W \cap \ker\operatorname{tr}_M = \operatorname{span}\{\sigma_0-\sigma_1,\, V - (z-h)\sigma_0\}$:
  $$\det(G_{W_0}^{\mathrm{bil}}) = \frac{q^2(q^4-2)[3]_q^2}{[2]_q^6} \xrightarrow{q\to 1} -\frac{9}{64} \quad (\text{reproducing the } q^4=2 \text{ SO(1,1)/SO(2) signature flip of } \text{2026-11-25}),$$
  $$\det(G_{W_0}^{\mathrm{rev}}) = \frac{[3]_q^2(q^6+2q^4+2q^2+2)}{q^2[2]_q^6} \xrightarrow{q\to 1} \frac{63}{64} > 0.$$
- On the quotient $\operatorname{gr}_2 H_3 = \operatorname{span}\{L_-, e^-\}$ modulo $F_1 = \operatorname{span}\{1, \sigma_0, \sigma_1, V\}$ inside the 5-dimensional non-degenerate quotient $H_3/\operatorname{rad}(G^{\mathrm{rev}})$:
  $$\mathrm{Schur}(L_- \mid F_1) = \frac{q^4+1}{(q^2+1)^2} \xrightarrow{q\to 1} \frac{1}{2}, \qquad \mathrm{Schur}(e^- \mid F_1) = q^2\frac{q^4+1}{(q^2+1)^2} = q^2\,\mathrm{Schur}(L_- \mid F_1).$$

### 1.2 Curvature 2-Form $F(x,y) = [x,y]$ on $W \wedge W$ & Dirac Coupling Test (A2)

- The image $[W, W] = \operatorname{span}\{[\sigma_0,\sigma_1],\, [\sigma_0, V],\, [\sigma_1, V]\}$ has rank **3**, exhausting the entire commutator subspace $[H_3, H_3]$ (the traceless $\mathfrak{sl}_2$ of the reflection block), and satisfies $\operatorname{tr}_M(F) = 0$ identically.
- The canonical curvature Gram matrix $K_{\mathrm{rev}}(X, Y) = \operatorname{tr}_M(F(X)^{\mathrm{rev}} F(Y))$ is **strictly positive-definite** for all real $q > 0$ (at $q_0$, eigenvalues $\{0.722354,\, 1.568650,\, 2.291004\}$; at $q=1$, $\{3/4, 3/2, 9/4\}$), with exact invariants:
  $$\operatorname{tr}(K_{\mathrm{rev}}) = \frac{2[3]_q^2}{[2]_q^2} \xrightarrow{q\to 1} \frac{9}{2}, \qquad \det(K_{\mathrm{rev}}) = \frac{2[3]_q^4}{[2]_q^6} \xrightarrow{q\to 1} \frac{81}{32}.$$
  (The braided $q^{\pm 1}$-commutators $[x,y]_{q^{\pm 1}} = xy - q^{\pm 1} yx$ have the same $q\to 1$ limits $\operatorname{tr} \to 9/2$, $\det \to 81/32$.)
- Substituting canonical kinetic norms $k(q)$ into `#22858`'s full twisted Dirac operator laws $\alpha = (q-1)/k$ (Law 1: $v = 1/k$) and $\alpha = q h_{\mathcal{D}}^2 / k = (q-1)^2/(q k)$ (Law 2: $v = h_{\mathcal{D}}/k$, $h_{\mathcal{D}} = 1 - q^{-1}$) at $q_0$:

| Canonical norm $k(q)$ | $k(1)$ | $k(q_0)$ | Law 1: $k/(q_0-1)$ | Law 2: $q_0 k/(q_0-1)^2$ |
|---|---:|---:|---:|---:|
| $\operatorname{tr}(G_W^{\mathrm{bil}})$ | $9/4$ | $2.53637$ | $23.062$ | $232.762$ |
| $\operatorname{tr}(G_W^{\mathrm{rev}})$ | $3$ | $3.28908$ | $29.907$ | $301.837$ |
| $\operatorname{tr}(C_W^{\mathrm{rev}})$ | $39/16$ | $2.47715$ | $22.524$ | $227.326$ |
| $\operatorname{tr}(K_{\mathrm{rev}})$ | $9/2$ | $4.58201$ | $41.663$ | $420.489$ |
| $\frac{1}{3}\operatorname{tr}(K_{\mathrm{rev}})$ (mean curv. eig.) | $3/2$ | $1.52734$ | $13.888$ | $140.163$ |
| $\mathrm{Schur}(L_- \mid F_1)$ | $1/2$ | $0.50540$ | $4.595$ | $46.381$ |
| $\mathrm{Schur}(e^- \mid F_1)$ | $1/2$ | $0.62268$ | $5.662$ | $57.143$ |

- **Verdict A1–A2 (NO-GO PROVED):** Even though $\sigma_i^2 = h\sigma_i + 1$ locks the internal scale of $W \subset H_3(q)$ (unlike a Lie algebra), Lead A fails as a derivation of $\alpha_{\mathrm{EM}}$ for **three independent reasons**:
  1. *Wrong $q \to 1$ scaling:* every canonical $k(q)$ has finite positive $k(1)$, so $1/\alpha(q)$ diverges as $(q-1)^{-1}$ (Law 1) or $(q-1)^{-2}$ (Law 2), never approaching $90$ (or any finite constant).
  2. *Unfixed relative action weight:* the canonical action $\mathfrak{S}_q = q\operatorname{tr}(R_\int) + \operatorname{tr}(\mathcal{D}^2) + \psi^*\mathcal{D}\psi$ has no quadratic curvature term, so attaching $\kappa_{\mathrm{YM}} \operatorname{tr}_M(F^{\mathrm{rev}} F)$ still leaves the relative normalization $\kappa_{\mathrm{YM}}$ against $\psi^*\mathcal{D}\psi$ free.
  3. *Anisotropy:* $K_{\mathrm{rev}}$ has three distinct eigenvalues $\{0.722, 1.569, 2.291\}$, so selecting $\frac{1}{3}\operatorname{tr}(K_{\mathrm{rev}})$ (which lands at $140.163$, $2.3\%$ off CODATA) is neither unique nor derived.

### 1.3 Two-Strand Koszul Dirac Bicomplex $K_M(V) \otimes K_N(W)$ — Universal Torsion Vanishing Theorem (A3)

- By `folio/meqou-foundations/dynamics-of-the-vacuum/koszul-dirac.md`, on a single strand $X$ of rank $d$, the Koszul Dirac operator $D_X = d + \partial$ satisfies $D_X^2 = \langle N \rangle = r^{N-1}[N]_q$ uniformly on $K_N(X) = \bigoplus_{j=0}^{\min(d,N)} S^{N-j}(X) \otimes \Lambda^j(X)$, and for every $N \ge 1$ the complex is exact with vanishing Euler characteristic $\chi(K_N(X)) = \chi_q(K_N(X)) = 0$.
- For the single-strand complex, the Ray–Singer torsion exponent $E(d, N) = \sum_{j} (-1)^j j \dim K^{N-j, j}$ is $-d$ classically (for every $N \ge 1$) and nonzero in $q$-dimension (e.g. $-(q^2+1)/q$ for $V, N=1$; $-[3]_q$ for $W, N=1$).
- **Theorem (Universal Two-Strand Koszul Torsion Vanishing — NO-GO PROVED):** On the two-strand Koszul bicomplex $K_M(V) \otimes K_N(W)$ with total exterior degree $j = j_V + j_W$ and total Dirac operator $D_{\mathrm{tot}} = D_V \otimes 1 + \Gamma_V \otimes D_W$ ($D_{\mathrm{tot}}^2 = \langle M \rangle_V + \langle N \rangle_W$), for **every** pair of strand ranks $(d, e)$ and **every** interior bidegree $M \ge 1, N \ge 1$:
  $$E_q\bigl(K_M(V) \otimes K_N(W)\bigr) = \sum_{j_V, j_W} (-1)^{j_V+j_W} (j_V + j_W) d_{j_V} e_{j_W} = E_q(K_M(V))\,\chi_q(K_N(W)) + \chi_q(K_M(V))\,E_q(K_N(W)) = 0 + 0 = 0.$$
  Verified identically over $\mathbb{Q}(q)$ for $(d,e) = (2,3)$ across all $1 \le M, N \le 6$. Only the degenerate boundary axes ($M=0$ or $N=0$) have non-trivial torsion, reducing to a single strand. Thus the two-strand Koszul bicomplex torsion is **identically trivial ($= 1$)** in every coupled bidegree $(M, N) \ge (1, 1)$.

---

## 2. Lead B — Electron Word $e^- = \sigma_0 \sigma_1 \sigma_0$, Hopf-Link Closure, and Multi-Strand Exchange in $H_3(q), H_4(q), H_6(q)$

Script: [`docs/audits/scripts/fsc_lead_b_electron_hopf_exchange.py`](scripts/fsc_lead_b_electron_hopf_exchange.py) (exact `DomainMatrix` over $\mathbb{Q}(q)$ in Young's seminormal form on all irreps of $H_3(q)$, all 2-row irreps of $H_4(q)$ and $H_6(q)$; all Hecke/braid/far-commutation relations and Convention D trace weights $w_\lambda = \dim_q(V_\lambda)/[2]_q^n$ verified identically).

### 2.1 Exact Electron–Photon Collapse in $H_3(q)$ (B1)

- **Exact Projection Theorem:** On the 2-dimensional reflection irrep $(2,1)$ of $H_3(q)$, $\operatorname{tr}_{(2,1)}(\sigma_0\sigma_1\sigma_0) = 0$ identically. Because Convention D assigns weight $0$ to $(1,1,1)$, the electron word $e^- = \sigma_0\sigma_1\sigma_0$ projects **100% purely onto the symmetric spin-$3/2$ channel $(3)$** under $\operatorname{tr}_M$:
  $$\operatorname{tr}_M(e^-) = \frac{q^3(q^4+1)}{(q^2+1)^2} = q^3 \frac{[4]_q}{[2]_q^3} \xrightarrow{q\to 1} \frac{1}{2}.$$
- **Exact Electron–Photon Overlaps:**
  - Single-strand overlap: $\dfrac{\operatorname{tr}_M(e^- \sigma_0)}{\operatorname{tr}_M(e^-)} = \dfrac{\operatorname{tr}_M(e^- \sigma_1)}{\operatorname{tr}_M(e^-)} = \dfrac{q^6 + q^2 - 1}{q(q^4+1)} \xrightarrow{q\to 1} \dfrac{1}{2}$.
  - **Photon vertex $V = \sigma_0 \sigma_1^{-1}$ overlap:**
    $$\frac{\operatorname{tr}_M(e^- \cdot V)}{\operatorname{tr}_M(e^-)} = \mathbf{1} \qquad \text{identically for every } q!$$
    (In $(3)$, $V$ acts as $q \cdot q^{-1} = 1$, and $\operatorname{tr}_{(2,1)}(e^- V) = 0$.)
  - Compton conjugated shift $\operatorname{tr}_M(e^- V (e^-)^{-1} V) - \operatorname{tr}_M(V^2) = -\dfrac{(q^4-3q^2+1)[3]_q}{[2]_q^2} \xrightarrow{q\to 1} \dfrac{3}{4}$ ($O(1)$).

### 2.2 Exact Two-Electron Braided Exchange Collapse Theorem in $H_6(q)$ (B2)

Place electron A on strands $\{1,2,3\}$ ($e_A = \sigma_0\sigma_1\sigma_0$) and electron B on strands $\{4,5,6\}$ ($e_B = \sigma_3\sigma_4\sigma_3$) inside $H_6(q)$. Verified: unlinked factorization $\operatorname{tr}_M(e_A e_B) = \operatorname{tr}_M(e^-)^2$ and Reidemeister-I framing factor $z_D [2]_q = q^2$ (so writhe $W$ is normalized by $q^{-2W}$).

| Exchange Operator $\mathcal{M} \in H_6(q)$ | Writhe $W$ | Exact Raw Ratio $\mathcal{A}(q) = \frac{\operatorname{tr}_M(e_A e_B \mathcal{M})}{\operatorname{tr}_M(e^-)^2}$ | Exact Framed Ratio $q^{-2W}\mathcal{A}(q)$ | Leading $q = 1+\epsilon$ of $(\text{Framed}-1)$ | Framed at $q_0$ ($1/(\text{Fr}-1)$) |
|---|---:|---|---|---|---|
| Single-strand $\sigma_2^2$ | $+2$ | $\dfrac{q^4+1}{q^2+1} = q\dfrac{[4]_q}{[2]_q^2}$ | $\dfrac{q^4+1}{q^4(q^2+1)}$ | $-3\epsilon + \frac{15}{2}\epsilon^2$ | $0.74316$ ($-3.894$) |
| Neg. single-strand $\sigma_2^{-2}$ | $-2$ | $\dfrac{q^4+1}{q^2(q^2+1)}$ | $\dfrac{q^2(q^4+1)}{q^2+1}$ | $+3\epsilon + \frac{9}{2}\epsilon^2$ | $1.38986$ ($+2.565$) |
| **Full 3-strand Hopf link $C_{3,3}^2$** | $+18$ | $\dfrac{(q^8+1)(q^{16}+1)}{(q^2+1)(q^4+1)} = q^9\dfrac{[16]_q}{[4]_q^2}$ | $\dfrac{(q^8+1)(q^{16}+1)}{q^{36}(q^2+1)(q^4+1)}$ | $-27\epsilon + \frac{831}{2}\epsilon^2$ | $0.08669$ ($-1.095$) |
| Seam strand $\sigma_2$ | $+1$ | $\dfrac{q^3}{q^2+1} = z_D$ | $\dfrac{q}{q^2+1} = \dfrac{1}{[2]_q}$ | $-\frac{1}{2} - \frac{1}{4}\epsilon^2$ | $0.49729$ ($-1.989$) |
| Seam photon vertex $\sigma_2\sigma_3^{-1}$ | $0$ | $\dfrac{q^6}{(q^2+1)(q^4+1)} = \dfrac{q^3}{[4]_q}$ | $\dfrac{q^3}{[4]_q}$ | $-\frac{3}{4} + \frac{3}{4}\epsilon$ | $0.33276$ ($-1.499$) |

**Remarkable Algebraic Identity (Exact Collapse Theorem):** Because $e_A$ and $e_B$ project purely onto the spin-$3/2$ representation $V_{3/2}$ ($d=4$), the 18-crossing full 3-strand electron–electron Hopf link in $H_6(q)$ collapses **identically** (up to $q^9$) to the $U_q(\mathfrak{sl}_2)$ ribbon Hopf-link $S$-matrix ratio $S_{3/2, 3/2}/S_{0, 3/2}^2 = [16]_q/[4]_q^2$, while the single-strand bridge $\sigma_2^2$ collapses identically (up to $q^1$) to $S_{1/2, 1/2}/S_{0, 1/2}^2 = [4]_q/[2]_q^2$!

### 2.3 Backup Trefoil in $H_4(q)$ & Ribbon $S$-Matrix (B3–B4)

- Backup trefoil $e_{\mathrm{tref}} = \sigma_0^3 \in H_4(q)$: single-strand bridge $\sigma_1^2$ gives the **exact same** ratio $(q^4+1)/(q^2+1)$ as the 3-strand electron; full 2-strand Hopf link $C_{2,2}^2$ ($W=+8$) gives $\text{Framed}-1 = -12\epsilon + 102\epsilon^2 + O(\epsilon^3)$ ($= 0.33584$ at $q_0$).
- Pure $U_q(\mathfrak{sl}_2)$ ribbon $S$-matrix ratios $S_{j_1, j_2}/(S_{0, j_1} S_{0, j_2}) = [d_1 d_2]_q/([d_1]_q [d_2]_q)$ for $(d_1, d_2) \in \{(2,2), (2,4), (4,4)\}$ satisfy $S_{\mathrm{norm}} - 1 \sim \frac{3}{2}\epsilon^2, \frac{15}{2}\epsilon^2, \frac{75}{2}\epsilon^2$, giving $1/(S_{\mathrm{norm}}-1) = 61.290,\, 12.126,\, 2.221$ at $q_0$.
- **Verdict Lead B (NO-GO PROVED):**
  1. **Cyclotomic obstruction against $q[9]_q[10]_q$:** Every denominator/numerator cyclotomic factor of the exact $H_3, H_4, H_6$ electron exchange amplitudes has order in $\{4, 6, 8, 16, 32\}$; **none of the cyclotomic factors of $[9]_q$ ($\Phi_9, \Phi_{18}$) or $[10]_q$ ($\Phi_5, \Phi_{10}, \Phi_{20}$) ever occurs.**
  2. **$q \to 1$ and magnitude obstruction:** All framing-corrected double-crossing amplitudes satisfy $\mathcal{A}_{\mathrm{framed}} - 1 = O(q - 1)$ (or $O((q-1)^2)$ for ribbon $S$), so their inverses diverge as $(q-1)^{-1}$ or $(q-1)^{-2}$ as $q \to 1$, and evaluate to $O(1)\text{–}O(61)$ at $q_0$, never $\approx 137$.

---

## 3. Lead C — Spectral Action (Dixmier Trace $f_0 = 1$), Cutoff-Free $S^2_q$ Monopole, and Bring Analytic Torsion

Script: [`docs/audits/scripts/fsc_lead_c_d_spectral_monopole_running.py`](scripts/fsc_lead_c_d_spectral_monopole_running.py) (exact symbolic + 70-dps `mpmath`).

### 3.1 Connes Dixmier Trace / Zeta Residue ($f_0 = 1$) in `thm:generic-qou-completeness` Item 5 (C1)

From `thm:generic-qou-completeness` item 5 and `2027-01-02-quartic-canonical-action-proposal.md` §11:
$$\frac{1}{\alpha_{\mathrm{EM}}(\Lambda)} = \frac{2}{3\pi}\, f_0\, \operatorname{Tr}(Q^2), \qquad \sin^2\theta_W(\Lambda) = \frac{3}{8}, \qquad \frac{1}{\alpha_2(\Lambda)} = \frac{1}{\alpha_3(\Lambda)} = \frac{f_0}{4\pi}\operatorname{Tr}(Q^2).$$
Using exact 1-loop SM RG running ($b_1 = 41/10$, $b_2 = -19/6$, $b_3 = -7$, $b_{\mathrm{EM}} = \frac{5}{3}b_1 + b_2 = \frac{11}{3}$) from PDG 2024 inputs at $M_Z = 91.1876\text{ GeV}$ ($\hat{\alpha}^{-1}(M_Z) = 127.951$, $\sin^2\hat{\theta}_W(M_Z) = 0.23122$, $\alpha_s(M_Z) = 0.1180$):
- Scale where $\sin^2\theta_W = 3/8$ ($\alpha_1 = \alpha_2$): $\mu_{12} = 1.0309 \times 10^{13}\text{ GeV}$, with $1/\alpha_2(\mu_{12}) = 42.412$ and $1/\alpha_{\mathrm{EM}}(\mu_{12}) = 113.099$.
- Scale where $g_2 = g_3$: $\mu_{23} = 9.7104 \times 10^{16}\text{ GeV}$, with $1/\alpha_2(\mu_{23}) = 47.024$ and $1/\alpha_{\mathrm{EM}}(\mu_{23}) = 107.759$.

Testing the parameter-free Dixmier trace / exponential heat-kernel normalization $f_0 = 1$:

| Trace Reading | $\operatorname{Tr}(Q^2)$ | $1/\alpha_{\mathrm{EM}}(\Lambda)$ at $f_0=1$ | Run to $q^2=0$ from $\mu_{12}$ | Miss vs CODATA $137.036$ | Required $f_0$ at $\mu_{12}$ ($\mu_{23}$) |
|---|---:|---:|---:|---:|---:|
| **Reading A** ($E = M$, return arc) | $16$ | $32/(3\pi) = 3.3953$ | **$27.333$** | **$5.014\times$ too small** | $33.310$ ($31.738$) |
| **Reading B** ($E = M \oplus M^*$, CCM 2007) | $32$ | $64/(3\pi) = 6.7906$ | **$30.728$** | **$4.460\times$ too small** | $16.655$ ($15.869$) |

- **Verdict C1:** Setting $f_0 = 1$ (Dixmier trace / zeta residue) is **NO-GO PROVED** (misses CODATA by $4.5\text{–}5.0\times$). With general $f_0$, the spectral action is **REDUCED TO 1 EXACT GAP**: a QOU rule fixing the spectral cutoff moment $f_0$ (e.g. $f_0 \approx 16.66$ in Reading B).

### 3.2 Cutoff-Free $q$-Dirac Monopole Energy on $S^2_q = SU_q(2)/U(1)$ (C2)

- Using the book's exact $O_q(SU(2))$ Haar state $h(\zeta^m) = (-q)^m(1-q^2)/(1-q^{2(m+1)})$ (`OqSU2CartanPairingNondegenerate.lean` line 25; verified $h(1)=1$, $h(\zeta) = -1/[2]_q$, $h(\zeta^m) \to (-1)^m/(m+1)$) and Woronowicz's 3D left-covariant calculus, the canonical charge-$n$ monopole curvature $F_n$ on $SU_q(2) \to S^2_q$ is $SU_q(2)$-invariant, so $h_{\mathrm{Haar}}(1) = 1$ yields a cutoff-free Yang–Mills norm.
- **Verdict C2 (NO-GO PROVED — 2 obstructions):**
  1. *Violation of $Q^2$ scaling:* $E_q(n)/E_q(1) = [n]_q^2$ (symmetric) or $[n]_{q^{-2}}^2$ (Woronowicz). At $n = 2, q_0$, these give $4.0437$ and $3.2821$ instead of $2^2 = 4$ (and at $n = 3$, $9.2641$ and $6.1031$ vs $9$), independently confirming `#22803`'s sphere-level charge-$Q^2$ contradiction.
  2. *Normalization & 2D-to-4D (N4) obstruction:* $h_{\mathrm{Haar}}(1) = 1$ divides out $\mathrm{Area}(S^2) = 4\pi R^2$, leaving $E_q(1) = O(1)$ ($1$ or $q^{\pm 2}$) and carrying 2D scaling rather than a dimensionless 4D Yang–Mills coupling.

### 3.3 Analytic / Quillen Torsion Hessian on Bring's Surface $\Sigma_4$ (C3)

- By the Bismut–Gillet–Soulé / Quillen curvature theorem, on the moduli space $\mathrm{Pic}^0(\Sigma_4) \cong J(\Sigma_4)$ of flat $U(1)$ connections on Bring's surface, $\partial\bar{\partial}\ln\|\cdot\|_{\mathrm{Quillen}}^2 = -\frac{i}{2\pi}\omega_\Theta$ is cutoff-free and $S_5$-invariant (uniquely scalar by Schur's lemma on the irreducible 4-dim $H^{1,0}(\Sigma_4)$).
- **Verdict C3 (NO-GO PROVED):** This curvature is the topological polarization of $J(\Sigma_4)$ (Chern number $1$, $O(1)$ constant $\sim 1/(2\pi)$) on 2D flat connections, not a 4D $F_{\mu\nu}^2$ kinetic term; lifting 2D to 4D re-introduces the N4 dimensional obstruction.

---

## 4. Lead D — Spin-1/2 + Spin-1 No-Go Theorem, QOU Cutoff Scale $l_0$ Audit, & Yekutieli Holonomy

Script: [`docs/audits/scripts/fsc_lead_c_d_spectral_monopole_running.py`](scripts/fsc_lead_c_d_spectral_monopole_running.py).

### 4.1 Exact Spin-1/2 + Spin-1 Electromagnetic Beta-Function No-Go Theorem (D1)

Both `2026-12-29-charged-strand-response.md` §4 and `2027-01-02-a-coupling-induced-by-matter.md` §4 left open whether charged spin-1 bosons ($W^\pm$, whose logarithm has opposite sign to fermions) can cancel the spin-1/2 vacuum-polarization logarithm so that the matter-induced term becomes constant or matches $q[9]_q[10]_q$.

**Theorem (Exact Parity Obstruction for Spin-1/2 + Spin-1 EM Running — NO-GO PROVED):**
For a generic QOU with colour rank $r_V$, $N_g$ generations ($\sum_{\mathrm{Dirac,1\,gen}} N_c Q^2 = \frac{(r_V+1)^2}{2 r_V}$), $n_W$ charged spin-1 bosons ($W^\pm$), and $n_H$ charged scalars:
$$\pi\,\beta_0^{\mathrm{EM}}(r_V, N_g, n_W, n_H) = \frac{N_g (r_V + 1)^2}{3 r_V} - \frac{7}{2} n_W + \frac{1}{6} n_H.$$
Setting $n_W = 1, n_H = 0$:
$$\beta_0^{\mathrm{EM}} = 0 \;\Longleftrightarrow\; 2 N_g (r_V + 1)^2 = 21 r_V.$$
For **every odd colour rank $r_V$** (forced by Witten's $\mathrm{SU}(2)$ anomaly and integer baryon charges in `thm:generic-qou-completeness` item 1) and **every integer $N_g \in \mathbb{Z}$**, the right-hand side $21 r_V$ is **odd**, while the left-hand side $2 N_g (r_V + 1)^2$ is divisible by **$8$** (even). Therefore:
1. $\beta_0^{\mathrm{EM}}(r_V, N_g, 1, 0) \neq 0$ identically for all odd $r_V$ and all $N_g \in \mathbb{Z}$.
2. In the Standard Model ($r_V = 3, n_W = 1, n_H = 0$), $\pi\beta_0^{\mathrm{EM}}(N_g) = \frac{32 N_g - 63}{18}$: anti-screening ($-31/(18\pi)$) at $N_g = 1$, and strictly screening for all $N_g \ge 2$, with **$\beta_0^{\mathrm{EM}}(3) = +\frac{11}{6\pi} > 0$** (matching $\frac{1}{2\pi}(\frac{5}{3}b_1 + b_2) = \frac{11}{6\pi}$!). Adding any $n_H \ge 0$ charged scalars increases screening to $\frac{33 + 3 n_H}{18\pi} \ge \frac{11}{6\pi} > 0$.
3. **Consequence:** Even WITH spin-1 $W^\pm$ bosons, the Standard Model electromagnetic logarithm NEVER cancels. This unconditionally closes the spin-1 loophole left open by `#22858` and `2026-12-29-charged-strand-response.md`.

### 4.2 Pre-Registered QOU Bare Cutoff Scales $\mu_1 \dots \mu_7$ vs Exact SM Running (D2)

Using 70-dps 1-loop SM running calibrated to PDG 2024 ($\alpha_{\mathrm{OS}}^{-1}(M_Z) = 128.946$, $\hat{\alpha}_{\overline{\mathrm{MS}}}^{-1}(M_Z) = 127.951$, $\Delta_{\mathrm{SM}}$ above $M_Z$ with $17/(18\pi)$ for $M_Z < \mu < m_t$ and $11/(6\pi)$ for $\mu > m_t$):

| Pre-registered QOU Scale $\mu_i = l_0^{-1}$ | $\mu_i$ (GeV) | $\Delta_{\mathrm{SM}}(\mu_i)$ | Implied $1/\alpha_{\mathrm{bare}}(\mu_i)$ | Required $\nu = \frac{1}{2f}$ (for $c=3/4$) |
|---|---:|---:|---:|---:|
| $\mu_1 = m_e/\hbar_{q_0}$ (single aether step) | $5.157 \times 10^{-3}$ | $0.314$ | **$136.722$** | $10.700$ |
| $\mu_3 = m_p$ (proton anchor) | $0.9383$ | $2.497$ | **$134.539$** | $10.528$ |
| $\mu_2 = m_e e^{1/\ln q_0}$ (q-plane cutoff) | $7.425$ | $4.625$ | **$132.411$** | $10.362$ |
| $\mu_4 = M_W$ | $80.37$ | $7.994$ | **$129.042$** | $10.098$ |
| $\mu_5 = M_Z$ (on-shell / $\overline{\mathrm{MS}}$) | $91.19$ | $8.032$ / $9.085$ | **$129.004$ / $127.951$** | $10.095$ / $10.013$ |
| $\mu_6 = \mu_{12}$ ($\sin^2\theta_W = 3/8$) | $1.031 \times 10^{13}$ | $23.757$ | **$113.279$** | $8.865$ |
| $\mu_{6b} = \mu_{23}$ ($g_2 = g_3$) | $9.710 \times 10^{16}$ | $29.097$ | **$107.939$** | $8.447$ |
| $\mu_7 = M_{\mathrm{Pl}}$ (Planck scale) | $1.221 \times 10^{19}$ | $31.918$ | **$105.118$** | $8.226$ |

**Comparison against ALL pre-registered bare QOU candidates:**
1. **Purely induced ($1/\alpha_{\mathrm{bare}} = 0$):** requires the SM EM Landau pole $\mu_{\mathrm{Landau}} = \mathbf{10^{97.32}\text{ GeV}}$ ($\sim 10^{78}\times M_{\mathrm{Pl}}$) — **NO-GO**.
2. **Full-turn meeting bare (`#22858` + `#22870` `BoundToLine` $c = 3/4$):** $1/\alpha_{\mathrm{bare}} = \nu/(c\ln q_0) = 12.77865\,\nu$.
   - $\nu = 1 \implies 12.78$ (needs $\mu = 10^{87.8}\text{ GeV}$);
   - $\nu = 2 \implies 25.56$ (needs $\mu = 10^{78.3}\text{ GeV}$);
   - $\nu = \pi \implies 40.15$ (needs $\mu = 10^{67.4}\text{ GeV}$);
   - $\nu = 2\pi \implies 80.29$ (needs $\mu = 10^{37.6}\text{ GeV}$, still $10^{18}\times M_{\mathrm{Pl}}$!);
   - $\nu = 4\pi \implies 160.58$ (OVERSHOOTS $137.036$ by $+23.55$, requiring anti-screening $\Delta = -23.55$, ruled out by D1!).
   - **Sharp Quantitative Window Theorem:** For ANY sub-Planckian cutoff scale $\mu_0 \in [m_e/\hbar_{q_0}, M_{\mathrm{Pl}}]$, the full-turn meeting parameter $\nu = 1/(2f)$ is strictly trapped inside
     $$2\pi \approx 6.283 \;<\; \mathbf{8.226 \;\le\; \nu \;\le\; 10.700} \;<\; 4\pi \approx 12.566 \qquad (\mathbf{0.0467 \le f \le 0.0608}),$$
     excluding ALL five canonical holonomy conventions $\{1, 2, \pi, 2\pi, 4\pi\}$ simultaneously!
3. **Corpus bare $q[9]_q[10]_q = 136.823209$:** requires $\Delta = +0.21279$, which is **smaller than even a single aether step** $\Delta_{\mathrm{QED}}(m_e/\hbar_{q_0}) = 0.31374$ and $43\times$ smaller than $\Delta_{\mathrm{SM}}(M_Z) = 9.085$. Hence $q[9]_q[10]_q$ cannot be a UV bare coupling at any physical scale $\ge 5.2\text{ MeV}$; it lives strictly at the IR ($q^2 = 0$) point.

### 4.3 Yekutieli Holonomy on Bring's 240-(2,4,5) Tiling vs $\mu_1 = 1/(8\pi)$ (D3)

Bring's surface $\Sigma_4$ has $\mathrm{Area}(\Sigma_4) = 12\pi$, tiled by $240 = |S_5 \times C_2|$ hyperbolic $(2,4,5)$ triangles of area $\pi/20$ ($120 = |S_5|$ oriented domains of area $\pi/10$). Every plaquette holonomy / curvature area ratio yields rational multiples of $\pi$ (e.g. $\pi/20$, $2\pi/240 = \pi/120$) or pure rationals ($1/6, 1/120, 1/240$). The ratio $(1/(8\pi)) / (\pi/20) = 5/(2\pi^2)$ contains $\pi^{-2}$. **Verdict D3 (NO-GO PROVED):** Yekutieli plaquette holonomy alone cannot supply $\mu_1 = 1/(8\pi)$; the $1/\pi$ enters strictly through the continuum heat-kernel coefficient `HeatKernelLeadingCoeff` ($a_0 = 1/(4\pi)$, Clause A) together with `GermPeriodShare` ($2\mu_1 = a_0$, $\Phi$).

---

## 5. Lead E — Structural Taxonomy ($q \to 1$ & Bar-Symmetry)

Every mechanism tested across the corpus and Leads A–D classifies cleanly by two algebraic invariants of $1/\alpha(q)$: its $q \to 1^+$ asymptotic order $(p, r)$ in $C(q-1)^p (\ln\frac{1}{q-1})^r$, and its bar-involution weight $w_{\mathrm{bar}}$ ($f(q^{-1}) = q^{-2 w_{\mathrm{bar}}} f(q)$):

| Mechanism | Source | $(p, r)$ as $q \to 1^+$ | $q \to 1$ Behavior | Bar-Weight $w_{\mathrm{bar}}$ | Free Params / Choices |
|---|---|---|---|---|---|
| **Corpus bare $q[9]_q[10]_q$** | N76 (`em-coupling-projection`) | **$(0, 0)$** | Finite $= 90$ | **$+1$** ($T(q^{-1}) = q^{-2}T(q)$) | 3 chosen: $9, 10, q^1$ |
| Full-turn meeting $\nu/(c\ln q)$ | `#22858`, `#22870` | $(-1, 0)$ | $\sim \frac{\nu}{c}(q-1)^{-1} \to \infty$ | odd ($\ln q^{-1} = -\ln q$) | 2 missing: $\nu = 1/(2f)$, $l_0$ |
| Photon jet / curv. $K_{\mathrm{rev}}$ in $\mathcal{D}$ | **Lead A1–A2** | $(-1, 0)$ or $(-2, 0)$ | $\sim k(1)(q-1)^{-1\text{ or }-2} \to \infty$ | $0$ ($K_{\mathrm{rev}}$ bar-even) | $\kappa_{\mathrm{YM}}$ free + contraction choice |
| Two-strand Koszul torsion | **Lead A3** | trivial | $\equiv 1$ (exp $= 0$) | $0$ | None (trivial no-go) |
| Electron Hopf link in $H_6(q)$ | **Lead B2** | $(-1, 0)$ [for $1/(\mathcal{A}-1)$] | $\sim -\frac{1}{27}(q-1)^{-1}$ | mixed (writhe) | Wrong cyclotomics (no $9,10$) |
| Ribbon Hopf $S$-matrix | **Lead B3** | $(-2, 0)$ [for $1/(S-1)$] | $\sim \frac{2}{3,15,75}(q-1)^{-2}$ | $0$ (bar-even) | Wrong scaling & magnitude |
| Matter $\ln\det$ (spin 0, 1/2, + spin 1 $W^\pm$) | `#22858`, **Lead D1** | $(0, 1)$ or $(-2, 1)$ | $\sim +\beta_0 \ln\frac{1}{q-1} \to +\infty$ | $0$ | State space + $l_0$; wrong monotonicity |
| Spectral action $a_4$ ($\operatorname{Tr} f(D/\Lambda)$) | `thm:generic-qou-completeness` #5, **Lead C1** | **$(0, 0)$** | Finite $= \frac{2}{3\pi}f_0\operatorname{Tr}Q^2$ | $0$ ($q$-independent) | **1 gap:** $f_0$ ($f_0=1$ refuted $4.5\times$) |
| $q$-Dirac monopole on $S^2_q$ | **Lead C2** | $(0, 0)$ | Finite $= O(1)$ | $0$ or $\pm 1$ | Violates $Q^2$; fails N4 (2D $\neq$ 4D) |
| Bring Quillen torsion Hessian | **Lead C3** | $(0, 0)$ | Finite $= O(1)$ | $0$ | Topological 2D; fails N4 (2D $\neq$ 4D) |

### Bar-Symmetry Classification Theorem
Since $T(q) = q[9]_q[10]_q$ obeys $T(q^{-1}) = q^{-2} T(q)$ ($w_{\mathrm{bar}} = +1$, `emTreeU_bar_and_classical`), **no bar-even invariant** (quantum Casimir $[n]_q[n+1]_q$, $K_{\mathrm{rev}}$, ribbon $S$-matrix, unframed knot invariant, heat-kernel $a_4$) can supply the factor $q^1$. The only weight-$1$ (or weight-breaking) primitives in the QOU axioms are:
1. A single crossing / writhe framing factor ($q^{\pm 1}$ or $q^{\pm 2}$);
2. Non-commuting operator order on the quantum sphere ($X_+ X_- = q^2 X_- X_+$, giving $L_n = q[n]_q[n+1]_q$ as a choice of ordering over $C_q$);
3. The categorical Dirac weight ratio $c_q = 1/(q-1)$ ($c_{q^{-1}} = -q c_q$);
4. Convention D's Markov parameter $z_D = q^3/(q^2+1)$ ($z_D(q^{-1}) = q^{-4} z_D$, bar-weight $+2$).

---

## 6. Final Synthesis: Route 1 vs Route 2 Verdict & Next Steps

### Route 1 Verdict (On the Corpus Formula $q[9]_q[10]_q + \dots$)
**Definitively classified as a selected IR ($q^2 = 0$) ansatz, NOT derivable from the current QOU axioms.**
Combining `#22776`, `#22858`, `#22803`, `GenusFourKnotsEMCoupling`, and Leads A–D here yields **11 independent proved obstructions**:
1. `(9,10)` is proved model-theoretically free (`GenusFourKnotsEMCoupling.lean`, N76).
2. Bring canonical ring degree-2 Koszul no-go (`#22776`, `[10]_q - [9]_q` not a monomial).
3. Figure-eight cusp cells selected, non-universal (`#22776`, electron not hyperbolic).
4. Koszul splitting ideals $o_t$ give $[n][n+1]$ for every odd $n$, leave $q$ free (`what-can-produce-nine-ten.md`).
5. Two-strand Koszul bicomplex torsion vanishes identically for all $M, N \ge 1$ (**Lead A3**).
6. Photon jet / curvature Gram $K_{\mathrm{rev}}$ in $\mathcal{D}$ diverges as $(q-1)^{-1}$ or $(q-1)^{-2}$ (**Lead A1–A2**).
7. Dual of $TL_n$ trace gives $1/([3][4])$ for the 3-strand photon, not $1/([9][10])$ (`the-dual-of-the-photon-trace.md`).
8. Electron–electron $H_6(q)$ Hopf-link exchange collapses to $q^9[16]_q/[4]_q^2$; cyclotomics never include $9$ or $10$ (**Lead B2**).
9. Matter-induced / closed charged line grows as $\ln(1/\ln q)$ and decreases monotonically in $q$, **even with spin-1 $W^\pm$ bosons** (`#22858` + **Lead D1**).
10. Full-turn meeting diverges as $(q-1)^{-1}$ (`#22858`).
11. $q[9]_q[10]_q = 136.8232$ cannot be a UV bare coupling at any physical scale $\ge m_e/\hbar_{q_0} \approx 5.16\text{ MeV}$ (**Lead D2**).

### Route 2 Verdict (First-Principles Derivation of $\alpha_{\mathrm{EM}}$ — The Exact Remaining Axiom Space)
Every route to derive $\alpha_{\mathrm{EM}}$ from QOU axioms without fitting has now been reduced to **EXACTLY TWO irreducible 1-gap portals** (all other tested mechanisms are proved no-go):

1. **Portal 1 — Spectral Action Cutoff Moment $f_0$ (Lead C1 + `thm:generic-qou-completeness` item 5 + `#22870` `BoundToLine`):**
   - *Already derived:* $\sin^2\theta_W(\Lambda) = 3/8$, $g_2(\Lambda) = g_3(\Lambda)$, $1/\alpha_{\mathrm{EM}}(\Lambda) = \frac{2}{3\pi} f_0 \operatorname{Tr}(Q^2)$, and 1-loop SM RG running down to $q^2 = 0$.
   - *Exact single gap:* A QOU axiom fixing the spectral filter $f(u)$ (hence $f_0$). The naive Dixmier trace ($f_0 = 1$) is **refuted** ($1/\alpha(0) = 30.73$ vs $137.036$). Matching nature requires **$f_0 \approx 16.655$** (Reading B, $\operatorname{Tr}Q^2 = 32$) at $\mu_{12}$ (or $33.310$ in Reading A). Crucially, if $f(u)$ is constructed from the discrete $q$-spectral triple (rather than an arbitrary continuum cutoff), $f_0 = f_0(q)$ could be a derived function of $q$!
2. **Portal 2 — Meeting Rate $\nu = 1/(2f)$ & Bare Cutoff $l_0$ (`#22858` + `#22869` + `#22870` + Lead D2):**
   - *Already derived:* $c = 3/4$ (from `#22870` `BoundToLine`), $\alpha_{\mathrm{bare}} = 2 f c \ln q_0 = \frac{3}{2} f \ln q_0$.
   - *Exact constraint (Lead D2):* Any sub-Planckian cutoff $\mu_0 = l_0^{-1} \in [m_e/\hbar_{q_0}, M_{\mathrm{Pl}}]$ forces $\nu = 1/(2f) \in [8.226, 10.700]$ ($f \in [0.0467, 0.0608]$), ruling out all five textbook conventions $\{1, 2, \pi, 2\pi, 4\pi\}$.
   - *Exact single gap:* Derive how long one categorical turn of a pair at distance $r$ takes in units of $r/c_q$ (which fixes $f$) and the bare lattice spacing $l_0$ (which fixes $\Delta_{\mathrm{SM}}(l_0^{-1})$).

### Recommended Lean 4 Formalization Targets (When a Host Lean Slot Opens)
1. **`QOU/Electromagnetism/SpinOneEmBetaNoGo.lean` (Lead D1):** Prove the universal parity no-go theorem $2 N_g (r_V + 1)^2 \neq 21 r_V$ for all odd $r_V$ and all $N_g \in \mathbb{Z}$, plus $32 \cdot 3 + 3 n_H > 63$ for SM + $n_H \ge 0$ charged scalars (~20 lines, pure `ℤ` arithmetic, zero `sorry`).
2. **`QOU/BraidsAndKnots/TwoStrandKoszulTorsionZero.lean` (Lead A3):** Prove over any `[CommRing R]` that $\sum_{j_V, j_W} (-1)^{j_V+j_W} (j_V+j_W) a_{j_V} b_{j_W} = 0$ whenever $\sum (-1)^{j_V} a_{j_V} = 0$ and $\sum (-1)^{j_W} b_{j_W} = 0$ (~25 lines, zero `sorry`).
3. **`QOU/StandardModel/PhotonCurvatureGram.lean` (Lead A2) & `QOU/StandardModel/ElectronVertexCollapse.lean` (Lead B1):** Formalize $\operatorname{tr}(K_{\mathrm{rev}}) = 2[3]_q^2/[2]_q^2$ and $\operatorname{tr}_M(e^- V) = \operatorname{tr}_M(e^-)$ on `HeckeH3Model.lean` (~60 lines, zero `sorry`).
