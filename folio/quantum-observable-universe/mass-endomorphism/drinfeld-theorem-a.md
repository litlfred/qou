For each $n \ge 0$ let $k_n$ be a commutative $\mathbb{Q}$-algebra and $c_n \in k_n$ an element with $c_n^n = 0$, and let $\rho_n : k_{n+1} \to k_n$ be ring maps with $\rho_n(c_{n+1}) = c_n$. Let $L_n$ be a Lie algebra over $k_n$, and let $\pi_n : L_{n+1} \to L_n$ be additive maps with $\pi_n(r x) = \rho_n(r)\, \pi_n(x)$ and $\pi_n[x, y] = [\pi_n x, \pi_n y]$. Write $U_n$ for the universal enveloping algebra of $L_n$ over $k_n$, with the coproduct $\Delta(x) = x \otimes 1 + 1 \otimes x$ and the counit $\varepsilon(x) = 0$ for $x \in L_n$, and $(\pi_n)_*$ for the maps $U_{n+1}^{\otimes m} \to U_n^{\otimes m}$ induced by $\pi_n$. Let $t_n \in L_n \otimes_{k_n} L_n$ be symmetric and invariant, that is $[x, t_n] = 0$ for every $x \in L_n$. Write $t_n$ also for its image in $U_n \otimes U_n$, and suppose $(\pi_n)_*(t_{n+1}) = t_n$ there. Put
$$
  R_n = \exp\!\Big(\frac{c_n t_n}{2}\Big) = \sum_{j=0}^{n+1} \frac{c_n^{\,j}}{2^j\, j!}\, t_n^{\,j} \in U_n \otimes U_n ,
$$
which is a unit (the terms with $j \ge n$ vanish). For $\Phi = \sum x \otimes y \otimes z$ in $U_n^{\otimes 3}$ write $\Phi^{abc}$ for the element with the first, second and third factors of $\Phi$ placed in the slots $a$, $b$, $c$; so $\Phi^{312} = \sum y \otimes z \otimes x$ and $\Phi^{213} = \sum y \otimes x \otimes z$. Write $R_{12} = R \otimes 1$, and $R_{13}$, $R_{23}$ likewise. Say that a unit $\Phi$ of $U_n^{\otimes 3}$ satisfies *Drinfeld's conditions* at level $n$ if

- (invariance) $\Phi$ commutes with $(\Delta \otimes \mathrm{id})\Delta(a)$ for every $a \in U_n$;
- (pentagon) $(\mathrm{id} \otimes \mathrm{id} \otimes \Delta)(\Phi)\, (\Delta \otimes \mathrm{id} \otimes \mathrm{id})(\Phi) = (1 \otimes \Phi)\, (\mathrm{id} \otimes \Delta \otimes \mathrm{id})(\Phi)\, (\Phi \otimes 1)$;
- (counit) $(\mathrm{id} \otimes \varepsilon \otimes \mathrm{id})(\Phi) = 1$;
- (hexagons) with $R = R_n$,
$$
  (\Delta \otimes \mathrm{id})(R) = \Phi^{312} R_{13} (\Phi^{132})^{-1} R_{23}\, \Phi, \qquad
  (\mathrm{id} \otimes \Delta)(R) = (\Phi^{231})^{-1} R_{13}\, \Phi^{213} R_{12}\, \Phi^{-1} .
$$

Then:

1. *(Existence.)* There are units $\Phi_n \in U_n^{\otimes 3}$, one for each $n$, such that every $\Phi_n$ satisfies Drinfeld's conditions at level $n$, $\Phi_n - 1 \in c_n U_n^{\otimes 3}$, and $(\pi_n)_*(\Phi_{n+1}) = \Phi_n$.
2. *(Uniqueness up to twist.)* Let $(\Phi_n)$ and $(\Phi'_n)$ be two families with these three properties. Then there are units $F_n \in U_n \otimes U_n$ with $F_n - 1 \in c_n (U_n \otimes U_n)$ and $(\pi_n)_*(F_{n+1}) = F_n$, each of them invariant ($F_n$ commutes with $\Delta(a)$ for $a \in U_n$), symmetric ($F_n^{21} = F_n$) and normalised ($(\varepsilon \otimes \mathrm{id})(F_n) = 1$), such that
$$
  \Phi'_n = (F_n)_{23}\; (\mathrm{id} \otimes \Delta)(F_n)\; \Phi_n\; (\Delta \otimes \mathrm{id})(F_n)^{-1}\; (F_n)_{12}^{-1} .
$$

Part 2 uses neither $(\pi_n)_*(t_{n+1}) = t_n$ nor $\rho_n(c_{n+1}) = c_n$.

This is Drinfeld's Theorem A \cite{drinfeld1991}. Take $k_n = K[h]/(h^n)$ for a field $K \supseteq \mathbb{Q}$, $L_n = \mathfrak{g}/h^n\mathfrak{g}$ for a deformation Lie algebra $\mathfrak{g}$ over $K[[h]]$ (for example $\mathfrak{g}_0 \otimes_K K[[h]]$ for a Lie algebra $\mathfrak{g}_0$ over $K$) with a symmetric invariant $t \in \mathfrak{g} \otimes \mathfrak{g}$, and $c_n = h$. Then a compatible family of elements of $U_n^{\otimes 3}$ is an element of the $h$-adic completion of $U(\mathfrak{g})^{\otimes 3}$. Part 1 says that this completion of $U(\mathfrak{g})$ (for $\mathfrak{g} = \mathfrak{g}_0 \otimes_K K[[h]]$, the algebra $U(\mathfrak{g}_0)[[h]]$), with its undeformed coproduct and counit and $R = e^{ht/2}$, has an associator $\Phi \equiv 1$ modulo $h$ satisfying Drinfeld's conditions (1.1), (1.2), (1.4) and (1.6). By \cite{drinfeld1991, drinfeld1990} the remaining axioms of a quasitriangular quasi-Hopf algebra hold automatically for it. They are not part of this statement. Part 2 says that any two such associators differ by a twist by a symmetric invariant element. In Drinfeld's statement the hypothesis $\Phi, \Phi' \equiv 1$ modulo the parameter in part 2 is not needed: over a field it follows from the counit condition.
