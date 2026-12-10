Let $D$ be the three-dimensional flow domain, $\mathbb{R}^3$ or $\mathbb{T}^3$ with the Euclidean metric. This is a statement on $D$, not on the [state bundle](#ex:c-quantum-observable-universe) $\mathcal{S}$: the chapter also uses $\mathcal{S}$ as a surface, where a contact structure cannot exist. Let $u$ be a smooth velocity field on $D$ with vorticity $\omega = \mathrm{curl}\,u$, and on the open set $D_\omega = \{\omega \neq 0\}$ let $\xi = \omega/|\omega|$ be the vorticity direction. For a smooth scalar $f > 0$ on $D_\omega$ set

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

**Remark (the differential-form reading).** Three standard identities of vector calculus on $D$ turn (a) and (b) into statements about $\varTheta$: $d\xi^\flat(v, w) = \mathrm{curl}\,\xi\cdot(v\times w)$, $\xi^\flat\wedge d\xi^\flat = (\xi\cdot\mathrm{curl}\,\xi)\,\mathrm{vol}$, and the product rule $\mathrm{curl}(h\xi) = h\,\mathrm{curl}\,\xi + \nabla h\times\xi$. They are inputs here, not proved. With them, on $D_\omega$:

- $d\varTheta = df\wedge\xi^\flat + f\,d\xi^\flat$, and $df\wedge\xi^\flat$ vanishes on $\xi^\perp$ and wedges to zero against $\varTheta$. Hence $\varTheta\wedge d\varTheta = f^2\,(\xi\cdot\mathrm{curl}\,\xi)\,\mathrm{vol}$, and $\ker\varTheta$ is a contact structure at $x$ exactly when $(\xi\cdot\mathrm{curl}\,\xi)(x) \neq 0$, independently of $f$.
- By (a), the restriction of $d\varTheta$ to $\ker\varTheta$ is $f\,(\xi\cdot\mathrm{curl}\,\xi)$ times the area form $\xi\cdot(v\times w)$ of the plane. The Levi datum of $\ker\varTheta$ is this one scalar: there is no pair of Levi eigenvalues and no Levi condition number in dimension $3$.
- By (b) with $f = |\omega|$, so that $f\xi = \omega$ and $f\,C + g\times\xi = \mathrm{curl}\,\omega$, one has $\omega\cdot\mathrm{curl}\,\omega = |\omega|^2\,(\xi\cdot\mathrm{curl}\,\xi)$. The contact locus of $\ker\varTheta$ is therefore $\{\omega\cdot\mathrm{curl}\,\omega \neq 0\}$.

**Examples.** For the Beltrami flow $u = e^{-\nu t}(\sin z, \cos z, 0)$ on $\mathbb{T}^3$, $\xi\cdot\mathrm{curl}\,\xi = 1$ everywhere, so $\ker\varTheta$ is contact on all of $\mathbb{T}^3$. For a straight anti-parallel vortex pair, $\xi = \pm e_z$ is constant on each core, so $\xi\cdot\mathrm{curl}\,\xi = 0$ there and $\ker\varTheta$ is integrable. This holds whatever the cross-sectional shape of the cores, so the core aspect ratio carries no Levi information.

**Relation to the regularity criteria.** The Constantin–Fefferman condition \cite{constantin1993} and its $\tfrac{1}{2}$-Hölder improvement by Beirão da Veiga and Berselli \cite{beiraodaveiga2002} bound the variation of the line field $[\xi]$ on the high-vorticity set. Such a bound controls all of $\nabla\xi$, and so gives an *upper* bound on $|\xi\cdot\mathrm{curl}\,\xi|$. The Levi scalar is one component of $\nabla\xi$. Neither its vanishing nor its non-vanishing implies either criterion.
