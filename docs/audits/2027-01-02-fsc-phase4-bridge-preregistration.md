# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 4 Pre-Registration: Braid Relations, Observer Readout, and Twisted Dirac Bridge to the Bring-Chain Share $\Delta(A^{-1} a V)_{11}$

Date: 2027-01-02. Branch: `claude/fsc-bridge-braid-observer-dirac-2027-01-02`. Work item: `qou-vwl3`.
Status: **Pre-registration committed BEFORE any Phase-4 symbolic or numerical evaluation.** No edits to `def:standard-model`, `ACCURACY.md`, or Lean files; zero Lean builds.

---

## 0. Context & Strict Anti-Fit Protocol

Recent merged work (`#23002`, `#23004`, `#23008`: `QOU/BringsSurface/ChainResponse.lean`, `QOU/Electromagnetism/ChainShare.lean`, `docs/audits/2027-01-02-chain-response.md`, `docs/audits/2027-01-02-charge-field-and-chain-response.md`) proved algebraically over a commutative ring that for the tridiagonal Seifert-type chain matrix $A_n = a V_n + b V_n^\top$ with ratio $b/a = t = q^2$, the dimensionless end-curve **share** $(A_n^{-1} a V_n)_{11} = \frac{[n]_q}{q[n+1]_q}$ is scale-invariant and jumps on adding the 9th curve (closing the 8-curve Bring chain $A_8$) by
$$
  \Delta(A^{-1} a V)_{11} \;=\; (A_9^{-1} a V_9)_{11} - (A_8^{-1} a V_8)_{11} \;=\; \frac{1}{q\,[9]_q\,[10]_q}.
$$
As both `#23002` and `#23008` record candidly, this algebraic identity was found with the target known and leaves eight named choices, foremost the **bridge derivation**: *why would closing the 8-curve Bring chain to 9 equal $\alpha_{\mathrm{EM}}$ (one photon emission probability / electromagnetic coupling)?*

This Phase 4 pre-registration attacks that bridge strictly from the QOU axioms of **braid relations**, **observer readout**, and the **twisted Dirac operator**, incorporating the cross-swarm sync with `qou-sw31` (which already closed the $-q^2$ / Borromean-sign test and mapped `{q^2, -1}` to `b/a = +q^2` in `ChainShare.lean`).

**Strict Rules (P4-G1 to P4-G4):**
- **P4-G1 (Pre-registration & zero fitting).** All four tests (4A–4D) and their pass/fail criteria are committed before any symbolic or numerical script is executed. No prefactor, sign, or phase-space constant may be adjusted post hoc.
- **P4-G2 (Pure exact arithmetic).** Every computation uses pure exact `sympy` / `DomainMatrix` over $\mathbb{Q}(q)$ and `fractions.Fraction` (zero `float64`, zero `mpmath`, zero `mp.dps`).
- **P4-G3 (No duplication of `qou-sw31`).** Skip already-settled $-q^2$ / Borromean signs; attack the genuinely open quark–antiquark crossing, 9-curve uniformity, Dirac resolvent, observer-readout normalization, and chirality direction questions.
- **P4-G4 (Three-tier verdict).** Each test is classified strictly as **DERIVED**, **REDUCED TO 1 EXACT GAP**, or **NO-GO PROVED**.

---

## Test 4A — Braid Relations on the 8→9 Bring Chain: Quark–Antiquark Crossings & 9-Curve Uniformity

In `2027-01-02-zigzags-in-letters-and-least-action-networks.md` §3 and `2027-01-02-charge-field-and-chain-response.md` §4 & §11, the unique $S_2 \times S_3$ orbit of 8 charged curves on Bring's surface alternates strictly between $V \to W$ arrows (curves $1, 3, 5, 7$, hypercharge $+5m$, connecting strand $Q = V_y \otimes W_x^*$) and $W \to V$ arrows (curves $2, 4, 6, 8$, hypercharge $-5m$, dual/antiparticle strand $\bar{Q} = W_x \otimes V_y^*$), while the 9th closing curve has homology class $c_9 = \pm(e_1 + e_2 - e_3 - e_5)$ (carrying $\Lambda^2 V$ and $\Lambda^2 W^* \cong W$, hypercharge $10m$, meeting only $c_8$).

