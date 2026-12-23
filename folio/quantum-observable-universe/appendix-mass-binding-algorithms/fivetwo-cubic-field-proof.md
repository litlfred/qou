The whole [proposition](#prop:fivetwo-cubic-field) follows from three facts in [the trace-field proposition](#prop:fivetwo-trace-field): $f$ is irreducible over $\mathbb{Q}$, the square of the difference product of its roots is $-23$, and neither $-23$ nor $161 = (-7)(-23)$ is a rational square.

**Item 1.** Since $f$ is irreducible of degree $3$, the powers $1, \xi, \xi^2$ are a basis of $K$ over $\mathbb{Q}$. The three embeddings of $K$ in an algebraic closure send $\xi$ to three distinct roots $y_1, y_2, y_3$ of $f$, and the discriminant of the basis is the square of the Vandermonde determinant,

$$
  \mathrm{disc}(1, \xi, \xi^2) \;=\; \bigl((y_1-y_2)(y_1-y_3)(y_2-y_3)\bigr)^2 \;=\; -23 .
$$

Let $\omega_1, \omega_2, \omega_3$ be a basis of the ring of integers $\mathcal{O}_K$ over $\mathbb{Z}$. Because $f$ is monic with integer coefficients, $1, \xi, \xi^2$ lie in $\mathcal{O}_K$, so they are integer combinations of the $\omega_i$; let $P$ be the matrix of coefficients. Changing the basis multiplies the discriminant by $\det(P)^2$, so $-23 = \det(P)^2\, d_K$. The integer $-23$ is squarefree, so $\det P = \pm 1$. Then $d_K = -23$, and $P$ is invertible over $\mathbb{Z}$, so $1, \xi, \xi^2$ span $\mathcal{O}_K$. That is $\mathcal{O}_K = \mathbb{Z}[\xi]$.

**Item 2.** Let $r_1$ and $r_2$ be the numbers of real and complex places, so that $r_1 + 2r_2 = 3$ and $r_1$ is odd. A real embedding of $K$ is determined by the image of $\xi$, which is a real root of $f$. There is only one: if $f(x) = f(y) = 0$ with $x, y$ real, then

$$
  0 \;=\; f(x) - f(y) \;=\; (x-y)\bigl(x^2 + xy + y^2 - 2(x+y) + 3\bigr),
$$

and with $s = x+y$ the second factor is $\tfrac34 s^2 - 2s + 3 + \tfrac14(x-y)^2$. The quadratic $\tfrac34 s^2 - 2s + 3$ has discriminant $4 - 9 < 0$, so the factor is positive and $x = y$. Hence $r_1 = 1$ and $r_2 = 1$. The degree of a subfield of $K$ divides $3$, so no subfield has degree $2$.

**Item 3.** Put $\delta = (y_1-y_2)(y_1-y_3)(y_2-y_3) \in L$, so $\delta^2 = -23$. Since $-23$ is not a rational square, $\mathbb{Q}(\delta)$ has degree $2$. The degree of $L$ is divisible by $2$, and by $3$ because $L$ contains a root of the irreducible cubic $f$. So $[L:\mathbb{Q}]$ is at least $6$. On the other hand $L$ is Galois over $\mathbb{Q}$, and its Galois group acts faithfully on the three roots that generate $L$, so it has at most $3! = 6$ elements. Hence $[L:\mathbb{Q}] = 6$, and the faithful action is the whole symmetric group.

**Item 4.** Let $E \subset L$ have degree $2$ and let $M = E\cdot\mathbb{Q}(\delta)$ be the compositum. Its degree is at most $4$, is a multiple of $[E:\mathbb{Q}] = 2$, and divides $[L:\mathbb{Q}] = 6$. The only possibility is $2$, so $E = M = \mathbb{Q}(\delta)$.

Suppose $x \in L$ and $x^2 = -7$. Since $-7 < 0$ is not a rational square, $\mathbb{Q}(x)$ has degree $2$, so $x \in \mathbb{Q}(\delta)$ and $x = a + b\delta$ with $a, b \in \mathbb{Q}$. Squaring gives $-7 = a^2 - 23b^2 + 2ab\,\delta$. As $\delta$ is irrational, $ab = 0$. If $b = 0$, then $-7 = a^2$, which is impossible. If $a = 0$, then $-7 = -23b^2$, so $161 = (23b)^2$ is a rational square, which it is not. $\square$

The arguments for items 1, 3 and 4 are general. Item 1 holds for every monic irreducible $f \in \mathbb{Z}[X]$ whose power-basis discriminant is squarefree. Items 3 and 4 hold for every irreducible cubic over $\mathbb{Q}$ whose discriminant is not a square.
