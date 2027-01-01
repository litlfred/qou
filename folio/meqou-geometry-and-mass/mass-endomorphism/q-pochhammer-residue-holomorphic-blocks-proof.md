**Scope.** This proof establishes the three ring identities of the theorem over an arbitrary commutative ring $R$ with $q \in R^\times$. It does not prove the analytic statements behind the names. That closing the contour of the Andersen–Kashaev state integral \cite{andersen-kashaev2014} produces these residues \cite[§2.1]{garoufalidis-kashaev2017}, that $\sum_m (-1)^m q^{m(m+1)/2}/(q;q)_m^2$ is the Garoufalidis–Kashaev series of $4_1$ \cite{garoufalidis-kashaev2015}, \cite[Cor.~1.7]{garoufalidis-kashaev2017}, and that its leading Stokes constant is $3$ \cite[§3.1]{garoufalidis-gu-marino2023peacock} are all cited. The proof uses only finite products, units and associativity of matrix multiplication. Nothing is divided except by powers of the unit $q$.

Evaluating a finite $q$-Pochhammer product at one of its zeros, $X = q^{-m}$, leaves factors $1 - q^{j-m}$. These are $(q;q)$-factors in disguise: the ones with $j > m$ already have that form, and the ones with $j < m$ need a power of $q$ and a sign to turn into one. Squaring that sign and power over the two tetrahedra makes them integral. The Stokes statement is just that $S$ and $S^{-1}$ cancel inside a bilinear form.

**Part 1: the punctured product.** Because $m \le M$, the factor $1 - Xq^m$ is one of the $M+1$ factors of $(X;q)_{M+1}$, and pulling it out gives the stated splitting. At $X = q^{-m}$, split the remaining factors by whether $j < m$ or $j > m$.

*Upper factors.* For $j = m + k$ with $1 \le k \le M - m$, the factor is $1 - q^{-m}q^{m+k} = 1 - q^k$. Their product is $(q;q)_{M-m}$.

*Lower factors.* For $j < m$, put $r = m - j \in \{1,\dots,m\}$. The factor is $1 - q^{-r}$. Multiplying by $q^r$ gives
$$
q^r(1 - q^{-r}) = q^r - 1 = -(1 - q^r).
$$
Doing this for every $r$ uses the total power $q^{1+2+\cdots+m} = q^{m(m+1)/2}$ and produces $m$ signs, so
$$
q^{m(m+1)/2}\prod_{j<m}(1 - q^{j-m}) = (-1)^m (q;q)_m .
$$
Multiplying the lower and upper results gives the displayed identity. For example, with $m = M = 1$, both sides equal $q - 1$. Multiplying both sides by $(-1)^m$ shows that $(-1)^m q^{m(m+1)/2}$ times the punctured product equals $(q;q)_m (q;q)_{M-m}$. So $\big((-1)^m q^{m(m+1)/2},\,(q;q)_m\big)$ is the numerator–denominator pair of the normalised single-tetrahedron residue. The tail $(q;q)_{M-m}$ does not depend on the pole being taken.

**Part 2: two tetrahedra.** Each of the two ideal tetrahedra of $4_1$ contributes this pair once. Squaring the numerator gives
$$
\big((-1)^m q^{m(m+1)/2}\big)^2 = q^{m(m+1)} ,
$$
since $(-1)^{2m} = 1$ and $m(m+1)/2$ is an integer: one of $m$, $m+1$ is even. The denominator squares to $(q;q)_m^2$. So the two-tetrahedron summand is $q^{m(m+1)}/(q;q)_m^2$. Multiplying it by $(-1)^m q^{-m(m+1)/2}$, which is allowed because $q$ is a unit, cancels half of the exponent. What remains is $(-1)^m q^{m(m+1)/2}/(q;q)_m^2$, the $\nu = 0$, $x = 1$ Hahn–Exton term.

**Part 3: Stokes invariance.** The pairing $B_0\widetilde B_0 + B_1\widetilde B_1$ is the product $B\widetilde B$ of the row vector $B$ and the column vector $\widetilde B$. For $S \in \mathrm{SL}_2(R[[q]])$, associativity gives
$$
(BS)(S^{-1}\widetilde B) = B(SS^{-1})\widetilde B = B\widetilde B .
$$
The two jumps compose correctly across successive walls. $(BS_1)S_2 = B(S_1S_2)$, and $S_2^{-1}(S_1^{-1}\widetilde B) = (S_1S_2)^{-1}\widetilde B$. So crossing two walls in turn is the same as crossing once with the product matrix, and the pairing is again unchanged. For $S^+(0) = \begin{pmatrix}1&3\\0&1\end{pmatrix}$, the row action is
$$
(B_0, B_1)\,S^+(0) = (B_0,\; 3B_0 + B_1),
$$
and $S^+(0)^{-1}$ sends $\widetilde B$ to $(\widetilde B_0 - 3\widetilde B_1,\ \widetilde B_1)$. Expanding the new pairing gives the old one plus $-3B_0\widetilde B_1 + 3B_0\widetilde B_1 = 0$. Invariance uses only that $S$ is invertible. The determinant-one condition is what makes $S^{-1}$ have entries in $R[[q]]$ for every ring $R$. ∎
