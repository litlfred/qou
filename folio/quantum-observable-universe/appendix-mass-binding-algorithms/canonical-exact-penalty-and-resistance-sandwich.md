Let $K$ be a linearly ordered field.

1. *(Exact-penalty threshold.)* Let $S$ be a finite nonempty set, $c \colon S \to K$, $\chi \colon S \to K^m$ and $\mu \in K^m$. Call $s$ *feasible* if $\chi_j(s) \ge 0$ for every $j$. Put
$$
  v_j(s) = \max(0, -\chi_j(s)), \qquad V(s) = \sum_{j=1}^m v_j(s)^2, \qquad g = \min_{s \in S}\bigl(c(s) - \mu \cdot \chi(s)\bigr),
$$
and for $\rho \in K$
$$
  H_\rho(s) = c(s) + \sum_{j} \mu_j\, v_j(s) + \tfrac{\rho}{2} V(s), \qquad
  E_\rho(s) = c(s) - \mu \cdot \chi(s) + \tfrac{\rho}{2} V(s).
$$
   (a) $V(s) = 0$ if and only if $s$ is feasible, and then $H_\rho(s) = c(s)$ for every $\mu$ and $\rho$.

   (b) If $s$ is feasible, then $E_\rho(s) = c(s)$ if and only if $\mu \cdot \chi(s) = 0$.

   (c) If $\mu \ge 0$, then $g \le c(s) + \sum_j \mu_j\, v_j(s)$ for every $s \in S$.

   (d) Let $\mu \ge 0$ and let $s^\ast$ be feasible with $c(s^\ast) \le c(s)$ for every feasible $s$. Let $\delta \in K$ with $\delta > 0$ and $\delta \le V(s)$ for every infeasible $s$ with $c(s) + \sum_j \mu_j v_j(s) \le c(s^\ast)$. Put
$$
  \rho_\star = \frac{2\,\bigl(c(s^\ast) - g\bigr)}{\delta} .
$$
Then $H_{\rho_\star}(s^\ast) \le H_{\rho_\star}(s)$ for every $s \in S$. Moreover, for every $\rho > \rho_\star$ and every infeasible $s$, $H_\rho(s^\ast) < H_\rho(s)$; this strict part does not need the minimality of $c(s^\ast)$.

   (e) Let $L \in K$ with $g \le L$, and $\delta > 0$ with $\delta \le V(s)$ for every infeasible $s$ with $c(s) - \mu \cdot \chi(s) \le L$. Then for every $\rho > 2(L - g)/\delta$ and every infeasible $s$, $L < E_\rho(s)$. Here $\mu$ need not be non-negative.

2. *(Resistance sandwiches.)*

   (a) Let $P$ be a finite nonempty set and $r \colon P \to K$ with $r \ge 0$. Then $\max_{e \in P} r_e \le \sum_{e \in P} r_e \le |P|\, \max_{e \in P} r_e$.

   (b) Let $\Gamma$ be a finite nonempty set and $R \colon \Gamma \to K$ with $R > 0$. Then
$$
  \frac{\min_{\gamma \in \Gamma} R_\gamma}{|\Gamma|} \;\le\; \Bigl(\sum_{\gamma \in \Gamma} R_\gamma^{-1}\Bigr)^{-1} \;\le\; \min_{\gamma \in \Gamma} R_\gamma .
$$

   (c) Let $E$ be a set, $h \colon E \to \mathbb{N}$, $q \in K$ with $q > 1$, $n, M \in \mathbb{N}$, $\Gamma$ a finite nonempty set, and for each $\gamma \in \Gamma$ a finite nonempty $P_\gamma \subseteq E$ with $|P_\gamma| \le M$. Put
$$
  L^\ast = \min_{\gamma \in \Gamma}\, \max_{e \in P_\gamma} h(e), \qquad
  R_\gamma = \sum_{e \in P_\gamma} q^{\,n h(e)}, \qquad
  R_{\mathrm{eff}} = \Bigl(\sum_{\gamma \in \Gamma} R_\gamma^{-1}\Bigr)^{-1} .
$$
Then $q^{\,n L^\ast} / |\Gamma| \le R_{\mathrm{eff}} \le M\, q^{\,n L^\ast}$.

   (d) Let $L_1 < L_2$ in $\mathbb{N}$, $n \in \mathbb{N}$, and $q, M_1, C_2, R_1, R_2 \in K$ with $q > 1$ and $C_2 > 0$. If $R_1 \le M_1 q^{\,n L_1}$, $q^{\,n L_2}/C_2 \le R_2$ and $M_1 C_2 < q^{\,n (L_2 - L_1)}$, then $R_1 < R_2$.

3. *(A pair-count identity.)* Let $F$ be any field, $N \colon \mathbb{N} \to \mathbb{N}$ and $b, e \in F$. For $(Z, A) \in \mathbb{N}^2$ put $f(Z, A) = b\, N(A) - e \binom{Z}{2}$, and for finite lists $\mathbf{r}, \mathbf{p}$ of such pairs put $Q(\mathbf{r} \to \mathbf{p}) = \sum_{\mathbf{p}} f - \sum_{\mathbf{r}} f$. Then
$$
\begin{aligned}
  Q\bigl((1,2),(1,2) \to (1,3),(1,1)\bigr) - Q\bigl((1,2),(1,2) \to (2,3),(0,1)\bigr) &= e,\\
  Q\bigl((2,3),(2,3) \to (2,4),(1,1),(1,1)\bigr) - Q\bigl((1,3),(1,3) \to (2,4),(0,1),(0,1)\bigr) &= 2e,
\end{aligned}
$$
so for $e \ne 0$ the second difference divided by the first is $2$, and for $e = 0$ the two $Q$ values in the first line are equal.

In part 1, $g$ is the Lagrangian dual function of Proposition \ref{prop:lagrangian-dual-function}, evaluated at $\mu$, for the problem "minimise $c$ over feasible states", and (d) says that $\rho_\star$, which depends only on $c$, $\chi$, $\mu$ and $\delta$, makes the penalised height $H_\rho$ exact: $s^\ast$ is a global minimiser at $\rho_\star$ and above it every infeasible state lies strictly higher. Part 2(c) follows from (a) applied to each $P_\gamma$ and from (b), in the spirit of the series and parallel laws for networks \cite{doyle-snell1984, foster1924} and of capacity estimates through minimax saddles \cite{bovier-eckhoff-gayrard-klein2002, bovier-eckhoff-gayrard-klein2004}. In part 3 the pairs $(Z, A)$ serve as labels of fragments, a charge and a mass number; nothing beyond the identities is claimed.
