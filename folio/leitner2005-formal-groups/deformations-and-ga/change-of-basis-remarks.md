**5.1.4.1.** In (Line 5) of the algorithm, the leading monomial of $f$ drops which ensures that the algorithm will terminate. We note that we obviously have that $\delta_{x_i^{p^r}} = \delta^{p^r\epsilon_i}_<$. Let us denote the above $k$-module isomorphism by $\Gamma_<\colon k\langle\delta_I\rangle\to k\langle\delta^J_<\rangle$. Let us call $\delta_I = \sum_J\gamma^<_{I,J}\delta^J_<$ the *$<$-expansion* of $\delta_I$. We also remark that the multiplicative basis induces an embedding

$$
\iota_<\colon\ \mathrm{Dist}(G)\to k\langle\delta^J_<\rangle\hookrightarrow TX, \qquad \delta_I\mapsto\sum_J\gamma^<_{I,J}\delta^J_<\mapsto\sum_J\gamma^<_{I,J}\delta^J_<.
$$

**5.1.4.2.** We call this basis multiplicative in view of the fact that $G$ is commutative and $\binom{I+J}{I}\ne 0$, then $\delta^I_<\cdot\delta^J_< = \delta^{I+J}_<$. In the general case, we see that to compute the product $\delta^I_<\cdot\delta^J_<$ we only need know two "rules":

$$
R_{x_i^{p^r}} := \delta_{x_i^{p^r}}^p\in\mathrm{Dist}_{p^{r+1}-1}(G),
\qquad
\pi(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}}) := \delta_{x_i^{p^r}}\delta_{x_j^{p^s}} - \delta_{x_j^{p^s}}\delta_{x_i^{p^r}}\in\mathrm{Dist}_{p^r+p^s-1}(G).
$$

> **Erratum E5.6.** 5.1.4.2 should read "if $G$ is commutative and $\binom{I+J}{I}\ne 0$ (in $k$), then …": by Lucas' theorem the binomial is nonzero mod $p$ exactly when adding $I$ and $J$ digitwise produces no carries, and then the digits of $I+J$ are the sums of the digits, which with commutativity gives $\delta^I_<\cdot\delta^J_< = \delta^{I+J}_<$. The map $\iota_<$ is an embedding of $k$-modules only, not of algebras.
