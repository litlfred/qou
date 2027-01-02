# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 2 Pre-Registration: Attacking Portals 1, 2, 3, and 4

Date: 2027-01-02. Branch: `claude/fsc-derivation-leads-2027-01-02` (stacked on Phase 1 PR `#22924`). Work item: `qou-vwl3`.
Status: **Pre-registration committed BEFORE any Phase-2 symbolic or numerical evaluation.** No page text, no `ACCURACY.md` edits, no Lean builds.

## 0. Protocol & Continuity from Phase 1

Phase 1 (`a84486fb34a`, `477e703d356`) established 11 independent obstructions classifying `q[9]_q[10]_q` as a selected IR ($q^2 = 0$) ansatz and collapsed the entire first-principles derivation space to two 1-gap portals (Portal 1: spectral cutoff moment $f_0$; Portal 2: meeting rate $\nu = 1/(2f) \in [8.226, 10.700]$ + cutoff $l_0$). Here in Phase 2 we attack BOTH surviving portals directly, PLUS two additional previously untested routes: **Portal 3** (eliminating $f_0$ completely via QOU's own gauge unification `thm:generic-qou-completeness` #5 + QOU's $\alpha_s(M_Z)$ / $M_W / M_Z$) and **Portal 4** (Chern–Simons/WRT level at real $q_0 > 1$ and parameter-free Rogers/Bloch polylogarithms at Bring / $4_1$).

**Strict Anti-Fit Rules (P2-G1 to P2-G4):**
- **P2-G1.** Every formula, spectral filter, proper-time lattice, geometric ratio, and RG boundary condition is fixed algebraically below **before** computing its numerical value at $q_0$.
- **P2-G2.** No exponent, prefactor, $q$-power, or intermediate threshold $M_R$ may be chosen to hit $137.035999177$ or $f_0 \in [15.87, 16.66]$.
- **P2-G3.** All algebra is exact (`sympy` / `Rational`); all numerical calculations use 70-dps `mpmath` (never `float64`).
- **P2-G4.** Do NOT duplicate `#22869` (`2027-01-02-meeting-to-coupling.md`, which already proved `(S-time)` and `(S-space)` are two distinct missing axioms and proved `ChargeStrandStokes.lean`) or `#22870` (`BoundToLine`, which fixed $\mu^{30m^2} = q$, $c = 3/4$).

---

## Portal 1 — Can a QOU-Canonical Spectral Filter $f(u)$ or Discrete $q$-Clock Proper-Time Sum Fix $f_0$?

**Exact book baseline (`QOUSpectralActionHeatKernelExhaustionAndUnwantedTermsBridge.lean` lines 254–261; Chamseddine–Connes–Marcolli 2007):**
- Reading B ($E = M \oplus M^*$, $a_0 = 384$, $\operatorname{Tr}_{M\oplus M^*} Q^2 = 32$):
  $$\frac{1}{\alpha_{\mathrm{EM}}(\Lambda)} = \frac{64}{3\pi}\, f_0, \qquad \frac{1}{\alpha_2(\Lambda)} = \frac{1}{\alpha_3(\Lambda)} = \frac{8}{\pi}\, f_0.$$
- Reading A ($E = M$, $\operatorname{Tr}_M Q^2 = 16$): half of Reading B ($1/\alpha_{\mathrm{EM}}(\Lambda) = \frac{32}{3\pi}\, f_0$).
- Note the exact continuum Seeley–DeWitt identity in $D = 4$ for $\operatorname{Tr} f(D^2/\Lambda^2) = \int_0^\infty \tilde{f}(t) \operatorname{Tr}(e^{-t D^2/\Lambda^2})\,dt$:
  $$f_4 = \int_0^\infty f(u)\, u\, du, \qquad f_2 = \int_0^\infty f(u)\, du, \qquad f_0^{\mathrm{cont}} = \int_0^\infty \tilde{f}(t)\, dt = f(0).$$

