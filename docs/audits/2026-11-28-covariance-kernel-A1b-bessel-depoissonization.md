# Covariance-kernel epic (`qou-x631`) — BOO discrete-Bessel 4-point Wick cumulant, linear-response insufficiency, and exact Cauchy depoissonization (`qou-g0n2`)

**Date:** 2026-11-28 · **Bean:** `qou-g0n2` (Deliverables 1b & 2, parent `qou-m6dn` / `qou-x631`) · **Discipline:** `mp.dps = 85` + exact `Fraction` (`0` `float64`); `[CommRing R]` Lean 4 (`0 sorry`); no fit; nothing wired to `c_k`; `q_0`-independent.

## Summary of results

Building on Deliverable 1 (`docs/audits/2026-07-25-covariance-kernel-A1b-dpp-maya-representation.md`) and `HeckeTemperleyLieb/HookSquareContentAndMayaPolynomial.lean`, this tranche formalizes and measures the full algebraic and analytic depoissonization structure of the Borodin–Okounkov–Olshanski (`math/9905032`) discrete-Bessel determinantal point process for $\nu_v(n) = \mathrm{Cov}_{\mathrm{Planch}_n}(N_v, \omega_3)$:

1. **Connected 4-point Maya particle-hole Wick cumulant (`[CommRing R]`):**
   For a determinantal point process with correlation kernel $K(x, y)$ and Maya particle-hole indicator $p(a, b) = (1 - m_a) m_b$, adjacent overlaps $b = c$ or $a = d$ vanish identically by Pauli exclusion ($m_x (1 - m_x) = 0$), while for pairwise distinct sites $(a, b, c, d)$ all disconnected terms $(\det A)(\det C)$ cancel analytically:
   $$\mathrm{Cov}\bigl((1 - m_a) m_b,\; (1 - m_c) m_d\bigr) = (\det B)(\det B') - \operatorname{tr}\bigl(\operatorname{adj}(A)\, B\, \operatorname{adj}(C)\, B'\bigr),$$
   where $A = \begin{pmatrix} 1 - K_{aa} & -K_{ab} \\ K_{ba} & K_{bb} \end{pmatrix}$, $C = \begin{pmatrix} 1 - K_{cc} & -K_{cd} \\ K_{dc} & K_{dd} \end{pmatrix}$, $B = \begin{pmatrix} -K_{ac} & -K_{ad} \\ K_{bc} & K_{bd} \end{pmatrix}$, and $B' = \begin{pmatrix} -K_{ca} & -K_{cb} \\ K_{da} & K_{db} \end{pmatrix}$. At $\theta = 10^{-3}$, the `85-dps` BOO discrete-Bessel 4-point Wick evaluation agrees with the independent Poissonized partition sum to $< 10^{-72}$.

2. **Discrete Bessel Christoffel–Darboux telescoping (`[CommRing R]`):**
   For any sequence $J : \mathbb{Z} \to R$ satisfying $k J_k = z (J_{k-1} + J_{k+1})$, the denominator-free $M$-term Hankel-Gram kernel $\mathsf{J}_M(x, y) = \sum_{s=1}^M J_{x+s} J_{y+s}$ satisfies the exact telescoping identity
   $$(x - y)\,\mathsf{J}_M(x, y) = z\bigl(J_x J_{y+1} - J_{x+1} J_y\bigr) - z\bigl(J_{x+M} J_{y+M+1} - J_{x+M+1} J_{y+M}\bigr)$$
   and positive semidefiniteness $\sum_{x,y \in S} c_x c_y \mathsf{J}_M(x, y) = \sum_{s=1}^M \bigl(\sum_{x \in S} c_x J_{x+s}\bigr)^2 \ge 0$.

