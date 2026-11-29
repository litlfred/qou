Let $R$ be a commutative ring with unity, $A$ an $R$-algebra which is free as a
$R$-module and without quasi-zeros, and let $(\mathcal{B},<)$ be an
[admissible system](#def:admissible-system) on $A$. Items 5.1–5.3 of
Definition 5 are made in this setting.

Let $I$ be a (two-sided) ideal in $A$. Let $I$ have a set of generators:

$$
\mathcal{G} = \{ g_\gamma \mid \gamma \in \Gamma \} \text{ for some index set } \Gamma
$$

Then we say that $\mathcal{G}$ is a *Gröbner basis with respect to
$(\mathcal{B},<)$* if for every $h \in I$ we have a representation:

$$
h = \sum_{k \in K} \lambda_k u_k \cdot g_{\gamma_k} \cdot v_k
$$

for $K$ an index set, $\gamma_k \in \Gamma$, $\lambda_k \in R^{\ast}$ and
$u_k, v_k \in \mathcal{B}$ such that
$\LM(u_k \cdot g_{\gamma_k} \cdot v_k) \le \LM(h)$ whenever
$u_k \cdot g_{\gamma_k} \cdot v_k \ne 0$.

*Editorial notes.* (a) The source reads "a (two-sided) ideal in $I$"; the ideal
is in $A$. (b) The source's bound reads $\LM(f)$; no $f$ is in scope and the
element represented is $h$, so $\LM(h)$ is written.
