The operator $\mathfrak{D}$ is odd: it carries $V_0$ into $V_1$ and $V_1$ into $V_0$. Applying it twice therefore lands back in the degree it started from, and nothing can leak into the other degree. Concretely, $\mathfrak{D}(x, 0) = c\,(0, Ax)$, and applying $\mathfrak{D}$ once more gives $c \cdot c\,(A^\dagger A x, 0) = (2\,A^\dagger A x, 0)$. The only place $c^2 = 2$ enters is this last step: the normalisation $\sqrt2$ of the Clifford action is what turns $A^\dagger A$ into $2\,A^\dagger A$.

For the second identity, the coordinate derivatives $\partial_x$ and $\partial_y$ commute with each other and with the scalars, so the computation takes place in a commutative ring. There
$$
  4\,\partial_z \partial_{\bar z} = (\partial_x - i\partial_y)(\partial_x + i\partial_y) = \partial_x^2 - i^2 \partial_y^2 = \partial_x^2 + \partial_y^2 ,
$$
using only $i^2 = -1$. Multiplying by $-\rho^{-1}$ gives $\Delta_d = -4\rho^{-1}\partial_z\partial_{\bar z} = 2\,(-2\rho^{-1}\partial_z\partial_{\bar z}) = 2\,\bar\partial^*\bar\partial$. This is the Kähler identity $\Delta_d = 2\Delta_{\bar\partial}$ on functions in complex dimension one \cite{huybrechts2005-complex-geometry}.

Putting the two together with $A = \bar\partial$ and $A^\dagger = \bar\partial^*$, the degree-$0$ block of $\mathfrak{D}^2$ is $2\,\bar\partial^*\bar\partial = \Delta_d$. The argument uses no analysis: the adjoint $\bar\partial^*$ is the formal one by definition, and the identification of the QOU connection with the Chern connection at $q \to 1$ is not part of the statement. $\square$