3. **Deliverable 1b — Why Gaussian linear-response conditioning fails:**
   Linear-response conditioning on $|\lambda| = \sum_{v \ge 1} N_v$ at $\theta = n$,
   $$\mathrm{Cov}_{\mathrm{LR}}(N_v, \textstyle\sum h^2) = \mathrm{Cov}_\theta(N_v, \textstyle\sum h^2) - \frac{\mathrm{Cov}_\theta(N_v, |\lambda|)\,\mathrm{Cov}_\theta(\sum h^2, |\lambda|)}{\mathrm{Var}_\theta(|\lambda|)},$$
   restores the fixed-$n$ sum rule $\sum_{v \ge 1} \mathrm{Cov}_{\mathrm{LR}}(N_v, \sum h^2) = 0$ ($< 1.5 \times 10^{-94}$ at `95 dps`), yet fails to reproduce the fixed-$n$ interior sign alternations of $\nu_v(n)$ ($1/4$ signs at $n=4$, $5/6$ at $n=6$, $5/8$ at $n=8$, and $8/10$ at $n=10$: `-+-----+++` vs exact `-+-+-+-+++`). Two distinct obstructions account for this:
   - **Uncancelled quadratic $|\lambda|^2$ bias:** Since $\sum_{\square \in \lambda} h(\square)^2 = \omega_3(\lambda) + \frac{3|\lambda|^2 - |\lambda|}{2}$, linear projection onto $|\lambda|$ kills the $-\frac{1}{2}|\lambda|$ term while leaving $\frac{3}{2}\mathrm{Cov}_{\mathrm{LR}}(N_v, |\lambda|^2) \ne 0$ (`covLR_quadratic_size_obstruction`).
   - **Width-$\sqrt{n}$ Poisson kernel smearing:** Because $\mathbb{E}_{\mathrm{Planch}_k}[\omega_3] = 0$ for every $k \ge 0$, $\mathrm{Cov}_{M^\theta}(N_v, \omega_3) = e^{-\theta}\sum_{k=0}^\infty \frac{\theta^k}{k!}\,\nu_v(k)$ and $\mathrm{Cov}_{M^\theta}(\omega_3, |\lambda|) = 0$ identically; evaluating at $\theta = n$ averages $k \mapsto \nu_v(k)$ against $\mathrm{Poisson}(n)$, washing out step-by-step $(-1)^{k-v}$ rim oscillations.

4. **Deliverable 2 — Exact rational $\mathbb{Q}[[\theta]]$ and `95-dps` Cauchy contour depoissonization:**
   Conjugating the discrete Bessel kernel by the diagonal gauge $\theta^{x/2}$ yields $\widetilde{\mathsf{J}}(x, y; \theta) \in \mathbb{Q}[[\theta]]$ with zero fractional powers of $\theta$ and identical principal minors. Feeding $\widetilde{\mathsf{J}}(x, y; \theta)$ into the 4-point connected Maya Wick formula and applying exact binomial Cauchy depoissonization (`depoissCoeff`, $n! [\theta^n] (e^\theta \cdot)$) recovers every fixed-$n$ Plancherel covariance $\nu_v(n) = \mathrm{Cov}_{\mathrm{Planch}_n}(N_v, \omega_3)$ **with zero rational error** for $3 \le n \le 10$ (without enumerating partitions or hook lengths), and to $4.64 \times 10^{-82} < 10^{-75}$ (`10/10` exact signs at $n = 10$) via 50-point `95-dps` Cauchy contour quadrature on $|\theta| = 1/2$.

## Scope & open status

Exact structural formalization (`DeterminantalMayaBesselDepoissonization.lean`) and `85-dps` / exact-rational depoissonization bridge (`boo_bessel_dpp_depoissonization_probe.py`). Does **not** prove the all-$n$ inequality $\mathrm{Cov}_{\mathrm{Planch}_n}(\ln f^\lambda, \omega_3) < 0$ ($n \ge 4$); bean `qou-g0n2` remains open.

## Artefacts

- Lean 4 module: [`folio/quantum-observable-universe/lean/HeckeTemperleyLieb/DeterminantalMayaBesselDepoissonization.lean`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/DeterminantalMayaBesselDepoissonization.lean)
- Compute probe: [`computations/deltalambda/boo_bessel_dpp_depoissonization_probe.py`](../../computations/deltalambda/boo_bessel_dpp_depoissonization_probe.py)
- Witness JSON: [`computations/deltalambda/boo-bessel-dpp-depoissonization.witness.json`](../../computations/deltalambda/boo-bessel-dpp-depoissonization.witness.json)
