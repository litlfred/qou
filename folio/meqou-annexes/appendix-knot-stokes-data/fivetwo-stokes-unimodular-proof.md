The series $H^{+}$ and $H^{-}$ solve two $q$-difference equations that are adjoint to each other. A solution of an equation and a solution of its adjoint have a bilinear pairing that does not depend on the index, in the same way that a Wronskian is constant. The index can therefore be sent to infinity, where only the first term of each series survives, and the pairing is read off there. This gives the orthogonality relation to all orders in $q$. Everything else is algebra with $3 \times 3$ matrices.

**Step 1: an integral basis.** Write $\nu = 2n + m + 1$ in $H^{+}$ and $\nu = n + m + 1$ in $H^{-}$, and use for both the same three weights

$$
w_0 = 1, \qquad w_1 = \nu - 3E_1^{(n)}, \qquad w_2 = \tfrac12\bigl(w_1^2 - w_1 - 3E_2^{(n)}\bigr).
$$

The third is integral. With $x_j = q^{j}/(1-q^{j})$ one has $E_1^{(n)} = \sum_{j > n} x_j$ and $E_2^{(n)} = \sum_{j>n} (x_j + x_j^2)$, so $T^{(n)} = \tfrac12\bigl((E_1^{(n)})^2 + E_1^{(n)} + E_2^{(n)}\bigr)$ has integer coefficients, and

$$
w_2 = \tbinom{\nu}{2} - 3\nu E_1^{(n)} + 6 (E_1^{(n)})^2 + 3E_1^{(n)} - 3T^{(n)} .
$$

Let $y^{k}_{\mu}$ and $z^{k}_{\kappa}$ be the series with these weights in place of $a^{\pm}$, for $m = \mu - 1$ and $m = \kappa - 1$. Completing the squares, and writing $\hat E = E_2^{(0)}$,

$$
H^{+}_{1} = y^1, \quad H^{+}_{2} = 2y^2 + y^1 + \bigl(4\hat E - \tfrac16\bigr) y^0, \quad
H^{-}_{1} = z^1 - \tfrac12 z^0, \quad H^{-}_{2} = 2z^2 + \bigl(2\hat E + \tfrac16\bigr) z^0 .
$$

**Step 2: the two equations.** Replacing $\mu$ by $\mu + 1$ multiplies the $n$-th term by $q^n$ and raises $\nu$ by one. The key identity is that the third difference in $\nu$, weighted by powers of $q^n$, lowers the summation index:

$$
w_k^{(n)}(\nu) - 3q^n w_k^{(n)}(\nu+1) + 3q^{2n} w_k^{(n)}(\nu+2) - q^{3n} w_k^{(n)}(\nu+3) = (1-q^n)^3\, w_k^{(n-1)}(\nu) .
$$

For $k = 0$ this is the binomial formula. For $k = 1, 2$ the extra terms are those by which $E_1^{(n-1)}$ and $E_2^{(n-1)}$ differ from $E_1^{(n)}$ and $E_2^{(n)}$, namely $x_n$ and $x_n + x_n^2$. The factor $(1-q^n)^3$ cancels one factor of $(q;q)_n^3$, so the $n$-th term becomes a multiple of the term with index $n - 1$, and the term $n = 0$ gives zero. Summing over $n$,

$$
y_{\mu+3} = y_{\mu} - 3y_{\mu+1} + (3 - q^{\mu+1})\, y_{\mu+2},
\qquad
z_{\kappa+3} = z_{\kappa} - (3 - q^{\kappa})\, z_{\kappa+1} + 3z_{\kappa+2},
$$

for each $k$. The second equation is the adjoint of the first.

**Step 3: the pairing is constant.** Let $y$ and $z$ be any solutions of the two equations. Expanding with Step 2 shows that

$$
\langle y, z \rangle_{\kappa} = y_{\kappa} z_{\kappa+2} + y_{\kappa+1} z_{\kappa} + y_{\kappa+2} z_{\kappa+1} + (q^{\kappa} - 3)\, y_{\kappa+1} z_{\kappa+1}
$$

takes the same value at $\kappa$ and $\kappa + 1$. This is a telescoping sum, and it works for a $q$-difference equation of any order. As $\kappa \to \infty$ the terms with $n \ge 1$ of $y_\kappa$ and $z_\kappa$ are divisible by $q^{\kappa}$, so modulo $q^{\kappa}$ the pairing is that of the polynomials $w_k^{(0)}(\kappa)$, which solve the equation $(S-1)^3 = 0$, where $S$ is the shift. The pairing of the polynomials is also constant and can be computed at $\kappa = 0$. Two constants that agree modulo every power of $q$ are equal. Hence

