The series for $\mathcal{R}$ has infinitely many terms, so it is not in $\mathcal{U} \otimes \mathcal{U}$. In a weight algebra $E$ and $F$ are nilpotent, because they shift the finitely many weights, so there the series is a finite sum. The proof first shows that weight algebras see all of $\mathcal{U}$, then checks the three axioms in weight algebras, then shows that modules of type $1$ give weight algebras, and then reads off the braid relation and the two channels. The numbers $q^m - q^{-m} = q^{-m}(q^{2m} - 1)$ with $m \ge 1$ are invertible, and so are the quantum integers $[m] = (q^m - q^{-m})/(q - q^{-1})$ and the differences $q^a - q^b = q^b (q^{a-b} - 1)$ with integers $a \ne b$.

*The completion contains $\mathcal{U}$.* The monomials $F^a K^n E^b$, with $a, b \in \mathbb{N}$ and $n \in \mathbb{Z}$, span $\mathcal{U}$: the defining relations move any generator on the left of a monomial into place, and leave only monomials with fewer factors $F$. To see that they are independent, let $x = \sum g(a, n, b)\, F^a K^n E^b$ act as zero on every module $V_{m+1}$, the free $k$-module with the weight basis $v_0, \dots, v_m$, where $K v_j = q^{m-2j} v_j$, $F v_j = [j+1] v_{j+1}$ and $E v_j = [m-j+1] v_{j-1}$, and let $b$ be the least exponent of $E$ in $x$. The monomials with more than $b$ factors $E$ kill $v_b$. The others carry it to $v_0$, multiply it by $q^{mn}$, and lower it to $v_a$:
$$
F^a K^n E^b v_b = [a]!\,[m][m-1]\cdots[m-b+1]\; q^{mn}\, v_a .
$$
The factor in front of $q^{mn}$ is invertible when $m \ge a$ and $m \ge b$. So the coefficient of $v_a$ in $x v_b$ gives $\sum_n g(a, n, b)\, (q^n)^m = 0$ for all large $m$. The differences of the numbers $q^n$ are invertible, so by a Vandermonde argument every $g(a, n, b)$ is zero. The monomials are therefore a basis, and the modules $V_{m+1}$ separate the elements of $\mathcal{U}$. The argument is the same when the coefficients $g(a, n, b)$ lie in any $k$-module. The algebra $\mathcal{U}$ is a free $k$-module. Applied to one tensor factor at a time, it shows that the modules $V_{m+1} \otimes V_{m'+1}$ separate the elements of $\mathcal{U} \otimes \mathcal{U}$, and that triple tensor products separate those of $\mathcal{U} \otimes \mathcal{U} \otimes \mathcal{U}$. The generators act on $X \otimes Y$ through the coproduct of $\mathcal{U}$, so evaluation at $X \otimes Y$ extends that coproduct.

*The three axioms.* Write $\mathcal{R} = \Theta S$, where $\Theta$ is the weight factor and $S$ the series. A map of weight algebras respects $E$, $F$ and the idempotents, so the family $\mathcal{R}_{X,Y}$ is compatible. The factor $\Theta$ is invertible, with inverse $\sum s^{-ab} P_a \otimes P_b$, and $S$ is $1$ plus a nilpotent element, so $\mathcal{R}$ is invertible.

For the first axiom, start with the generators. The coefficients $c_n$ of $S$ satisfy $c_{n+1}[n+1] = c_n q^n (q - q^{-1})$. This recursion cancels the terms of $[E, F^{n+1}]$ and $[E^{n+1}, F]$, so $S$ carries $\Delta(E)$ and $\Delta(F)$ to $E \otimes K^{-1} + 1 \otimes E$ and $F \otimes 1 + K \otimes F$. Conjugation by $\Theta$ turns these into $\Delta^{\mathrm{op}}(E)$ and $\Delta^{\mathrm{op}}(F)$, because $E$ and $F$ shift the weights by $\pm 2$ and $s^{2b} = q^b$ is the eigenvalue of $K$. Now let $x \in \hat{\mathcal{U}}$ be any element. By what was just shown, $t \mapsto P(\mathcal{R}\, t\, \mathcal{R}^{-1})$ is a map of weight algebras $X \otimes Y \to Y \otimes X$. The family $x$ is compatible with this map, and that is the axiom for $x$.

For the second axiom, evaluate at $(X \otimes Y, Z)$. The weight of $P_a \otimes P_b$ is $a + b$, so the factor $\Theta$ splits as $\Theta_{13}\Theta_{23}$. The two terms $E \otimes K$ and $1 \otimes E$ of $\Delta(E)$ commute up to the factor $q^2$, so the $q$-binomial theorem expands $\Delta(E)^n$, and the double sum is $S_{13} S_{23}$ after $\Theta_{23}$ has absorbed the powers of $K$. The third axiom follows in the same way from $\Delta(F)^n$.

*Yang–Baxter.* Apply the first axiom in the first two tensor factors, and the second axiom twice:
$$
\mathcal{R}_{12}\mathcal{R}_{13}\mathcal{R}_{23} = \mathcal{R}_{12}\,(\Delta \otimes \mathrm{id})(\mathcal{R}) = (\Delta^{\mathrm{op}} \otimes \mathrm{id})(\mathcal{R})\,\mathcal{R}_{12} = \tau_{12}\bigl(\mathcal{R}_{13}\mathcal{R}_{23}\bigr)\mathcal{R}_{12} = \mathcal{R}_{23}\mathcal{R}_{13}\mathcal{R}_{12},
$$
where $\tau_{12}$ swaps the first two tensor factors.

*Modules of type $1$.* Let $\prod_{a \in S} (K - q^a) = 0$ on the module $V$. For $a \in S$ put
$$
P_a = \prod_{b \in S,\, b \ne a} \frac{K - q^b}{q^a - q^b} ,
$$
and $P_a = 0$ for $a \notin S$. The denominators are invertible. By the hypothesis $(K - q^a) P_a = 0$, that is, $K P_a = q^a P_a$. The $P_a$ are the Lagrange polynomials of the points $q^a$ evaluated at $K$, so $\sum_a P_a = 1$: the difference of the two sides is a polynomial of degree less than $|S|$ that vanishes at the $|S|$ points $q^a$, whose differences are invertible, so it is zero. On the image of $P_c$ the operator $K$ is the scalar $q^c$, so there $P_a$ is $1$ for $a = c$ and $0$ otherwise, and $P_a P_c$ is $P_c$ or $0$. The operators $E$ and $F$ carry a vector $x$ with $K x = q^c x$ to vectors with $K E x = q^{c+2} E x$ and $K F x = q^{c-2} F x$. A vector $x$ with $K x = q^c x$ and $c \notin S$ is zero, because $\prod_{a \in S}(q^c - q^a)$ is invertible and kills it. Hence $E P_a = P_{a+2} E$ and $F P_a = P_{a-2} F$, and $\mathrm{End}_k(V)$ is a weight algebra. The projections $P_a$ do not depend on $S$, because $P_a$ is the projection to $\ker(K - q^a)$ along the other eigenspaces.

*Finite-dimensional modules over a field.* In this step and the next five, $k$ is a field with $2 \ne 0$ and $V$ is a finite-dimensional $\mathcal{U}$-module. A *highest-weight vector* is a nonzero $w \in V$ with $Ew = 0$ and $Kw = \varepsilon q^n w$, where $\varepsilon = \pm 1$ and $n \ge 0$. The claim is that the vectors $F^l w$ span $V$. Such a vector is an eigenvector of $K$ with eigenvalue $\varepsilon q^{n-2l}$, so $K$ is then diagonalisable.

*There are highest-weight vectors.* The map $X \mapsto K X K^{-1}$ on $\mathrm{End}(V)$ multiplies $E^j$ by $q^{2j}$. These numbers are distinct, so $E$ is nilpotent, and so is $F$ by the same argument. For $x \in \ker E$ the relations give
$$
(q - q^{-1})^r E^r F^r x = [r]!\, A_0 A_1 \cdots A_{r-1}\, x, \qquad A_j = q^{-j} K - q^{j} K^{-1}.
$$
Take $r$ with $F^r = 0$. Then $A_0 \cdots A_{r-1}$ is zero on $\ker E$, and $\ker E \ne 0$ if $V \ne 0$, so some $A_j$ kills a nonzero $y \in \ker E$. This means $K^2 y = q^{2j} y$. Either $K y = -q^j y$, or $Ky + q^j y$ is nonzero and has eigenvalue $q^j$.

*The Casimir operator splits $V$.* The operator $C = (q - q^{-1})^2 F E + qK + q^{-1}K^{-1}$ commutes with $\mathcal{U}$, and on a highest-weight vector of weight $\varepsilon q^n$ it is the scalar $c(\varepsilon, n) = \varepsilon (q^{n+1} + q^{-n-1})$. These scalars are distinct for distinct pairs $(\varepsilon, n)$, because $q$ is not a root of unity and $2 \ne 0$. For each of them, $V$ is the direct sum of the generalised eigenspace of $C$ and a complement, both of them submodules. By induction on the dimension it is enough to treat the case where $C - c(\varepsilon, n)$ is nilpotent. Then every highest-weight vector has weight $\varepsilon q^n$.

*On $\ker E$ the operator $K$ is $\varepsilon q^n$.* By the first step, $A_j$ is injective on $\ker E$ for $j \ne n$, since otherwise there is a highest-weight vector of weight $\pm q^j$. So $A_n = 0$ on $\ker E$, that is, $K^2 = q^{2n}$ there. For $x \in \ker E$ the vector $Kx - \varepsilon q^n x$ is then an eigenvector of $K$ with eigenvalue $-\varepsilon q^n$, or zero. That weight does not occur, so it is zero. Exchanging $E$ with $F$ and $K$ with $K^{-1}$ leaves $C$ unchanged, so the same argument gives $K = \varepsilon q^{-n}$ on $\ker F$.

*$E^{n+1} = 0$.* Let $E^{r+1} = 0 \ne E^r$. The image of $E^r$ lies in $\ker E$, where $K = \varepsilon q^n$, so $E^r$ is zero on the image of $K - \varepsilon q^{n-2r}$. That image is therefore not all of $V$, and $K$ has an eigenvector $v$ with eigenvalue $\varepsilon q^{n-2r}$. The last nonzero vector $F^i v$ lies in $\ker F$ and has eigenvalue $\varepsilon q^{n-2r-2i}$. So $n - 2r - 2i = -n$, and $r = n - i \le n$.

*The strings span.* Let $E^{r+1} x = 0$ with $r \le n$, and put $w = E^r x \in \ker E$. By the formula of the first step, $E^r F^r w = [r]!\,\varepsilon^r [n][n-1]\cdots[n-r+1]\, w$, a nonzero multiple of $w$. Subtracting a multiple of $F^r w$ from $x$ gives a vector killed by $E^r$. After finitely many steps $x$ is a sum of vectors $F^l w$.

Now suppose that every eigenvalue of $K$ in $k$ is an integer power of $q$. Then $\varepsilon = 1$ throughout, because $-q^n$ is not an integer power of $q$: an equation $-q^n = q^m$ gives $q^{2(m-n)} = 1$, so $m = n$ and $2 = 0$. So $V$ is spanned by eigenvectors of $K$ whose eigenvalues are finitely many integer powers of $q$, and the product of the $K - q^a$ over these powers is zero. This is type $1$.

*Braid group.* Let $k$ again be a commutative ring and let $V$ have type $1$. Then $\mathrm{End}_k(V)$ is a weight algebra, so $\mathcal{R}$ acts on $V \otimes V$ and $\check R = P \circ \mathcal{R}$ is invertible. Generators $\sigma_i$ and $\sigma_k$ with $|i - k| \ge 2$ act on disjoint tensor factors, so they commute. Writing $\check R = P \circ \mathcal{R}$ and moving the swaps to the left, the Yang–Baxter equation on $V^{\otimes 3}$ becomes
$$
(\check R \otimes \mathrm{id})(\mathrm{id} \otimes \check R)(\check R \otimes \mathrm{id}) = (\mathrm{id} \otimes \check R)(\check R \otimes \mathrm{id})(\mathrm{id} \otimes \check R),
$$
which is the braid relation for $\sigma_i$ and $\sigma_{i+1}$. This is the instance of the [categorical braid action](#prop:braid-action-tensor) for the braiding $\check R$.

*The two channels.* Only the terms $n = 0, 1$ of the series act, and $T = s \check R$ is
$$
v_0 \otimes v_0 \mapsto q\, v_0 \otimes v_0, \quad v_1 \otimes v_1 \mapsto q\, v_1 \otimes v_1, \quad v_0 \otimes v_1 \mapsto v_1 \otimes v_0, \quad v_1 \otimes v_0 \mapsto v_0 \otimes v_1 + (q - q^{-1})\, v_1 \otimes v_0 .
$$
On each of these vectors $T^2 = (q - q^{-1})\,T + 1$, that is, $(T - q)(T + q^{-1}) = 0$. The vector $v_0 \otimes v_0$ has eigenvalue $q$, and $v_0 \otimes v_1 - q^{-1} v_1 \otimes v_0$ has eigenvalue $-q^{-1}$. The operator $T$ is Michio Jimbo's \cite{jimbo1986}. The universal $R$-matrix is due to Vladimir Drinfeld \cite{drinfeld1985}, who constructed it over formal power series; see also Christian Kassel \cite{kassel1995}. $\square$
