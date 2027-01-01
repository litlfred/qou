*Setting.* Let $A$ be a commutative ring with an involution $f \mapsto \bar f$ and two commuting derivations $\partial$, $\bar\partial$ with $\overline{\partial f} = \bar\partial \bar f$. The case to have in mind is the ring of smooth complex functions on a chart $z$ of a surface, with $\partial = \partial_z$ and $\bar\partial = \partial_{\bar z}$. For a unit $u$ write $\partial \log u = u^{-1}\partial u$, and the same for $\bar\partial$.

A metric $\rho\,|dz|^2$ is a unit $\rho = \bar\rho$. A holomorphic line bundle $E$ with a Hermitian metric is given in a holomorphic frame by a unit $h = \bar h$, the squared length of the frame; its sections are elements $s \in A$, and those of $E \otimes \bar K$ are elements $t \in A$ in the frame $d\bar z$, with $|d\bar z|^2 = 2\rho^{-1}$. Put

$$
  \kappa = -2\rho^{-1}\,\bar\partial\,\partial \log\rho, \qquad
  \Theta_E = -2\rho^{-1}\,\bar\partial\,\partial \log h, \qquad
  \bar\partial^* t = -2\rho^{-1}\bigl(\partial t + (\partial\log h)\,t\bigr) .
$$

Here $\kappa$ is the Gaussian curvature, and $\Theta_E$ is the curvature of $E$ against the area form, with integral $2\pi \deg E$ on a closed surface. For a connection $\nabla' s = \partial s + a s$, $\nabla'' s = \bar\partial s + b s$ let $\nabla^*\nabla = -2\rho^{-1}(\nabla'\nabla'' + \nabla''\nabla')$. On $E$ take $(a, b) = (\partial\log h,\, 0)$, and on $E \otimes \bar K$ take $(a, b) = (\partial \log h,\, -\bar\partial\log\rho)$. These are the Chern connection of $E$ and its product with the Levi-Civita connection.

*Statement.*

1. *(The curvature term.)* On $E \oplus (E \otimes \bar K)$,
$$
  2\,(\bar\partial + \bar\partial^*)^2 = \nabla^*\nabla +
  \begin{cases} -\,\Theta_E & \text{on } E, \\ \kappa + \Theta_E & \text{on } E \otimes \bar K . \end{cases}
$$
2. *(Powers of $K$.)* $\Theta_{E \otimes E'} = \Theta_E + \Theta_{E'}$ and $\Theta_{K^n} = -n\kappa$. So for $E = K^n \otimes L$, $n \in \mathbb{Z}$, the two terms are $n\kappa - \Theta_L$ and $(1-n)\kappa + \Theta_L$.
3. *(Spin$^c$ form.)* Let $\Theta_{\det} = 2\Theta_E + \kappa$ be the curvature of the determinant line $E^2 \otimes K^{-1}$. Twice the two terms are $\kappa - \Theta_{\det}$ and $\kappa + \Theta_{\det}$. If $E^2 = K$, that is $h^2 = \rho^{-1}$, then twice each of the two terms is $\kappa$.
4. *(Adjoints.)* $\bar\partial^*$ is the formal adjoint of $\bar\partial$, and $\nabla^*\nabla$ is $\nabla$ followed by its formal adjoint. With the squared lengths above and the area form $\rho$, $\langle \bar\partial s, t\rangle - \langle s, \bar\partial^* t\rangle$ is the derivative $\bar\partial(2 h s\bar t)$, and $\langle \nabla^*\nabla s, s'\rangle - \langle\nabla s, \nabla s'\rangle$ is the sum of a $\partial$- and a $\bar\partial$-derivative.
5. *(Hyperbolic metric.)* If $\rho = y^{-2}$ with $\bar\partial\partial y = 0$, then $\kappa = -4\,\partial y\,\bar\partial y$. On the upper half-plane, where $\partial y = -\tfrac{i}{2}$ and $\bar\partial y = \tfrac{i}{2}$, this is $-1$.

With the scalar curvature $R = 2\kappa$, item 3 is the Lichnerowicz formula of the spin$^c$ Dirac operator in dimension two \cite{lawson-michelsohn1989}: the two terms are $\tfrac14 R \mp \tfrac12\Theta_{\det}$. Item 1 is the Bochner–Kodaira–Nakano identity in complex dimension one \cite{huybrechts2005-complex-geometry}. For $E$ trivial the terms are $0$ on functions and $\kappa$ on $(0,1)$-forms. For a theta characteristic both are $\tfrac12\kappa$, which is $-\tfrac12$ on a hyperbolic surface. On functions with values in $L$ the term vanishes exactly when the Hermitian connection of $L$ is flat.
