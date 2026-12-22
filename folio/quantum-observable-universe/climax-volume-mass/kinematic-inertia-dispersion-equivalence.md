Let $R$ be a commutative ring, let $q, q^{-1} \in R$ satisfy $q\,q^{-1} = 1$, and write $\hbar_q := 1 - q^{-1}$ ([quantum Planck constant](#def:quantum-planck-constant)). Let $\mathcal{B}$ be a class of braid representatives with holonomy mass functional $\mathfrak{m}_{\mathrm{hol}} \colon \mathcal{B} \to R$ and formal velocity dispersion series $E(\beta) = \sum_{k \ge 0} e_k(\beta)\,v^k \in R[[v]]$. Define the **kinematic inertia** of $E(\beta)$ over $R$ by the second formal velocity jet at rest:
$$
\mathfrak{m}_{\mathrm{kin}}\bigl(E(\beta)\bigr)
  \;:=\;
  \bigl(\partial_v^2 E(\beta)\bigr)\big|_{v = 0}
  \;=\;
  2\,e_2(\beta) \in R.
$$
Unlike an unconstrained function on $\mathcal{B}$, the equality $\mathfrak{m}_{\mathrm{kin}}(E(\beta)) = \mathfrak{m}_{\mathrm{hol}}(\beta)$ is refuted on any velocity-independent series $E(\beta) = e_0(\beta)$ whenever $\mathfrak{m}_{\mathrm{hol}}(\beta_0) \neq 0$, and satisfies three algebraic characterizations over $R$:

1. *Causal-cone mass-shell criterion.* Suppose $E(\beta) \in R[[v]]$ satisfies the division-free causal-cone dispersion relation $\bigl(1 - (q - 1)^2 v^2\bigr)\,E(\beta)^2 = e_0(\beta)^2$ in $R[[v]]$ (corresponding to $c_q = 1/(q - 1)$ in the [categorical Hamiltonian](#def:categorical-hamiltonian) \cite{connes1994}) with vanishing linear drift $e_1(\beta) = 0$ and left-regular rest term $e_0(\beta)$. Then $\mathfrak{m}_{\mathrm{kin}}(E(\beta)) = (q - 1)^2\,e_0(\beta)$, and consequently
   $$
   \mathfrak{m}_{\mathrm{kin}}\bigl(E(\beta)\bigr) = \mathfrak{m}_{\mathrm{hol}}(\beta)
     \quad\Longleftrightarrow\quad
     (q - 1)^2\,e_0(\beta) = \mathfrak{m}_{\mathrm{hol}}(\beta).
   $$
2. *Operator Dirac-trace identity and classical $q = 1$ obstruction.* When $e_0(\beta) = (1 - q^{-1})^2 A_\beta - q^{-2} C_\beta$ is the traced Reeb-velocity Legendre difference of $\mathcal{L}_q$, clearing $q^2$ gives
   $$
   q^2\,(q - 1)^2\,e_0(\beta)
     \;=\;
     (q - 1)^2\bigl((q - 1)^2 A_\beta - C_\beta\bigr),
   $$
   which vanishes identically at $q = 1$ for every pair $(A_\beta, C_\beta) \in R^2$. In particular, a dispersion as in item 1 at $q = 1$ has $\mathfrak{m}_{\mathrm{kin}}(E(\beta)) = 0$ whatever its rest value, so it cannot match a non-zero classical holonomy mass $\mathfrak{m}_{\mathrm{hol}}(\beta)\big|_{q = 1} \neq 0$ without the causal-cone rescaling $(q - 1)^{-2} = c_q^2$.
3. *Lagrange-resolvent and [$q$-momentum](#def:q-momentum) susceptibility criterion.* When $E(\beta)$ arises from the [$q$-energy](#def:q-energy) translational term $\hbar_q\,p_q(\beta, v)^2/(2\,[n]_q)$ with linear [$q$-momentum](#def:q-momentum) susceptibility $p_q(\beta, v) = \mu(\beta)\,v + O(v^2)$ so that $[n]_q\,\mathfrak{m}_{\mathrm{kin}}(E(\beta)) = \hbar_q\,\mu(\beta)^2$ with $[n]_q \in R$ left-regular,
   $$
   \mathfrak{m}_{\mathrm{kin}}\bigl(E(\beta)\bigr) = \mathfrak{m}_{\mathrm{hol}}(\beta)
     \quad\Longleftrightarrow\quad
     \hbar_q\,\mu(\beta)^2 = [n]_q\,\mathfrak{m}_{\mathrm{hol}}(\beta).
   $$