**Pre-registered sub-tests:**
- **P1a (Continuum $q$-deformed & thermal KMS spectral filters — exact $f(0)$ and Mellin moments).**
  Compute exact $f(0)$, $f_2 = \int_0^\infty f(u)\,du$, and $f_4 = \int_0^\infty f(u)\,u\,du$ (and compare against the $q$-Jackson integral $\int_0^\infty f(u)\,d_q u = (1 - q^{-1})\sum_{k \in \mathbb{Z}} q^{-k} f(q^{-k})$) for:
  1. Classical heat kernel $f(u) = e^{-u}$;
  2. Jackson $q$-exponentials $e_q(-u) = \prod_{k=0}^\infty (1 + (1-q^{-1})q^{-k} u)^{-1}$ and $E_q(-u) = \prod_{k=0}^\infty (1 - (1-q^{-1})q^{-k} u)$ (note: for $q > 1$, define with contraction base $p = q^{-1} < 1$ so products converge);
  3. $q$-Gaussian $e_{q^{-2}}(-u^2)$;
  4. Thermal KMS / modular-operator filters at the QOU inverse temperatures $\beta \in \{\ln q,\, 2\ln q,\, \hbar_q = 1 - q^{-1},\, h = q - q^{-1}\}$:
     - Fermi–Dirac filter $f_{\mathrm{FD}}(u) = (e^{\beta u} + 1)^{-1}$;
     - Shifted Bose–Einstein filter $f_{\mathrm{BE}}(u) = u / (e^{\beta u} - 1)$ (finite at $u = 0$);
     - Unnormalized Bose weight $1 / (e^{\beta (u + 1)} - 1)$ (cutoff at $u = 0$, value $(e^\beta - 1)^{-1}$).
  **Structural theorem to verify:** Every normalized filter with $f(0) = 1$ gives $f_0^{\mathrm{cont}} = 1$ identically regardless of $q$! Only filters whose $u = 0$ value is NOT normalized to $1$ (like $(e^{\beta(u+1)}-1)^{-1}$, where $f(0) = (e^\beta - 1)^{-1}$) can produce $f(0) \neq 1$ in the continuum.
- **P1b (Discrete QOU Reeb-Clock Proper-Time Sum — Poisson Summation Theorem on $\mathbb{R}_+^\times / q^{\mathbb{Z}}$!).**
  In QOU, Schwinger proper time is NOT a continuum integral $\int_0^\infty (\cdots)\,dt/t$, because the categorical Reeb clock advances in discrete multiplicative ticks $t_k = q^{-k}$ (or $t_k = q^{-2k}$ from $T = q^{(D^2-1)/2}$ and squared Laplacian $\Lambda = q^{2k}$, or $t_k = q^{-k/2}$).
  Consider the **unweighted** discrete tick sum replacing $\int_0^\infty t\tilde{f}(t)\,\frac{dt}{t} = f(0)$:
  $$f_0^{\mathrm{disc}}(q; \alpha) := \sum_{k \in \mathbb{Z}} q^{-\alpha k} \tilde{f}(q^{-\alpha k}) \quad \text{for step exponents } \alpha \in \bigl\{1,\, 2,\, \tfrac{1}{2}\bigr\}$$
  with the canonical exponential filter $\tilde{f}(t) = \delta(t - 1)$ (trivial single-scale) vs smooth Laplace kernel $\tilde{f}(t) = e^{-t}$ (corresponding to the rational resolvent $f(u) = (1 + u)^{-1}$, $f(0) = 1$!) and $\tilde{f}(t) = t e^{-t}$ (corresponding to $f(u) = (1 + u)^{-2}$, $f(0) = 1$!) and half-sided clock sum $\sum_{k \ge 0}$.
  Prove via exact Poisson summation on $\ln t$:
  $$f_0^{\mathrm{disc}}(q; \alpha) = \frac{1}{\alpha \ln q}\left[f(0) + 2\operatorname{Re}\sum_{m=1}^\infty \widehat{g}\!\left(\frac{2\pi i m}{\alpha \ln q}\right)\right],$$
  compute the exact oscillating log-periodic correction term (at 70 dps!) to see how tiny it is at $q_0$, and evaluate the exact predicted $1/\alpha_{\mathrm{EM}}(0)$ (for BOTH Reading A and Reading B, using both 1-loop and exact 2-loop SM RG!) with ZERO free parameters!
- **P1c (Discrete $q$-Dirac / $q$-Laplacian Spectral Zeta Residue & Spectral Sum $\sum_{n \ge 1} f(\lambda_n / \Lambda)$).**
  On the book's actual discrete spectra:
  1. Quantum plane / sphere $q$-Casimir eigenvalues $\lambda_n = [n]_q [n+1]_q$ (multiplicity $2n+1$ on $S^2_q$ or $1$ on Cartan block);
  2. Odd/Koszul Dirac eigenvalues $D^2 = [n]_q$ (or $D^2 = (n+1)^2$, $T = q^{(D^2-1)/2}$);
  3. Exponential clock eigenvalues $\lambda_n = q^n$ (multiplicity $n+1$ on quantum plane).
  Compute the exact Mellin / zeta pole residue $\operatorname{Res}_{s=0}\,\zeta_{D_q}(s)$ (where it exists!) and check whether discrete $q$-spectra have a pole at $s = 0$ (producing a canonical $1/\ln q$ factor) or are entire/finite!
