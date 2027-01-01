Let $R$ be a commutative ring and let $a, q \in R$ be such that $a$, $q$ and $q - q^{-1}$ are invertible, for example $R = \mathbb{Q}(a, q)$. The links here are oriented [polygonal links](#meqou-foundations:def:polygonal-link-type) in $\mathbb{R}^3$ with at least one component, up to link type; a link in $S^3$ misses a point, so these are also the types of links in $S^3$. Three links $(L_+, L_-, L_0)$ *differ only at one crossing* when they agree outside a convex set in which

- $L_+$ has two straight edges, one passing below the other, that form a positive crossing;
- in $L_-$ the lower edge is replaced by two edges that pass above the other one;
- in $L_0$ the two edges are replaced by two edges that join the start of each to the end of the other.

Let $\mathrm{Sk}(S^3)$ be the skein module over $R$: the free $R$-module on the link types, modulo the HOMFLYPT skein relation
$$
  a\, L_+ - a^{-1} L_- = (q - q^{-1})\, L_0
$$
for all such triples. Then $\mathrm{Sk}(S^3)$ is free of rank one, with the unknot $U$ as a basis:
$$
  [L] = P_L(a, q)\,[U]
$$
for every link $L$. The function $L \mapsto P_L \in R$ is the HOMFLYPT polynomial. It is the only function on link types that satisfies the skein relation and has $P_U = 1$.

In particular every link, and so every :refterm[hadron]{#hadron} configuration of [operations on hadrons](#rem:hadron-operations), has a terminal skein resolution: a finite reduction of $L$ to a multiple of $U$.

The specialisation $a = 1$ is the relation $L_+ - L_- = (q - q^{-1}) L_0$ of the corpus's Hecke–skein convention, and $P_L$ is then the Conway polynomial in $z = q - q^{-1}$. At $a = q$ every $P_L$ equals $1$, so that specialisation carries no information about $L$. The reading of this resolution in terms of torus knots, the Hopf link and hadron masses is in [the hadron reading of skein generation](#rem:skein-generation-hadron-reading).
