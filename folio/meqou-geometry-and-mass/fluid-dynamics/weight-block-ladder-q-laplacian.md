*Let $R$ be a commutative ring, $q \in R^\times$ and $[n]_x = 1 + x + \cdots + x^{n-1}$. In $\mathcal{O}_q(\mathrm{SU}(2))$ put $\zeta = \beta\gamma$, $A = \alpha\gamma$, $D = \beta\delta$, and let $X_\pm$ be the fields of [the invariance result](#meqou-foundations:prop:oq-su2-haar-bi-invariance) and $L = X_+X_-$. For $r, s, j, k, m \ge 0$:*

*(a) $X_+(A^r) = 0$ and $X_+(A^r\zeta^{k+1}) = q^{-1}[k+1]_{q^{-2}}\,A^{r+1}\zeta^k$; likewise $X_-(D^r) = 0$ and $X_-(D^r\zeta^{k+1}) = [k+1]_{q^2}\,D^{r+1}\zeta^k$.*

*(b) $A^r\zeta^j \cdot A^s\zeta^k = q^{-2js}\,A^{r+s}\zeta^{j+k}$ and $D^r\zeta^j \cdot D^s\zeta^k = q^{2js}\,D^{r+s}\zeta^{j+k}$.*

*(c) For $s \ge 1$ the operator $L$ maps the block $A^s R[\zeta]$ to itself, and $L(A^s\zeta^m) - d_m(s)\,A^s\zeta^m$ is a multiple of $A^s\zeta^{m-1}$, and is $0$ for $m = 0$, with*
$$
  d_m(s) = q^{-1}[m+1]_{q^{-2}}\Bigl( (q + q^{-1})\,[s]_{q^{-4}} + q^3\,[m]_{q^2} \Bigr).
$$
*If $R$ is a field and $x = q^2$ is not a root of unity, $d_m(s) = \dfrac{(x^{m+1}-1)(x^{m+2s}-1)}{(x-1)^2\,x^{m+2s-1}}$. If $R$ is ordered and $q > 0$, $d_m(s)$ is strictly increasing in $m$.*

*(d) $X_+\zeta^{j+1} \cdot X_-\zeta^{k+1} = [j+1]_{q^2}[k+1]_{q^2}\,\bigl(q\,\zeta^{j+k+1} + q^2\,\zeta^{j+k+2}\bigr)$. If $R$ is ordered and $q \ge 1$, both coefficients are at least $(j+1)(k+1)$.*

Repeated use of (a) carries $\zeta^k$ along the blocks $R[\zeta], A\,R[\zeta], A^2R[\zeta], \dots$, one degree of $\zeta$ being exchanged for one factor $A$ at each step until $\zeta$ is used up. At $q = 1$ the diagonal entry is $(m+1)(m+2s)$, the classical value $(l+s)(l-s+1)$ of $L_+L_-$ on spin $l = s + m$ and weight $s$. Part (d) is the product whose Haar value is, up to the factor $2\nu q^2$, the energy rate of [the $q$-Laplacian budget](#prop:haar-energy-budget-q-laplacian). On powers of $\zeta$ the degree never falls below that of either factor, and its coefficients do not become small as $q \to 1$. That is a statement about a filtration and not about energy, because powers of $\zeta$ are not orthogonal for $h$; [the sign law](#prop:triad-coupling-spectral-sign-law) gives the coupling across orthogonal spectral subspaces, where it also reaches lower modes.
