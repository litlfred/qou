*Let $f(x) = x^2 - 7x + 8$, of discriminant $17$, and let $N$ be an odd integer prime to $2 \cdot 17$.*

1. *(Frobenius pseudoprimes.) For $N = 5461 = 43 \cdot 127$ and $N = 8321 = 53 \cdot 157$, the Jacobi symbol $(17/N)$ equals $+1$, and*
   $$
   x^{N-1} = 1 \quad \text{in } (\mathbb{Z}/N)[x]/(f), \qquad 2^{N-1} \equiv 1 \pmod N .
   $$
   *So both composites pass the Frobenius test for $f$ and the base-$2$ Fermat test. By the Cayley–Hamilton theorem the same holds for every integer $2 \times 2$ matrix $M$ with characteristic polynomial $f$: $M^{N-1} \equiv I \pmod N$.*

2. *(Equal length does not give equal closure.) The Stern–Brocot words of $37/10 = [3; 1, 2, 3]$ and $41/24 = [1; 1, 2, 2, 3]$, read as the braids $\sigma_1^{a_1}\sigma_2^{-a_2}\sigma_1^{a_3}\cdots$ in $B_3$, both have length $9$, but their images in $\mathrm{SL}_2(\mathbb{Z})$ have traces $40$ and $36$. The two braids are therefore not conjugate in $B_3$.*

**Proof.** Every assertion in (1) and (2), apart from the Cayley–Hamilton step, is a finite computation with integers, and each is checked by the Lean kernel (`QOU.Arithmetic.BraidPrimeTests`). For (1): $17$ is a square modulo $43$, $127$, $53$ and $157$ (with square roots $19$, $12$, $21$, $71$), so $(17/N) = +1$; the powers $x^{N-1}$ and $2^{N-1}$ are computed by repeated multiplication modulo $N$, using $x^2 = 7x - 8$. If $x^{N-1} - 1$ lies in the ideal $(N, f)$ and $f(M) = 0$, then $M^{N-1} - I \equiv 0 \pmod N$. For (2): the matrices are $\begin{pmatrix} 37 & 11 \\ 10 & 3 \end{pmatrix}$ and $\begin{pmatrix} 12 & 41 \\ 7 & 24 \end{pmatrix}$, and the trace is a conjugacy invariant. $\square$

**Interpretation.** For a prime $p$ with $(17/p) = +1$, the polynomial $f$ splits modulo $p$ with nonzero roots, so $x^{p-1} = 1$ in $\mathbb{F}_p[x]/(f)$. A test that raises a $2 \times 2$ braid matrix (for example a block of a Hecke representation evaluated at an integer) to the power $N \mp 1$ modulo $N$ is therefore the Frobenius probable-prime test for its characteristic polynomial, a member of the Lucas-type family of Baillie and Wagstaff. Part (1) shows that it admits composite passes below $10^5$; it adds no new primality criterion. A second reading, that the hyperbolic volume of the two-bridge links $b(N, q)$ detects primes, fails for a classical reason: $b(N, q)$ is a torus link, of volume zero, exactly when $q \equiv \pm 1 \pmod N$, so a shell of links at $N$ carries volume if and only if $\varphi(N) > 2$, a condition on the totient and not on primality.
