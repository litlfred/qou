The first statement is an explicit computation: completing the square writes the star form as a weighted sum of squares whose weights are visibly positive. The second explains why such a decomposition must exist: on matrix blocks the star becomes the transpose, and a weighted trace of $AA^{\mathsf T}$ is a weighted sum of squares of entries. The elimination used below is named after Gauss, but the *Nine Chapters*, compiled in China before 200 CE, already solves systems of linear equations by it \cite{grcar2011}.

**The star Gram matrix.** The defining relations of $H_3(q)$ read the same backwards, so there is one linear map that reverses products and fixes $\sigma_0$ and $\sigma_1$. It takes a word to the reversed word, so it is $T_w \mapsto T_{w^{-1}}$. It fixes the identity $\gamma$, the generators $\sigma_0$ and $\sigma_1$, and the palindromic longest word $e^- = \sigma_0\sigma_1\sigma_0$, and it exchanges $L_+ = \sigma_0\sigma_1$ with its reverse $L_- = \sigma_1\sigma_0$. So $b_j^* = b_{\pi(j)}$, where $\pi$ swaps the indices of $L_+$ and $L_-$, and $S$ is [the Gram matrix](#prop:frobenius-gram-matrix) $G_{ij} = \mathrm{tr}_M(b_i b_j)$ with the columns of $L_+$ and $L_-$ interchanged.

**Completing the square.** Write $u$ for the inverse of $q^2+1$, so $z = q^3 u$, and $w = q^4 + q^2 + 1$. Gaussian elimination on $S$, pivoting down the diagonal, produces the pivots $1$, $w u^2$, $w u^2$, $w^2 u^4$, $(q^4+1)u^2$ and $0$. Rescaling the fourth linear form by $w$ to clear its denominator gives the identity
$$
  x^{\mathsf T} S x \;=\; \ell_0^2 + w u^2 \ell_1^2 + w u^2 \ell_2^2 + u^4 \ell_3^2 + (q^4+1) u^2 \ell_4^2 ,
$$
where
$$
\begin{aligned}
  \ell_0 &= x_0 + z(x_1 + x_2) + q^6 u^2 (x_3 + x_4) + q^3(q^4+1)u^2 x_5, \\
  \ell_1 &= x_1 + z(x_3 + x_4) + q^2(q^2-1)u\, x_5, \qquad
  \ell_2 = x_2 + z(x_3 + x_4) + q^2(q^2-1)u\, x_5, \\
  \ell_3 &= w x_3 - q^2 x_4 + q(q^4+1) x_5, \qquad
  \ell_4 = x_4 + q x_5 .
\end{aligned}
$$
Both sides are polynomials in $q$, $q^{-1}$, $u$ and the $x_i$; they agree after reducing with $qq^{-1} = 1$ and $(q^2+1)u = 1$. Over ordered coefficients $w > 0$, $q^4 + 1 > 0$, and $u \neq 0$ because $(q^2+1)u = 1$, so every weight is positive or a positive square. Hence $x^{\mathsf T} S x \ge 0$.

**The kernel.** If $x^{\mathsf T} S x = 0$ then each of the five nonnegative terms vanishes, and since the weights are nonzero, $\ell_0 = \dots = \ell_4 = 0$. These equations are triangular and solve from the bottom up: $\ell_4 = 0$ gives $x_4 = -q x_5$; then $\ell_3 = w(x_3 + q x_5)$, so $x_3 = -q x_5$; then $\ell_1 = x_1 - (q^4+q^2)u\,x_5 = x_1 - q^2 x_5$, so $x_1 = q^2 x_5$, and likewise $x_2 = q^2 x_5$; finally $\ell_0 = 0$ gives $x_0 = -q^3 x_5$. So $x = x_5 \cdot (-q^3, q^2, q^2, -q, -q, 1)$. Conversely this vector is fixed by $\pi$ and lies in the kernel of $G$, so $S$ kills it too. The six forms $\ell_0, \dots, \ell_4, x_5$ are independent, because $x_5 = 0$ on the kernel only at $x = 0$. In them the form has five positive weights and the weight $0$, which is the signature $(5,0,1)$.

**The block step.** Let $\varphi$ be as in the second statement and write $A_\lambda = \varphi_\lambda(a)$. Since $\varphi$ is multiplicative and carries the star to the transpose,
$$
  \mathrm{tr}(a a^*) = \sum_\lambda y_\lambda\, \mathrm{tr}\bigl(A_\lambda A_\lambda^{\mathsf T}\bigr) = \sum_\lambda y_\lambda \sum_{r,s} (A_\lambda)_{rs}^2 .
$$
Each term is a nonnegative weight times a sum of squares, so the sum is nonnegative. It is zero exactly when every term is zero; a term with $y_\lambda > 0$ is zero exactly when its sum of squares is, that is, when $A_\lambda = 0$, and a term with $y_\lambda = 0$ is zero whatever $A_\lambda$ is. ∎
