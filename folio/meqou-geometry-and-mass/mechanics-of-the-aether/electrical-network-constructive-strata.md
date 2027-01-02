Let $V$ be a finite vertex set with symmetric edge weights $c : V \times V \to R$ ($c(x, y) = c(y, x)$) and weighted Laplacian $(\Delta_N \varphi)(x) := \sum_{y \in V} c(x, y)\bigl(\varphi(x) - \varphi(y)\bigr)$ \cite{biggs1993,doyle-snell1984,weyl1923,lyons-peres2016}. The discrete electrical-network calculus decomposes into three exact algebraic and order strata:

1. *Commutative-ring and unit stratum ($R$ a commutative ring).*
   - Around any closed walk $p_0, p_1, \dots, p_n = p_0$ in $V$ and for any potential $\varphi : V \to G$ valued in an additive abelian group $G$, Kirchhoff's voltage sum telescopes identically: $\sum_{k=0}^{n-1} \bigl(\varphi(p_k) - \varphi(p_{k+1})\bigr) = 0$, while $\sum_{x \in V} (\Delta_N \varphi)(x) = 0$ over $R$.
   - Eliminating an interior vertex $v \in V$ of incident conductance sum $D_v := \sum_{y \ne v} c(v, y)$ defines the cleared Star--Mesh conductances $\widetilde{c}_v(x, y) := D_v\,c(x, y) + c(x, v)\,c(v, y)$ on $V \setminus \{v\}$. Whenever $\psi : V \to R$ satisfies the equilibrium balance $D_v\,\psi(v) = \sum_{y \ne v} c(v, y)\,\psi(y)$, every vertex $x \in V$ satisfies the division-free Schur identity
     $$
     \sum_{y \in V \setminus \{v\}} \widetilde{c}_v(x, y)\bigl(\psi(x) - \psi(y)\bigr) = D_v \sum_{y \in V} c(x, y)\bigl(\psi(x) - \psi(y)\bigr).
     $$
   - Whenever $x, y, z \in R^\times$ and $s := xy + yz + zx \in R^\times$, Kennelly's star legs $y_a = s y^{-1}$, $y_b = s z^{-1}$, $y_c = s x^{-1}$ \cite{kennelly1899} have invertible star degree sum $y_a + y_b + y_c$ with inverse $d^{-1} := xyz\,s^{-2} \in R^\times$ and recover $y_a y_b d^{-1} = x$ in $R$.
   - Grounding $N$ at $r \in V$ defines the reduced Laplacian $L^{(r)} \in M_{V \setminus \{r\}}(R)$, the Kirchhoff cofactor polynomial $T_r(N) := \det L^{(r)} \in R$ (evaluating to $c$ on $K_2(c)$ and to $xy + yz + zx$ on $K_3(x, y, z)$), and the adjugate dipole potential
     $$
     \widetilde{\varphi}_{r; a, b}(y) := \widetilde{G}_r(y, a) - \widetilde{G}_r(y, b), \qquad
     \widetilde{G}_r(y, z) := \begin{cases} (\operatorname{adj} L^{(r)})_{y, z} & \text{if } y \ne r \text{ and } z \ne r, \\ 0 & \text{otherwise.} \end{cases}
     $$
     At *every* vertex $x \in V$ (including $x = r$), $\widetilde{\varphi}_{r; a, b}$ satisfies the universal cleared dipole equation
     $$
     (\Delta_N \widetilde{\varphi}_{r; a, b})(x) = T_r(N)\,(\delta_{x, a} - \delta_{x, b}).
     $$
     Whenever $T_r(N) = u \in R^\times$, $\varphi := u^{-1}\widetilde{\varphi}_{r; a, b}$ solves $\Delta_N \varphi = \delta_a - \delta_b$ with terminal voltage drop $R_{\mathrm{eff}}^{(u)}(N, r; a, b) := u^{-1}\bigl(\widetilde{\varphi}_{r; a, b}(a) - \widetilde{\varphi}_{r; a, b}(b)\bigr)$.