**Pre-registered exact computations:**
1. **(4A-i) Exact quark–antiquark monodromy & single-crossing spectrum:**
   Using the coherent `S0` Hecke crossings ($t_V = t_W = q^2$) via the exact $U_q(\mathfrak{sl}_2)$ $R$-matrix on $V \otimes V^*$ and $U_q(\mathfrak{sl}_3)$ $R$-matrix on $W \otimes W^*$ (over $\mathbb{Q}(q)$ using `DomainMatrix`), compute the exact eigenvalues and eigenvalue ratios of:
   - the $V \otimes V^* = \mathbf{1} \oplus \mathrm{Ad}_V$ double braiding $M_{V,V^*}$ (shared-$V$ junction, e.g., $c_2 \cap c_3$);
   - the $W \otimes W^* = \mathbf{1} \oplus \mathrm{Ad}_W$ double braiding $M_{W,W^*}$ (shared-$W$ junction, e.g., $c_1 \cap c_2$);
   - the full $Q \otimes \bar{Q}$ monodromy $M_{Q,\bar{Q}}$ (including the $U(1)_L$ line meeting factor $\mu^{2(+5m)(-5m)} = q^{-5/3}$ from `prop:strength-of-the-line`).
   **Pass criterion:** For the Bring chain's uniform $b/a = +q^2$ to come from quark–antiquark braid relations, shared-$V$ and shared-$W$ junctions must yield the **same** ratio $t = q^2$ (not $q^4$ on $V \otimes V^*$ vs $q^6$ on $W \otimes W^*$).
2. **(4A-ii) Uniformity across all 9 curves (including the 8–9 junction with $c_9$):**
   Compute the exact representation & $U(1)_L$ meeting twist of the 9th curve $c_9$ (charge $10m$, state $\Lambda^2 V \otimes \Lambda^2 W^*$) crossing $c_8$ (charge $-5m$, state $W \otimes V^*$), and compare its crossing/monodromy parameter $t_{89}$ against the interior junctions $t_{12}, \dots, t_{78}$.
   Evaluate the exact symbolic chain determinant $D_9(t, t_{89})$ and end-share step $\Delta(t, t_{89})$ when the final edge has ratio $t_{89} \neq t$ (e.g., $t_{89} = t^2 = q^4$ from doubled charge $10m$): verify whether $[10]_q$ survives or breaks!

---

## Test 4B — Twisted Dirac $\mathcal{D}$ Resolvent, Odd Dirac $D$, & Schur-Complement Identity

Test all three Dirac constructions in the corpus (`def:categorical-dirac-operator`, `def:odd-dirac-operator`, `braiding-dirac-twist-defect.md`, `TwoDiracOperators.lean`):
1. **(4B-i) Bipartite Odd Dirac factorization of $A_n = a V_n + b V_n^\top$:**
   Test symbolically over $\mathbb{Q}(q)$ whether the non-symmetric tridiagonal matrix $A_n = V_n + t V_n^\top$ admits an exact odd-Dirac Laplacian factorization $A_n = \Delta_0 + m^2 I = x_- x_+ + m^2 I$ (`def:odd-dirac-operator`, `dirac-propagator.md`) on the bipartite Bring chain ($V \to W$ vs $W \to V$). Compute the exact off-diagonal odd pair $(x_+, x_-)$ if it exists, the exact Schur-complement self-energy shift $\delta\Sigma_1 = (A_9^{-1})_{11}^{-1} - (A_8^{-1})_{11}^{-1}$, and the exact relation between the Dirac propagator $S = (D + m\gamma) G$ and the dimensionless share $(A_n^{-1} a V_n)_{11}$.
2. **(4B-ii) Categorical twisted Dirac operator $\mathcal{D}_\nabla = q^{-1} N + (1 - q^{-1})(P + Q \iota(a))$ (`#22858`):**
   Compare `#22858`'s proved identity $\alpha = (q - 1) v$ (`TwoDiracOperators.lean`, `strength_from_rate`) with $\Delta(A^{-1} a V)_{11} = \frac{1}{q[9]_q[10]_q}$:
   - Compute the exact potential coefficient $v_{\mathrm{chain}}(q) = \frac{1}{(q-1)\,q\,[9]_q[10]_q} = \frac{c_q}{q\,[9]_q[10]_q}$ and its $q \to 1$ expansion.
   - Test whether $\mathcal{D}_\nabla$'s own resolvent or twisted-Dirac meeting rate $f \cdot s$ (`alpha = 2 f c ln q` in `2027-01-02-two-dirac-operators-and-the-charge.md`) can remain nonzero as $q \to 1$ ($\to 1/90$) without introducing a divergent rate $f \sim 1/(q-1)$ or an external action coefficient $K \sim (q-1)$.
3. **(4B-iii) Braiding Dirac operator $D_\beta$ (`braiding-dirac-twist-defect.md`):**
   Test whether $D_\beta^2 = M_{X,Y} \oplus M_{Y,X}$ on the chain junctions induces $A_n = V_n + q^2 V_n^\top$ or $\Delta(A^{-1}aV)_{11}$.

---

## Test 4C — Observer Readout (`def:observation`, Hecke–Markov, Born / Optical Theorem) & Normalization Factor

