For real $q$ the quantum $6j$ symbol of large labels is governed by a hyperbolic tetrahedron, in a limit where $q$ tends to $1$ \cite{taylor-woodward2005}.

Fix $r > 2$ and six labels $n_{ab} \in \mathbb{N}$ (twice the spins), one for each edge $ab$ of a tetrahedron with vertices $a, b \in \{0,1,2,3\}$, such that for every three vertices $a, b, c$ the sum $n_{ab} + n_{bc} + n_{ac}$ is even and $n_{ac} \leq n_{ab} + n_{bc}$. For $k \geq 1$ put $r_k = k(r-2)+2$ and $q_k = e^{\pi/r_k}$, and let $s_k$ be the $6j$ symbol with labels $k\,n_{ab}$ at $q = q_k$. So $q_k > 1$ is real, the labels grow like $k$, and $q_k \to 1$ as $k \to \infty$. Let $\ell_{ab} = \pi n_{ab}/(r-2)$.

*(a) Positive volume.* Put $\ell^{(k)}_{ab} = \pi(k\,n_{ab}+1)/r_k$, the shifted edge lengths of the $k$-th step; they tend to $\ell_{ab}$. If the Gram determinant of $(-\cosh \ell_{ab})$ is non-zero, then for all large $k$ there is a tetrahedron $\tau_k$ in hyperbolic $3$-space with edge lengths $\ell^{(k)}_{ab}$, and for every such choice
$$
  s_k\, r_k^{3/2} \;-\; \frac{2\pi \cos\!\bigl(\phi_k + \tfrac{\pi}{4}\bigr)}{\lvert \det(-\cosh \ell_{ab}) \rvert^{1/4}} \;\longrightarrow\; 0,
  \qquad
  \phi_k = \frac{r_k}{2\pi}\Bigl(\sum_{a<b} \theta^{(k)}_{ab}\,\ell^{(k)}_{ab} - 2\,\mathrm{Vol}(\tau_k)\Bigr),
$$
with $\theta^{(k)}_{ab}$ the exterior dihedral angles of $\tau_k$.

*(b) Zero volume, no degenerate face.* The symbol decays like $r_k^{-4/3}$, with the constant of the Airy function at $0$.

The published theorem has no case (c).

*(d)–(g) Degenerate cases.* When vertices coincide or lie on a line the symbol decays like $r_k^{-1}$ or $r_k^{-1/2}$ with an explicit limit, and it is $1$ when all labels are $0$.

This is Theorem 9.0.6 of \cite{taylor-woodward2005}, with three places of the printed statement corrected: the sign of the volume term in the phase of (a) is $-2\,\mathrm{Vol}$; the constant in (b) is $3^{-2/3}$; and (f) needs three coincident vertices, the case of two opposite edges of length zero belonging to (d). The paper omits the proof; the formal proof starts from the three-term recurrence of the $6j$ symbols.

*Regime.* The limit is $k \to \infty$ with $q_k \to 1$. It is not a statement at a fixed $q > 1$, and in particular not at the [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q_0$. It concerns one $6j$ symbol, not a state sum.
