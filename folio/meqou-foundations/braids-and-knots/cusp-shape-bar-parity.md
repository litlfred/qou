The cusp shape of the figure-eight knot $4_1$ is $\omega = e^{i\pi/3}$, a primitive sixth root of unity: the root of the cyclotomic polynomial $\Phi_6(z) = z^2 - z + 1$ in the upper half-plane, with trace field $\mathbb{Q}(\sqrt{-3})$ \cite{neumann-reid}. Split $\omega$ along the :refterm[bar-involution]{#bar-involution} $\sigma\colon x \mapsto x^{-1}$ into its symmetric and antisymmetric shapes:
$$
  \mathrm{barEven}(x) = x + x^{-1}, \qquad \mathrm{barOdd}(x) = x - x^{-1}.
$$
Then the cusp shape realizes the two faces of the Neumann–Zagier complex volume $\mathfrak{V} = \mathrm{Vol} + i\,\mathrm{CS}$:
$$
  \mathrm{barEven}(\omega) = 1, \qquad \mathrm{barOdd}(\omega)^2 = -3.
$$
The bar-even part is the rational Volume normalization $2\cos(\pi/3) = 1$; the bar-odd part is the $\sqrt{-3}$ Chern–Simons modulus $(2i\sin(\pi/3))^2 = -3$.

*Proof.* Everything comes from one consequence of $\Phi_6(\omega) = 0$: the root and its inverse add up to $1$. That is literally $\mathrm{barEven}(\omega) = 1$. The odd part is then forced, because for any unit $x$ the even and odd parts satisfy $\mathrm{barEven}(x)^2 - \mathrm{barOdd}(x)^2 = 4$, so $\mathrm{barOdd}(\omega)^2 = 1 - 4 = -3$. The direct computation below confirms both. The identity holds over any field carrying a root of $\Phi_6$. From $\omega^2 - \omega + 1 = 0$ one gets $\omega^{-1} = 1 - \omega$ (since $\omega(1-\omega) = 1$), whence
$$
  \mathrm{barEven}(\omega) = \omega + (1 - \omega) = 1,
  \qquad
  \mathrm{barOdd}(\omega) = 2\omega - 1,
$$
and $(2\omega - 1)^2 = 4\omega^2 - 4\omega + 1 = -3$ using $\omega^2 = \omega - 1$. The computation uses only field operations over a generic field (no archimedean structure). $\square$

**On the name "cusp shape".** In the literature the cusp shape of a hyperbolic $3$-manifold with one torus cusp is the similarity class of the Euclidean structure induced on a horospherical cross-section of the cusp, that is a point of the Teichmüller space of the torus \cite[§1, §3]{dang-purcell}. In the holonomy normalisation $\mu \mapsto \begin{pmatrix}1&1\\0&1\end{pmatrix}$, $\lambda \mapsto \begin{pmatrix}-1&c\\0&-1\end{pmatrix}$ it is the ratio $c$ of the longitude and meridian translations, which depends on the chosen framing pair $(\mu, \lambda)$ generating $\pi_1(T^2)$ up to an integral Möbius transformation \cite[§3.3]{dubois2007}. The number $\omega = e^{i\pi/3}$ used above is a different object: it is the shape parameter of each of the two regular ideal tetrahedra into which the figure-eight complement decomposes. The identities $\mathrm{barEven}(\omega) = 1$ and $\mathrm{barOdd}(\omega)^2 = -3$ are statements about that primitive sixth root of unity and hold as stated; the phrase "cusp shape of $4_1$" above refers to the tetrahedral shape parameter, not to the cusp-torus modulus $c$, and the two should not be identified when either is cited.
