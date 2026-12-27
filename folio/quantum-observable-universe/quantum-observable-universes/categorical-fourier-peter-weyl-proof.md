The matrix coefficients $D^n_{ij}$ are a basis of $A$, and the coproduct multiplies them like matrices. The first fact gives the bijection and the second gives the product.

**The basis.** That the coefficients $D^n_{ij}$, over all $n$ and $0 \le i, j \le n$, are a basis of $A$ is the completeness part of the [quantum Peter–Weyl theorem](#prop:quantum-peter-weyl). Over a ring in which every $q^k - 1$ is a unit it holds for the following reason. The Haar functional exists, and it makes the coefficients orthogonal with squared lengths that are units, so they are linearly independent. The coefficients with $n < N$ span the same module as the ordered monomials of degree less than $N$ in the generators, so together they span $A$.

**The bijection.** A linear functional is determined by its values on a basis, and these values can be prescribed freely. The values on the $D^n_{ij}$ are the entries of the matrices $\hat\varphi(n)$. No finiteness is needed, because a functional may be non-zero on infinitely many basis vectors.

**The product.** By the rule for the coproduct,
$$
  (\varphi \ast \psi)(D^n_{ij}) = \sum_k \varphi(D^n_{ik})\,\psi(D^n_{kj}),
$$
which is the entry $(i,j)$ of $\hat\varphi(n)\,\hat\psi(n)$. The counit has $\varepsilon(D^n_{ij}) = \delta_{ij}$, so its components are identity matrices. $\square$
