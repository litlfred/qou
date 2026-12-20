Let $V$ be two-dimensional over a commutative ring, with $q\,q^{-1} = 1$, and identify $V \otimes V^{*}$ with the $2 \times 2$ matrices, each written by its four entries. The cup is the unit $1$, and the cap is the quantum trace
$$
  \tau(x) = \operatorname{tr}(K x), \qquad K = \operatorname{diag}(q, q^{-1}),
$$
the quantum trace with pivotal element $K$. Put $\nu(y) = K^{-1} y K$.

1. **Twisted Frobenius form.** $\tau(x y) = \tau(\nu(y)\, x)$ for all $x, y$. So $\nu$ is the Nakayama automorphism of the Frobenius algebra $(V \otimes V^{*}, 1, \tau)$.
2. **Weights.** $\nu$ multiplies the entry of charge $+1$ (row $1$, column $2$) by $q^{-2}$, the entry of charge $-1$ by $q^{2}$, and fixes the diagonal.
3. **Fixed part.** If the ring is a domain and $q^4 \neq 1$, then $\nu(y) = y$ exactly when $y$ is diagonal, that is, of charge $0$.
4. **Unit and counit are fixed.** $\nu(1) = 1$ and $\tau \circ \nu = \tau$.
5. **The charge-zero part.** $\tau(1) = [2] = q + q^{-1}$, while the neutral direction $\operatorname{diag}(q^{-1}, -q)$ has $\tau = 0$.

The weights in item 2 are the quantum dimensions $q^{\pm 2}, 1$ of the charged and neutral pieces in [the adjoint channel](#prop:higgs-singlet-adjoint-channels).