Test all three observer/readout structures in `folio/meqou-foundations/` and `folio/meqou-standard-model/`:
1. **(4C-i) `def:observation` (`observation.md`):**
   Evaluate the exact $h$-adic order ($h = q - q^{-1}$) of an observation $\psi \mapsto e^{w_p} \psi e^{-w_p}$ ($w_p \in h W_1[[h]]$) and its curvature $[w_1, w_2] = O(h^2)$. Test whether trace-preserving conjugation can yield the nonzero $h \to 0$ limit $\lim_{q\to 1} \frac{1}{q[9]_q[10]_q} = \frac{1}{90}$.
2. **(4C-ii) Exact Biased-Random-Walk / Hecke–Markov Gambler's-Ruin Identity (`hecke-markov-transition.md`):**
   Test algebraically for every $n \ge 1$ whether the `ChainShare` equation $(1+t) x_i - x_{i+1} - t x_{i-1} = 0$ ($x_0$ source, $x_{n+1} = 0$ absorbing) with $t = q^2$ is **identically** the harmonic absorption-probability equation of a 1D biased Markov chain with Hecke–Markov step probabilities $p_+ = \frac{q^2}{1+q^2}$, $p_- = \frac{1}{1+q^2}$ (`hecke-markov-transition.md` (ii)):
   - Verify whether $(A_n^{-1} a V_n)_{11} = \frac{[n]_q}{q[n+1]_q}$ equals the exact hitting probability $P_1(\text{hit } 0 \text{ before } n+1)$ (or its reversal) and whether $\Delta(A^{-1} a V)_{11} = \frac{1}{q[n+1]_q[n+2]_q}$ equals the exact **single-excursion probability** from boundary $0$ to the newly opened site $n+1$ and back before absorption at $n+2$!
   - Also check the braid obstruction from `hecke-markov-transition.md` (ii): the stochastic transition matrices $K_i$ satisfy $K_1 K_2 K_1 - K_2 K_1 K_2 = p_+^2 p_- (s_1 - s_2) \neq 0$, so they do NOT form a braid-group representation!
3. **(4C-iii) Continuum QED Normalization & Optical-Theorem Check ($\alpha$ vs $e^2, \alpha/\pi, 2\alpha/\pi, 4\pi\alpha$):**
   Check from `measurement-observation-intro.md` (which states *"The chapter does not derive decoherence, the Born rule or the von Neumann measurement model"*) and continuum QED (where single-photon emission probability / optical-theorem cross-section carries phase-space factors $\alpha/\pi$, $2\alpha/\pi$, or $4\pi\alpha = e^2$, never bare $\alpha$ with unit coefficient $1$) whether ANY QOU observer axiom fixes the conversion factor $C_{\mathrm{obs}}$ in $\alpha_{\mathrm{EM}} = C_{\mathrm{obs}} \cdot \Delta(A^{-1} a V)_{11}$ to $C_{\mathrm{obs}} = 1$.

---

## Test 4D — `W3` Chirality / Matter–Antimatter Direction ($q$ vs $q^{-1}$) & IR vs UV Residual

Incorporating `qou-sw31`'s exact finding that the two ends of $A = aV + bV^\top$ give $+1/(q[9]_q[10]_q)$ and $-q/([9]_q[10]_q)$ (and chain reversal = surface mirror = antiparticle):
1. **(4D-i) Does `S1` handedness / `W3` chirality + `def:categorical-time` + $q_0 > 1$ fix $1/(q[9][10])$ over $q/([9][10])$?**
   Audit `prop:sm-handedness` (`sm-handedness.md`), `def:categorical-time` (`categorical-time.md`), and `braid-crossing-mirror-markov-shift.md` to test whether matter ($V \to W$) vs antimatter ($W \to V$) at the chain start is forced by any QOU axiom or remains a binary convention.
2. **(4D-ii) Exact IR ($q^2 = 0$) vs UV ($M_Z$) Diagnostic Check (evaluated AFTER exact algebraic tests 4A–4D-i):**
   Compute at proton-pinned $q_0$ the exact comparison of $q_0 [9]_{q_0} [10]_{q_0}$ vs $q_0^{-1} [9]_{q_0} [10]_{q_0}$ vs $[9]_{q_0} [10]_{q_0}$ against CODATA $1/\alpha_{\mathrm{EM}}(0) = 137.035999177$ and PDG $1/\alpha_{\mathrm{EM}}(M_Z) = 127.951$, and test whether the Bring-chain Schur mechanism itself generates any self-loop / Chern–Simons correction accounting for the $+0.213$ (`+0.155%`) residual at $q^2 = 0$.

---