- **P1d (Exact 2-Loop SM RG Shift of the Required $f_0$ Window + $a_4/a_2$ Consistency Check).**
  Upgrade Phase 1's 1-loop SM RG to the **full exact 2-loop Standard Model coupled RGEs** (gauge $g_1, g_2, g_3$ + top Yukawa $y_t$ + Higgs quartic $\lambda_H$, Machacek–Vaughn 1983 / Luo–Xiao 2003, integrated numerically at 50+ dps via RK4/mpmath!) using both PDG inputs and QOU's own $M_Z(q_0) = 91.0565\text{ GeV}$, to establish the **exact** 2-loop required $f_0$ window at $\mu_{12}$ and $\mu_{23}$ (and check how much 2-loop shifts the 1-loop values $f_0 = 16.655$ / $15.869$).

---

## Portal 2 — Turn Duration $\nu = 1/(2f) \in [8.226, 10.700]$ & Cutoff Scale $l_0$ Beyond `#22869`

Building strictly on `#22858` ($\alpha_{\mathrm{bare}} = 2fc\ln q$), `#22870` ($c = 3/4$), `#22869` (kinematic gap `(S-time)` + spatial gauge gap `(S-space)` + `ChargeStrandStokes.lean`), and Phase 1 Lead D2 (sub-Planckian window $\nu \in [8.226, 10.700]$):

**Pre-registered sub-tests:**
- **P2a (Exact Kinematic Tick Formula from `#22869` §2).**
  Using the book's exact scales $\hbar_q = 1 - q^{-1}$, $c_q = 1/(q-1)$, $t_P = 1/\hbar_q = q/(q-1)$, $\hbar_q c_q = 1/q$:
  Evaluate the exact formula for $f = r / (c_q T_{\mathrm{turn}})$ and $\nu = 1/(2f)$ under the three minimal kinematic readings of `(S-time)`:
  1. $T_{\mathrm{turn}} = t_P$ at minimal distance $r = c_q t_P$ ($\implies f = 1, \nu = 1/2$);
  2. $T_{\mathrm{turn}} = t_P$ at unit lattice distance $r = 1$ ($\implies f = 1/(c_q t_P) = (q-1)^2/q = h_{\mathcal{D}} \Delta_+$, $\nu = q/(2(q-1)^2)$ — WAIT: check this exact $q$-dependent $\nu(q)$!);
  3. $T_{\mathrm{turn}} = 2\pi t_P$ (full circle in Reeb ticks) at $r = 1$ ($\implies \nu = \pi q / (q-1)^2$).
  Note: test BOTH the $q \to 1$ behavior and the value at $q_0$ (70 dps)!
- **P2b (Discrete Lattice $A_4^*$ Coulomb Normalization vs Continuum $4\pi$).**
  Verify algebraically that the long-distance Green's function of the $S_5$-symmetric lattice Laplacian on $A_4^*$ (N64, `2026-12-29-charged-strand-response.md`) obeys the universal continuum limit $G(r) \sim \frac{1}{4\pi r}$ (in 3D) or $\frac{1}{4\pi^2 r^2}$ (in 4D), proving that lattice geometry cannot shift the solid-angle factor $4\pi$ into the window $[8.226, 10.700]$!
- **P2c (Diagnostic Audit of Bring / Figure-Eight Geometric Ratios).**
  List for completeness (explicitly labelled **NO DERIVATION / DIAGNOSTIC ONLY**, never claimed as derived!) the exact values of canonical Bring / $4_1$ geometric invariants against $[8.226, 10.700]$: $\mathrm{Area}(\Sigma_4) = 12\pi$, $\mathrm{Area}(\Sigma_4)/b_1 = 3\pi/2$, $\mathrm{Area}(\Sigma_4)/|\chi| = 2\pi$, $\mathrm{Area}(\Sigma_4)/g = 3\pi$, $4\pi/\mathrm{Vol}(4_1)$, and $2\pi\,\mathrm{Vol}(4_1)$. Check if ANY has a derivable connection to the Reeb turn duration; if not, classify as **NO-GO / UNDERIVED**.

---

## Portal 3 — Zero-$f_0$ Elimination via QOU Gauge Unification (`thm:generic-qou-completeness` #5) + QOU's $\alpha_s(M_Z)$ and $M_W / M_Z$

**Key insight:** In `thm:generic-qou-completeness` item 5, the free cutoff moment $f_0$ enters **identically** in all three couplings $1/\alpha_1(\Lambda_U) = 1/\alpha_2(\Lambda_U) = 1/\alpha_3(\Lambda_U) = \frac{8}{\pi} f_0$. Therefore, combining unification with QOU's own strong coupling $\alpha_s(M_Z)$ and weak sector **completely eliminates $f_0$**!

