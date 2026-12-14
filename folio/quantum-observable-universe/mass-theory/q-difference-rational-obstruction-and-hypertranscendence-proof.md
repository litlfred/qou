**Proof.** Over an integral domain $R$, the dilation $(\sigma_q P)(X) = P(q X)$ acts on monomials by $\sigma_q(a X^k) = a q^k X^k$. Whenever $q \neq 0$, a non-zero polynomial $P \in R[X]$ of degree $p$ therefore maps to a non-zero polynomial $\sigma_q P$ of degree $p$ with leading coefficient $q^p \operatorname{lc}(P)$.

For clause (1), comparing degrees and leading coefficients on both sides of $A(X) P(q X) Q(X) = B(X) P(X) Q(q X)$ for non-zero $A, B, P, Q \in R[X]$ yields $\deg A + \deg P + \deg Q = \deg B + \deg P + \deg Q$, hence $\deg A = \deg B$, together with $\operatorname{lc}(A)\,q^{\deg P}\,\operatorname{lc}(P)\,\operatorname{lc}(Q) = \operatorname{lc}(B)\,\operatorname{lc}(P)\,q^{\deg Q}\,\operatorname{lc}(Q)$. Canceling $\operatorname{lc}(P)\,\operatorname{lc}(Q) \neq 0$ in the integral domain $R$ gives $\operatorname{lc}(A)\,q^{\deg P} = \operatorname{lc}(B)\,q^{\deg Q}$. Taking $A(X) = (1 - X)^m$ of degree $m \ge 1$ and $B(X) = 1$ of degree $0$ (or vice versa) produces the contradiction $m = 0$.

For clauses (2) and (3), let $u \in R^\times$ satisfy $u^n \neq 1$ for all $n \ge 1$. The orbit map $\mathbb{Z} \to R$, $k \mapsto u^k$, is injective: if $u^a = u^b$ with $a < b$, writing $b = a + d$ with $d \ge 1$ gives $u^a = u^a u^d$ in $R^\times$, hence $u^d = 1$, a contradiction. Fix an integer $d \ge 1$ and a polynomial $C_{\mathrm{num}} \in R[X]$ with $C_{\mathrm{num}}(1) \neq 0$, and suppose for contradiction that some pair $(P, Q) \in R[X]^2$ with $Q \neq 0$ satisfies

$$
(1 - X)^d\bigl(P(X)\,Q(u X) - P(u X)\,Q(X)\bigr) \;=\; C_{\mathrm{num}}(X)\,Q(X)\,Q(u X).
$$

Choose such a pair minimizing $\deg Q$. If $P(r) = Q(r) = 0$ for some $r \in R$, division by the monic linear factor $X - r$ gives $P(X) = (X - r) P_1(X)$ and $Q(X) = (X - r) Q_1(X)$ with $Q_1 \neq 0$ and $\deg Q_1 < \deg Q$. Applying $\sigma_u$ factors out $(X - r)(u X - r) \neq 0$ from both sides of the cleared relation, contradicting the minimality of $\deg Q$. Hence $P(r) \neq 0$ at every root $r \in R$ of $Q$.

Evaluating the cleared relation at $X = 1$ annihilates the left-hand side because $d \ge 1$, leaving $0 = C_{\mathrm{num}}(1)\,Q(1)\,Q(u)$. Since $C_{\mathrm{num}}(1) \neq 0$, either $Q(1) = 0$ or $Q(u) = 0$. Because $Q \neq 0$ has at most $\deg Q$ roots in the integral domain $R$ and $k \mapsto u^k$ is injective, the exponent set $S = \{k \in \mathbb{Z} : Q(u^k) = 0\}$ is finite and non-empty (containing $0$ or $1$). Let $k_{\max} = \max S$ and $k_{\min} = \min S$, so $k_{\min} \le k_{\max}$. At $X = u^{k_{\max}}$, the root condition $Q(u^{k_{\max}}) = 0$ together with $P(u^{k_{\max}}) \neq 0$ and $Q(u^{k_{\max}+1}) \neq 0$ reduces the evaluated relation to

$$
(1 - u^{k_{\max}})^d\,P(u^{k_{\max}})\,Q(u^{k_{\max}+1}) \;=\; 0,
$$