## Test 4E — Impedance / Quantum-Hall Gyrator Bridge ($\alpha = (Z_0/2)/R_K$, $\tan\theta_F = \alpha$, Landauer vs Chiral Hall)

Reframing $\alpha_{\mathrm{EM}}$ as a dimensionless surface impedance ratio with **zero** $4\pi$ or distance $r$:
$$
  \alpha_{\mathrm{EM}} \;=\; \frac{Z_0 / 2}{R_K} \;=\; \frac{188.365\,\Omega}{25{,}812.807\,\Omega},
$$
where $Z_0 = \sqrt{\mu_0/\varepsilon_0}$ is the vacuum wave impedance ($Z_0/2$ seen from both sides of a 2D sheet) and $R_K = h/e^2$ is the von Klitzing resistance quantum — equivalently Faraday rotation $\tan\theta_F = \alpha$ on a single-channel Quantum Hall sheet ($\sigma_{xy} = e^2/h$) or reflection amplitude $r = \alpha/(1+\alpha)$ on a $\sigma_{xx} = e^2/h$ sheet.

**Pre-registered exact computations:**
1. **(4E-i) Exact Gyrator / Hall Decomposition of $A_n = a V_n + b V_n^\top$:**
   Decompose the balanced Bring-chain action $A_n^{\mathrm{bal}} = q^{-1} V_n + q V_n^\top$ as $A_n^{\mathrm{bal}} = S_n + G_n$, where $S_n = \frac{[2]_q}{2}(V_n + V_n^\top)$ is symmetric (longitudinal conductance) and $G_n = \frac{h}{2}(V_n^\top - V_n)$ is antisymmetric (gyrator / Hall conductance, directly mirroring `QOU/Nuclear/ExchangeGyrator.lean`'s antisymmetric crossing gyrator of strength $h = q - q^{-1}$), with Hall angle $\tan\theta_H = \frac{q^2 - 1}{q^2 + 1}$.
   Compute symbolically over $\mathbb{Q}(q)$:
   - the exact symmetric-vs-gyrator decomposition of $(A_n^{\mathrm{bal}})^{-1}$, its determinant $\det(S_n + G_n)$ vs $\det(S_n)$ and $\det(G_n)$ for $n = 8, 9$ (noting $\det G_8 = (h/2)^8$ while $\det G_9 = 0$ because $9$ is odd!);
   - the **critical $q \to 1$ ($h \to 0$) test**: at $q = 1$, $G_n \equiv 0$ identically (the gyrator/Hall asymmetry vanishes!), yet $\Delta(A^{-1} a V)_{11}\big|_{q=1} = \frac{1}{90} \neq 0$! Determine rigorously whether $\Delta(A^{-1} a V)_{11}$ is a *purely longitudinal Landauer resistance-divider* effect (which survives at $q = 1$) or a *chiral Hall* effect (which vanishes as $h \to 0$ unless topological $\sigma_{xy} = \pm e^2/h$ enters independently via the twisted Dirac operator $\mathcal{D}$).
2. **(4E-ii) Exact Landauer Parallel-Wire / Reflection Divider Realization:**
   Verify algebraically whether $(A_n^{-1} a V_n)_{11} = \frac{1 + t + \dots + t^{n-1}}{1 + t + \dots + t^n}$ ($t = q^2$) equals the exact **voltage-divider / Landauer transmission ratio** of $n$ parallel (or series) channels with conductances $g_k = q^{2k}$ ($k = 0, \dots, n-1$), and compute the exact reflection-amplitude conversion: if $\Delta(A^{-1} a V)_{11}$ were a sheet reflection amplitude $r = \alpha/(1+\alpha)$ rather than $\alpha$ itself, compute the exact shifted $1/\alpha = 1/r - 1 = q[9]_q[10]_q - 1$ (testing $135.823$ vs $136.823$ vs $137.036$!).
3. **(4E-iii) Strand-1 Boundary Mode & Vacuum-Impedance ($Z_0/2 \div R_K$) Bridge Check:**
   Test whether the book's **observer (`def:observation`) + twisted Dirac (`def:categorical-dirac-operator`, `def:super-time`)** axioms:
   - single out **strand 1** (boundary/source mode) rather than interior strand $i$ (which gives $[i]_q^2 / (q[9]_q[10]_q)$), AND
   - identify the 9-strand $V/W$ chain impedance ratio with the electromagnetic vacuum-to-von-Klitzing ratio $(Z_0/2)/R_K$ (noting that $Z_0 = \mu_0 c$ requires the Maxwell photon kinetic coefficient $K = 1/(\mu_0 c)$ — check whether $(Z_0/2)/R_K$ eliminates the free action coefficient $K$ or merely rewrites $\alpha = 1/(4\pi K)$ in SI units!).

