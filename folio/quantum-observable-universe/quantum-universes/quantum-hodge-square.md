*Let $R$ be a commutative ring, $q \in R$ a unit and $n \ge 0$. For $I \subseteq \{1,\dots,n\}$ write $x_I$ for the monomial of the quantum exterior algebra on $n$ generators, in which moving $x_j$ to the left of $x_i$ for $j < i$ costs a factor $-q$, and let $\mathrm{inv}(I,J)$ be the number of pairs $(i,j) \in I \times J$ with $j < i$. The wedge pairing into the top degree is $x_I \wedge x_J = (-q)^{\mathrm{inv}(I,J)}\,\mathrm{vol}$ if $J = I^c$ and $0$ otherwise. Let $g$ be a metric diagonal on monomials, $\langle x_I, x_J\rangle = \delta_{IJ}\, g_I$, and let $\star$ be the [categorical Hodge star](#def:categorical-hodge-star) of this pairing: $\alpha \wedge \star\beta = \langle \alpha, \beta\rangle\,\mathrm{vol}$.*

1. *(Non-degeneracy.) If $\alpha \wedge \gamma = 0$ for every form $\alpha$, then $\gamma = 0$. Hence $\star$ exists and is unique, as in [uniqueness of the categorical Hodge star](#prop:categorical-hodge-star-unique), and $\star x_I = g_I\,(-q)^{-\mathrm{inv}(I,I^c)}\,x_{I^c}$.*
2. *(The square.) For $|I| = k$,*
$$
\star\star\, x_I = g_I\, g_{I^c}\,(-q)^{-k(n-k)}\, x_I .
$$
*In particular $\star^2 = \mathrm{id}$ on $k$-forms if and only if $g_I\, g_{I^c} = (-q)^{k(n-k)}$ for every $I$ of size $k$.*
3. *(Classical value.) At $q = 1$ with the unit metric, $\star^2 = (-1)^{k(n-k)}$.*
4. *(Two-forms in four dimensions.) For $n = 4$, $k = 2$ and the unit metric, $\star^2 = q^{-4}$.*

**Remark (not part of the statement).** Hodge operators on quantum groups that are not involutions occur in the literature with other definitions: the Hodge map defined by braided Fourier transform has order $3$ in middle degree on $k[S_3]$ and satisfies the $q$-Hecke relation $\sharp^2 = 1 + (q - q^{-1})\sharp$ in middle degree on $k_q[SL_2]$ [@majid2017-hodge-braided-fourier]; Hodge operators on the left covariant calculi of quantum $SU(2)$ and of the Podleś sphere are built with non-canonical braidings in [@zampini2012-hodge-quantum-spheres]. By item 4, a self-dual two-form $\star F = F$ in four dimensions satisfies $F = q^{-4}F$ for the unit metric, so self-duality needs the normalisation $g_I\,g_{I^c} = q^4$, or the rescaled star $q^2\star$.
