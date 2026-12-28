The proof has three steps. First, bar sends each generator to its inverse. Second, this passes from generators to words. Third, it passes from matrices to vectors. Write $h = q - q^{-1}$.

**Bar sends each generator to its inverse.** In the seminormal form every generator $S$ acts on a tableau either by a scalar or by a $2 \times 2$ block whose two eigenvalues are $q$ and $-q^{-1}$. The quadratic relation $S^2 = hS + 1$ says $(S - h)S = 1$, so $S^{-1} = S - h$. Applying $*$ to the entries of $S$ gives exactly $S - h$. On the diagonal generators $S = \mathrm{diag}(q, -q^{-1})$ this is $*(S) = \mathrm{diag}(q^{-1}, -q) = S - h$. On the generator with off-diagonal entries,

$$
  S = \begin{pmatrix} -\dfrac{q^{-1}}{q^2+1} & 1 \\[6pt] \dfrac{q^4+q^2+1}{(q^2+1)^2} & \dfrac{q^3}{q^2+1} \end{pmatrix},
$$

the only input beyond $*(q) = q^{-1}$ is $*\bigl((q^2+1)^{-1}\bigr) = (q^{-2}+1)^{-1} = q^2 (q^2+1)^{-1}$. With it each entry of $*(S)$ equals the corresponding entry of $S - h$. For example, the top-left entry becomes $-q \cdot q^2 (q^2+1)^{-1} = -q^3/(q^2+1)$, and $-q^{-1}/(q^2+1) - h = -q^3/(q^2+1)$ as well. So $*(S) = S^{-1}$.

The generators satisfy the relations of $H_4(q)$, so $\rho$ is a representation: the quadratic relation is the one above, and the two braid relations and the commutation of $\sigma_1$ with $\sigma_3$ are identities between products of these $2 \times 2$ matrices, checked entry by entry with $q\,q^{-1} = 1$ and $(q^2+1)(q^2+1)^{-1} = 1$. The same check on $(3,1)$ and $(2,1,1)$ also uses the inverse of $q^4+q^2+1$.

The reason it works is that $*$ exchanges the two eigenvalues of $S$ with those of $S^{-1}$. It sends $q$ to $q^{-1}$ and $-q^{-1}$ to $-q$, and the seminormal entries are built from $q$ in a way that $*$ carries into the same formulas for $S^{-1}$.

**From generators to words.** Write $*$ on matrices entry by entry. It is multiplicative, $*(AB) = *(A)\,*(B)$, because $*$ is a ring map. Then $*(\rho(\sigma_i)) = \rho(\sigma_i)^{-1} = \rho(\bar\sigma_i)$, and $*(\rho(\sigma_i^{-1})) = \rho(\sigma_i) = \rho(\bar{\sigma_i^{-1}})$. Both sides of $*(\rho(w)) = \rho(\bar w)$ are multiplicative in $w$, so they agree on every word.

**From matrices to vectors.** For a vector $x$, $*(Ax) = *(A)\,*(x)$, again because $*$ is a ring map. Therefore $*(\rho(w)x) = \rho(\bar w)\,*(x)$.

The same three steps apply on the cells $(3,1)$ and $(2,1,1)$. There the inverse $(q^4+q^2+1)^{-1}$ also appears, and $*$ sends it to $q^4 (q^4+q^2+1)^{-1}$. $\square$
