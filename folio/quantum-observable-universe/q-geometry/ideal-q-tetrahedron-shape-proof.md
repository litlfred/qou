The idea is that three angles of a triangle are determined by the ratio of their cotangents, because the cotangents of the angles of a triangle always satisfy one more equation. The common factor is then forced, and it is $1/s$.

**The shape.** The imaginary part of $z = (1 + is)/(1 + q)$ is $s/(1+q) > 0$, and $z + \bar z = 2/(1 + q)$. For the norm, $z \bar z = (1 + s^2)/(1 + q)^2$, and
$$
  1 + s^2 = q + 2 + q^{-1} = \frac{(1 + q)^2}{q} ,
$$
so $z \bar z = q^{-1}$. This is the only place where the value of $s$ is needed for item 1.

**The angles.** A complex number $r(1 + it)$ with $r > 0$ has the argument $\arctan t$, so it suffices to write each edge parameter in this form. For the first, $z = \frac{1}{1 + q}(1 + is)$, with $t = s$. For the second, $1 - z = (q - is)/(1 + q)$. Its inverse is a positive multiple of the conjugate $q + is$, that is, of $1 + i s/q$, so $t = s/q$. For the third,
$$
  (1 + i q s)(1 + i s) = 1 - q s^2 + i s (1 + q) = (1 + q)(i s - q),
$$
because $q s^2 = q^2 + q + 1$. Dividing by $1 + is$ gives $\frac{z - 1}{z} = \frac{i s - q}{1 + i s} = \frac{1 + i q s}{1 + q}$, so $t = q s$.

**The sum.** The tangents $s$ and $qs$ have a product $q s^2 = q^2 + q + 1 > 1$. So $\alpha + \gamma$ exceeds $\pi/2$, and the addition formula gives
$$
  \tan(\alpha + \gamma) = \frac{s + q s}{1 - q s^2} = -\frac{(1 + q)\, s}{q (q + 1)} = -\frac{s}{q} = -\tan \beta .
$$
Both $\alpha + \gamma$ and $\pi - \beta$ lie between $\pi/2$ and $\pi$, so they are equal. The three products $\cot\alpha\cot\beta + \cot\beta\cot\gamma + \cot\gamma\cot\alpha = (q + 1 + q^{-1})/s^2$ add up to $1$, which is the extra equation for the cotangents of a triangle.

**The mirror image.** The number $s$ does not change when $q$ is replaced by $q^{-1}$. So
$$
  z_{q^{-1}} = \frac{1 + i s}{1 + q^{-1}} = q\, \frac{1 + i s}{1 + q} = q\, z_q ,
$$
and $q z_q \bar z_q = 1$ by item 1. In the list of tangents $s, s/q, qs$ the replacement leaves the first alone and exchanges the other two. ∎
