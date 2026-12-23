*Write $\{k\} = q^k - q^{-k}$, $[k] = \{k\}/\{1\}$ and $[k]! = [1][2] \cdots [k]$, and let $J_{B_3}(N) \in \mathbb{Z}[q^{\pm 1}]$ be the Jones polynomial of the closed braid $(\sigma_1\sigma_2^{-1})^3$ with every component coloured by the $N$-dimensional irreducible representation, normalised to be $1$ at the unknot. For all $N \ge 1$,*

$$
  J_{B_3}(N) \;=\; \sum_{i=0}^{N-1} (-1)^i \begin{bmatrix} N + i \\ 2i + 1 \end{bmatrix}^2 \{1\}^{4i}\, [i]!^2 \prod_{j=1}^{i} [N+j][N-j] .
$$

*The terms are Laurent polynomials with integer coefficients, so the formula holds for every invertible $q$ in every commutative ring.*

The closure of this braid is the Borromean rings \cite{rolfsen}. The formula is due to Habiro \cite{habiro2000}, who computed it from the Kauffman bracket of cables.

**Proof.** There are two definitions of the coloured Jones polynomial. In one, every strand carries the representation $V_{N-1}$ of dimension $N$ and every crossing is an $R$-matrix. In the other, every component is replaced by a combination of parallel strands of the ordinary Jones polynomial. The sum is easy to find from the second definition, so the proof has two halves: the cables give the sum, and the two definitions agree.

Let $q = A^2$, and let $\langle p, r, s \rangle$ be the Kauffman bracket of the closed braid whose components are coloured by polynomials $p, r, s$ in $z$, where $z^n$ stands for $n$ parallel strands.

*The sum from cables.* Let $R_n = \prod_{i<n} (z + q^{2i+1} + q^{-2i-1})$. Consider a ring coloured by $z$ around $2k$ strands. As an operator on the $2k$ strands it is annihilated by the product of the factors $z + q^{2i+1} + q^{-2i-1}$ with $0 \le i \le k$, one for each spin that occurs in $V_1^{\otimes 2k}$. So a ring coloured by $R_n$ around $2k$ strands is $0$ when $k < n$. In the Borromean rings each component is a ring around a second component, which passes through it once in each direction, so $\langle R_l, R_m, R_n \rangle = 0$ unless $l = m = n$. In the remaining case two of the three $R_n$ can be replaced by $z^n$, by the same vanishing. The third is a ring around $2n$ strands that kills everything that factors through fewer strands, so only one scalar remains of each of the two clasps between the other components. The product of the two scalars and the closure of the ring is

$$
  \langle R_n, R_n, R_n \rangle = \{1\}^{4n}\, [n]!^2\, [2n+1]! .
$$

The colour of dimension $N$ is the Chebyshev polynomial $S_{N-1}(z)$, given by $S_0 = 1$, $S_1 = z$ and $S_{d+1} = z S_d - S_{d-1}$, and

$$
  S_{N-1} = \sum_{i=0}^{N-1} (-1)^{N-1+i} \begin{bmatrix} N + i \\ 2i + 1 \end{bmatrix} R_i .
$$

Only the diagonal terms survive in $\langle S_{N-1}, S_{N-1}, S_{N-1} \rangle$. One of the three binomial coefficients combines with $[2i+1]!$ to $[N] \prod_{j \le i} [N+j][N-j]$. The bracket of the unknot of the same colour is $(-1)^{N-1}[N]$, and the quotient is the sum of the theorem.

*Cables are tensor powers.* Work over the field $\mathbb{Q}(A)$. The crossing of two single strands in the Kauffman bracket is the braiding of $V_1 \otimes V_1$. Both the crossing of a cable of $n$ strands with one of $m$ strands and the braiding of $V_1^{\otimes n}$ with $V_1^{\otimes m}$ are built from it by the same two rules, the hexagon identities. So they are equal. Closing a strand joins its two ends by a cup and a cap, and the product of the two is $-K$, where $K$ is the action of the Cartan element on $V_1$. So the bracket of the closed braid on cables of $l$, $m$, $n$ strands is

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

It is $0$ when $2i + 1 < N$ and positive otherwise. The sum of these terms is the number $\langle B_3 \rangle_N$ in [the volume conjecture for the figure-eight knot and the Borromean rings](#thm:volume-conjecture-figure-eight-borromean).
