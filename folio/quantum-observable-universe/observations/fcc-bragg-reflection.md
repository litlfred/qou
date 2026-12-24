*Measure lengths in units of half the edge $A$ of the conventional cube, so that the face-centred cubic (FCC) lattice is the set of integer points $(x, y, z)$ with $x + y + z$ even, and write a wave vector as Miller indices $(h, k, l)$ in units of $1/A$, with phase $e^{i\pi(hx + ky + lz)}$ at the site $(x, y, z)$.*

1. *(Reciprocal lattice.) The phase equals $1$ at every site exactly when $h$, $k$, $l$ are all even or all odd. The reciprocal lattice of FCC is therefore body-centred cubic.*
2. *(Laue condition and extinction.) Let $N \ge 1$ and let $\omega$ be an element of a commutative ring with $\omega^N = -1$ such that $\omega^{2j} - 1$ is not a zero divisor for $0 < j < N$. In an integral domain this is a primitive $2N$-th root of unity. Sum the phases $\omega^{m \cdot x}$ over every FCC site $x$ of a periodic block of $N^3$ cubic cells. The sum is $0$ unless $m = N(h, k, l)$. At $m = N(h, k, l)$ it is $N^3 F(h, k, l)$, where the structure factor of the four-site cubic cell is $F = 4$ when $h, k, l$ are all even or all odd and $F = 0$ otherwise.*
3. *(Bragg's law.) Let the incident and scattered wave vectors $\mathbf{k}, \mathbf{k}'$ have the same squared length $K$ with $\lambda^2 K = 1$, let the angle between them be $2\theta$, so that $\mathbf{k} \cdot \mathbf{k}' = K(1 - 2\sin^2\theta)$, and let $\mathbf{k}' - \mathbf{k} = n\,\mathbf{G}$ for a reciprocal vector with $d^2\,|\mathbf{G}|^2 = 1$. Then*

$$
  n^2 \lambda^2 = 4\, d^2 \sin^2\theta ,
$$

   *the square of $n\lambda = 2d\sin\theta$ \cite{bragg-bragg1913}.*
4. *(Plane spacing.) The planes $(h, k, l)$ of a cubic lattice of edge $A$ have spacing $d$ with $d^2 (h^2 + k^2 + l^2) = A^2$. On the FCC reciprocal lattice $h^2 + k^2 + l^2$ is $3 \bmod 8$ or a multiple of $4$, so the reflections occur at $h^2 + k^2 + l^2 = 3, 4, 8, 11, 12, 16, \ldots$, and the widest planes are $(111)$, with $d_{111}^2 = A^2/3$.*

The statements are identities in a commutative ring: $1/\lambda$, $1/d$ and $1/A$ enter only through $\lambda^2 K = 1$, $d^2|\mathbf{G}|^2 = 1$ and $A g = 1$, and no measured value enters. The edge $A$ is a free symbol. A value for it would need an atomic length scale and the equilibrium of the solid. The atomic scale is [the categorical Bohr radius](#conj:bohr-radius-categorical), which is still a conjecture, and the equilibrium is not treated here. The result is the classical diffraction theory of Laue and the Braggs \cite{friedrich-knipping-laue1912, bragg-bragg1913} in the form of \cite{ashcroft-mermin1976} (Chapters 5 and 6). It identifies the reciprocal vectors $\mathbf{G}$ of [the lattice-layout remark](#rem:lattice-layout) for an FCC crystal.
