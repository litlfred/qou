Let $k$ be a field of characteristic $p > 0$. Let $H_1, \dots, H_n$ with $n \ge 1$ be one-dimensional formal groups over $k$, with coordinates $x_i$; over a field they are commutative. Put $H = \prod_i H_i$. Call the elements $\delta_{x_i^{p^r}} \in \mathrm{Dist}(H_i)$, $r \ge 0$, the *letters* of $H_i$. Order all letters by $i$ and then by $r$, and let $T$ be the free associative algebra on them. Let $\pi$ assign to each pair of letters $\eta > \zeta$ an element $\pi(\eta, \zeta) \in T$ such that:

1. $\pi(\eta, \zeta) = 0$ if $\eta$ and $\zeta$ are letters of the same $H_i$;
2. $\pi$ is filtered: every word in $\pi(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}})$ has weight less than $p^r + p^s$, where $\delta_{x_i^{p^r}}$ has weight $p^r$;
3. the relations $\eta^p = R(\eta)$, where $R(\eta)$ is $\eta^p \in \mathrm{Dist}(H_i)$ written in non-decreasing words with fewer than $p$ copies of each letter, and $\eta\zeta - \zeta\eta = \pi(\eta, \zeta)$ for $\eta > \zeta$ form a Gröbner–Shirshov basis of the ideal $J \subset T$ that they generate, for the order of words by weight, then length, then lexicographically;
4. $\pi$ is strongly multiplicative on letters modulo $J \otimes T + T \otimes J$: the comultiplication of $T$ induced from the $\mathrm{Dist}(H_i)$ sends $\pi(\eta, \zeta)$ to the commutator of the comultiplications of $\eta$ and $\zeta$, expanded by the bi-derivation law.

Put

$$
U \;=\; T / J.
$$

Then (Leitner's thesis, Proposition 6.2.13) $U$ is the distribution algebra $\mathrm{Dist}(G)$ of a formal group $G$ over $k$, with each letter going to itself. The multiplication of $G$ gives an isomorphism of formal varieties $H_1 \times \cdots \times H_n \to G$ that restricts to an inclusion of formal groups on each $H_i$, and in $\mathrm{Dist}(G)$ the commutator of two letters $\eta > \zeta$ is $\pi(\eta, \zeta)$.

The printed version (Leitner, arXiv:math/0602138, Theorem 3.7) \cite{leitner2006} takes $\pi$ to be a bi-derivation on all of the non-commutative algebra $T$. That hypothesis is too strong for non-commutative groups; the proof says why.
