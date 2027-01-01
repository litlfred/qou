Let $\Gamma$ be a subgroup of $\mathrm{SL}(2, \mathbb{C})$ that acts freely on hyperbolic space $\mathbb{H}^3 = \{(x, y, t) : t > 0\}$, and let $M = \mathbb{H}^3/\Gamma$.

An oriented orthonormal frame at a point of $\mathbb{H}^3$ is the image of the frame $(\partial_t, \partial_x, \partial_y)$ at $(0, 0, 1)$ under an element of $\mathrm{SL}(2, \mathbb{C})$, which is unique up to sign. So a frame field on an open part of $M$ is a map $s$ to $\mathrm{SL}(2, \mathbb{C})$, given and smooth up to sign, with $s(p)\,(0,0,1) = p$ and $s(\gamma p) = \pm \gamma\, s(p)$ for $\gamma \in \Gamma$. Write
$$
  s^{-1} ds = \begin{pmatrix} h & e \\ f & -h \end{pmatrix} .
$$

A **:defterm[special singular frame field]{#special-singular-frame-field}** on $M$ consists of a link $L = L_1 \cup \dots \cup L_r$ of disjoint simple closed curves in $M$, where $r = 0$ is allowed, and a smooth frame field $s$ on $M \setminus L$ with the following two properties.

* *(at the link)* Each $L_j$ has a smooth frame along it whose first vector is tangent to $L_j$. Near $L_j$ this frame extends to a smooth frame field, and $s$ is this field with the second and the third vector turned by the angle $\arg w$. Here $w$ is a smooth complex function near $L_j$ that vanishes exactly on $L_j$ and is a positively oriented coordinate transverse to $L_j$.
* *(in the cusps)* In coordinates where the cusp is $\infty$, the frame $s$ is $(t\partial_t, t\partial_x, t\partial_y)$ for large $t$, up to a constant rotation of the second and the third vector.

The *complex volume* given by $s$ is
$$
  V = \int_M i\, h \wedge e \wedge f \;-\; \frac{\pi}{2} \sum_{j=1}^{r} \int_{L_j} 2h ,
$$
if the first integral converges. The integral of $2h$ over $L_j$ is the length of $L_j$ plus $i$ times the torsion of its frame. The *Chern–Simons invariant* $\mathrm{CS}(M)$ is the imaginary part of $V$, in $\mathbb{R}/\pi^2\mathbb{Z}$. This is the definition of Meyerhoff \cite{meyerhoff1986} in the normalisation of Neumann \cite{neumann-cspaper}.
