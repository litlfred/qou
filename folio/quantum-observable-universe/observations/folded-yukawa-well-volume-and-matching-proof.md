Folding with the Yukawa kernel inverts the operator $1 - a^2\nabla^2$. For a spherical profile this says that $g(u) = 2uf(u)$ solves $g'' - g = -2u$ inside the ball and $g'' - g = 0$ outside, with $g(0) = 0$ and $g$ bounded.

*Item 1.* The two expressions solve these equations. Their constants are fixed by matching at $u = x$. Write $E = e^x$. The inner value is $2x - (1 + x)(1 - E^{-2}) = (x - 1) + (x + 1)E^{-2}$, which is the outer value. The inner derivative is $2 - (1 + x)(1 + E^{-2}) = (1 - x) - (1 + x)E^{-2}$, which is the outer derivative. The source $-2u$ is present inside and absent outside, so $L(g)$ jumps by $2x$.

*Item 2.* Let $k = (x - 1)e^x + (x + 1)e^{-x}$. This is also $\int_0^x u(e^u - e^{-u})\,du$. So the inner integral is $3\int_0^x u\,g\,du = 2x^3 - 3(1 + x)e^{-x}k$. The outer one is $3k\int_x^\infty ue^{-u}\,du = 3k(x + 1)e^{-x}$. The two terms with $k$ cancel. What the folding removes from the inside is found in the tail, as it must be for a kernel of total weight one.

*Item 3.* Expanding $e^u - e^{-u}$ for small $u$ gives $f(0) = 1 - (1 + x)e^{-x}$. For $x > 0$ we have $e^x > 1 + x$, so $0 < (1 + x)e^{-x} < 1$.

*Item 4.* The second moment of a convolution of two centred spherical densities of total weight one is the sum of their second moments. The ball has $\frac35\rho^2$. The Yukawa kernel $e^{-r/a}/(4\pi a^2r)$ has $a^{-2}\int_0^\infty r^3e^{-r/a}\,dr = 6a^2$. Halving $a$ divides the second term by four.

*The smoothing.* The averages with weight $\pi^{-1/2}e^{-u^2}$ of $u^2, u^4, \dots, u^{10}$ are $\frac12, \frac34, \frac{15}{8}, \frac{105}{16}, \frac{945}{32}$. Inserting them in $\frac{15}{8}\langle u^{2k}\rangle - \frac52\langle u^{2k+2}\rangle + \frac12\langle u^{2k+4}\rangle$ gives $1, 0, 0, \frac{15}{8}$ for $k = 0, 1, 2, 3$, and odd powers average to zero. For a polynomial $p$ of degree at most five, the average of $p(e + u)$ over $u$ then keeps only the constant term $p(e)$.
