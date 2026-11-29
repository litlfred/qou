**Proof sketch.** The argument establishes a $\mathbb{Z}_5$-equivariant linear isomorphism between the subspaces spanned by the powers of $x$ and of $w_1$; it does not identify the full isotypical components, since $\mathcal{O}(\mathcal{X}_5)_{\zeta_5^{-1}}$ and $\mathcal{O}(\mathcal{B}_{\mathrm{Br}})_{\zeta_5^{-1}}$ are modules over the respective invariant subrings, not one-dimensional, and no map of these modules is constructed.

Eigenvalue on $\mathcal{X}_5$: the automorphism $\phi_5(x, y) = (\zeta_5 x, y)$
pulls back the coordinate function $x$ to
$(\phi_5^{-1})^{*}(x) = \zeta_5^{-1} x$ under the left-action convention
$\sigma \cdot f = f \circ \sigma^{-1}$, so $x$ is an eigenvector with
eigenvalue $\zeta_5^{-1}$.

Eigenvalue on Bring: the cyclic permutation $\sigma(x_j) = x_{j+1}$
diagonalises on the Lagrange resolvents as $\sigma(w_k) = \zeta_5^{-k} w_k$
([discrete Fourier transform diagonalising $C_5$ on Bring's surface](#prop:lagrange-resolvent-transform));
specialising to $k = 1$ gives $\sigma(w_1) = \zeta_5^{-1} w_1$.

The isotypical component $\mathcal{O}(\mathcal{X}_5)_{\zeta_5^{-1}}$ contains,
besides $x$, every product of $x$ with a $\mathbb{Z}_5$-invariant function (for
example $xy$ and $x^{6}$), and likewise on Bring's surface; neither component is
one-dimensional.  What the two eigenvalue computations give is the following.
The powers $x^{k}$ are linearly independent in $\mathcal{O}(\mathcal{X}_5)$,
since $x$ is non-constant, and the powers $w_1^{\,k}$ are linearly independent
in the homogeneous coordinate ring of $\mathcal{B}_{\mathrm{Br}}$, since they
have distinct degrees and $w_1$ does not vanish identically on the curve.
Hence $x^{k} \mapsto w_1^{\,k}$ defines a linear isomorphism
$\mathrm{span}\{x^k\} \to \mathrm{span}\{w_1^{\,k}\}$, and it is
$\mathbb{Z}_5$-equivariant because $x^{k}$ and $w_1^{\,k}$ both carry the weight
$\zeta_5^{-k}$.  $\square$
