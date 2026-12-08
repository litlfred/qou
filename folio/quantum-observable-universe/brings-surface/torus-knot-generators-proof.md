The idea is that the genus bound is a bound on a product, and a product of two positive integers can only stay small if both factors do. So the bound confines $(m, n)$ to a finite box, and at $g = 4$ that box is small enough to list.

**Step 1: the genus formula is exact.** The Seifert genus of $T_{m,n}$ is $(m-1)(n-1)/2$, and for coprime $m, n$ this involves no rounding. Coprime integers cannot both be even, so one of $m-1$ and $n-1$ is even and $(m-1)(n-1)$ is even. Hence $2\,g(T_{m,n}) = (m-1)(n-1)$, and the embedding condition $g(T_{m,n}) \le g$ in the statement is the same as $(m-1)(n-1) \le 2g$.

**Step 2: the product bound boxes both parameters.** Since $m \ge 2$, the factor $m - 1$ is at least $1$, so $n - 1 \le (m-1)(n-1) \le 2g$. With $m < n$ this gives $2 \le m < n \le 2g + 1$. Every admissible pair therefore lies in the square $[2, 2g+1]^2$, which is finite, and so the set of admissible pairs is finite for every genus $g$, not only for $g = 4$.

**Step 3: the list at genus four.** For $g = 4$ the square is $[2, 9]^2$. Checking its pairs with $m < n$, $\gcd(m, n) = 1$ and $(m-1)(n-1) \le 8$ leaves exactly
$$
(2,3),\ (2,5),\ (2,7),\ (2,9),\ (3,4),\ (3,5).
$$
With $m = 2$ the bound reads $n \le 9$ and coprimality keeps the odd $n$. With $m = 3$ it reads $n \le 5$. With $m \ge 4$ the smallest admissible product is already $3 \cdot 4 > 8$. The unknot $T_{1,0}$ is not of the form $2 \le m < n$, so adjoining it gives a seventh generator and $|\mathcal{G}| = 7$.

The bounds in Steps 1 and 2 are checked in Lean as `torus_knot_bounds_of_seifertGenus_le`, and finiteness for every $g$ as `torus_knot_generators_finite`. The enumeration in Step 3 is a finite check over the box (`brings_torus_knot_generators_eq`, by `decide`). The bundled statement is `torus_knot_generators`. The "only if" direction of the embedding condition is the criterion the statement imposes. The proof shows which pairs it admits and does not derive the criterion from the geometry of $M_0$.
