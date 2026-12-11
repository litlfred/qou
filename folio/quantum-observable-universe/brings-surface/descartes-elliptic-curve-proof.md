**Proof.** The colour cubic of [color elliptic](#prop:color-elliptic) at spacetime ratio $z$ is $F(X,z)=X^3 + (z + 1)X^2 + (z^2 + z + 1)X + (z^3 + z^2 + z + 1)$. Any monic cubic $X^3+aX^2+bX+c$ loses its quadratic term under $X = x - a/3$ and becomes $x^3+(b-a^2/3)x+(c-ab/3+2a^3/27)$. Here $a=z+1$, $b=z^2+z+1$, $c=z^3+z^2+z+1$, which gives

$$
  p(z) = \tfrac{2}{3}z^2 + \tfrac{1}{3}z + \tfrac{2}{3},\qquad
  r(z) = \tfrac{20}{27}z^3 + \tfrac{5}{9}z^2 + \tfrac{5}{9}z + \tfrac{20}{27}.
$$

The shift is an isomorphism of affine curves, so $y^2=F(X,z)$ and $y^2=x^3+p(z)x+r(z)$ are the same curve, and it is smooth (hence elliptic) exactly when $4p^3+27r^2\ne0$. Now put $z = s - s^{-1}$ with $s=\sqrt q>0$. Multiplying $p$ by $3s^2$ and $r$ by $27s^3$ clears the denominators and leaves polynomials in $s$: $3s^2p = 2s^4+s^3-2s^2-s+2$ and $27s^3r = 5(s^2+s-1)(4s^4-s^3-4s^2+s+4)$, the second factorisation checked by expanding the product. Writing $s^2=q$, $s^3=q^{3/2}$ and $s^{-1}=q^{-1/2}$ turns these into the stated expressions for $p(q)$ and $r(q)$. The factor $s^2+s-1$ vanishes at $s=1/\varphi$, where $r=0$. $\square$
