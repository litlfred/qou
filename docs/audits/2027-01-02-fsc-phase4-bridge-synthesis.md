# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 4 Synthesis: Braid Relations, Observer Readout, Twisted Dirac, and Impedance–Gyrator Bridge to $\Delta(A^{-1} a V)_{11}$

Date: 2027-01-02. Branch: `claude/fsc-bridge-braid-observer-dirac-2027-01-02`. Work item: `qou-vwl3`.
Pre-registration committed BEFORE evaluation: [`docs/audits/2027-01-02-fsc-phase4-bridge-preregistration.md`](2027-01-02-fsc-phase4-bridge-preregistration.md) (commit `dffff07b48e`).
Reproducible pure-exact script: [`docs/audits/scripts/fsc_phase4_bridge_audit.py`](scripts/fsc_phase4_bridge_audit.py) (pure `sympy` / `DomainMatrix` over $\mathbb{Q}(q)$ and `fractions.Fraction`; zero `float64`, zero `mpmath`, zero `mp.dps`; verified exit 0).

---

## 1. Executive Verdict

**Headline verdict on the Bring-chain bridge ($\alpha_{\mathrm{EM}} \equiv \Delta(A^{-1} a V)_{11} = \frac{1}{q[9]_q[10]_q}$):**
While Phase 4 uncovers **three genuinely new exact algebraic reformulations** of $\Delta(A^{-1} a V)_{11}$ (an **odd-Dirac chiral zero-mode shift**, a **Hecke–Markov gambler's-ruin excursion probability**, and a **Landauer parallel-wire current-shunt step**), **all five bridge routes from QOU axioms — braid relations (4A), twisted Dirac $\mathcal{D}_\nabla$ (4B), observer readout (4C), chirality direction (4D), and impedance/Quantum-Hall gyrator (4E) — hit proved algebraic or structural obstructions (NO-GO PROVED)**.

| Test | Positive Exact Structure Found | Proved Obstruction | Verdict |
| :--- | :--- | :--- | :---: |
| **4A — Braid Relations ($Q$–$\bar{Q}$ & 9-Curve Uniformity)** | Coherent `S0` crossings give uniform ratio $t = q^2$ on like-type $V\otimes V$ and $W\otimes W$. | **(i) Quark–antiquark monodromy incoherence:** exact $U_q(\mathfrak{sl}_N)$ matrix multiplication proves $M_{V,V^*}$ has eigenvalue ratio **$q^4$** while $M_{W,W^*}$ has ratio **$q^6 \neq q^4$** (because $\dim V = 2 \neq 3 = \dim W$). **(ii) 9th-curve non-uniformity destroys $[10]_q$:** $c_9$ carries $\mathbf{1}_V \otimes W$ with doubled charge $10m$; at $t_{89} = q^4$, $D_9(q^2, q^4) = (q^4+1)(q^{16}+q^{10}+q^8+q^2+1)$ has nonzero remainder mod $[10]_q$ (degree 9). | **NO-GO PROVED** |
| **4B — Odd Dirac & Twisted Dirac $\mathcal{D}_\nabla$** | **New exact identity:** $A_n = V_n + t V_n^\top$ is identically $\Delta_0 = x_- x_+$ of an odd Dirac operator $D_n$ (`def:odd-dirac-operator`) between $n$ curves and $n+1$ strands, with unique strand zero mode $\langle\psi_L|\psi_R\rangle = D_n = q^n[n+1]_q$ and boundary zero-mode shift $w_0(8) - w_0(9) = \frac{1}{q[9]_q[10]_q}$. | **(i) Twisted Dirac pole contradiction at $q \to 1$:** `#22858` proves $\alpha = (q-1)v$ ($\to 0$ for every bounded meeting rate $f$ in `TwoDiracOperators.lean`), whereas matching $\Delta(A^{-1}aV)_{11} = \frac{1}{90} + O(q-1)$ forces a simple pole $v_{\mathrm{chain}}(q) = \frac{1}{90(q-1)} + O(1) = \frac{c_q}{90} + O(1)$. **(ii)** The asymmetric subdiagonal weight $-t = -q^2$ in $x_+$ does not follow from $\mathcal{D}_\nabla$ or $D_\beta$. | **NO-GO PROVED** |
| **4C — Observer Readout & Hecke–Markov Walk** | **New exact identity:** With `hecke-markov-transition.md` step probabilities $(p_-, p_+) = (\frac{1}{1+q^2}, \frac{q^2}{1+q^2})$, $(A_n^{-1}aV_n)_{11} = P_1(\text{hit }0\text{ before }n+1)$ and $\Delta(A^{-1}aV)_{11} = P_1(\text{hit }9\text{ before }0)\cdot P_9(\text{hit }0\text{ before }10) = \frac{1}{q[9]_q[10]_q}$ is an exact single-excursion probability. | **(i)** `def:observation` acts by trace-preserving conjugation $e^{w_p}\psi e^{-w_p}$ ($w_p \in h W_1[[h]]$), whose curvature $O(h^2) \to 0$ at $q \to 1$ (cannot give $1/90$). **(ii)** Stochastic $K_i$ fail the braid relation: $K_1 K_2 K_1 - K_2 K_1 K_2 = p_+^2 p_-(s_1 - s_2) \neq 0$ (entry $(0,1) = q^4/(q^2+1)^3$). **(iii)** `measurement-observation-intro.md` does not derive the Born rule; no axiom sets $C_{\mathrm{obs}} = 1$ (vs $e^2, \alpha/\pi, 2\alpha/\pi$). | **NO-GO PROVED** |
| **4D — `W3` Chirality Direction ($q$ vs $q^{-1}$) & IR Residual** | Reversing the chain exchanges the two ends ($+1/(q[9][10])$ vs $-q/([9][10])$), matching surface mirror = antiparticle (`qou-sw31`). | `prop:sm-handedness` ("which of the two is called left is a convention") and `def:categorical-time` ("direction of time is separate data") leave matter ($V\to W$, `136.823`, `-0.155%`) vs antimatter ($W\to V$, `111.053`, `-18.96%`) as an unfixed binary sign; no Bring-chain self-loop term accounts for the $+0.2128$ (`+0.1553%`) residual below CODATA `137.036`. | **REDUCED TO 1 BINARY SIGN + $+0.213$ RESIDUAL** |
| **4E — Impedance / Quantum-Hall Gyrator Bridge ($\alpha = \frac{Z_0/2}{R_K}$)** | **New exact identities:** $A_n^{\mathrm{bal}} = S_n + G_n$ with symmetric $S_n = \frac{[2]_q}{2}(V_n+V_n^\top)$ and antisymmetric gyrator $G_n = \frac{h}{2}(V_n^\top - V_n)$ (matching `ExchangeGyrator.lean` strength $h = q - q^{-1}$, Hall angle $\tan\theta_H = \frac{q^2-1}{q^2+1}$); and $\Delta(A^{-1}aV)_{11}$ equals the exact Landauer parallel-wire shunt step $G_{\mathrm{tot}}(9)/G_{\mathrm{tot}}(10) - G_{\mathrm{tot}}(8)/G_{\mathrm{tot}}(9)$ for wire conductances $g_k = q^{2k}$. | **(i) Gyrator vanishes at $q = 1$:** $G_8 = G_9 \equiv 0$ at $q = 1$ (and $\det G_9 \equiv 0$ identically for all $q$!), yet $\Delta(A^{-1}aV)_{11}\big|_{q=1} = \frac{1}{90} \neq 0$ — proving the share step is **purely longitudinal Landauer**, NOT chiral Hall/gyrator! **(ii) Reflection reading fails:** $r = \alpha/(1+\alpha) = 1/(q[9][10])$ gives $1/\alpha = q[9][10] - 1 = 135.823$ (`-0.885%`, **$5.7\times$ worse**). **(iii) $Z_0$ still encodes the free photon kinetic term $K$:** $\alpha = (Z_0/2)/R_K = \frac{\mu_0 c/2}{h/e^2} = \frac{e^2}{4\pi\varepsilon_0\hbar c}$ is an SI unit identity where $Z_0 = \mu_0 c = c/K$ carries the exact same free Maxwell kinetic constant $K$. **(iv)** Neither observer nor Dirac fixes strand 1 over interior strand $i$ (which multiplies by $[i]_q^2$). | **NO-GO PROVED** |

---

## 2. Test 4A — Quark–Antiquark Braid Crossings & 9-Curve Uniformity (NO-GO PROVED)

### 2.1 Obstruction 4A-i: Quark–Antiquark Monodromy Incoherence ($q^4$ vs $q^6$)
On the 8-curve Bring chain (`1→3, 3→2, 2→4, 5→2, 1→5, 3→1, 1→4, 4→2`), odd curves are $V \to W$ arrows ($Q = V_y \otimes W_x^*$, hypercharge $+5m$) and even curves are $W \to V$ arrows ($\bar{Q} = W_x \otimes V_y^*$, hypercharge $-5m$). Every adjacent pair is therefore a **quark–antiquark** pair sharing either a $V$-letter ($V \otimes V^*$) or a $W$-letter ($W \otimes W^*$).

Because $Q \not\cong \bar{Q}$, a single crossing $\beta_{Q,\bar{Q}} : Q \otimes \bar{Q} \to \bar{Q} \otimes Q$ is not an endomorphism; the invariant crossing spectrum lives in the double braiding (monodromy) $M_{U,U^*} = \beta_{U^*,U} \circ \beta_{U,U^*} \in \mathrm{End}(U \otimes U^*)$. Constructing the exact dual braidings $\beta_{U,U^*}, \beta_{U^*,U}$ over $\mathbb{Q}(q)$ directly from the Jimbo $R$-matrix $\check{R}_{U,U}$ (satisfying $(\check{R}-q)(\check{R}+q^{-1})=0$) and pivotal weights $d_k = q^{N-1-2k}$ (`DomainMatrix` verification in `fsc_phase4_bridge_audit.py`):

| Factor | Dimension Decomposition | Eigenvalue on Singlet $\mathbf{1}$ | Eigenvalue on Adjoint $\mathrm{Ad}_U$ | Monodromy Ratio $\mathrm{Ad}_U / \mathbf{1}$ |
| :--- | :--- | :---: | :---: | :---: |
| $V \otimes V^*$ ($SU(2)_L$, shared-$V$ junction) | $4 = 1 \oplus 3$ | $q^{-4}$ | $1$ | **$q^4$** |
| $W \otimes W^*$ ($SU(3)_c$, shared-$W$ junction) | $9 = 1 \oplus 8$ | $q^{-6}$ | $1$ | **$q^6$** |

**Exact algebraic obstruction:** Even though `S0` coherence forces $V \otimes V$ and $W \otimes W$ to share the same ratio $t = q^2$ (monodromy ratio $q^4$ each), rigid duality on $U \otimes U^* = \mathbf{1} \oplus \mathrm{Ad}_U$ gives monodromy ratio $q^{2N}$ (because $C_2(\mathrm{Ad}_{\mathfrak{sl}_N}) = N$). Since $\dim V = 2 \neq 3 = \dim W$, **shared-$V$ junctions ($q^4$) and shared-$W$ junctions ($q^6$) are algebraically incoherent** — quark–antiquark braid relations cannot induce a uniform $b/a = +q^2$ along the alternating Bring chain.

### 2.2 Obstruction 4A-ii: 9th-Curve Non-Uniformity Destroys $[10]_q$
By `2027-01-02-charge-field-and-chain-response.md` §11 (`L4`), the 9th closing curve has class $c_9 = \pm(e_1 + e_2 - e_3 - e_5)$, carrying $\Lambda^2 V \otimes \Lambda^2 W^* \cong \mathbf{1}_V \otimes W$ with **doubled hypercharge $10m$**. Its meeting with $c_8$ ($W \otimes V^*$, hypercharge $-5m$) therefore differs on every factor from the interior $Q\otimes\bar{Q}$ junctions: trivial on $V$, $W \otimes W$ (not $W \otimes W^*$) on colour, and **squared** on the $U(1)_L$ line ($\mu^{2(10m)(-5m)} = q^{-10/3} = (q^{-5/3})^2$).

Evaluating the exact symbolic chain with final edge ratio $t_{89}$ (while edges $1\text{–}7$ carry $t$):
$$
  D_9(t, t_{89}) \;=\; D_8(t) + t^8\, t_{89} \;=\; 1 + t + \dots + t^8 + t^8 t_{89}, \qquad
  \Delta(t, t_{89}) \;=\; \frac{t^7\, t_{89}}{D_8(t)\, D_9(t, t_{89})}.
$$
- At uniform $t_{89} = t = q^2$: $\Delta(q^2, q^2) = \frac{1}{q[9]_q[10]_q}$ (exact match).
- At doubled-charge $t_{89} = t^2 = q^4$:
  $$D_9(q^2, q^4) \;=\; (q^4 + 1)(q^{16} + q^{10} + q^8 + q^2 + 1),$$
  whose polynomial remainder modulo $[10]_q$ is **nonzero (degree 9)** — $[10]_q$ is destroyed for every $t_{89} \neq t$.

---

## 3. Test 4B — Odd Dirac Zero-Mode Identity vs Twisted Dirac $\mathcal{D}_\nabla$ Obstruction (NO-GO PROVED)

### 3.1 Positive Exact Identity (4B-i): Odd Dirac Factorization of $A_n$
For every $n \ge 1$, define the odd pair (`def:odd-dirac-operator`, where $x_-$ is independent data, not an adjoint of $x_+$) between the $n$ curves $V_0 = R^n$ and the $n+1$ strands $V_1 = R^{n+1}$:
$$
  (x_+ u)_0 = u_0,\quad (x_+ u)_k = u_k - t\,u_{k-1}\ (1 \le k \le n-1),\quad (x_+ u)_n = -t\,u_{n-1}; \qquad
  (x_- v)_i = v_i - v_{i+1}\ (0 \le i \le n-1).
$$
Then the odd Dirac operator $D_n = \begin{pmatrix} 0 & x_- \\ x_+ & 0 \end{pmatrix}$ satisfies **identically** over $\mathbb{Z}[t]$:
1. **Exact curve-sector Laplacian:** $\Delta_0 = x_- x_+ = V_n + t V_n^\top = A_n$.
2. **Unique chiral zero mode on the $n+1$ strands:** $\Delta_1 = x_+ x_-$ has right zero mode $\psi_R = (1, 1, \dots, 1)^\top$ ($x_- \psi_R = 0$) and left zero mode $\psi_L = (t^n, t^{n-1}, \dots, 1)^\top$ ($\psi_L^\top x_+ = 0$), with exact partition function
   $$\langle \psi_L, \psi_R \rangle \;=\; \sum_{k=0}^n t^k \;=\; D_n(t) \;=\; q^n\,[n+1]_q.$$
3. **Exact boundary zero-mode shift:** The normalized zero-mode weight at boundary strand $0$ is $w_0(n) = \frac{t^n}{D_n(t)}$, giving $(A_n^{-1} a V_n)_{11} = 1 - w_0(n) = \frac{D_{n-1}}{D_n}$. Adding the 9th curve shifts that boundary zero-mode weight by
   $$w_0(8) - w_0(9) \;=\; \frac{t^8 (D_9 - t D_8)}{D_8 D_9} \;=\; \frac{t^8}{D_8 D_9} \;=\; \frac{1}{q\,[9]_q\,[10]_q}.$$

### 3.2 Obstruction 4B-ii: Pole Contradiction with Twisted Dirac $\mathcal{D}_\nabla$ (`#22858`)
Despite this exact odd-Dirac reformulation, the book's **categorical twisted Dirac operator** $\mathcal{D}_\nabla = q^{-1} N + (1 - q^{-1})(P + Q \iota(a))$ (`TwoDiracOperators.lean`, `strength_from_rate`) proves $\alpha = (q - 1) v$ (and with meeting rate $f$, $\alpha = 2 f c \ln q = O(q - 1) \to 0$ as $q \to 1$). By contrast, the Bring-chain share has the exact Laurent expansion near $q = 1$:
$$
  \frac{1}{q\,[9]_q\,[10]_q} \;=\; \frac{1}{90} - \frac{1}{90}(q - 1) - \frac{173}{540}(q - 1)^2 + O\bigl((q - 1)^3\bigr) \;\xrightarrow{\;q\to 1\;}\; \frac{1}{90} \neq 0.
$$
Matching $\mathcal{D}_\nabla$'s $\alpha = (q - 1) v$ therefore requires a **simple pole** in the Coulomb potential coefficient:
$$
  v_{\mathrm{chain}}(q) \;=\; \frac{1}{(q - 1)\,q\,[9]_q\,[10]_q} \;=\; \frac{1}{90\,(q - 1)} - \frac{1}{90} - \frac{173}{540}(q - 1) + O\bigl((q - 1)^2\bigr) \;=\; \frac{c_q}{90} + O(1),
$$
which diverges as $c_q = 1/(q - 1)$ at $q \to 1$ — directly contradicting `TwoDiracOperators.lean` for every bounded meeting rate $f$. Furthermore, neither $\mathcal{D}_\nabla$ nor the braiding Dirac operator $D_\beta$ derives the asymmetric subdiagonal factor $-t = -q^2$ in $x_+$.

---

## 4. Test 4C — Observer Readout & Biased Hecke–Markov Excursion Identity (NO-GO PROVED)

### 4.1 Positive Exact Identity (4C-ii): Gambler's-Ruin Single-Excursion Probability
Consider a 1D biased Markov chain on $\{0, 1, \dots, n+1\}$ (absorbing at $0$ and $n+1$) using the exact transition probabilities of [`hecke-markov-transition.md`](../../folio/meqou-standard-model/mass-theory/hecke-markov-transition.md) (ii):
$$p_- = \frac{1}{1 + q^2}, \qquad p_+ = \frac{q^2}{1 + q^2}.$$
- **Direction A (drift away from boundary $0$: $p_L = p_-$, $p_R = p_+$):** The harmonic hitting probability $h_1(n) = P_1(\text{hit } 0 \text{ before } n+1)$ satisfies $(1 + q^2) h_i - q^2 h_{i+1} - h_{i-1} = 0$, giving $h_1(1) = \frac{1}{1+q^2}$, $h_1(8) = \frac{[8]_q}{q[9]_q}$, $h_1(9) = \frac{[9]_q}{q[10]_q}$, and **identically**
  $$h_1(9) - h_1(8) \;=\; P_1(\text{hit } 9 \text{ before } 0) \cdot P_9(\text{hit } 0 \text{ before } 10) \;=\; \frac{1}{q\,[9]_q\,[10]_q}.$$
- **Direction B (drift toward boundary $0$: $p_L = p_+$, $p_R = p_-$):** Gives $h_1(8) = \frac{q[8]_q}{[9]_q}$, $h_1(9) = \frac{q[9]_q}{[10]_q}$, and $h_1(9) - h_1(8) = \frac{q}{[9]_q[10]_q}$.

### 4.2 Three Independent Observer Obstructions
1. **`def:observation` (`observation.md`) vanishes at $q \to 1$:** An observation acts by trace-preserving conjugation $\psi \mapsto e^{w_p}\psi e^{-w_p}$ with $w_p \in h W_1[[h]]$ ($h = q - q^{-1}$). Conjugation preserves every trace; its first-order change is $O(h)$ and two-observer curvature $[w_1, w_2]$ is $O(h^2) \to 0$ as $q \to 1$ — unable to yield the nonzero classical limit $1/90$.
2. **Non-braid obstruction on stochastic $K_i$:** As proved in `hecke-markov-transition.md` (ii) and asserted in `fsc_phase4_bridge_audit.py`, the row-stochastic transition matrices $K_i = p_+ \mathrm{id} + p_- s_i$ satisfy $K_1 K_2 K_1 - K_2 K_1 K_2 = p_+^2 p_- (s_1 - s_2) \neq 0$ (entry $(0,1) = q^4/(q^2+1)^3$). The gambler's-ruin walk is a 1D classical Markov chain, not a braid-group representation.
3. **No Born rule / no $C_{\mathrm{obs}} = 1$ axiom:** [`measurement-observation-intro.md`](../../folio/meqou-foundations/measurement-observation/measurement-observation-intro.md) explicitly states: *"The chapter does not derive decoherence, the Born rule or the von Neumann measurement model."* In continuum QED, single-photon emission probabilities carry phase-space factors $\alpha/\pi$, $2\alpha/\pi$, or $4\pi\alpha = e^2$ (never bare $\alpha$ with unit factor $1$). No QOU observer axiom fixes $C_{\mathrm{obs}} = 1$ in $\alpha_{\mathrm{EM}} = C_{\mathrm{obs}} \cdot \Delta(A^{-1}aV)_{11}$.

---

## 5. Test 4E — Impedance / Quantum-Hall Gyrator Bridge ($\alpha = (Z_0/2)/R_K$) (NO-GO PROVED)

### 5.1 Positive Exact Identities (4E-i & 4E-ii): Gyrator Decomposition & Landauer Parallel-Wire Divider
Decomposing the balanced Bring-chain action $A_n^{\mathrm{bal}} = q^{-1} V_n + q V_n^\top$ into symmetric and antisymmetric parts gives **identically**:
$$
  A_n^{\mathrm{bal}} \;=\; S_n + G_n, \qquad
  S_n = \frac{q + q^{-1}}{2}(V_n + V_n^\top), \qquad
  G_n = \frac{q - q^{-1}}{2}(V_n^\top - V_n),
$$
with Hall/gyrator angle $\tan\theta_H = \frac{q - q^{-1}}{q + q^{-1}} = \frac{q^2 - 1}{q^2 + 1}$ ($\approx 0.10396371$ at $q_0$), directly mirroring the antisymmetric crossing gyrator of strength $h = q - q^{-1}$ in [`QOU/Nuclear/ExchangeGyrator.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ExchangeGyrator.lean). Exact determinants:
- $n = 8$: $\det A_8^{\mathrm{bal}} = [9]_q$, $\det S_8 = \frac{9(q^2+1)^8}{256 q^8}$, $\det G_8 = \frac{(q^2-1)^8}{256 q^8}$.
- $n = 9$: $\det A_9^{\mathrm{bal}} = [10]_q$, $\det S_9 = \frac{5(q^2+1)^9}{256 q^9}$, **$\det G_9 \equiv 0$ identically** (9 is odd!).

Moreover, for $n$ parallel Landauer wires with geometric conductances $g_k = q^{2k}$ ($k = 0, \dots, n-1$), $G_{\mathrm{tot}}(n) = \sum_{k=0}^{n-1} q^{2k} = q^{n-1}[n]_q$, and the current-shunt step on adding the 9th wire equals
$$
  \frac{G_{\mathrm{tot}}(9)}{G_{\mathrm{tot}}(10)} - \frac{G_{\mathrm{tot}}(8)}{G_{\mathrm{tot}}(9)} \;=\; \frac{1}{q\,[9]_q\,[10]_q} \quad\text{(EXACT!)}.
$$

### 5.2 Four Independent Impedance / Quantum-Hall Obstructions
1. **The gyrator vanishes identically at $q = 1$, while $\Delta(A^{-1}aV)_{11} = 1/90 \neq 0$:** At $q = 1$, $G_8 = G_9 = 0$ identically ($\tan\theta_H = 0$) and $S_n|_{q=1} = V_n + V_n^\top$ is a purely symmetric resistance ladder with $\det S_8 = 9$, $\det S_9 = 10$, giving $\frac{9}{10} - \frac{8}{9} = \frac{1}{90}$. Thus $\Delta(A^{-1}aV)_{11}$ is a **purely longitudinal Landauer resistance-divider effect**, NOT a chiral Hall / gyrator effect!
2. **Sheet reflection-amplitude reading ($r = \alpha/(1+\alpha)$) worsens the CODATA discrepancy by $5.7\times$:** Setting $r = \frac{\alpha}{1+\alpha} = \frac{1}{q[9]_q[10]_q}$ gives $1/\alpha = q[9]_q[10]_q - 1 = 135.8232089$ (`-0.8850%` vs CODATA `137.035999177`), compared to `136.8232089` (`-0.1553%`) for direct $1/\alpha = q[9]_q[10]_q$.
3. **$\alpha = (Z_0/2)/R_K$ does NOT eliminate the free photon kinetic coefficient $K$:** In SI units, $\frac{Z_0/2}{R_K} = \frac{\mu_0 c / 2}{h / e^2} = \frac{e^2}{2\varepsilon_0 h c} = \frac{e^2}{4\pi\varepsilon_0\hbar c}$ is an exact unit identity that absorbs $4\pi$ into $h = 2\pi\hbar$ and $Z_0/2 = 1/(2\varepsilon_0 c)$. In the Maxwell action $\mathcal{L} = -\frac{1}{4\mu_0} F_{\mu\nu} F^{\mu\nu}$, the vacuum wave impedance $Z_0 = \mu_0 c = c/K$ **still equals the inverse of the exact same free action-layer kinetic coefficient $K$** (`2027-01-02-how-long-a-meeting-takes.md` §5, Phase 1 Lead C). No QOU axiom equates the 9-strand $V/W$ Landauer conductance ratio to $(Z_0/2)/R_K$.
4. **Strand 1 remains unforced:** Reading the share at interior strand $i$ gives $[i]_q^2 / (q[9]_q[10]_q)$; neither `def:observation` nor `def:categorical-dirac-operator` singles out boundary strand 1 over interior strands.

---

## 6. Test 4D — `W3` Chirality Direction & Exact Numerical Diagnostics at $q_0$

- **Chirality / direction (`prop:sm-handedness`, `def:categorical-time`):** As `qou-sw31` established, reading $A = aV + bV^\top$ from the opposite end gives $-q/([9]_q[10]_q)$ (chain reversal = surface mirror = antiparticle). However, [`sm-handedness.md`](../../folio/meqou-standard-model/sm-forces-and-charges/sm-handedness.md) explicitly states *"which of the two is called left is a convention"*, and [`categorical-time.md`](../../folio/meqou-foundations/quantum-universes/categorical-time.md) states *"The direction in which time runs is separate data."* Even with $q_0 > 1$ pinned by the hadron mass ladder, no current QOU axiom forces matter ($V \to W$, Dir A) rather than antimatter ($W \to V$, Dir B) at the chain start.
- **Exact proton-pinned $q_0$ diagnostics ($q_0 = 1.109978582751\dots$, CODATA $1/\alpha(0) = 137.035999177$, PDG $1/\alpha(M_Z) = 127.951$):**

| Reading | Exact Formula | Value at $q_0$ | Error vs CODATA ($q^2=0$) | Error vs PDG ($M_Z$) |
| :--- | :--- | :---: | :---: | :---: |
| Direct share (Dir A, near end, $C_{\mathrm{obs}}=1$) | $q_0\,[9]_{q_0}[10]_{q_0}$ | `136.8232089` | `-0.1553%` (`-0.2128`) | `+6.934%` |
| Sheet reflection amplitude ($r = \alpha/(1+\alpha)$) | $q_0\,[9]_{q_0}[10]_{q_0} - 1$ | `135.8232089` | `-0.8850%` (`-1.2128`) | `+6.153%` |
| Balanced (no $q$ factor) | $[9]_{q_0}[10]_{q_0}$ | `123.2665305` | `-10.05%` | `-3.661%` |
| Opposite end / Dir B ($t = q^{-2}$) | $[9]_{q_0}[10]_{q_0} / q_0$ | `111.0530712` | `-18.96%` | `-13.21%` |

No Bring-chain self-loop term arises from $A_n$ to supply the remaining $+0.21279032$ (`+0.1553%`) shift to CODATA `137.035999177`.

---

## 7. Conclusion

Phase 4 fully confirms the owner-approved taxonomy ruling (`#23022`, 2027-01-02 Option 1): while the Bring-chain share $\Delta(A^{-1}aV)_{11} = \frac{1}{q[9]_q[10]_q}$ has rich, exact algebraic realizations as an **odd-Dirac chiral zero-mode shift** (4B-i), a **Hecke–Markov gambler's-ruin excursion probability** (4C-ii), and a **Landauer parallel-wire current-shunt step** (4E-ii), **none of braid relations (4A), twisted Dirac $\mathcal{D}_\nabla$ (4B-ii), observer readout (4C), chirality (4D), or surface impedance / Quantum-Hall gyrators (4E) bridges it to $\alpha_{\mathrm{EM}}$ from current QOU axioms.**
