The idea is that a real $2 \times 2$ matrix with determinant $1$ has eigenvalues on the unit circle exactly when its trace lies strictly between $-2$ and $2$. So the proof writes down the two Hecke generators on $V_{(2,1)}$, reads off the determinant and trace of $M_{4_1} = (\sigma_1\sigma_2^{-1})^2$, and then locates where that trace leaves the interval $(-2, 2)$. The determinant is $1$ for a structural reason (each generator has eigenvalues $q$ and $-q^{-1}$), and the trace turns out to be a Laurent polynomial in $q$ whose distance from $\pm 2$ factors completely, with the golden ratio appearing as the root of one factor.

Throughout, $q > 0$ is real, $h = q - q^{-1}$ is the Hecke amplitude, and $[2]_q = q + q^{-1}$, $[3]_q = q^2 + 1 + q^{-2}$ are the balanced quantum integers. Note $[2]_q^2 = 1 + [3]_q$.

**Step 1: The generators on $V_{(2,1)}$.** In the Hoefsmit seminormal basis of the two-dimensional representation $V_{(2,1)}$ of $H_3(q)$ \cite{hoefsmit1974,wenzl1988c}, the first generator is diagonal and the second is real symmetric:
$$
\sigma_1 = \begin{pmatrix} q & 0 \\ 0 & -q^{-1} \end{pmatrix},
\qquad
\sigma_2 = \begin{pmatrix} a & b \\ b & c \end{pmatrix},
\qquad
a = -\frac{q^{-2}}{[2]_q},
\quad
c = \frac{q^{2}}{[2]_q},
\quad
b^2 = \frac{[3]_q}{[2]_q^2},
$$
with $b > 0$ the binding amplitude of [the Hoefsmit proposition](#prop:hoefsmit-binding-amplitude). The diagonal entries are indexed by the axial distances $\pm 2$ of the two standard tableaux of shape $(2,1)$, and these formulas have no pole on $q > 0$, including the classical point $q = 1$. Two identities make $\sigma_2$ a Hecke generator:
$$
a + c = \frac{q^{2} - q^{-2}}{q + q^{-1}} = h,
\qquad
ac - b^2 = -\frac{1 + [3]_q}{[2]_q^2} = -1 .
$$
So $\sigma_2$ has trace $h$ and determinant $-1$, which are the trace and determinant of $\mathrm{diag}(q, -q^{-1})$. Its eigenvalues are therefore $q$ and $-q^{-1}$, and Cayley--Hamilton gives the Hecke relation $\sigma_2^2 = h\sigma_2 + 1$. The braid relation $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$ is a direct check on the four entries, and it uses $b^2 = [3]_q/[2]_q^2$.

**Step 2: The determinant is $1$.** Each generator has eigenvalue product $q \cdot (-q^{-1}) = -1$, so $\det\sigma_1 = \det\sigma_2 = \det\sigma_2^{-1} = -1$. For $A = \sigma_1 \sigma_2^{-1}$ this gives $\det A = 1$, and hence $\det M_{4_1} = (\det A)^2 = 1$. This holds for every $q > 0$, and it is the reason only the trace matters from here on.

**Step 3: The trace is a Laurent polynomial.** The Hecke relation gives $\sigma_2^{-1} = \sigma_2 - h$, so
$$
\mathrm{tr}(A) = \mathrm{tr}(\sigma_1 \sigma_2) - h\,\mathrm{tr}(\sigma_1).
$$
Because $\sigma_1$ is diagonal, only the diagonal of $\sigma_2$ enters the first term, and the off-diagonal $b$ drops out:
$$
\mathrm{tr}(\sigma_1\sigma_2) = q\,a - q^{-1} c = -\frac{q^{-1} + q}{[2]_q} = -1 .
$$
With $\mathrm{tr}(\sigma_1) = h$ this gives $\mathrm{tr}(A) = -1 - h^{2} = 1 - q^{2} - q^{-2}$. For a $2 \times 2$ matrix, Cayley--Hamilton gives $\mathrm{tr}(A^2) = \mathrm{tr}(A)^2 - 2\det A$, so
$$
t := \mathrm{tr}(M_{4_1}) = \bigl(1 - q^{2} - q^{-2}\bigr)^{2} - 2 = q^{4} - 2q^{2} + 1 - 2q^{-2} + q^{-4}.
$$
At the classical point $q = 1$ this is $-1$, the trace of a $3$-cycle in the two-dimensional representation of $S_3$.

**Step 4: Where the trace meets $\pm 2$.** Write $\varphi = (1 + \sqrt{5})/2$. The distances from $\pm 2$ factor exactly, as one checks by expanding:
$$
t + 2 = \bigl(q^{2} - 1 + q^{-2}\bigr)^{2},
\qquad
t - 2 = \frac{(q^{2} - q - 1)(q^{2} + q - 1)(q^{2} - q + 1)(q^{2} + q + 1)}{q^{4}} .
$$
In the first, the base $q^{2} - 1 + q^{-2} = \bigl((q^2 - \tfrac12)^2 + \tfrac34\bigr)/q^2$ is positive, so $t > -2$ for every real $q \neq 0$. In the second, the factors $q^{2} \pm q + 1$ have negative discriminant and are positive. The sign of $t - 2$ is therefore the sign of the product of the two golden factors. On $\varphi^{-1} < q < \varphi$ we have $q^{2} + q - 1 > 0$ (its positive root is $\varphi^{-1}$) and $q^{2} - q - 1 < 0$ (its positive root is $\varphi$), so $t - 2 < 0$. Together,
$$
|t| < 2 \qquad \text{for } \varphi^{-1} < q < \varphi .
$$

**Step 5: Unit-modulus eigenvalues.** The characteristic polynomial of $M_{4_1}$ is $\lambda^{2} - t\lambda + 1$ by Steps 2 and 3. On the golden interval its discriminant $t^{2} - 4$ is negative by Step 4, so its roots are a complex-conjugate pair $\lambda, \bar\lambda$. Their product is the constant term, so $|\lambda|^{2} = \lambda\bar\lambda = 1$, and we can write $\lambda_{4_1} = e^{\pm i\theta}$ with $2\cos\theta = t$. At $q = 1$, $t = -1$ gives $\theta = 2\pi/3$, so the eigenvalues are the primitive cube roots of unity.

The endpoints and the outside follow from the same factorisation. At $q \in \{\varphi^{-1}, \varphi\}$ one golden factor vanishes, so $t = 2$ and the eigenvalue is $1$ ($\theta = 0$). The value $\theta = \pi$ is never reached on the real axis, because $t + 2$ is a non-zero square. For $q > \varphi$ or $0 < q < \varphi^{-1}$ the two golden factors have the same sign, so $t > 2$. Then the roots of $\lambda^2 - t\lambda + 1$ are real, distinct and positive with product $1$, and neither has modulus $1$. $\square$
