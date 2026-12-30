**Part (1): Braid-group permutation homomorphism and two-cycle induction.**
Adjacent transpositions $\tau_i = (i, i+1) \in \mathfrak{S}_{m+1}$ satisfy $\tau_i^2 = 1$, commute whenever $\lvert i - j\rvert \ge 2$ because $\{i, i+1\} \cap \{j, j+1\} = \varnothing$, and map both sides of the Artin relation $\sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1}$ to $(i, i+2)$ \cite{kassel2008}, descending to $\pi \colon B_{m+1} \to \mathfrak{S}_{m+1}$. At $n = 1$, $\pi(e_1) = (0, 1)(1, 2)(0, 1) = (0, 2)$, fixing $1$ and swapping $0 \leftrightarrow 2$ with sign $-1$. Inducting from $n$ to $n + 1$, right-multiplying the embedded word $e_n$ by $\sigma_{n+1} = (n+1, n+2)$ leaves $1$ fixed, maps $0 \mapsto 2$ and $k \mapsto k + 1$ for $2 \le k \le n$, sends $n + 1 \mapsto n + 2 \mapsto n + 2$, and sends $n + 2 \mapsto n + 1 \mapsto 0$. Hence $\{1\}$ is the unique fixed point, $\{0, 2, \dots, n+1\}$ forms a single $(n+1)$-cycle, $\mathrm{sgn}\,\pi(e_n) = (-1)^{n+2} = (-1)^n$, and right-multiplying by $\sigma_{i_r}^2$ multiplies $\pi(e_n)$ by $\tau_{i_r}^2 = 1$.

**Part (2): Seifert surface topology, Betti rank, and dipole skein transitions.**
Applying Seifert's algorithm \cite{seifert1935}, in the braid form of \cite{bennequin1983}, to the positive word $w_{n,\ell}$ replaces the $s = n + 2$ strands by $s$ oriented disks and the $c = n + 2 + 2\ell$ positive crossings by $c$ half-twisted bands, forming a connected orientable surface $\Sigma_{n,\ell}$ ($b_0 = 1$, $b_2 = 0$ because $\partial\Sigma_{n,\ell} \neq \varnothing$ has $r = 2$ link components). Its Euler characteristic satisfies both

$$
  \chi(\Sigma_{n,\ell}) \;=\; s - c \;=\; -2\ell
  \qquad\text{and}\qquad
  \chi(\Sigma_{n,\ell}) \;=\; 2 - 2g - r \;=\; -2g \;=\; 1 - b_1(\Sigma_{n,\ell}),
$$

whence $g = (c - s)/2 = \ell$ and $b_1(\Sigma_{n,\ell}) = 1 - \chi(\Sigma_{n,\ell}) = c - s + 1 = 2\ell + 1$, coinciding with the cardinality of $\{-\ell, \dots, +\ell\}$. The equation $\chi = 1 - b_1$ is a rank count on a triangulation with $V$ vertices, $E$ edges and $T$ triangles. The image of the edges in the vertex group is the group of elements of total zero, of rank $V - 1$, because the surface is connected. The boundary map on triangles is injective: in a combination of triangles without boundary, two triangles with a common edge have the same coefficient, so by connectedness all coefficients agree, and a triangle with an edge on $\partial\Sigma_{n,\ell}$ has coefficient zero. So $b_1 = E - (V - 1) - T = 1 - \chi$. The number $r = 2$ also follows from the genus formula of a closed positive braid, $2g + (s - 1) + r = c + 1$: for $e_n$ it reads $2g + r = 2$ with $r \geq 1$, so $r = 2$ and $g = 0$. The same formula shows that $\ell$ is the least genus of any Seifert surface of the closed braid. Inducting on $n$ gives $\sum_{\ell=0}^{n-1}(2\ell + 1) = n^2$ (since $k^2 + (2k + 1) = (k + 1)^2$). At fixed $s$ with $2 \mid (c - s)$ and $2 \mid (c' - s)$, dividing $c' - c = \pm 2$ by $2$ yields $g' - g = \pm 1$ and $(-1)^{g'} = (-1)^{g \pm 1} = -(-1)^g$.