**Pre-registered sub-tests (1-loop AND exact 2-loop SM RG, 70 dps):**
- **P3a (Exact Scale-Free & $f_0$-Free SM Unification Law).**
  From `left-right-one-coupling-comparison.md` (exact 1-loop identity):
  $$\frac{1}{\alpha_{\mathrm{EM}}(M_Z)} = \frac{218}{402\,\sin^2\theta_W(M_Z) - 69}\cdot \frac{1}{\alpha_s(M_Z)}.$$
  Evaluate this **ZERO-FREE-PARAMETER** prediction (both 1-loop exact and full 2-loop SM RG!) across ALL three pre-registered input pairs $(\alpha_s(M_Z), \sin^2\theta_W(M_Z))$:
  1. PDG 2024 ($\alpha_s = 0.1180$, $\sin^2\hat{\theta}_W = 0.23122$);
  2. QOU reflection-dressed $\alpha_s(M_Z) = 0.11824$ (`sm-params-strong-coupling.md`) + QOU on-shell $1 - M_W^2/M_Z^2$ from `ACCURACY.md` ($M_W = 80.2397$, $M_Z = 91.0565\text{ GeV}$);
  3. QOU undressed bare-cell $\alpha_s(M_Z) = 0.11687$ + PDG $\sin^2\theta_W$.
  Also run the **reverse** prediction: fix $\Lambda_U = M_{\mathrm{Pl}}$ (ZERO experimental weak input!) and use ONLY $\alpha_s(M_Z)$ to compute $1/\alpha_3(M_{\mathrm{Pl}}) = 1/\alpha_1(M_{\mathrm{Pl}}) = 1/\alpha_2(M_{\mathrm{Pl}})$, then run $\alpha_1, \alpha_2$ DOWN to $M_Z$ and $q^2 = 0$ to obtain a **pure $(\alpha_s, M_{\mathrm{Pl}}) \to 1/\alpha_{\mathrm{EM}}(0)$ zero-parameter prediction**!
- **P3b (Two-Stage Left–Right Chiral Threshold $M_R$ Check).**
  Using the book's Left–Right stage content (`left-right-one-coupling-comparison.md`: $SU(3)_c \times SU(2)_L \times SU(2)_R \times U(1)_{B-L}$ with 1 bidoublet + 1 pair of doublets) at the corpus's named scales $M_R^{(k=12)} = M_Z(q_0^2-1)^{-12}$ and $M_R^{(k=14)} = M_Z(q_0^2-1)^{-14}$ (noting `left-right-one-coupling-comparison.md` explicitly records $k=14$ as fitted — strictly diagnostic, NOT claimed as derived!), compute the exact implied $1/\alpha_{\mathrm{EM}}(0)$ and unified coupling $1/\alpha_U$ (hence $f_0$!).

---

## Portal 4 — Untested Transcendental / 3-Manifold Obstructions (WRT Chern–Simons at Real $q_0 > 1$, Bloch / Rogers Polylogarithms)

**Pre-registered sub-tests:**
- **P4a (WRT / Chern–Simons Level Obstruction at Real $q_0 > 1$).**
  Verify algebraically that Witten–Reshetikhin–Turaev $SU(2)_k$ Chern–Simons theory requires $q = e^{i\pi/(k+2)}$ (or $e^{2\pi i/(k+2)}$) on the unit circle $|q| = 1$, whereas QOU's substrate $q_0 \in \mathbb{R}_{>1}$ gives purely imaginary effective level $k + 2 = \frac{i\pi}{\ln q_0} \notin \mathbb{Z}$ (equivalently $SL(2,\mathbb{C})$ / analytically continued CS with complex level, whose action is NOT quantized to an integer $k$ without an extra choice). Thus WRT level quantization cannot fix $\alpha_{\mathrm{EM}}$ at real $q_0 > 1$.
- **P4b (Parameter-Free Bloch–Wigner $\mathrm{Li}_2$ / $\mathrm{Li}_3$ & $q$-Dilogarithm Check).**
  Evaluate the exact parameter-free polylogarithmic invariants at $q_0$ and at the figure-eight modulus $z_{4_1} = e^{i\pi/3}$: $\mathrm{Vol}(4_1) = 2 D(e^{i\pi/3})$, $\mathrm{Li}_2(q_0^{-2})$, $\mathrm{Li}_3(q_0^{-2})$, $\zeta(3) - \mathrm{Li}_3(q_0^{-2})$, and Faddeev's quantum dilogarithm / Rogers $L$-function $L(q_0^{-2})$, testing whether ANY parameter-free canonical invariant produces $1/\alpha_{\mathrm{EM}}$ (or $f_0 \approx 16.66$) without free normalization constants.
