*Let $F$ be a nontrivial commutative ring in which $2$ is a unit, and let $\mathcal B(F)$ be its [Bloch group](#cor:figure-eight-bloch-class).*

*(a) Let $u \in F$ with $u^3 + 3u^2 - u + 1 = 0$, and put*
$$
  \alpha = \frac1{1 + u^2}, \qquad \beta = 1 - u^2, \qquad (z_1, \dots, z_5) = (\alpha,\ \beta,\ \alpha,\ 1 - u,\ 1 - u) .
$$

*(b) Let $u \in F$ with $3u^4 + u^3 + 4u^2 - u + 1 = 0$, and put*
$$
  \alpha = \frac1{1 + u^2}, \qquad \beta = \frac{1 + u + u^2 + u^3}{2u(1 - u)}, \qquad \gamma = 2 - \frac1\beta, \qquad
  (z_1, \dots, z_7) = (\alpha,\ \beta,\ \gamma,\ \beta,\ \alpha,\ 1 - u,\ 1 - u) .
$$

*In both cases all denominators are units, all $z_i$ and $1 - z_i$ are units, and*
$$
  1 - z_i = \prod_jz_j^{N_{ij}}
$$
*with the symmetric matrix $N = N_\mu$ in case (a) and $N = N_\tau$ in case (b), where*
$$
  N_\mu = \begin{pmatrix}-1&-2&-2&-2&0\\-2&-2&-2&-1&-1\\-2&-2&-1&0&-2\\-2&-1&0&2&-3\\0&-1&-2&-3&2\end{pmatrix}, \qquad
  N_\tau = \begin{pmatrix}1&-1&-2&-3&-4&-5&3\\-1&-2&-3&-3&-3&-3&1\\-2&-3&-3&-3&-2&-1&-1\\-3&-3&-3&-2&-1&1&-3\\-4&-3&-2&-1&1&3&-5\\-5&-3&-1&1&3&6&-7\\3&1&-1&-3&-5&-7&6\end{pmatrix} .
$$
*So $\sum_i[z_i] \in \mathcal B(F)$ in both cases.*

Let $R$ and $L$ be [as before](#prop:gluing-matrices-of-punctured-torus-bundles). The braid words $\sigma_0^4\sigma_1^{-1}$ and $\sigma_0^6\sigma_1^{-1}$, which represent the [muon](#meqou-standard-model:def:muon) and the [tau](#meqou-standard-model:def:tau-lepton), act on a torus with one puncture as $R^4L$ and $R^6L$. The bundles over the circle with these monodromies are triangulated by five and seven ideal tetrahedra. They are the bundles of the words themselves. They are not the bundles of [the connectors from the electron](#meqou-standard-model:prop:lepton-connector-monodromy), which are $RL$ (the figure-eight complement) and $R^3L$. For the tau the word matters: another word of the same link class can give another bundle.

The equations above come from the gluing equations of [these triangulations](#prop:gluing-matrices-of-punctured-torus-bundles). For $R^6L$ the curve around the cusp differs from the one used there, since with that one no such $N$ exists. A program found the equations from the triangulation, and this step is not proved here. The result improves the factor $2(a - 2)$ of that proposition, which is $4$ for $a = 4$ and $8$ for $a = 6$, to $1$.

Over $\mathbb C$ one root of each polynomial, $u \approx 0.191 - 0.509i$ in (a) and $u \approx 0.188 - 0.459i$ in (b), gives shapes that all have a positive imaginary part. These are the shapes of the hyperbolic structure.

Both polynomials are irreducible over $\mathbb Q$: the first has no rational root, and the second is irreducible modulo $5$. The shape $1 - u$ generates the field of all shapes. So these fields have the degrees $3$ and $4$, and they differ from each other and from the field $\mathbb Q(\sqrt{-3})$ of the figure-eight complement. The discriminants of the two polynomials are $-176$ and $11668 = 4\cdot2917$.

This is a statement about the two bundles. It does not say anything about the masses of the leptons.
