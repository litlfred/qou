Write a vector of $V^{\otimes n}$ by its coefficients on the basis tensors
$e_w = e_{w_1} \otimes \cdots \otimes e_{w_n}$, one for each word $w$ in the letters
$0, 1$. Then $\check R$ on the factors $i, i{+}1$ only looks at the two letters in those
places: it rescales a word whose two letters agree by $q$, and on the pair $\{01, 10\}$ it
acts by the $2 \times 2$ block $\begin{pmatrix} 0 & 1 \\ 1 & q - q^{-1} \end{pmatrix}$,
leaving every other letter alone. Everything in parts 1 and 3 is a consequence of this
locality, and it holds over any commutative ring in which $q$ is invertible.

**Part 1, the Hecke relations.** Because $\check R$ on the factors $i, i{+}1$ touches
only those two letters, any identity between such operators can be checked on the few
letters involved, with the other letters as spectators. The quadratic relation involves
two letters, so it is a check on the four tensors $e_a \otimes e_b$: on $e_a \otimes e_a$
it reads $q^2 = (q - q^{-1})q + 1$, and on the block it is the Cayley–Hamilton identity of
a $2 \times 2$ matrix with trace $q - q^{-1}$ and determinant $-1$. The braid relation
$\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$ involves three
consecutive letters, so it is a check on the eight tensors of $V^{\otimes 3}$. Two
operators on disjoint pairs of factors read and rewrite disjoint letters, so they commute.
By the presentation of $H_n(R,q)$ by generators and relations, these three facts give an
algebra map $H_n(R,q) \to \mathrm{End}(V^{\otimes n})$ sending each generator to
$\rho_n(\sigma_i)$, through which $\rho_n$ factors.

**Part 1, weights.** $\check R$ either fixes the pair of letters or exchanges them, so it
never changes how many letters are $1$; hence each $\rho_n(\sigma_i)$ maps $W_k$ into
itself. A basis tensor of $W_k$ is a choice of the $k$ places that carry $e_1$, so there
are $\binom{n}{k}$ of them.

**Part 1, commutation with $U_q(\mathfrak{sl}_2)$.** On $V$, $K e_0 = q e_0$,
$K e_1 = q^{-1} e_1$, $E e_1 = e_0$, $E e_0 = 0$, $F e_0 = e_1$, $F e_1 = 0$; on
$V^{\otimes n}$ they act through the coproduct $\Delta K = K \otimes K$,
$\Delta E = E \otimes K + 1 \otimes E$, $\Delta F = F \otimes 1 + K^{-1} \otimes F$. So $K$
multiplies $e_w$ by $q$ for each letter $0$ and $q^{-1}$ for each letter $1$, and $E$ is a
sum over places $j$ of $E$ on factor $j$ times $K$ on every factor after $j$ ($F$ the same
with $K^{-1}$ on every factor before $j$). $\check R$ commutes with $K$ because it only
permutes letters, which leaves the product of the $K$-eigenvalues unchanged. For $E$,
split the sum over $j$. A term whose place $j$ is not $i$ or $i{+}1$ commutes with
$\rho_n(\sigma_i)$: the two act on different letters, and the factors $K$ that the term
puts on places $i$ and $i{+}1$ are either both present or both absent, and their product
does not see the permutation. The two terms with $j = i$ and $j = i{+}1$ together form
$\Delta E$ on the factors $i, i{+}1$, times a common factor from the places before $i$
(for $F$) or after $i{+}1$ (for $E$), and $\check R$ commutes with $\Delta E$ and
$\Delta F$ on $V \otimes V$ by a direct check on the four basis tensors. An element of the
image of $H_n(R,q)$ is built from the $\rho_n(\sigma_i)$ by sums, products and scalars, so
it commutes with $K$, $E$ and $F$ as well.

**Part 2** is [quantum Schur–Weyl duality](#prop:quantum-schur-weyl-duality)
\cite{jimbo1986} for $N = 2$, with one step added, because the duality is stated for
$U_q(\mathfrak{gl}_2)$. It gives $V^{\otimes n} \cong \bigoplus V_\lambda \otimes S_\lambda$
over the partitions of $n$ with at most two rows, with $V_\lambda$ the irreducible
$U_q(\mathfrak{gl}_2)$-module of highest weight $\lambda$. The step is that
$U_q(\mathfrak{sl}_2)$ and $U_q(\mathfrak{gl}_2)$ have the same image in
$\mathrm{End}(V^{\otimes n})$, so nothing is lost by using only $E$, $F$ and $K$. On $W_k$,
$K$ acts by $q^{n-2k}$, and these $n + 1$ numbers are distinct because $q$ is not a root of
unity. So the projection onto each $W_k$ is a polynomial in $K$ (Lagrange interpolation), and
every Cartan element of $U_q(\mathfrak{gl}_2)$, being a scalar on each $W_k$, is a combination
of those projections. Hence each $V_\lambda$ is irreducible over $U_q(\mathfrak{sl}_2)$ too, and
different $\lambda$ stay non-isomorphic. On its highest-weight vector $K$ acts by
$q^{\lambda_1 - \lambda_2}$, that is spin $j = (\lambda_1 - \lambda_2)/2$. Since $B_n$ acts only
through the $\rho_n(\sigma_i)$, which by part 1 lie in the image of $H_n(R,q)$, a braid acts on
each $S_\lambda$ through its image in $H_n(R,q)$.

**Part 3.** A partition of $n$ with at most two rows is a pair of row lengths
$\lambda_1 \ge \lambda_2 \ge 0$ with $\lambda_1 + \lambda_2 = n$. It is fixed by its second
row: given $\lambda_2 = k$, the first row is $n - k$, and the condition
$\lambda_1 \ge \lambda_2$ reads $n - k \ge k$, i.e. $k \le \lfloor n/2 \rfloor$. So
$\lambda \mapsto \lambda_2$ is a bijection onto $\{0, 1, \ldots, \lfloor n/2 \rfloor\}$,
and there are $\lfloor n/2 \rfloor + 1$ summands. Under this bijection
$2j = \lambda_1 - \lambda_2 = n - 2k$, so as $k$ runs from $0$ to $\lfloor n/2 \rfloor$ the
spin runs from $n/2$ down by steps of one to $(n \bmod 2)/2$, each value once. $\square$

**Remarks (not part of the proof)**

The formal counterpart works with a second scalar $q'$ in
place of $q^{-1}$ and no relation between $q$ and $q'$: it takes
$\check R(e_1 \otimes e_0) = q q'\, e_0 \otimes e_1 + (q - q')\, e_1 \otimes e_0$ and proves
$\check R^2 = (q - q')\check R + q q'$, which for $q' = q^{-1}$ is the relation above. The
check on the four or eight basis tensors is carried out symbolically, and the weight space
$W_k$ is handled as the coefficient vectors vanishing off the words with $k$ letters $1$.
Operators are treated as maps on coefficient vectors, so the formal statement gives the
defining relations of $H_n(R,q)$ and the commutation for every word in the
$\rho_n(\sigma_i)$; passing to the algebra map and to linear combinations of words is the
presentation and linearity step of the proof above.
