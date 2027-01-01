Let $P$ be a partially ordered set of events, and let a causal prefix be a subset $U \subset P$ that contains every event below each of its events. The prefixes form a distributive lattice. Let $R$ be a commutative ring and $\delta \in R$. For a prefix $U$ let
$$
  V_U = \{ f \colon U \to R \;:\; f(x) = f(y) \text{ whenever } x \leq y \},
$$
with pointwise operations, restriction of functions, and the constant function $\delta$ as loop value. When $U$ has finitely many connected components, $V_U$ is the product of one copy of $R$ for each of them. Then:

1. $U \mapsto V_U$ is a sheaf of commutative rings for the coverage by finite joins, and $V_\varnothing = 0$.
2. $U \mapsto \{u \in V_U : u^2 + \delta u + 1 = 0\}$ is a sheaf of sets for the same coverage.
3. A root $u \in V_U$ takes the same value at two events of $U$ that a chain of comparable events of $U$ connects.

So each component of a prefix carries its own chirality. When a later prefix connects two components, their chiralities extend to it only if they are equal. This is the constant sheaf with value $R$ on $P$ with the topology of prefixes \cite{johnstone2002}.
