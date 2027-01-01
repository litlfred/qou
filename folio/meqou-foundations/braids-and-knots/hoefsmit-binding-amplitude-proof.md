The off-diagonal entry is not a free parameter: the Hecke relation fixes it.
On $V_{(2,1)}$ the generator $\sigma_2$ acts in the seminormal basis by a symmetric $2 \times 2$ block

$$
  T = \begin{pmatrix} a_\rho & b \\ b & a_{-\rho} \end{pmatrix},
  \qquad
  a_\rho = \frac{h}{1 - q^{-2\rho}},
  \qquad
  a_{-\rho} = \frac{h}{1 - q^{2\rho}},
$$

where $\rho = 2$ is the axial distance and $h = q - q^{-1}$.
The diagonal entries are defined as soon as $q^4 \neq 1$.
Every generator of $H_3(q)$ satisfies $(T - q)(T + q^{-1}) = 0$, that is $T^2 = hT + 1$.
A $2 \times 2$ matrix satisfies this quadratic exactly when its trace is $h$ and its determinant is $-1$, the sum and product of the two eigenvalues $q$ and $-q^{-1}$.
So the argument has two steps: check that the trace condition holds by itself, then read $b^2$ off the determinant condition.

*The trace.* Putting both diagonal entries over the common denominator $(1 - q^{-4})(1 - q^4) = 2 - q^4 - q^{-4}$ gives

$$
  a_\rho + a_{-\rho} = h \cdot \frac{(1 - q^4) + (1 - q^{-4})}{2 - q^4 - q^{-4}} = h,
$$

so the diagonal is compatible with the Hecke relation for every off-diagonal entry, and only the determinant constrains $b$.

*The product of the diagonal entries.* The same denominator factors as $2 - q^4 - q^{-4} = -(q^2 - q^{-2})^2 = -h^2 [2]_q^2$, so

$$
  a_\rho \, a_{-\rho} = \frac{h^2}{-h^2 [2]_q^2} = -\frac{1}{[2]_q^2}.
$$

*The determinant.* The condition $\det T = a_\rho a_{-\rho} - b^2 = -1$ now reads

$$
  b^2 = 1 + a_\rho a_{-\rho} = 1 - \frac{1}{[2]_q^2} = \frac{[2]_q^2 - 1}{[2]_q^2}.
$$

Finally $[2]_q^2 = q^2 + 2 + q^{-2}$ and $[3]_q = q^2 + 1 + q^{-2}$ differ by one, so $[2]_q^2 - 1 = [3]_q$ and

$$
  b^2 = \frac{[3]_q}{[2]_q^2},
  \qquad
  1 - b^2 = \frac{1}{[2]_q^2}.
$$

The argument runs in both directions: if $b^2 = [3]_q/[2]_q^2$, the determinant is $-1$ and the block satisfies the Hecke relation.
So this value of $b^2$ is the only one compatible with the Hecke relation, and the Hoefsmit normalisation, which takes the two off-diagonal entries equal, makes $b$ a square root of it.
Nothing in the computation uses a particular value of $q$ beyond $q^4 \neq 1$. $\square$