2. *Strict-ordered-ring stratum ($R$ a strict ordered commutative ring with $c(x, y) \ge 0$, such as $\mathbb{Z}$ or $\mathbb{Z}[q]$).*
   - The doubled Green identity $2\,\mathcal{E}_N(\varphi) = \sum_{x, y \in V} c(x, y)\bigl(\varphi(x) - \varphi(y)\bigr)^2$ for $\mathcal{E}_N(\varphi) := \sum_{x \in V} \varphi(x)\,(\Delta_N \varphi)(x)$ implies $\mathcal{E}_N(\varphi) \ge 0$, harmonic constancy on connected networks, and the division-free Dirichlet Cauchy--Schwarz inequality
     $$
     \Bigl(\sum_{x \in V} \psi(x)\,(\Delta_N \varphi)(x)\Bigr)^2 \le \mathcal{E}_N(\varphi)\,\mathcal{E}_N(\psi).
     $$
   - *Cleared-denominator Rayleigh monotonicity:* if $0 \le c(x, y) \le c'(x, y)$ for all $x, y \in V$ and $\Delta_N \varphi = d\,(\delta_a - \delta_b)$, $\Delta_{N'} \varphi' = d'\,(\delta_a - \delta_b)$ with $d, d' > 0$ in $R$, then
     $$
     d\,\bigl(\varphi'(a) - \varphi'(b)\bigr) \le d'\,\bigl(\varphi(a) - \varphi(b)\bigr).
     $$
   - *Cleared collision turnaround and hysteresis release:* for $F_{\mathrm{clr}}(y) := \rho\,y\,(1 + \beta y)^2 - \kappa\alpha$ in $R$ with $\kappa, \alpha > 0$ and $\beta \ge 0$, grazing contact is attractive ($F_{\mathrm{clr}}(0) = -\kappa\alpha < 0$), compression past $\kappa\alpha < \rho y$ ($y \ge 0$) forces repulsive turnaround ($F_{\mathrm{clr}}(y) > 0$), and switching from inward compliance $\kappa_{\mathrm{in}}$ to reconfigured outward compliance $\kappa_{\mathrm{out}} < \kappa_{\mathrm{in}}$ at saturation depth $D_{\mathrm{sat}} > 0$ releases positive hysteresis energy $(\kappa_{\mathrm{in}} - \kappa_{\mathrm{out}})\,D_{\mathrm{sat}} > 0$.
3. *Strict-ordered-field stratum ($K$ a strict ordered field, such as $\mathbb{Q}$ or $\mathbb{Q}(q)$).* On every finite passive network $N$ over $K$ satisfying Liouville's harmonic-constancy property (in particular, every connected passive network of [the electrical-network definition](#meqou-foundations:def:electrical-network)) and for every ground vertex $r \in V$ and terminal pair $a, b \in V$, $T_r(N) \ne 0$, and the explicit Cramer/adjugate ratio
   $$
   R_{\mathrm{eff}}^{\mathrm{comp}}(N, r; a, b) := \frac{\widetilde{\varphi}_{r; a, b}(a) - \widetilde{\varphi}_{r; a, b}(b)}{T_r(N)} \in K
   $$
   is independent of $r$ and coincides identically with the effective resistance $R_{\mathrm{eff}}(a, b)$ of [Kron reduction](#meqou-foundations:prop:kron-reduction).

**Remark (Archimedean completion).** None of the three strata uses the real numbers. The other finite network results of this chapter, the [Kron--Gröbner](#meqou-foundations:prop:kron-groebner-elimination), [divided-power Kenyon-angle](#meqou-foundations:prop:kenyon-angle-divided-powers) and [collision-rerouting](#meqou-foundations:prop:electrical-collision-rewrite-bridge) laws, are stated over these same rings and fields. Dedekind order completion first enters at the infinite-graph wired and free exhaustion limits $R^W(a, b) = \sup_n R_{G_n^W}(a, b) \le \inf_n R_{G_n^F}(a, b) = R^F(a, b)$, the wired resistances increasing and the free ones decreasing in $n$ ([the tower-resistance proposition](#meqou-foundations:prop:kron-tower-resistance)) and at the continuum mesh limits $h \to 0^+$ ([the Reeb--Hodge Maxwell limit](#thm:reeb-hodge-continuum-maxwell-limit)). This placement of the limits is a reading of where those results are stated, not a theorem.
