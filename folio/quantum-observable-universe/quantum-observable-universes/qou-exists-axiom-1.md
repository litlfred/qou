Let $A$ be a $*$-algebra over a commutative ring $K$ and $h \colon A \to K$ a $K$-linear functional that is faithful in the sense that $h(a a^*) = 0$ only for $a = 0$. Then the pairing $(a, b) \mapsto h(ab)$ has trivial left radical: if $h(ab) = 0$ for every $b \in A$, then $a = 0$. Its restriction to every $*$-closed submodule $W \subseteq A$ again has trivial left radical. When $K$ is a field and $W$ is finite-dimensional the restriction is perfect: $a \mapsto h(a\,\cdot\,)$ is an isomorphism $W \xrightarrow{\sim} W^{\vee}$.

For the Haar state no field is needed. Let $R$ be a commutative ring and $q \in R^{\times}$ a unit such that $q^k - 1$ is a unit for every $k > 0$. Let $A = \mathcal{O}_q(\mathrm{SU}(2))$ over $R$, let $h = \int_A$ be its Haar state, and let $A_{\le J}$ be the span of the matrix coefficients of the representations $V_j$ with $j \le J$. Then:

1. $A_{\le J}$ is closed under $*$.
2. The pairing is perfect on $A_{\le J}$: the map $a \mapsto h(a\,\cdot\,)$ is an isomorphism $A_{\le J} \xrightarrow{\sim} A_{\le J}^{\vee}$.
3. If $R$ is linearly ordered, then $h(a a^*) > 0$ for every $a \neq 0$.

**Remark (not part of the proved statement).** Item 2 is the non-degenerate Haar integration of condition (2) of a [quantum observable universe](#def:quantum-observable-universe). For real $q$, the faithfulness in item 3 and the Peter–Weyl decomposition are due to Woronowicz \cite{woronowicz1987, woronowicz1988}. Over a ring that is not a field, faithfulness alone does not make the pairing perfect: on $A = W = \mathbb{Z}$ with trivial $*$ the functional $h(a) = 2a$ is faithful, and $a \mapsto h(a\,\cdot\,)$ has image $2\mathbb{Z}$. For $\mathcal{O}_q(\mathrm{SU}(2))$ the pairing is perfect because the squared lengths of the matrix coefficients are units.
