The operator $\mathfrak{D}$ is odd: it carries $V_0$ into $V_1$ and $V_1$ into $V_0$. Applying it twice therefore lands back in the degree it started from, and nothing can leak into the other degree. Concretely, $\mathfrak{D}(x, 0) = c\,(0, Ax)$, and applying $\mathfrak{D}$ once more gives $c \cdot c\,(A^\dagger A x, 0) = (2\,A^\dagger A x, 0)$. The only place $c^2 = 2$ enters is this last step: the normalisation $\sqrt2$ of the Clifford action is what turns $A^\dagger A$ into $2\,A^\dagger A$.

For the second identity, only $\partial_x$, $\partial_y$, $i$ and $\tfrac12$ need to commute with one another, and they do; the factor $\rho^{-1}$ stays on the left throughout. Then
$$
  4\,\partial_z \partial_{\bar z} = (\partial_x - i\partial_y)(\partial_x + i\partial_y) = \partial_x^2 - i^2 \partial_y^2 = \partial_x^2 + \partial_y^2 ,
$$
using only $i^2 = -1$. Multiplying on the left by $-\rho^{-1}$ gives $\Delta_d = -4\rho^{-1}\partial_z\partial_{\bar z} = 2\,(-2\rho^{-1}\partial_z\partial_{\bar z}) = 2\,\Delta_{\bar\partial}$. This is the Kähler identity $\Delta_d = 2\Delta_{\bar\partial}$ on functions in complex dimension one \cite{huybrechts2005-complex-geometry}.

Reading the first part with $A = \bar\partial$ and $A^\dagger = \bar\partial^*$, so that $A^\dagger A = \Delta_{\bar\partial}$, the degree-$0$ block of $\mathfrak{D}^2$ is $2\,\Delta_{\bar\partial} = \Delta_d$. That reading, the formal adjoint, and the identification of the QOU connection with the Chern connection at $q \to 1$ are not part of the formal statement; the argument itself uses no analysis. $\square$
