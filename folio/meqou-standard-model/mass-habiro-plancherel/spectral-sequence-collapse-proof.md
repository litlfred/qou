The idea is that a separable algebra carries one element that contracts
its Hochschild complex in every positive degree. What is left is degree
$0$, where the complex computes the centre.

**The contraction.** Separability of $A$ over $R$ means that there are
$a_i, b_i \in A$, finitely many, with

$$
  \sum_i a_i b_i = 1, \qquad
  \sum_i x a_i \otimes b_i = \sum_i a_i \otimes b_i x
  \quad \text{in } A \otimes_R A, \text{ for all } x \in A .
$$

For $M_m(R)$ one may take the pairs $E_{j1}, E_{1j}$ with
$1 \le j \le m$, and for a product of matrix algebras the union of these
families over the factors. For a cochain $f$ of degree $k + 1$ put

$$
  (sf)(x_1, \dots, x_k) \;=\; \sum_i a_i\, f(b_i, x_1, \dots, x_k) .
$$

Then $ds + sd = \mathrm{id}$ in every degree $\geq 1$. To see this, write
out $(sdf)(x_1, \dots, x_k)$ for $f$ of degree $k \geq 1$. The first term of
$df$ contributes $\sum_i a_i b_i f(x_1, \dots, x_k) = f(x_1, \dots, x_k)$ by
the first identity. The second term of $df$ multiplies the first two
arguments and contributes $-\sum_i a_i f(b_i x_1, x_2, \dots, x_k)$, which by the second
identity is $-\sum_i x_1 a_i f(b_i, x_2, \dots, x_k) = -x_1 (sf)(x_2, \dots, x_k)$.
This cancels the first term of $(dsf)(x_1, \dots, x_k)$. In the remaining
terms $b_i$ stays in the first place and is not multiplied, so they are
the remaining terms of $dsf$, with the opposite sign because the arguments
$x_j$ sit one place further to the right.

So if $df = 0$ and $f$ has degree $k \geq 1$, then $f = d(sf)$, and
$\mathrm{HH}^k(A, A) = 0$. This is the vanishing of Hochschild cohomology
in positive degree for separable algebras \cite[§9.2]{weibel1994}.

**Degree zero.** A $0$-cochain is an element $a \in A$ and
$(da)(x) = xa - ax$. Hence $\mathrm{HH}^0(A, A) = Z(A)$.

**The limit page.** By [the length spectral sequence](#meqou-geometry-and-mass:prop:gb-spectral-sequence),
part (3), the filtration is finite in each cochain degree, and for large $r$ the page in
filtration degree $p$ and cochain degree $k$ is
$F^p \mathrm{HH}^k / F^{p+1} \mathrm{HH}^k$, where $F^p \mathrm{HH}^k$
consists of the classes that have a representative in $F^p C^k$. For
$k \geq 1$ this is zero. For $k = 0$ there are no coboundaries, so
$F^p \mathrm{HH}^0 = Z(A) \cap F^p C^0$, and the page is
$(Z(A) \cap F^p C^0) / (Z(A) \cap F^{p+1} C^0) = \mathrm{gr}^p Z(A)$.
The total degree of this term is $0$, so its bidegree is $(p, -p)$.

Nothing here forces the differentials $d_r$ to vanish: the contraction $s$
does not preserve the length filtration, so it says nothing about the
early pages. $\square$
