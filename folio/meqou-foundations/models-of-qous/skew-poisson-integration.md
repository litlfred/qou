Let $R$ be a commutative ring of characteristic $p$, for a prime $p$. Let $H_1, \dots, H_n$ with $n \ge 1$ be one-dimensional commutative formal groups over $R$, with formal parameters $x_i$. If $R$ is reduced, for example a field, then every one-dimensional formal group over $R$ is commutative. Put $H = \prod_i H_i$.

**1. Integration.** Call the elements $\delta_{x_i^{p^r}} \in \mathrm{Dist}(H_i)$, $r \ge 0$, the *letters* of $H_i$. Order all letters by $i$ and then by $r$, and let $T$ be the free associative $R$-algebra on them. Let $\pi$ assign to each pair of letters $\eta > \zeta$ an element $\pi(\eta, \zeta) \in T$ such that:

- *internal symmetry*: $\pi(\eta, \zeta) = 0$ if $\eta$ and $\zeta$ are letters of the same $H_i$;
- *filtration*: every word in $\pi(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}})$ has weight less than $p^r + p^s$, where $\delta_{x_i^{p^r}}$ has weight $p^r$;
- *Gröbner–Shirshov*: the relations $\eta^p = R(\eta)$, where $R(\eta)$ is $\eta^p \in \mathrm{Dist}(H_i)$ written in non-decreasing words with fewer than $p$ copies of each letter, and $\eta\zeta - \zeta\eta = \pi(\eta, \zeta)$ for $\eta > \zeta$ form a confluent Gröbner–Shirshov presentation of the ideal $J \subset T$ that they generate, for the monomial order by weight, then length, then dictionary order;
- *strong multiplicativity*, modulo $J \otimes T + T \otimes J$: the comultiplication of $T$ induced from the $\mathrm{Dist}(H_i)$ sends $\pi(\eta, \zeta)$ to the commutator of the comultiplications of $\eta$ and $\zeta$, expanded by the bi-derivation law.

Then $U = T / J$ is the distribution algebra $\mathrm{Dist}(G)$ of a formal group $G$ over $R$, with each letter going to itself. The multiplication of $G$ gives an isomorphism of formal varieties $H_1 \times \cdots \times H_n \to G$ that restricts to an inclusion of formal groups on each $H_i$, and in $\mathrm{Dist}(G)$ the commutator of two letters $\eta > \zeta$ is $\pi(\eta, \zeta)$.

**2. A bracket on the whole algebra vanishes.** Let $K_1, \dots, K_n$ be commutative formal groups over $R$ of any dimensions, at least two of them of positive dimension. Let $F$ be the free product of the algebras $\mathrm{Dist}(K_i)$, filtered by weight, where $\delta_{x^I}$ has weight $|I|$. If $\pi$ is a Poisson structure on $F$, that is, a skew-symmetric bi-derivation with the Jacobi identity, and $\pi(F_a, F_b) \subseteq F_{a+b-1}$ for all $a$, $b$, then $\pi = 0$.

Part 1 is Proposition 6.2.13 of Leitner's thesis \cite{leitner2005}. The printed version \cite{leitner2006}, Theorem 3.7, takes the bracket of part 2 instead. By part 2 that covers only commutative $U$.
