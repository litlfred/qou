*Let $q > 0$, $0 \le z \le 1$, and $\ell(x) = -\mathrm{Li}_2^q(-x)$ for the symmetric
$q$-dilogarithm. For generator values $V = (V_1, \dots, V_k)$ put*

$$
  \mathfrak{m}(V) = \sum_i \ell(|V_i|) + z^2 \sum_{i<j} \ell(V_i V_j),
  \qquad
  w(V) = \sum_i |V_i| + z^2 \sum_{i<j} |V_i V_j| .
$$

*Let $V$ be the generator values of the free system and $U$ those of the atom. Suppose
that all $|V_i|$, $|U_i|$ and all products $|V_iV_j|$, $|U_iU_j|$ with $i<j$ are at most $r$, where
$0 \le r < 1$. Then the binding contribution*
$\Delta^{(n)} = \mathfrak{m}(z^{n-1}V) - \mathfrak{m}(z^{n-1}U)$ *of level $n$ satisfies*

$$
  |\Delta^{(n)}| \;\le\; \frac{w(V) + w(U)}{1-r}\; z^{\,n-1}
  \qquad\text{for all } n \ge 1 .
$$

So $\Delta_{\max} = (w(V)+w(U))/(1-r)$ bounds every level, and for $z < 1$ the contributions
tend to $0$. The function $\mathfrak{m}$ is the single-generator and the pair term of the
[mass-endomorphism tower](#ident:mass-endomorphism-tower), and $z$ is there the
Markov parameter $q^3/(q^2+1)$, which is at most $1$ for $q \le 1.46$. The tower has the absolute value
$|V_iV_j|$ in the pair term. That is the case of non-negative values here, and replacing each $V_i$ by
$|V_i|$ changes neither the hypotheses nor the bound.

**What is a reading.** The proposition takes $z^{n-1}V_i$ as the generator values at level
$n$, one factor $z$ for each step of the tower. This is a choice. The [convergence of the
tower sum](#prop:jet-tower-convergence) needs only some bound on the levels, and gets one
from this choice.

**Comparison with the computation.** For ${}^2\mathrm{H}$, ${}^3\mathrm{H}$ and
${}^3\mathrm{He}$ the values of $|\Delta^{(n)}|$ were computed up to $n = 7$. They decrease
at every step, for ${}^2\mathrm{H}$ from $1.316$ to $0.036$. The program replaces an argument
of absolute value at least $1$ by a value just below $1$. The function changed in this way is
still bounded by a constant times $|x|$, and the proof applies to every such function, with
that constant in place of $1/(1-r)$.
