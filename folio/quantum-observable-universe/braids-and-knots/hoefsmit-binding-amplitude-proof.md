The Hoefsmit seminormal matrix for $\sigma_2$ on
$V_{(2,1)}$ has a $2 \times 2$ block with entries

$$
  a_\rho = \frac{h}{1 - q^{-2\rho}},
  \qquad
  a_{-\rho} = \frac{h}{1 - q^{2\rho}},
  \qquad
  b = \sqrt{a_\rho \cdot a_{-\rho} + 1},
$$

where $\rho = 2$ is the axial distance and $h = q - q^{-1}$.
The product of the diagonal entries is

$$
  a_\rho \cdot a_{-\rho}
  = \frac{h^2}{(1 - q^{-4})(1 - q^4)}
  = \frac{h^2}{-(h^2)(h^2 + 4)}
  = -\frac{1}{h^2 + 4}
  = -\frac{1}{[2]_q^2}.
$$

Therefore $b^2 = -1/[2]_q^2 + 1 = ([2]_q^2 - 1)/[2]_q^2$.
Since $[2]_q^2 = (q + q^{-1})^2 = h^2 + 4$ and
$[3]_q = q^2 + 1 + q^{-2} = h^2 + 3 = [2]_q^2 - 1$:

$$
  b^2 = \frac{[2]_q^2 - 1}{[2]_q^2} = \frac{[3]_q}{[2]_q^2}.
  \qquad\square
$$

The same two steps can be run without dividing, which shows the identity holds over any integral domain. Carry $a_{\pm\rho}$ through their defining equations $a_{\pm 2}(1 - q^{\mp 4}) = h$ and carry $b$ through the determinant condition $b^2 = a_\rho a_{-\rho} + 1$. Multiplying the two defining equations and using $(1 - q^{-4})(1 - q^4) = -h^2[2]_q^2$ gives $h^2\,(a_\rho a_{-\rho}[2]_q^2 + 1) = 0$; since $q^4 \neq 1$ forces $h \neq 0$, this is $a_\rho a_{-\rho}[2]_q^2 = -1$, the product computed above. Then $b^2[2]_q^2 = [2]_q^2 - 1 = [3]_q$ and $(1 - b^2)[2]_q^2 = 1$ hold in any integral domain, and dividing by $[2]_q^2$, which is nonzero because $(1-b^2)[2]_q^2 = 1$, gives the two quotients of the statement.
