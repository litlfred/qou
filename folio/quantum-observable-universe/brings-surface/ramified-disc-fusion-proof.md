The idea is that the three colour coordinates are indexed by $\mathbb{Z}/3$, the cyclic generator $(rgb)$ is translation on $\mathbb{Z}/3$, and the Lagrange resolvents are the discrete Fourier modes of the three coordinates. Translation acts on Fourier modes by multiplication by a character value, and the reflection $j \mapsto -j$ of $\mathbb{Z}/3$ exchanges a mode with its conjugate. Together these give the two-dimensional reflection representation of $S_3 \cong D_3$.

*Setup.* Index the three sectors of the [colour sector coordinates](#def:color-sector-coords) by $j \in \mathbb{Z}/3$, red, green, blue being $j = 0, 1, 2$; the green and blue sectors are the red one rotated by $2\pi/3$ and $4\pi/3$, so this indexing is the one the cyclic symmetry dictates. Write $c_0, c_1, c_2$ for the corresponding colour amplitudes, let $\zeta = e^{2\pi i/3}$, and let
$$
  w_k = \tfrac{1}{\sqrt 3}\bigl(c_0 + \zeta^{k} c_1 + \zeta^{2k} c_2\bigr), \qquad k \in \mathbb{Z}/3,
$$
be the [Lagrange resolvent transform](#prop:lagrange-resolvent-transform) at $n = 3$. Since the exponent $kj$ only matters modulo $3$, the index $k$ is well defined in $\mathbb{Z}/3$. The factor $\tfrac{1}{\sqrt 3}$ is a common scalar that commutes with every permutation of the $c_j$, so it plays no part below; the computations use only $\zeta^3 = 1$ and hold for the unnormalised sums $\sum_j \zeta^{kj} c_j$ over any commutative ring containing such a $\zeta$.

*The cyclic generator.* The permutation $(rgb)$ replaces $(c_0, c_1, c_2)$ by $(c_1, c_2, c_0)$, that is $c_j \mapsto c_{j+1}$. Substituting,
$$
  w_k \;\mapsto\; \tfrac{1}{\sqrt 3}\bigl(c_1 + \zeta^{k} c_2 + \zeta^{2k} c_0\bigr)
  \;=\; \zeta^{-k}\cdot\tfrac{1}{\sqrt 3}\bigl(\zeta^{k} c_1 + \zeta^{2k} c_2 + \zeta^{3k} c_0\bigr)
  \;=\; \zeta^{-k} w_k ,
$$
where the last step uses $\zeta^{3k} = 1$. The same substitution for a general translation $c_j \mapsto c_{j+m}$ gives $w_k \mapsto \zeta^{-mk} w_k$. This is the only place the cube-root-of-unity condition enters: it lets the coefficient of $c_0$, which has been pushed to exponent $3k$, wrap round to exponent $0$. So each resolvent is an eigenvector of $(rgb)$, with eigenvalue $1, \zeta^{-1}, \zeta^{-2}$ for $k = 0, 1, 2$; the invariant mode $w_0$ is the sector sum and the other two carry the phase.

*The transpositions.* The transposition fixing red and exchanging green and blue sends $c_j \mapsto c_{-j}$. Then
$$
  w_k \;\mapsto\; \tfrac{1}{\sqrt 3}\bigl(c_0 + \zeta^{k} c_2 + \zeta^{2k} c_1\bigr)
  \;=\; \tfrac{1}{\sqrt 3}\bigl(c_0 + \zeta^{-k} c_1 + \zeta^{-2k} c_2\bigr)
  \;=\; w_{-k},
$$
using $\zeta^{2k} = \zeta^{-k}$ and $\zeta^{k} = \zeta^{-2k}$. So it fixes $w_0$ and exchanges $w_1 \leftrightarrow w_2$: it is the reflection pairing each mode with its conjugate, the parity reflection of the [$S_3$ holonomy](#rem:rho-s3-holonomy-exposition). The other two transpositions are the reflections $c_j \mapsto c_{m-j}$ for $m = 1, 2$; reindexing the sum by $i = m - j$ gives $w_k \mapsto \zeta^{mk} w_{-k}$, so they too fix $w_0$ and exchange $w_1$ and $w_2$, now up to the phase $\zeta^{\pm k}$.

*The $S_3$ action.* The six permutations of $\mathbb{Z}/3$ are exactly the three translations $j \mapsto j + m$ and the three reflections $j \mapsto m - j$ (a finite check over $S_3$), so the two computations above describe how every element of $S_3$ acts on the resolvents: a rotation acts diagonally, a transposition by the swap $k \leftrightarrow -k$ with a phase. On the plane spanned by $(w_1, w_2)$, $(rgb)$ acts by $\operatorname{diag}(\zeta^{2}, \zeta)$ and the transposition by the coordinate swap. Conjugating the diagonal matrix by the swap exchanges its entries, giving $\operatorname{diag}(\zeta, \zeta^2)$, the inverse; this is the dihedral relation $\beta\alpha\beta^{-1} = \alpha^{-1}$. The diagonal matrix has order $3$ and the swap is not diagonal, so the two generate a faithful copy of $S_3 \cong D_3$. Hence the permutation action of $S_3$ on the three sectors and its action on the resolvents are the same action, written in the sector basis and in the Fourier basis. ∎