**Part (3): Algebraic transfer-matrix eigenvalues and recurrence.**
Expanding $2 \times 2$ matrix products over $R$ with $q q^{-1} = 1$ gives $\det T_{\gamma e}(q) = 0 - 1 = -1$, $(q - q^{-1})^2 + 4 = q^2 + 2 + q^{-2} = (q + q^{-1})^2$, $T_{\gamma e}(q)^2 = (q - q^{-1}) T_{\gamma e}(q) + I_2$, and

$$
  \begin{pmatrix} -q^{-1} & 1 \\ 1 & -q \end{pmatrix}
  \begin{pmatrix} q & 1 \\ 1 & q^{-1} \end{pmatrix}
  \;=\;
  \begin{pmatrix} -1 + 1 & -q^{-2}\cdot q + q^{-1} \\ q - q & 1 - 1 \end{pmatrix}
  \;=\; 0.
$$

Multiplying $T_{\gamma e}(q)^2 = (q - q^{-1}) T_{\gamma e}(q) + I_2$ on the right by $T_{\gamma e}(q)^k v_0$ and reading entry $0$ yields $\widehat{V}(k + 2) = (q - q^{-1})\widehat{V}(k + 1) + \widehat{V}(k)$.

**Part (4): Ribbon $2\pi$-twist parity and comparison with two-strand link rules.**
Writing $a = 2\lfloor a/2\rfloor + (a \bmod 2)$ in any commutative ring $R$ shows $(-1)^a = (-1)^b$ whenever $a \equiv b \pmod 2$. Under Clebsch–Gordan decomposition $V_{j_1} \otimes V_{j_2} = \bigoplus V_j$ \cite{kassel1995,reshetikhin-turaev1990}, every summand satisfies $2j \equiv 2j_1 + 2j_2 \pmod 2$, so $(-1)^{2j} = (-1)^{2j_1}(-1)^{2j_2}$. Coupling $m_{\mathrm{matter}}$ spin-$1/2$ factors ($2j = 1$) with arbitrary integer-spin factors ($2 s_r \equiv 0 \pmod 2$) preserves $2j \equiv m_{\mathrm{matter}} \pmod 2$, giving $\varepsilon_{2\pi}(2j) = (-1)^{m_{\mathrm{matter}}}$. The weights show this without the decomposition. The operator $K$ acts on the spin-$s$ module with the eigenvalues $q^{2s - 2i}$, $0 \leq i \leq 2s$, so it has an eigenbasis on the tensor product with eigenvalues $q^w$ and $w \equiv m_{\mathrm{matter}} \pmod 2$. A nonzero map from the spin-$j$ module that commutes with $K$ sends some weight vector, of eigenvalue $q^{2j - 2i}$, to a nonzero vector. Over an integral domain this eigenvalue is then one of the $q^w$, and since $q$ is not a root of unity, $2j - 2i = w$. So $2j \equiv m_{\mathrm{matter}} \pmod 2$.

Comparing the three candidate parity invariants clarifies their exact domains:
- *Two-strand torus family $T(2, k) = \widehat{\sigma_0^k}$ ($B_2$):* $\pi(\sigma_0^k) = 1 \iff 2 \mid k$, so closure component parity ($r = 1$ for odd $k$, $r = 2$ for even $k$) accidentally coincides with $\mathrm{sgn}\,\pi(\sigma_0^k) = (-1)^k$.
- *Ground Hopf :refterm[electron]{#electron-knot} $e_1 = \sigma_0\sigma_1\sigma_0 \in B_3$ versus $\sigma_0^2 \in B_2$:* both close to $T(2,2)$ ($r = 2$), so component parity fails on $e_1$; permutation sign $\mathrm{sgn}(\pi) = (-1)^{s - r}$ already distinguishes $\sigma_0^2$ ($+1$) from $e_1$ ($-1$), yet flips to $(-1)^n = +1$ at even stabilized shells $e_2 \in B_4$ and gives $+1$ on pure three-component Borromean braids ($\pi = \mathrm{id}$, $s = r = 3$).
- *Matter-spinor ribbon twist $(-1)^{m_{\mathrm{matter}}}$:* invariant under integer-spin :refterm[photon]{#photon} curls and internal full twists, classifying $e_1$, all $e_n$, quarks, Borromean nucleons, mesons, and light nuclei uniformly; deriving the spatial screening and $1/n^2$ Coulomb energy coefficient from the two-component Seifert area functional lies beyond the combinatorial braid-word identities proved here.