$$
\bigl( \langle y^{k}, z^{l} \rangle \bigr)_{k,l} = K = \begin{pmatrix} 0 & 0 & 1 \\ 0 & -1 & 0 \\ 1 & 1 & -3\hat E \end{pmatrix}
\qquad \text{to all orders in } q .
$$

**Step 4: orthogonality.** Let $A_\kappa$ and $B_\kappa$ be the matrices with entries $y^{k}_{\kappa+i}$ and $z^{k}_{\kappa+i}$ in row $i$ and column $k$. Step 3 says $A_\kappa^{\mathsf T} M_\kappa B_\kappa = K$, where $M_\kappa$ is the matrix of the pairing. Both $K$ and $M_\kappa$ are invertible, and a one-sided inverse of a square matrix over a commutative ring is two-sided. So the relation can be turned around:

$$
B_\kappa K^{-1} A_\kappa^{\mathsf T} = M_\kappa^{-1} = \begin{pmatrix} 0 & 1 & 3 - q^{\kappa} \\ 0 & 0 & 1 \\ 1 & 0 & 0 \end{pmatrix}.
$$

Changing from the integral basis back to the $H^{\pm}$ by Step 1, transposing, and reversing the order of the rows of $B_\kappa$ gives the orthogonality relation of the statement with $m = \kappa$.

**Step 5: the determinant of $W_m$.** By the recursion, $y_{\mu+3}$ equals $y_\mu$ plus a combination of the other two rows, so $\det A_{\mu+1} = \det A_{\mu}$. In the limit $\mu \to \infty$ the entries are the polynomials $w_k^{(0)}$ of degree $k$ with leading coefficient $1/k!$, and the determinant of three consecutive values is $1$. So $\det A_\mu = 1$. The change of basis of Step 1 has determinant $2$, hence $\det W_m = 2$. Taking determinants in Step 3 gives $\det B_\kappa = 1$ as well.

**Step 6: the Stokes matrices are integral.** Insert Step 1 in the definition of $S^{\pm}$. The product of the two changes of basis with $\tfrac12 J$ is

$$
F = \begin{pmatrix} 3\hat E & 0 & 1 \\ 0 & 1 & 0 \\ 1 & 0 & 0 \end{pmatrix},
$$

in which all fractions have cancelled. Let $P$ be the matrix that reverses the three rows, and let $L_{\pm}$, $R_{\pm}$ be the outer factors. Then

$$
S^{+} = L_{+} P\, B_0\, F\, A_0^{\mathsf T} R_{+}, \qquad S^{-} = L_{-} A_0\, F\, B_0^{\mathsf T} P R_{-},
$$

and every factor has entries in $\mathbb{Z}[[q]]$. The matrices $A_0$ and $B_0$ have determinant $1$, and $P$, $F$, $L_+$, $L_-$, $R_+$, $R_-$ have determinant $-1$. Each of the two products contains four of the latter, so $\det S^{\pm}(q) = 1$.

**Step 7: the inversion relation.** In $(S^{+})^{\mathsf T} S^{-}$ the constant factors in the middle combine to $P L_{+}^{\mathsf T} L_{-} = -M_0^{\mathsf T}$. By Step 3, $B_0^{\mathsf T} M_0^{\mathsf T} A_0 = K^{\mathsf T}$, and directly $F K^{\mathsf T} F = (K^{-1})^{\mathsf T}$. By Step 4, $A_0 (K^{-1})^{\mathsf T} B_0^{\mathsf T} = (M_0^{-1})^{\mathsf T}$. What remains is

$$
(S^{+})^{\mathsf T} S^{-} = -R_{+}^{\mathsf T} (M_0^{-1})^{\mathsf T} P R_{-} = I .
$$

The outer factors of the two Stokes matrices are thus tied to each other by the orthogonality relation at $m = 0$, and this is the reason for the inversion relation.

**Step 8: the constant terms.** At $q = 0$ the series $E_l^{(n)}$ vanish. In $y_\mu$ only $n = 0$ contributes, and in $z_\kappa$ the term $n = 1$ contributes as well when $\kappa = 0$. So

$$
A_0(0) = \begin{pmatrix} 1 & 0 & 0 \\ 1 & 1 & 0 \\ 1 & 2 & 1 \end{pmatrix}, \qquad
B_0(0) = \begin{pmatrix} 0 & -1 & 0 \\ 1 & 1 & 0 \\ 1 & 2 & 1 \end{pmatrix},
$$

and the products of Step 6 are the two matrices displayed in the statement. $\blacksquare$
