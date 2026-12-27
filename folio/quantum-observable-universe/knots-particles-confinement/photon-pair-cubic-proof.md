The cubic factors as $(V - 1)\bigl(V^2 + (1+h^2)V + 1\bigr) = 0$. In the Hecke algebra this comes down to one identity for the difference of two neighbouring generators. On a one-dimensional block the first factor vanishes, and on the two-dimensional block the second does. Items 2 to 4 then follow from the cubic, by reducing powers.

**Item 1.** *The cubic in $H_n(q)$.* Write $a = \sigma_i$, $b = \sigma_{i+1}$ and $d = a - b$. From $a^2 = ha + 1$, $b^2 = hb + 1$ and $aba = bab$,

$$
  d^2 = h(a + b) + 2 - ab - ba , \qquad
  a\,d^2 = (h^2 + 2)\,a + h - b - aba = d^2\,a .
$$

By the symmetry between $a$ and $b$ also $b\,d^2 = (h^2+2)\,b + h - a - bab = d^2\,b$. So $d^2$ commutes with $a$ and $b$, and subtracting the two gives $d^3 = (h^2 + 2)\,d + d = (h^2 + 3)\,d$. Now $a^{-1} = a - h$ and $b^{-1} = b - h$, so for $V = ab^{-1}$

$$
  V - 1 = d\,b^{-1}, \qquad
  W := V + V^{-1} + 1 + h^2 = a(b - h) + b(a - h) + 1 + h^2 = h^2 + 3 - d^2 .
$$

Since $W$ commutes with $b$, this gives $(V - 1)\,W = d\,W\,b^{-1} = \bigl((h^2+3)\,d - d^3\bigr)\,b^{-1} = 0$. Multiplying by $V$, which commutes with $V - 1$,

$$
  0 = (V - 1)\bigl(V^2 + (1 + h^2)V + 1\bigr) = V^3 + h^2V^2 - h^2V - 1 .
$$

*The blocks.* On $V_{(2,1)}$ take $\sigma_0 = \begin{pmatrix} q & 1 \\ 0 & -q^{-1}\end{pmatrix}$ and $\sigma_1 = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q\end{pmatrix}$. Both satisfy $\sigma^2 = h\sigma + 1$, and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$. The two matrices have a common eigenvector only if $q^4 + q^2 + 1 = 0$, so over a field with $q^4 + q^2 + 1 \neq 0$ this is the two-dimensional irreducible block; over a general ring one takes these matrices as its definition. With $\sigma_1^{-1} = \sigma_1 - h$, a direct computation gives $\operatorname{tr} V = -(1+h^2)$ and $\det V = 1$, and Cayley–Hamilton gives $V^2 + (1+h^2)V + 1 = 0$. On a one-dimensional block $\sigma_0$ and $\sigma_1$ act by the same scalar, so $V = 1$.

**Item 2.** Induct on $k$. If $X^k = A_k + B_kX + C_kX^2$, then
$$X^{k+1} = A_kX + B_kX^2 + C_kX^3 = C_k + (A_k + xC_k)X + (B_k - xC_k)X^2,$$
which is the recurrence defining the triple.

**Item 3.** Expand each of $X^a$, $Y^b$, $Z^c$ by item 2 and multiply out. The scalars are central, so they move to the front.

**Item 4.** Multiply $V^2 + (1+h^2)V + 1 = 0$ by $V^k$ and take traces. With $\operatorname{tr} V^0 = 2$ and $\operatorname{tr} V = -(1+h^2) = 2\cdot\left(-\tfrac{1+h^2}{2}\right)$, the sequence $\tfrac12\operatorname{tr} V^k$ obeys the Chebyshev recurrence $T_{k+2}(t) = 2t\,T_{k+1}(t) - T_k(t)$ with the same initial values. $\square$
