The twist of a tensor power is a braid: up to the twists of the factors it is one full turn of all the strands. A full turn is a product of crossings, so on an object where every crossing acts by $u$ it only remains to count them.

*The twist of a tensor power.* Let $\Delta^2_1 = \mathrm{id}_V$, and let $\Delta^2_{a+1}$ be $\Delta^2_a \otimes \mathrm{id}_V$ followed by the monodromy of $V^{\otimes a}$ with $V$. The balancing axiom $\theta_{X \otimes Y} = M_{X,Y} \circ (\theta_X \otimes \theta_Y)$, with the monodromy $M_{X,Y} = \beta_{Y,X} \circ \beta_{X,Y}$, applied to $X = V^{\otimes a}$ and $Y = V$, gives by induction
$$
\theta_{V^{\otimes a}} = c^{\,a}\, \Delta^2_a .
$$

*Counting crossings.* The monodromy of $V^{\otimes a}$ with $V$ is the last strand running once around the $a$ others. The hexagon axioms write it as the crossing of the last two strands, then the monodromy of $V^{\otimes (a-1)}$ with $V$ on the remaining ones, then the same crossing again. So it is a product of $2a$ crossings of neighbouring strands, and $\Delta^2_a$ is a product of $2\,(1 + 2 + \cdots + (a-1)) = a(a-1)$ of them.

*Item 1.* By hypothesis each crossing multiplies $\iota$ by $u$, so $\Delta^2_a \circ \iota = u^{a(a-1)}\, \iota$. The twist is natural, so
$$
\iota \circ \theta_Z = \theta_{V^{\otimes a}} \circ \iota = c^{\,a}\, u^{a(a-1)}\, \iota ,
$$
and $\iota$ can be cancelled because it is a monomorphism.

*Item 2.* The twist of the unit object is the identity: the monodromy of $\mathbf{1}$ with itself is trivial, so balancing and naturality give $\theta_{\mathbf{1}} \circ \theta_{\mathbf{1}} = \theta_{\mathbf{1}}$, and $\theta_{\mathbf{1}}$ is invertible. By naturality $\eta = \eta \circ \theta_{\mathbf{1}} = \theta_{V \otimes V} \circ \eta$, and $\theta_{V \otimes V} = c^2 \beta_{V,V}^2$ gives $\eta = c^2 v^2\, \eta$. For the Kauffman form,
$$
\beta_{V,V} \circ \eta = u\, \eta - u^{-1}(u^2 + u^{-2})\, \eta = -u^{-3}\, \eta ,
$$
so $c^2 u^{-6}\, \eta = \eta$.

*Items 3 and 4.* These are item 1 with $3a + a(a-1) = a(a+2)$, and with $8a + 2a(a-1) = 2a(a+3)$. $\square$
