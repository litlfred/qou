*Let $R$ be a linearly ordered commutative ring, for example $\mathbb{R}$. Let $q \in R$ be a unit with $q > 0$ and $q \neq 1$, and let $\Delta \in R$ satisfy*

$$
  2\Delta = \delta(q), \qquad \delta(q) = q + q^{-1}.
$$

*Then $\Delta > 1$.*

Here $\delta$ is the Temperley--Lieb loop weight, the balanced quantum integer $[2]_q$, and $\Delta$ is the anisotropy of the associated spin chain. Over $\mathbb{R}$ it is $\Delta(q) = \tfrac12(q + q^{-1})$. The proof is the arithmetic--geometric mean inequality in the form $q\,(q + q^{-1} - 2) = (q-1)^2$, which is strictly positive exactly when $q \neq 1$.

Two features of the statement matter more than its difficulty.

First, the hypothesis is *only* $q \neq 1$. No calibration input enters, and no parameter is available to adjust: the conclusion is forced by the :refterm[aether]{#meqou-annexes:aether} being a genuine deformation rather than the classical point. Writing $q = e^{\lambda}$ gives $\Delta = \cosh \lambda$, so the inequality is the statement that a real deformation parameter cannot produce $|\Delta| < 1$.

Second, the value $\Delta = 1$ is a phase boundary rather than an arbitrary threshold. The regime $\Delta > 1$ is the massive, Ising-like phase of the chain; the regime $|\Delta| < 1$ is the massless phase, reached only on $|q| = 1$. The contrapositive is recorded alongside the proposition: an anisotropy at or below unity forces $q = 1$, so the massless phase is unreachable from a real :refterm[aether deformation parameter]{#aether-parameter}.

**Algebraic structure**

Two identities hold in every commutative ring, with no order:

$$
  2\Delta + h(q) = 2q, \qquad 2\Delta - h(q) = 2q^{-1},
  \qquad h(q) = q - q^{-1} .
$$

They say that the anisotropy and the Hecke parameter recombine to $q$ and $q^{-1}$. These are the entries in which the Temperley--Lieb generator differs from an undeformed exchange operator, and [the identification with the open spin chain](#prop:temperley-lieb-sum-open-xxz-chain) rests on them.
