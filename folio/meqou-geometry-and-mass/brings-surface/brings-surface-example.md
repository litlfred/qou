:refterm[Bring's surface]{#meqou-foundations:brings-surface} $\Sigma_4$ is the projective curve in $\mathbb{CP}^4$ defined by three equations:

$$
  x_1 + x_2 + x_3 + x_4 + x_5 = 0
$$

$$
  x_1^2 + x_2^2 + x_3^2 + x_4^2 + x_5^2 = 0
$$

$$
  x_1^3 + x_2^3 + x_3^3 + x_4^3 + x_5^3 = 0
$$

This is a smooth curve of genus 4, yielding $\chi = 2 - 2g = 2 - 8 = -6$. Its automorphism group is $S_5$, acting by permutations of the five coordinates.

**Genus 4.** The lifting obstructions exclude only $g = 1$. The value $g = 4$ comes from two choices: the base curve carries the symmetry group $S_5$, and it has the least genus this allows. Riemann–Roch for the rank-2 bundle $V$ over the base curve then gives $\chi(V) = \deg(V) + \mathrm{rank}(V)(1-g) = 0 + 2(1-g) = -6$. The count of six branch points is a consistency check, not a derivation.

**Bring's surface and the Descartes theorem.** The size of the automorphism group ($S_5$ has order $120$) is not by itself an argument that Bring's surface is terminal: a large symmetry group gives no maps from other curves, and a non-constant map between genus-$4$ curves is an isomorphism, so most genus-$4$ curves admit no map to $\Sigma_4$ at all. What is proved is in [the Descartes theorem](#thm:descartes): a genus-$4$ curve carrying a faithful $S_5$-action has a unique $S_5$-equivariant isomorphism to $\Sigma_4$. These isomorphisms lift to maps of universes over $\mathcal{O}_q(\mathrm{SU}(2))$, uniquely up to conjugation by a point of the automorphism group of the fibre functor. So the Bring QOU is terminal up to that conjugation, over the rings for which it exists ([Bring's surface as a QOU](#rem:brings-is-qou-passage)).

**Concrete coordinates.** Pick the affine patch $x_5 = 1$. Then $x_4 = -(x_1+x_2+x_3+1)$ and the remaining two equations define a curve in $\mathbb{C}^3$. At $(x_1,x_2,x_3,x_4,x_5) = (1, \zeta, \zeta^2, \zeta^3, \zeta^4)$ where $\zeta = e^{2\pi i/5}$, all three power sums vanish.
