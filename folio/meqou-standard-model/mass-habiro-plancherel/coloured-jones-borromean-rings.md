> *General Volume 1 foundation:* Habiro's integer-coefficient Laurent expansion for the $N$-dimensional Jones polynomial of the Borromean rings is proved in Volume 1 ([Borromean $N$-dimensional Jones polynomial](#meqou-geometry-and-mass:thm:borromean-n-dim-jones)).

*Write $\{k\} = q^k - q^{-k}$, $[k] = \{k\}/\{1\}$ and $[k]! = [1][2] \cdots [k]$, and let $J_{B_3}(N) \in \mathbb{Z}[q^{\pm 1}]$ be the Jones polynomial of the closed braid $(\sigma_1\sigma_2^{-1})^3$ with every component coloured by the $N$-dimensional irreducible representation, normalised to be $1$ at the unknot. For all $N \ge 1$,*

$$
  J_{B_3}(N) \;=\; \sum_{i=0}^{N-1} (-1)^i \begin{bmatrix} N + i \\ 2i + 1 \end{bmatrix}^2 \{1\}^{4i}\, [i]!^2 \prod_{j=1}^{i} [N+j][N-j] .
$$

*The terms are Laurent polynomials with integer coefficients, so the formula holds for every invertible $q$ in every commutative ring.*

The closure of this braid is the Borromean rings \cite{rolfsen}. The formula is due to Habiro \cite{habiro2000}, who computed it from the Kauffman bracket of cables.

**Proof.** There are two definitions of the coloured Jones polynomial. In one, every strand carries the representation $V_{N-1}$ of dimension $N$ and every crossing is an $R$-matrix. In the other, every component is replaced by a combination of parallel strands of the ordinary Jones polynomial. The sum is easy to find from the second definition, so the proof has two halves: the cables give the sum, and the two definitions agree.

Work over the field $\mathbb{Q}(A)$ with $q = A^2$, and let $\langle p, r, s \rangle$ be the Kauffman bracket of the closed braid whose components are coloured by polynomials $p, r, s$ in $z$, where $z^n$ stands for $n$ parallel strands.

*The sum from cables.* Let $R_n = \prod_{i<n} (z + q^{2i+1} + q^{-2i-1})$. Consider a ring coloured by $z$ around $2k$ strands. As an operator on the $2k$ strands it is annihilated by the product of the factors $z + q^{2i+1} + q^{-2i-1}$ with $0 \le i \le k$, one for each spin that occurs in $V_1^{\otimes 2k}$. So a ring coloured by $R_n$ around $2k$ strands is $0$ when $k < n$. In the Borromean rings each component is a ring around a second component, which passes through it once in each direction, so $\langle R_l, R_m, R_n \rangle = 0$ unless $l = m = n$. In the remaining case two of the three $R_n$ can be replaced by $z^n$, by the same vanishing. So two components are plain cables $X$ and $Y$ of $n$ strands. They clasp each other twice, once by the double braiding $\beta^2$ of $V_1^{\otimes n} \otimes V_1^{\otimes n}$ and once by its mirror image $\beta^{-2}$. Between the two clasps the cable $Y$ passes through the ring $R_n$ in both directions, which makes $2n$ strands.

*The value for equal colours.* The ring $R_n$ around the $2n$ strands is $0$ on every summand of $V_1^{\otimes 2n}$ except $V_{2n}$. There $z$ acts by $-q^{2n+1} - q^{-2n-1}$, so the ring acts by

$$
  \prod_{i<n} \bigl(q^{2i+1} + q^{-2i-1} - q^{2n+1} - q^{-2n-1}\bigr) = \prod_{i<n} \bigl(-\{n+i+1\}\{n-i\}\bigr) = (-1)^n \{1\}^{2n}\, [2n]! .
$$

Turn the strands of $X$ and $Y$ so that each clasp becomes an operator on $2n$ strands, with the ring between the two. Such an operator is a number plus a combination of diagrams with a cup and a cap, which the ring kills. The number is a matrix entry. Let $V_1$ have the highest weight vector $v_+$ and the lowest weight vector $v_-$. A cup or a cap joins a $v_+$ with a $v_-$, so on $v_+^{\otimes 2n}$ only the number contributes to the diagonal entry. Turning a strand exchanges $v_+$ and $v_-$, so this is the entry of $\beta^2$ from $v_-^{\otimes n} \otimes v_+^{\otimes n}$ to $v_+^{\otimes n} \otimes v_-^{\otimes n}$. In the $R$-matrix

$$
  R = q^{H \otimes H/2} \sum_{k \ge 0} q^{k(k-1)/2}\, \frac{\{1\}^k}{[k]!}\, E^k \otimes F^k
$$

only the term $k = n$ of the first crossing and the term $k = 0$ of the second contribute. With $E^n v_-^{\otimes n} = [n]!\, v_+^{\otimes n}$ and $F^n v_+^{\otimes n} = [n]!\, v_-^{\otimes n}$, and the factor $q^{-n^2/2}$ from $q^{H \otimes H/2}$ at each crossing, the entry is

