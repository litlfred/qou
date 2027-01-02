For an element $x$ of the [Habiro ring](#meqou-geometry-and-mass:def:habiro-ring) $\widehat{\mathbb{Z}[q]} = \varprojlim_n \mathbb{Z}[q]/((q;q)_n)$ and a root of unity $\zeta$ of order $\ell$, the **Habiro evaluation** $\mathrm{ev}_\zeta(x) \in \mathbb{Z}[\zeta]$ is the image of $x$ under the projection $\widehat{\mathbb{Z}[q]} \to \mathbb{Z}[q]/(\Phi^{\mathrm{cyc}}_\ell(q)) \cong \mathbb{Z}[\zeta]$, with $\Phi^{\mathrm{cyc}}_\ell$ the $\ell$-th cyclotomic polynomial. It is defined only for $x$ in the Habiro ring. This block shows that the quantum dilogarithm times the graded trace is not such an element, whatever argument the dilogarithm is given.

*Let $u \in \widehat{\mathbb{Z}[q]}$, and let $w_0, w_1, \dots$ be units of $\widehat{\mathbb{Z}[q]}$, for the quantum dilogarithm powers of $q$.*

1. *The only idempotents of $\widehat{\mathbb{Z}[q]}$ are $0$ and $1$.*
2. *If the partial products of $\prod_n (1 - u\,w_n)$ converge in $\widehat{\mathbb{Z}[q]}$, the limit $L$ is $0$, or $u = 0$ and $L = 1$. The same holds when the partial products have inverses in the ring and these inverses converge.*
3. *At $z = q^3/(q^2+1)$ the Markov weight $y$ of the block $(2,1)$ on three strands satisfies $(q^2+1)^2\,y = q^2$.*
4. *If $L \ne 0$ then $L \cdot 2y$, formed in a commutative ring containing $\widehat{\mathbb{Z}[q]}$ and $y$, does not lie in $\widehat{\mathbb{Z}[q]}$.*

The number $2y$ is the value at the identity of the part of the trace carried by the block $(2,1)$. For the [graded Markov trace on the energy blocks](#meqou-foundations:prop:block-energy-graded-markov-trace) the same follows without knowing the levels. The graded pieces of $\mathrm{tr}_M(\sigma_1) = z$ add up to $z$, and $z$ is not in the Habiro ring: $(q^2+1)\,z = q^3$ reads $0 = -i$ at $q = i$. So if $\Phi_q(u)$ converges to a non-zero element, it is $1$, and $\Phi_q(u) \cdot \mathrm{tr}_{M,\ell}(\sigma_1)$ lies outside the ring for some level $\ell$. The residue $\mathrm{Res}_{q \to \zeta_\ell}[\Phi_q \cdot \mathrm{tr}_{M,\ell}(T_w)]$, read as a Habiro evaluation, is therefore not defined for all $w$.

*Proof.* (1) Let $e^2 = e$ and let $f \in \mathbb{Z}[q]$ represent $e$ modulo $(q;q)_n$, $n \ge 4$. For $j \le n$ the polynomial $\Phi^{\mathrm{cyc}}_j$ divides $f(1-f)$, so it divides one of the two factors. For a prime $p$, $\Phi^{\mathrm{cyc}}_{mp}$ is a power of $\Phi^{\mathrm{cyc}}_m$ modulo $p$, so the two are not comaximal in $\mathbb{Z}[q]$ and must divide the same factor. All $j \le n$ are linked to $4$ in this way, so if $e(i) = 0$ then every $\Phi^{\mathrm{cyc}}_j$ divides $f$, a power of $f$ is $0$ modulo $(q;q)_n$, and $e = 0$. The value $e(i)$ is an idempotent of $\mathbb{Z}[i]$, so it is $0$ or $1$; in the second case apply this to $1 - e$.

(2) Two successive partial products agree modulo $(q;q)_k$ from some index on, so $u\,w_N L = 0$ there, and $uL = 0$ because $w_N$ is a unit. Then $L \prod_{n<N} (1 - u\,w_n) = L$ for every $N$, so $L^2 = L$, and (1) applies. If $L = 1$ then $u = uL = 0$. The reciprocal case is the same.

(3) With $t = q + q^{-1}$ the weight is $y = [2]_q/t^3$, $[2]_q = t$ and $q\,t = q^2 + 1$.

(4) By (2), $L = 1$. An element $h$ with $h = 2y$ satisfies $(q^2+1)^2 h = 2q^2$. At $q = i$ the left side is $0$ and the right side is $-2$. $\square$

As a $q$-series, for a fixed argument $z \ne 0$ with $|z| < 1$, the quantum dilogarithm has the unit circle as a natural boundary, so there is no residue at $\zeta_\ell$ in the sense of complex analysis either.
