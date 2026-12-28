The idea is to compare two values of one polynomial with integer coefficients. The value at $t = 1$ is known, and it is a power of $2$ up to sign. If the value at a root of unity of order $\ell^k$ were zero, the value at $1$ would be divisible by $\ell$.

*The value at $1$.* At $\sqrt t = 1$ the skein relation says that reversing a crossing changes nothing, so a link behaves like an unlink with the same number $c$ of components. Each component after the first contributes a factor $-(\sqrt t + 1/\sqrt t) = -2$. Hence $V_L(1) = (-2)^{c-1}$, Theorem 15 of Jones \cite{jones1985}.

*Divisibility.* Multiply $V_L$ by a power of $\sqrt t$ to obtain a polynomial $f(x)$ with integer coefficients in $x = \sqrt t$. Suppose that $f$ is zero at a primitive root of unity $\zeta$ of order $\ell^j$, $j \ge 1$. The cyclotomic polynomial $\Phi_{\ell^j}$ is the minimal polynomial of $\zeta$ and is monic, so $f = \Phi_{\ell^j}\, g$ with integer coefficients in $g$. At $x = 1$,

$$
  \Phi_{\ell^j}(1) \;=\; \Bigl[\,1 + x^{\ell^{j-1}} + \dots + x^{(\ell-1)\ell^{j-1}}\Bigr]_{x=1} \;=\; \ell ,
$$

because the sum has $\ell$ terms. So $\ell$ divides $f(1) = V_L(1) = \pm 2^{c-1}$.

*Links.* Let $\ell$ be odd and let $s^2 = t$ have order $r = \ell^k$. Then $s^r = \pm 1$. If $s^r = 1$, then $s$ itself has order $r$, and $V_L = 0$ at $s$ would make $\ell$ divide a power of $2$, which is impossible. If $s^r = -1$, then $(-s)^r = 1$ because $r$ is odd. Replacing $\sqrt t$ by $-\sqrt t$ multiplies $V_L$ by $(-1)^{c-1}$, so the value at $s$ is zero exactly when the value at $-s$ is, and the first case applies to $-s$.

*Knots.* For $c = 1$ the value at $1$ is $1$, which no prime divides. For $\ell = 2$ the square root $s$ of a root of unity of order $2^k$ has order $2^{k+1}$, again a power of $2$, so the divisibility step applies and gives a contradiction.

*The two examples.* The skein relation at one crossing of the Hopf link relates it to the unlink with two components and to the unknot, and gives $-\sqrt t\,(1 + t^2)$. For $t = i$ this is zero. The figure-eight knot is the closure of the braid $\sigma_1\sigma_2^{-1}\sigma_1\sigma_2^{-1}$. The trace of its reduced Burau matrix gives $t^2 V = t^4 - t^3 + t^2 - t + 1 = \Phi_{10}(t)$, which is zero at the primitive tenth roots of unity. $\square$

For knots the statement is part of Theorem 4 of Mroczkowski \cite{mroczkowski2021}. That theorem uses the known values at $1$, $e^{2\pi i/3}$ and $i$, and also excludes the orders $3\ell^k$ and $4\ell^k$. Mroczkowski shows as well that infinitely many roots of unity of even order are zeros of Jones polynomials of knots.
