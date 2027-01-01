> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:thm:q-pochhammer-residue-holomorphic-blocks](#meqou-geometry-and-mass:thm:q-pochhammer-residue-holomorphic-blocks); here we record its Standard Model reading.

**From tetrahedron state integrals to formal $q$-series blocks**

On Thurston's ideal triangulation of the figure-eight complement $S^3 \setminus 4_1$ into [two regular ideal tetrahedra](#meqou-geometry-and-mass:thm:figure-eight-complement), the dihedral angle structure examined in [the ideal-tetrahedron law of sines](#meqou-geometry-and-mass:thm:ideal-tetrahedron-law-of-sines) acquires a quantum counterpart in the Andersen–Kashaev state integral \cite{andersen-kashaev2014}. Closing the integration contour in the upper half-plane evaluates each single-tetrahedron Faddeev quantum-dilogarithm factor via simple-pole residues at $X = q^{-m}$ ($m \ge 0$) (and the two-tetrahedron $4_1$ integrand via double-pole residues \cite[§1.3, §2.1]{garoufalidis-kashaev2017}), factoring the partition function into a bilinear pairing of holomorphic blocks \cite{beem-dimofte-pasquetti2014,garoufalidis-kashaev2017}.

Both the pole-residue factorization of a single ideal tetrahedron and the Stokes ray-crossing invariance of the two-vacuum block pairing are purely ring-theoretic identities: neither requires analytic continuation, contour estimates, or division in a field.

*Let $R$ be a commutative ring, let $q \in R^\times$ be a unit, and write $(a;q)_n = \prod_{k=0}^{n-1}(1 - a q^k)$ and $(q;q)_n = \prod_{k=1}^n (1 - q^k)$. Then:*

1. *For every integer $0 \le m \le M$, the truncated $q$-Pochhammer product splits at its $m$-th factor as $(X;q)_{M+1} = (1 - X q^m)\prod_{j \neq m}(1 - X q^j)$, and evaluating the punctured product at $X = q^{-m}$ satisfies*

$$
  q^{m(m+1)/2} \prod_{\substack{0 \le j \le M \\ j \neq m}} \bigl(1 - q^{j-m}\bigr)
  \;=\;
  (-1)^m \,(q;q)_m \,(q;q)_{M-m}.
$$

2. *Across the two ideal tetrahedra of $4_1$, squaring the single-tetrahedron residue factor $\bigl((-1)^m q^{m(m+1)/2},\, (q;q)_m\bigr)$ cancels the alternating sign and doubles the triangular exponent $2\binom{m+1}{2} = m(m+1)$, giving the two-tetrahedron summand $q^{m(m+1)}/(q;q)_m^2$; twisting by one Chern–Simons quadratic framing factor $(-1)^m q^{-m(m+1)/2}$ gives $(-1)^m q^{m(m+1)/2}/(q;q)_m^2$, the Hahn–Exton $q$-Bessel ($\nu = 0$, $x = 1$) summand, which is also the Garoufalidis–Kashaev series summand \cite{garoufalidis-kashaev2015,garoufalidis-kashaev2017}.*

3. *In the formal power-series ring $R[[q]]$, for every pair of two-component block vectors $B, \widetilde{B} \in R[[q]]^2$ and every unimodular Stokes matrix $S \in \mathrm{SL}_2(R[[q]])$, the bilinear pairing*

$$
  \langle B, \widetilde{B}\rangle \;=\; B_0 \widetilde{B}_0 + B_1 \widetilde{B}_1
$$

*is strictly invariant under the simultaneous covariant jump $B \mapsto B S$ and contravariant dual jump $\widetilde{B} \mapsto S^{-1}\widetilde{B}$, composes functorially across multiple Stokes walls, and specializes at the leading $q^0$ shear $S^+(0) = \begin{pmatrix} 1 & 3 \\ 0 & 1 \end{pmatrix}$ of $4_1$ to the block jump $(B_0, B_1) \mapsto (B_0,\, 3 B_0 + B_1)$ with unchanged state-integral sum.*

**Elimination of the sign and half-integer power by the two-tetrahedron square**

In the punctured product at $X = q^{-m}$, the $m$ factors with $0 \le j < m$ carry negative exponents $j - m = -(m - j)$. Re-indexing by $r = m - j \in \{1, \dots, m\}$ and multiplying by $q^{\sum_{r=1}^m r} = q^{m(m+1)/2}$ turns each factor $q^r(1 - q^{-r}) = -(1 - q^r)$ into a factor of $(-1)^m (q;q)_m$, while the remaining $M - m$ factors with $j > m$ immediately assemble into $(q;q)_{M-m}$. At low pole indices $m = 0, 1, 2$, the normalized single-tetrahedron residue numerator $(-1)^m q^{m(m+1)/2}$ takes the values $1$, $-q$, and $q^3$.

For a single ideal tetrahedron, the triangular exponent $m(m+1)/2$ introduces half-integer framing phases under modular transformations. Because Thurston's triangulation of $S^3 \setminus 4_1$ glues two ideal tetrahedra symmetrically, the residue contribution at pole index $m$ enters squared:

$$
  \Bigl((-1)^m q^{m(m+1)/2}\Bigr)^2 \;=\; (-1)^{2m} q^{2 \cdot m(m+1)/2} \;=\; q^{m(m+1)},
  \qquad
  \bigl((q;q)_m\bigr)^2 \;=\; (q;q)_m^2.
$$

The resulting summand $q^{m(m+1)}/(q;q)_m^2$ is the two-tetrahedron building block of the Dimofte–Gaiotto–Gukov three-dimensional index \cite{dimofte-gaiotto-gukov2013}. Multiplying by a single framing unit $(-1)^m q^{-m(m+1)/2}$ restores the alternating sign and single triangular exponent of the Garoufalidis–Kashaev series $g_0(q) = \sum_{m=0}^\infty (-1)^m q^{m(m+1)/2}/(q;q)_m^2$ associated with the geometric conjugate flat connections of $4_1$.

**Unimodular Stokes invariance across sector walls**

When the complex Planck parameter rotates across a Stokes ray, individual Borel-resummed holomorphic blocks jump by integer- or $q$-series-valued multiples of adjacent flat-connection blocks, encoded by an element $S \in \mathrm{SL}_2(R[[q]])$. Writing $B$ as a row vector and $\widetilde{B}$ as a column vector over $R[[q]]$, associative matrix multiplication together with $S S^{-1} = I_2$ gives

$$
  (B S)\bigl(S^{-1}\widetilde{B}\bigr) \;=\; B \bigl(S S^{-1}\bigr) \widetilde{B} \;=\; B \widetilde{B}.
$$

At the figure-eight Stokes constant $3$, the upper shear $S^+(0) = \begin{pmatrix} 1 & 3 \\ 0 & 1 \end{pmatrix}$ shifts $B_1 \mapsto 3 B_0 + B_1$ while its inverse shifts $\widetilde{B}_0 \mapsto \widetilde{B}_0 - 3\widetilde{B}_1$, so the cross-terms $+3 B_0 \widetilde{B}_1$ and $-3 B_0 \widetilde{B}_1$ cancel identically in $B_0 \widetilde{B}_0 + B_1 \widetilde{B}_1$.

**Scope**

The state-integral decomposition of hyperbolic knot complements is due to Andersen and Kashaev \cite{andersen-kashaev2014}, the $q$-series blocks of $4_1$ to Garoufalidis and Kashaev \cite{garoufalidis-kashaev2015,garoufalidis-kashaev2017}, and the general holomorphic-block factorization of three-dimensional gauge theories to Beem, Dimofte, and Pasquetti \cite{beem-dimofte-pasquetti2014}. What is isolated here is the exact commutative-ring content of those constructions: finite punctured-product factorization at $X = q^{-m}$, cancellation of sign and half-integer triangular parity across two tetrahedra, and $\mathrm{SL}_2(R[[q]])$ invariance of the bilinear block pairing.

Nothing in this algebraic identity establishes analytic convergence of Faddeev's contour integral, or Borel summability of asymptotic saddle expansions; nor does it address Kashaev's volume conjecture for general knots.
