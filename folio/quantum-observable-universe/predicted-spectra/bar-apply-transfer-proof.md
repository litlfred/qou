(1) Assume $\forall q > a,\, P(q)$. Let $0 < q < a^{-1}$. Then $q^{-1} > a$, so $P(q^{-1})$ holds, and bar-invariance gives $P(q)$. Conversely, assume $P(q)$ for all $0 < q < a^{-1}$, and let $q > a$. Then $0 < q^{-1} < a^{-1}$, so $P(q^{-1})$ holds, and bar-invariance gives $P(q)$.

(3) Apply (1) with $a^{-1}$ in place of $a$: $(\forall q > a^{-1},\, P(q)) \iff (\forall q,\ 0 < q < a \Rightarrow P(q))$. Negating both sides gives $(\exists q > a^{-1},\, \neg P(q)) \iff (\exists q,\ 0 < q < a \land \neg P(q))$, which is (3).

(2) For the first clause, let $a < 1$ and $P(q) := \bigl(q \in (a, a^{-1})\bigr)$. The interval is non-empty and invariant under $q \mapsto q^{-1}$, so $P$ is bar-invariant on $\mathbb{R}_{>0}$, holds on $(a, a^{-1})$, and fails at every $q \notin [a, a^{-1}]$; so the extension does not follow. For the second clause, call a predicate $P$ on $\mathbb{R}_{>0}$ continuous when its indicator $\mathbb{R}_{>0} \to \{0, 1\}$ is continuous for the discrete topology on $\{0,1\}$, equivalently when $\{q : P(q)\}$ is open and closed. Since $\mathbb{R}_{>0}$ is connected, a continuous $P$ is constant. It holds on the non-empty interval $(a, a^{-1})$, hence everywhere on $\mathbb{R}_{>0}$, which is the symmetric extension across both endpoints. $\square$

*Applications.* The bar-transfer principle establishes that a one-sided :refterm[aether]{#aether} bound for a bar-invariant property yields the bar-conjugate bound. If one proves 

$$
  q_0 > 1/\varphi^2 \quad\Rightarrow\quad
  \mathcal{E}_{q_0}\text{ is non-degenerate}
$$

then bar-applying yields

$$
  q_0 < \varphi^2 \quad\Rightarrow\quad
  \mathcal{E}_{1/q_0}\text{ is non-degenerate}
$$

The property holds on the super-classical wing $(1, \varphi^2)$ exactly as established on the sub-classical wing $(1/\varphi^2, 1)$. Both derivations fold into a single statement on the bar-self-dual band $\mathcal{B} = (1/\varphi^2, \varphi^2)$.

Every two-sided stability statement of the form

$$
  q \in (a, a^{-1}) \Longleftrightarrow \text{stable}
$$

with a bar-invariant stability condition requires proving only one inequality. The companion inequality is automatic. Apply this to the following eligible bar-invariant predicates:
- $\Delta(\mathcal{E}_q) < 0$ (single real component), via bar T-duality.
- Slater-strict feasibility of the confinement SDP formulated $\iota$-equivariantly in $q$.
- Markov-trace positivity on the Hecke algebra ($\sigma_i \leftrightarrow \sigma_i^{-1}$).
- $j$-invariant finiteness of the Descartes elliptic curve.
