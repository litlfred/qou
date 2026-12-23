The series for $\mathcal{R}$ has infinitely many terms, so it is not in $\mathcal{U} \otimes \mathcal{U}$. In a weight algebra $E$ and $F$ are nilpotent, because they shift the finitely many weights, so there the series is a finite sum. The proof first shows that weight algebras see all of $\mathcal{U}$, then checks the three axioms in weight algebras, and then reads off the braid relation and the two channels.

*The completion contains $\mathcal{U}$.* The monomials $F^a K^n E^b$, with $a, b \in \mathbb{N}$ and $n \in \mathbb{Z}$, span $\mathcal{U}$: the defining relations move any generator on the left of a monomial into place, and leave only monomials with fewer factors $F$. To see that they are independent, let $x = \sum g(a, n, b)\, F^a K^n E^b$ act as zero on every simple module $V_{m+1}$ of type $1$ with highest weight $q^m$, and let $b$ be the least exponent of $E$ in $x$. Let $v_j$ be the vectors of the weight basis of $V_{m+1}$, with $v_0$ the highest-weight vector. The monomials with more than $b$ factors $E$ kill $v_b$. The others carry it to $v_0$, multiply it by $q^{mn}$, and lower it to $v_a$:
$$
F^a K^n E^b v_b = [a]!\,[m][m-1]\cdots[m-b+1]\; q^{mn}\, v_a .
$$
The coefficient of $v_a$ in $x v_b$ gives $\sum_n g(a, n, b)\, (q^n)^m = 0$ for all large $m$. The numbers $q^n$ are distinct, so by a Vandermonde argument every $g(a, n, b)$ is zero. The monomials are therefore a basis, and the modules $V_{m+1}$ separate the elements of $\mathcal{U}$. The argument is the same when the coefficients $g(a, n, b)$ lie in a vector space. Applied to one tensor factor at a time, it shows that the modules $V_{m+1} \otimes V_{m'+1}$ separate the elements of $\mathcal{U} \otimes \mathcal{U}$, and that triple tensor products separate those of $\mathcal{U} \otimes \mathcal{U} \otimes \mathcal{U}$. The coproduct makes $X \otimes Y$ a weight algebra, with the weights added. Evaluation there extends $\Delta$ to the completion, and on generators it is the coproduct of $\mathcal{U}$.

*The three axioms.* Write $\mathcal{R} = \Theta S$, where $\Theta$ is the weight factor and $S$ the series. A map of weight algebras respects $E$, $F$ and the idempotents, so the family $\mathcal{R}_{X,Y}$ is compatible. The factor $\Theta$ is invertible, with inverse $\sum s^{-ab} P_a \otimes P_b$, and $S$ is $1$ plus a nilpotent element, so $\mathcal{R}$ is invertible.

For the first axiom, start with the generators. The coefficients $c_n$ of $S$ satisfy $c_{n+1}[n+1] = c_n q^n (q - q^{-1})$. This recursion cancels the terms of $[E, F^{n+1}]$ and $[E^{n+1}, F]$, so $S$ carries $\Delta(E)$ and $\Delta(F)$ to $E \otimes K^{-1} + 1 \otimes E$ and $F \otimes 1 + K \otimes F$. Conjugation by $\Theta$ turns these into $\Delta^{\mathrm{op}}(E)$ and $\Delta^{\mathrm{op}}(F)$, because $E$ and $F$ shift the weights by $\pm 2$ and $s^{2b} = q^b$ is the eigenvalue of $K$. Now let $x \in \hat{\mathcal{U}}$ be any element. By what was just shown, $t \mapsto P(\mathcal{R}\, t\, \mathcal{R}^{-1})$ is a map of weight algebras $X \otimes Y \to Y \otimes X$. The family $x$ is compatible with this map, and that is the axiom for $x$.

For the second axiom, evaluate at $(X \otimes Y, Z)$. The weight of $P_a \otimes P_b$ is $a + b$, so the factor $\Theta$ splits as $\Theta_{13}\Theta_{23}$. The two terms $E \otimes K$ and $1 \otimes E$ of $\Delta(E)$ commute up to the factor $q^2$, so the $q$-binomial theorem expands $\Delta(E)^n$, and the double sum is $S_{13} S_{23}$ after $\Theta_{23}$ has absorbed the powers of $K$. The third axiom follows in the same way from $\Delta(F)^n$.

*Yang–Baxter.* Apply the first axiom in the first two tensor factors, and the second axiom twice:
$$
\mathcal{R}_{12}\mathcal{R}_{13}\mathcal{R}_{23} = \mathcal{R}_{12}\,(\Delta \otimes \mathrm{id})(\mathcal{R}) = (\Delta^{\mathrm{op}} \otimes \mathrm{id})(\mathcal{R})\,\mathcal{R}_{12} = \tau_{12}\bigl(\mathcal{R}_{13}\mathcal{R}_{23}\bigr)\mathcal{R}_{12} = \mathcal{R}_{23}\mathcal{R}_{13}\mathcal{R}_{12},
$$
where $\tau_{12}$ swaps the first two tensor factors.

*Braid group.* Every finite-dimensional $\mathcal{U}$-module is a direct sum of simple modules, since $s$ is not a root of unity and $2 \ne 0$. So $K$ is diagonalisable on $V$, and $\mathrm{End}(V)$ is a weight algebra when $V$ has type $1$. Hence $\mathcal{R}$ acts on $V \otimes V$ and $\check R = P \circ \mathcal{R}$ is invertible. Generators $\sigma_i$ and $\sigma_k$ with $|i - k| \ge 2$ act on disjoint tensor factors, so they commute. Writing $\check R = P \circ \mathcal{R}$ and moving the swaps to the left, the Yang–Baxter equation on $V^{\otimes 3}$ becomes
$$
(\check R \otimes \mathrm{id})(\mathrm{id} \otimes \check R)(\check R \otimes \mathrm{id}) = (\mathrm{id} \otimes \check R)(\check R \otimes \mathrm{id})(\mathrm{id} \otimes \check R),
$$
which is the braid relation for $\sigma_i$ and $\sigma_{i+1}$. This is the instance of the [categorical braid action](#prop:braid-action-tensor) for the braiding $\check R$.

*The two channels.* Let $v_0, v_1$ be the weight basis of the two-dimensional module, with $E v_1 = v_0$ and $F v_0 = v_1$. Only the terms $n = 0, 1$ of the series act, and $T = s \check R$ is
$$
v_0 \otimes v_0 \mapsto q\, v_0 \otimes v_0, \quad v_1 \otimes v_1 \mapsto q\, v_1 \otimes v_1, \quad v_0 \otimes v_1 \mapsto v_1 \otimes v_0, \quad v_1 \otimes v_0 \mapsto v_0 \otimes v_1 + (q - q^{-1})\, v_1 \otimes v_0 .
$$
On each of these vectors $T^2 = (q - q^{-1})\,T + 1$, so the eigenvalues of $T$ are among the roots $q$ and $-q^{-1}$ of $x^2 - (q - q^{-1})x - 1$. Both occur: $v_0 \otimes v_0$ has eigenvalue $q$, and $v_0 \otimes v_1 - q^{-1} v_1 \otimes v_0$ has eigenvalue $-q^{-1}$. They belong to the spin $1$ and spin $0$ summands of $V \otimes V$. The operator $T$ is Michio Jimbo's \cite{jimbo1986}. The universal $R$-matrix is due to Vladimir Drinfeld \cite{drinfeld1985}, who constructed it over formal power series; see also Christian Kassel \cite{kassel1995}. $\square$
