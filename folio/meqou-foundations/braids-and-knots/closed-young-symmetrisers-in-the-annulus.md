Let $R$ be a commutative ring with units $s$, $v$ and an element $\delta$ with $(s - s^{-1})\,\delta = v^{-1} - v$. Let $\mathcal{C}$ be [the Homfly skein of the annulus](#prop:homfly-skein-of-the-annulus), and let $\bar\varphi$ be the meridian map of [the page on the basis of Hadji and Morton](#prop:hadji-morton-basis). It puts a circle around the whole diagram, in the direction in which its crossings with counter-clockwise strands are negative.

Let $\lambda$ be a partition of $n \ge 1$ and $e_\lambda \in H_n$ [the Young symmetriser of Aiston and Morton](#prop:young-symmetrisers-over-any-ring). We read $g_i$ as the positive crossing of the strands $i$ and $i + 1$. For $a \in R$ let $Q \in \mathcal{C}$ be the closure of $a\,e_\lambda$ around the annulus, with all strands counter-clockwise.

*$Q$ is an eigenvector of $\bar\varphi$:*
$$
  \bar\varphi(Q) = \Bigl( \delta - (s - s^{-1})\,v \sum_{c \in \lambda} s^{-2c} \Bigr)\,Q = \Bigl( \delta + v\,s^{-1} \sum_{k=1}^{\ell(\lambda)} \bigl( s^{2(k - \lambda_k)} - s^{2k} \bigr) \Bigr)\,Q ,
$$
*where the first sum is over the cells of $\lambda$, and $c$ is the content, column minus row.*

Nothing is assumed about the quantum integers. So $s^2$ may be a root of unity, and there $e_\lambda$ can have square zero. Then it is not a multiple of an idempotent.

*Meaning.* If a link contains a meridian circle around $n$ parallel strands, and the strands carry $e_\lambda$, the circle can be removed with this factor. For the other direction of the circle the factor is $\delta + (s - s^{-1})\,v^{-1} \sum_c s^{2c}$, by the same proof.

*Relation to the determinants.* If $1 - s^k$ is a unit for all $k \ne 0$, one can take $a$ such that $a\,e_\lambda$ is an idempotent. The factor above is the eigenvalue of the element $Q_{\lambda,\emptyset}$ of the basis of Hadji and Morton. Lukac \cite[Thm. 8.1]{lukac-2001} proved over the field of rational functions that the two elements are equal, and by a change of rings this holds over $R$. So the closure of the idempotent of $\lambda$ is the Schur function of $\lambda$ in the closures $h_1, h_2, \dots$ of the symmetrisers. We do not use this here.

The statement is Lemma 4.1 of Lukac \cite{lukac-2001}, for the idempotents and over the field of rational functions in $v$ and $s$. He derives it from work of Aiston and Morton \cite{aiston-morton-1997} and of Morton.