$$
  q^{-n^2 + n(n-1)/2}\, \{1\}^n\, [n]! = \prod_{k=1}^{n} \bigl(1 - q^{-2k}\bigr) .
$$

For $n = 1$ this is $1 - q^{-2}$, as one also reads off from the bracket of two crossings. The mirror image has $q^{-1}$ in place of $q$ and gives $\prod_{k \le n} (1 - q^{2k})$. The product of the two numbers is $\prod_{k \le n} (-\{k\}^2) = (-1)^n \{1\}^{2n}\, [n]!^2$. The closure of the projection to $V_{2n}$ is $[2n+1]$. Together,

$$
  \langle R_n, R_n, R_n \rangle = (-1)^n \{1\}^{2n}\, [n]!^2 \cdot (-1)^n \{1\}^{2n}\, [2n]! \cdot [2n+1] = \{1\}^{4n}\, [n]!^2\, [2n+1]! .
$$

*The sum.* The colour of dimension $N$ is the Chebyshev polynomial $S_{N-1}(z)$, given by $S_0 = 1$, $S_1 = z$ and $S_{d+1} = z S_d - S_{d-1}$, and

$$
  S_{N-1} = \sum_{i=0}^{N-1} (-1)^{N-1+i} \begin{bmatrix} N + i \\ 2i + 1 \end{bmatrix} R_i .
$$

Only the diagonal terms survive in $\langle S_{N-1}, S_{N-1}, S_{N-1} \rangle$. One of the three binomial coefficients combines with $[2i+1]!$ to $[N] \prod_{j \le i} [N+j][N-j]$. The bracket of the unknot of the same colour is $(-1)^{N-1}[N]$, and the quotient is the sum of the theorem.

*Cables are tensor powers.* The crossing of two single strands in the Kauffman bracket is the braiding of $V_1 \otimes V_1$. Both the crossing of a cable of $n$ strands with one of $m$ strands and the braiding of $V_1^{\otimes n}$ with $V_1^{\otimes m}$ are built from it by the same two rules, the hexagon identities. So they are equal. Closing a strand joins its two ends by a cup and a cap, and the product of the two is $-K$, where $K$ is the action of the Cartan element on $V_1$. So the bracket of the closed braid on cables of $l$, $m$, $n$ strands is

$$
  (-1)^{l+m+n}\; T\bigl(V_1^{\otimes l}, V_1^{\otimes m}, V_1^{\otimes n}\bigr), \qquad
  T(U, V, W) = \operatorname{tr}\bigl((K \otimes K \otimes K)\, \beta_{U,V,W}\bigr),
$$

with $\beta_{U,V,W}$ the operator of the braid on $U \otimes V \otimes W$.

*Chebyshev polynomials pick out the irreducible summands.* The braiding is natural, so $T$ is additive on direct sums in each of its three places. By $V_d \otimes V_1 = V_{d+1} \oplus V_{d-1}$, the class of $V_d$ satisfies the recursion of $S_d$ with $V_1$ in place of $z$. With the signs included,

$$
  \langle S_d, S_d, S_d \rangle = (-1)^{3d}\; T(V_d, V_d, V_d) .
$$

The trace $T(V_d, V_d, V_d)$ is the first definition of the coloured Jones polynomial, before dividing by $[d+1]$. No framing correction is needed, because the braid has as many positive crossings as negative ones. The unknot has the bracket $(-1)^d [d+1]$, so the signs cancel, and the two normalised polynomials are equal over $\mathbb{Q}(A)$.

*Every commutative ring.* Both sides are elements of $\mathbb{Z}[A^{\pm 1}]$, which embeds in $\mathbb{Q}(A)$, so they are equal there. A ring homomorphism sends $A$ to any chosen invertible element, which gives the statement in general, roots of unity included. $\square$

**At a root of unity.** Let $q = e^{\pi i/N}$, so that $q^2 = \zeta_N$. Then $\{N + j\} = -\{j\}$ and $\{N - j\} = \{j\}$, and the $i$-th term becomes

$$
  \begin{bmatrix} N + i \\ 2i + 1 \end{bmatrix}^2 \bigl(\{1\}\{2\} \cdots \{i\}\bigr)^4 .
$$

For $2i + 1 < N$ it is $0$, because the binomial coefficient contains the factor $[N] = 0$. For $2i + 1 \ge N$ that factor cancels, and the binomial coefficient is, up to sign, the nonzero real number

$$
  \frac{\{1\} \cdots \{i\}}{\{1\} \cdots \{N-1-i\} \cdot \{1\} \cdots \{2i+1-N\}} .
$$

The fourth power is positive too, because $\{j\}^2 < 0$ for $0 < j < N$. So the term is then positive. The sum of these terms is the number $\langle B_3 \rangle_N$ in [the volume conjecture for the figure-eight knot and the Borromean rings](#thm:volume-conjecture-figure-eight-borromean).
