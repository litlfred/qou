Two equations for two unknowns reduce to one quadratic equation with coefficients in $q$. Its discriminant decides whether the tetrahedra are real solids or flat.

**One quadratic.** Divide the edge equation by the second equation. This gives $z_1 (1 - z_0) = q^{-1}$. The difference of the two equations is
$$
  z_0 (1 - z_1) - z_1 (1 - z_0) = z_0 - z_1 = q - q^{-1} .
$$
Put $z_0 = z_1 + q - q^{-1}$ into $z_1(1 - z_0) = q^{-1}$:
$$
  z_1^2 - (1 - q + q^{-1})\, z_1 + q^{-1} = 0 .
$$
Conversely, a root of this quadratic with $z_0 = z_1 + q - q^{-1}$ solves both equations.

**The discriminant.** Let $t = 1 - q + q^{-1}$. Then
$$
  q^2 \bigl(t^2 - 4 q^{-1}\bigr) = (q^2 - 3q + 1)(q^2 + q + 1) ,
$$
and the second factor is positive. So the sign is that of $q^2 - 3q + 1$.

**The pair.** If $q^2 - 3q + 1 < 0$, the two roots are complex conjugates, and exactly one has a positive imaginary part. This is $z_1$. Since $z_0 - z_1$ is real, $z_0$ has the same imaginary part. The product of the roots is $|z_1|^2 = q^{-1}$. For $z_0$,
$$
  |z_0|^2 = |z_1|^2 + (q - q^{-1})\, t + (q - q^{-1})^2 = q^{-1} + (q - q^{-1})(t + q - q^{-1}) = q^{-1} + (q - q^{-1}) = q .
$$

**The angles.** For a shape $z$ with $\operatorname{Im} z > 0$ let $\theta_1, \theta_2, \theta_3$ be the arguments of $z$, $1/(1 - z)$, $1 - 1/z$. They are positive and add up to $\pi$. Around the first edge the sum is $S_1 = 2\theta_1 + \theta_3 + 2\theta_1' + \theta_3'$, with the prime for the second tetrahedron, and around the other edge it is $S_2 = 2\theta_2 + \theta_3 + 2\theta_2' + \theta_3'$. The product of the parameters around the first edge is
$$
  z_0^2 \Bigl(1 - \frac 1{z_0}\Bigr) z_1^2 \Bigl(1 - \frac 1{z_1}\Bigr) = z_0 (z_0 - 1)\, z_1 (z_1 - 1) = 1 ,
$$
so $S_1$ is a multiple of $2\pi$. Both sums are positive, and $S_1 + S_2 = 2\pi + 2\pi = 4\pi$, because every angle of the two tetrahedra is counted twice. So $0 < S_1 < 4\pi$. The only multiple of $2\pi$ in this range is $2\pi$, and then $S_2 = 2\pi$ as well.

**The two special values.** For $q = 1$ the quadratic is $z_1^2 - z_1 + 1 = 0$ and $z_0 = z_1$. If $q^2 - 3q + 1 = 0$, the discriminant is $0$, so $z_1 = t/2$ is real, and so is $z_0$. ∎
