Let $k$ be a commutative ring and $n \in \mathbb N$, and let $\mathfrak{el}_{2n}(k)$ be the electrical Lie algebra of Theorem \ref{thm:electrical-lie-algebra-symplectic}. Let $P = k[x_{pq}]$ be the polynomial ring in the entries $x_{pq} = x_{qp}$, $0 \le p, q \le n$, of a symmetric $(n+1) \times (n+1)$ matrix, and $\operatorname{Der}_k P$ its Lie algebra of $k$-derivations, with the commutator as bracket. There is exactly one Lie algebra homomorphism $\rho \colon \mathfrak{el}_{2n}(k) \to \operatorname{Der}_k P$ such that, for $0 \le a < n$ and all $p, q$,
$$
\rho(e_{2a})(x_{pq}) = -\,x_{ap}\, x_{aq}, \qquad \rho(e_{2a+1})(x_{pq}) = (\delta_{ap} - \delta_{a+1,p})(\delta_{aq} - \delta_{a+1,q}).
$$

This is Proposition 4.9 of Lam and Pylyavskyy \cite{lam-pylyavskyy2015}, with the generators numbered from $0$ (their $e_{2i-1}, e_{2i}$ are $e_{2a}, e_{2a+1}$ for $a = i - 1$). There the matrix is the response matrix of a network, so $\mathfrak{el}_{2n}$ acts on response matrices by polynomial vector fields.