forcing $u^{k_{\max}} = 1 = u^0$ and hence $k_{\max} = 0$ by orbit injectivity. At $X = u^{k_{\min}-1}$, the shifted root condition $Q(u^{k_{\min}}) = 0$ together with $P(u^{k_{\min}}) \neq 0$ and $Q(u^{k_{\min}-1}) \neq 0$ reduces the evaluated relation to

$$
-(1 - u^{k_{\min}-1})^d\,P(u^{k_{\min}})\,Q(u^{k_{\min}-1}) \;=\; 0,
$$

forcing $u^{k_{\min}-1} = 1 = u^0$ and hence $k_{\min} = 1$. Combining the two bounds yields $1 = k_{\min} \le k_{\max} = 0$, which is impossible.

Specializing $d = 1$ and $C_{\mathrm{num}}(X) = X$ (for which $C_{\mathrm{num}}(1) = 1 \neq 0$) establishes the first statement of clause (2), and applying the same specialization to the pair $(N_\theta(P, Q), Q^2)$ with $Q^2 \neq 0$ establishes the second. For clause (3), the quotient rule for $\theta = X \partial_X$ gives $N_\theta(N_j, (1 - X)^{j+1}) = (1 - X)^j N_{j+1}$, and induction on $j$ evaluates $N_j(1) = j!$. In $C_L(X) = \sum_{j=0}^r c_j (1 - X)^{r - j} N_j(X)$, every term with $j < r$ vanishes at $X = 1$, leaving $C_L(1) = c_r \, r! \neq 0$ in characteristic zero whenever $c_r \neq 0$; the pole-orbit collapse with $d = r + 1 \ge 1$ and $C_{\mathrm{num}} = C_L$ then rules out any rational solution.

For clause (4), fix $q \in \mathbb{Q}$ with $0 < q < 1$ (so $q^n < 1$ for every $n \ge 1$, making $q \in \mathbb{Q}^\times$ non-torsion) and suppose $P, Q \in \mathbb{Q}[X]$ with $Q \neq 0$ agree on cuts with one of the three stage families. On the quantum-logarithm disc $|w| < 1$, the stage identity $(1 - w)(L_{1,q}^{(n)}(w) - L_{1,q}^{(n)}(q w)) = w - w^{n+1}$ implies $L_{1,q}(w) \sim L_{1,q}(q w) + w / (1 - w)$ as located cuts because $|w|^{n+1}/(1 - w) \to 0$. Along any geometric test sequence $w_m = c\,q^{m+2}$ ($c \neq 0$, with $c = -(1 - q)/2$ in the Euler case and $c = 1$ in the $q$-Gamma and quantum-logarithm cases), the points $w_m$ are pairwise distinct and lie inside the respective rational patch together with $q w_m$. Let $B(X) = Q(X) Q(q X) \neq 0$ and let $D(X)$ denote the corresponding cleared difference residual ($P(X) Q(q X) - (1 - X) P(q X) Q(X)$, $P(q X) Q(X) - (1 - X) P(X) Q(q X)$, or $(1 - X)(P(X) Q(q X) - P(q X) Q(X)) - X Q(X) Q(q X)$). At every $m \ge 0$, either $B(w_m) = 0$ or cut transitivity equates the two constant limits and forces $D(w_m) = 0$; hence $(B D)(w_m) = 0$ for all $m \ge 0$. Because a non-zero polynomial over $\mathbb{Q}$ has finitely many roots, $B D = 0$, and $B \neq 0$ forces $D = 0$. In the inhomogeneous case this immediately contradicts clause (2). In the Euler and $q$-Gamma cases clause (1) forces $P = 0$; choosing $m \ge 0$ with $Q(w_m) \neq 0$ then forces the stage family at $w_m$ to agree with $0$, contradicting negative-argument non-vanishing for $E$ and contradicting $G(q^{m+2}) \sim \prod_{j=1}^{m+1} (1 - q^j) > 0$ (derived inductively from $G(q) \sim 1$ and $G(q a) \sim (1 - a) G(a)$) for $G$. $\qquad\blacksquare$
