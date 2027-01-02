The idea is that on this arc the reduced Burau matrices are unitary for a positive form, so the determinant that gives the Alexander polynomial is a product of $n - 1$ factors of absolute value at most $2$. This is the proof of Stoimenow \cite{stoimenow2006}.

*Step 1: the form.* Let $\beta$ be the reduced Burau representation, by $(n-1) \times (n-1)$ matrices. For $|s| = 1$, after a change of the basis by powers of $s$, it [preserves the Hermitian form](#rem:burau-invariant-form-prior-art) with the matrix \cite{squier1984}
$$
  J = \begin{pmatrix} s + s^{-1} & -1 & & \\ -1 & s + s^{-1} & -1 & \\ & -1 & \ddots & \ddots \\ & & \ddots & \ddots \end{pmatrix} .
$$
In this basis $\sigma_j$ acts by $v \mapsto v - s\,(e_j^* J v)\,e_j$. This map has the eigenvalues $1$ and $-s^2$, and it preserves $J$ because $s + \bar{s} = |s|^2\,e_j^*Je_j$.

Let $d_k$ be the determinant of the upper left $k \times k$ block. Expanding along the last row gives $d_{k+1} = (s + s^{-1})\,d_k - d_{k-1}$ with $d_0 = 1$ and $d_1 = s + s^{-1} = 2\cos\theta$. The numbers $[k+1] = \sin((k+1)\theta)/\sin\theta$ satisfy the same recursion with the same start, so $d_k = [k+1]$.

Since $0 < \theta < \pi/n$, the numbers $[1], \dots, [n]$ are positive. So all $d_k$ with $1 \le k \le n - 1$ are positive, and $J$ is positive definite.

*Step 2: eigenvalues.* Each matrix $\beta(b)$ preserves a positive definite Hermitian form. So it can be diagonalised, and its eigenvalues $\lambda_1, \dots, \lambda_{n-1}$ have absolute value $1$.

*Step 3: the determinant.* For the closure $L$ of $b$,
$$
  \det\bigl(1 - \beta(b)\bigr) = \pm\, s^k\,[n]\;\nabla_L(s - s^{-1})
$$
for some integer $k$. This is Burau's formula for the Alexander polynomial. Hence
$$
  [n]\cdot\bigl|\nabla_L(s - s^{-1})\bigr| = \prod_{j=1}^{n-1} |1 - \lambda_j| \le 2^{\,n-1} .
$$

*Step 4: the special angle.* At $\theta = \pi/(n+1)$ we have $\sin n\theta = \sin(\pi - \theta) = \sin\theta$, so $[n] = 1$.

*The knot on four strands.* The permutation of the word is a cycle of length four, so the closure is a knot. The determinant in step 3 gives
$$
  \Delta = t^5 - 4t^4 + 10t^3 - 12t^2 + 5t + 1 + 5t^{-1} - 12t^{-2} + 10t^{-3} - 4t^{-4} + t^{-5} .
$$
At $t = e^{2\pi i/5}$ we have $t^5 = 1$, $t + t^{-1} = \varphi - 1$ and $t^2 + t^{-2} = -\varphi$. The value is $3 + (5 - 4)(\varphi - 1) + (10 - 12)(-\varphi) = 2 + 3\varphi$. $\square$
