Let $D$ be the three-dimensional flow domain, $\mathbb{R}^3$ or $\mathbb{T}^3$ with the Euclidean metric. This is a statement on $D$, not on the [state bundle](#meqou-foundations:ex:c-quantum-observable-universe) $\mathcal{S}$: the chapter also uses $\mathcal{S}$ as a surface, where a contact structure cannot exist. Let $u$ be a smooth velocity field on $D$ with vorticity $\omega = \mathrm{curl}\,u$, and on the open set $D_\omega = \{\omega \neq 0\}$ let $\xi = \omega/|\omega|$ be the vorticity direction. For a smooth scalar $f > 0$ on $D_\omega$ set

$$
  \varTheta := f\,\xi^\flat ,
$$

where $\xi^\flat$ is the metric dual of $\xi$, so that $\ker\varTheta = \xi^\perp$ since $f > 0$. The [Levi datum](#def:levi-form-defect) of $\ker\varTheta$ is governed by two pointwise identities. Fix a point $x \in D_\omega$ and write $C = (\mathrm{curl}\,\xi)(x)$, $g = (\nabla f)(x)$ and $\xi = \xi(x)$, a unit vector.

*(a)* For $v, w \in \xi^\perp$,

$$
  f\,C\cdot(v\times w) = f\,(\xi\cdot C)\;\xi\cdot(v\times w).
$$

*(b)* $(f\xi)\cdot(f\,C + g\times\xi) = f^2\,(\xi\cdot C)$.

**Proof.** Both identities come from one fact about $\mathbb{R}^3$: the cross product of two vectors in the plane $\xi^\perp$ points along $\xi$, and $\xi$ is orthogonal to anything of the form $g \times \xi$.

For (a), the Binet–Cauchy identity $(\xi\times C)\cdot(\xi\times(v\times w)) = (\xi\cdot\xi)(C\cdot(v\times w)) - (\xi\cdot(v\times w))(C\cdot\xi)$, combined with the expansion $\xi\times(v\times w) = (\xi\cdot w)\,v - (\xi\cdot v)\,w$, gives for any four vectors
$$
  (\xi\cdot\xi)\,C\cdot(v\times w) - (\xi\cdot C)\,\xi\cdot(v\times w) = \big((\xi\times C)\cdot v\big)(\xi\cdot w) - \big((\xi\times C)\cdot w\big)(\xi\cdot v).
$$
When $v$ and $w$ are orthogonal to $\xi$ the right side vanishes, and $\xi\cdot\xi = 1$ leaves $C\cdot(v\times w) = (\xi\cdot C)\,\xi\cdot(v\times w)$: the component of $C$ in the plane is invisible to an area element of the plane, and only its component $\xi\cdot C$ along the normal survives. Multiplying by $f$ gives (a).

For (b), expand the dot product: $(f\xi)\cdot(f\,C) = f^2\,(\xi\cdot C)$, and $(f\xi)\cdot(g\times\xi) = f\,\xi\cdot(g\times\xi) = 0$ because a triple product with a repeated vector vanishes. $\square$

Both identities hold over any commutative ring; they use no metric beyond the dot and cross products of $\mathbb{R}^3$.

Three identities of vector calculus turn (a) and (b) into statements about $\varTheta$. Let $A$ be a commutative ring with three derivations $\partial_1, \partial_2, \partial_3$; for $D_\omega$ this is the ring of smooth functions with the partial derivatives. Vector fields $V$ and covector fields $\alpha$ are triples in $A$. Write $V(h) = \sum_i V_i\,\partial_i h$, $[V, W]_j = V(W_j) - W(V_j)$ and $d\alpha(V, W) = V(\alpha\cdot W) - W(\alpha\cdot V) - \alpha\cdot[V, W]$.

*(c)* $d\alpha(V, W) = \mathrm{curl}\,\alpha\cdot(V\times W)$.

*(d)* $(\alpha\wedge d\alpha)(U, V, W) = (\alpha\cdot\mathrm{curl}\,\alpha)\;U\cdot(V\times W)$.

*(e)* $\mathrm{curl}(h\alpha) = h\,\mathrm{curl}\,\alpha + \nabla h\times\alpha$ for $h \in A$.

**Proof.** (c) In $V(\alpha\cdot W) = \sum_{i,j} V_i\,\partial_i(\alpha_j W_j)$ the product rule gives $\sum V_i W_j\,\partial_i\alpha_j + \alpha\cdot V(W)$, where $V(W)$ is the triple $V(W_j)$. The same holds with $V$ and $W$ exchanged, and the bracket removes exactly the terms that differentiate $V$ or $W$. What remains is $\sum_{i,j} \partial_i\alpha_j\,(V_i W_j - V_j W_i) = \sum_{i<j} (\partial_i\alpha_j - \partial_j\alpha_i)(V_i W_j - V_j W_i)$. Up to a common sign, the three factors on the left are the components of $\mathrm{curl}\,\alpha$ and the three on the right those of $V\times W$.

(d) By (c), the left side is the sum of $(\alpha\cdot U)\;\mathrm{curl}\,\alpha\cdot(V\times W)$ over the cyclic permutations of $U, V, W$. The identity $(U\cdot(V\times W))\,\alpha = (\alpha\cdot U)\,V\times W + (\alpha\cdot V)\,W\times U + (\alpha\cdot W)\,U\times V$ expands $\alpha$ in the three cross products, and its dot product with $\mathrm{curl}\,\alpha$ is the claim.

(e) Each component of the curl is a difference $\partial_i(h\alpha_j) - \partial_j(h\alpha_i)$, and the product rule splits it into the two terms on the right. $\square$

**The Levi datum of $\ker\varTheta$.** With $\alpha = f\,\xi^\flat$ these identities give, on $D_\omega$:

- $d\varTheta = df\wedge\xi^\flat + f\,d\xi^\flat$, and $df\wedge\xi^\flat$ vanishes on $\xi^\perp$ and wedges to zero against $\varTheta$. Hence $\varTheta\wedge d\varTheta = f^2\,(\xi\cdot\mathrm{curl}\,\xi)\,\mathrm{vol}$, and $\ker\varTheta$ is a contact structure at $x$ exactly when $(\xi\cdot\mathrm{curl}\,\xi)(x) \neq 0$, independently of $f$.
- By (a), the restriction of $d\varTheta$ to $\ker\varTheta$ is $f\,(\xi\cdot\mathrm{curl}\,\xi)$ times the area form $\xi\cdot(v\times w)$ of the plane. The Levi datum of $\ker\varTheta$ is this one scalar: there is no pair of Levi eigenvalues and no Levi condition number in dimension $3$.
- By (b) with $f = |\omega|$, so that $f\xi = \omega$ and $f\,C + g\times\xi = \mathrm{curl}\,\omega$, one has $\omega\cdot\mathrm{curl}\,\omega = |\omega|^2\,(\xi\cdot\mathrm{curl}\,\xi)$. The contact locus of $\ker\varTheta$ is therefore $\{\omega\cdot\mathrm{curl}\,\omega \neq 0\}$.

**Examples.** For the Beltrami flow $u = e^{-\nu t}(\sin z, \cos z, 0)$ on $\mathbb{T}^3$, $\xi\cdot\mathrm{curl}\,\xi = 1$ everywhere, so $\ker\varTheta$ is contact on all of $\mathbb{T}^3$. For a straight anti-parallel vortex pair, $\xi = \pm e_z$ is constant on each core, so $\xi\cdot\mathrm{curl}\,\xi = 0$ there and $\ker\varTheta$ is integrable. This holds whatever the cross-sectional shape of the cores, so the core aspect ratio carries no Levi information.

**Relation to the regularity criteria.** The Constantin–Fefferman condition \cite{constantin1993} and its $\tfrac{1}{2}$-Hölder improvement by Beirão da Veiga and Berselli \cite{beiraodaveiga2002} bound the variation of the line field $[\xi]$ on the high-vorticity set. Such a bound controls all of $\nabla\xi$, and so gives an *upper* bound on $|\xi\cdot\mathrm{curl}\,\xi|$. The Levi scalar is one component of $\nabla\xi$. Neither its vanishing nor its non-vanishing implies either criterion.
