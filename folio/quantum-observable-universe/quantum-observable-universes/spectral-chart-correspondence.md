Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$), let $\mathcal{A}$ be an $R$-algebra and let $x, y \in \mathcal{A}$ be units satisfying the quantum-plane relation

$$
  x\,y = q\, y\,x .
$$

Then the chart coordinates $z = x\,y^{-1}$ and $w = x^{-1}y$ of the two affine charts of the quantum projective line satisfy

$$
  z\,w = q^{-1} .
$$

In particular, when $x$ and $y$ commute ($q = 1$), the transition is the classical inversion $z\,w = 1$.

**Remark.** The following is not part of the proved statement. The relation $xy = q\,yx$ is the one the braiding dictates. By the [braiding eigenvalue extraction](#prop:braiding-eigenvalue-extraction), $c_{V,V}$ acts on $S^2 V$ by $\lambda_+ = q$ and on $\Lambda^2 V$ by $\lambda_- = -q^{-1}$; in a weight basis $x, y$ of $V$ the antisymmetric line is spanned by $x \otimes y - q\, y \otimes x$, and dividing the tensor algebra by it gives the quantum plane \cite{kassel1995}. Through the Hecke constraint $\lambda_+\lambda_- = -1$ the transition constant is $q^{-1} = \lambda_+^{-1} = -\lambda_-$, so the scalar that fixes the antisymmetric eigenvalue also fixes the gluing of $\mathbb{P}_q(V)$ \cite{woronowicz1988}. The value depends on two conventions: the order of the weight basis, which decides whether the relation reads $xy = q\,yx$ or $xy = q^{-1}yx$, and the side on which each chart inverts its coordinate; the opposite choices give $zw = q$.
