*This remark is a reading, not a result.* The equality $\mathrm{Vol}(S^3 \setminus 4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ is classical \cite{thurston1978}; the model-side statement that is proved is [the figure-eight row](#meqou-geometry-and-mass:prop:b1-figure-8-row-theorem). What is read in here is the middle term below: that this number is *the* depth-2 grouplike value of the [depth correspondence](#conj:gb-depth-period-correspondence), which is a conjecture. The 50-digit computation checks the arithmetic of the classical equality; it does not test the reading.

*The hyperbolic volume of the figure-8 knot $4_1$ embedded in
Bring's genus-4 surface
([Figure-8 knot $4_1$ as illustration of the algebraic / archimedean dichotomy](#rem:figure-8-archimedean-illustration))
equals the standard-part of $2\,\mathrm{Im}\,\mathrm{Li}_2^q$ at the
regular-ideal-tetrahedron shape parameter $z = e^{i\pi/3}$, the
depth-2 grouplike value predicted by
[GS-depth $\leftrightarrow$ Goncharov period-depth correspondence](#conj:gb-depth-period-correspondence):*

$$
  \mathrm{Vol}(S^3 \setminus 4_1)
  \;=\;
  \mathrm{std}\bigl( 2\,\mathrm{Im}\,\mathrm{Li}_2^q(e^{i\pi/3}) \bigr)
  \;=\;
  2\,\mathrm{Cl}_2\!\left(\tfrac{\pi}{3}\right).
$$

**Witness (50-digit precision)**

Computed at 50-digit working precision:

$$
  2\,\mathrm{Cl}_2(\pi/3)
  \;=\;
  2.029{,}883{,}212{,}819{,}307{,}250{,}042{,}405{,}108{,}549{,}040{,}571{,}883\ldots
$$

A SnapPy-precision sanity check via independent Clausen-series
partial sum (2 million terms) agrees to $\sim 13$ digits, matching the
working precision of SnapPy 3.3.2's verified hyperbolic structure.
The 50-digit value is the canonical algebraic computation.

**Depth correspondence**

| Side | Object | Depth |
|---|---|---|
| Algebraic | $2\,\mathrm{Li}_2^q(e^{i\pi/3}) \in G^{(2)}(\mathcal{H}_q)$ | iterated-integral depth $= 2$ |
| Archimedean | $\mathrm{Vol}(4_1) \in \mathcal{P}_2 / \mathcal{P}_1$ | Goncharov period-depth $= 2$ |

A single $\mathrm{Li}_2$ factor on the algebraic side maps to a
single Bloch-regulator class on the geometric side: depth $2 = 2$
match, by construction of the Bloch–Wigner regulator
([bloch2000], [suslin1991]).

**Bring-specific significance**

The figure-8 knot is the canonical knot-theoretic witness for
Bring's surface in this paper
([Non-commutative coordinate ring of Bring's curve](#meqou-foundations:def:brings-coordinate-ring)). Its
3-strand braid word $\sigma_1\sigma_2^{-1}\sigma_1\sigma_2^{-1}$
realises inside the genus-4 handlebody, and amphichirality
$4_1 \cong 4_1^{\,\mathrm{mirror}}$ pins it as a *mass invariant*
rather than a chirality invariant. Two structural facts already in
the paper are consistent with the depth-2 reading:

- The $\pi$ in $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ and the
  $\pi$ in the Bring zero-mode $\alpha_{EM}$ correction
  $2g/(4\pi(g-1))|_{g=4} = 2/(3\pi)$ both arise from pentagon-coherent
  aether data on Bring's surface (cf.
  [Figure-8 knot $4_1$ as illustration of the algebraic / archimedean dichotomy](#rem:figure-8-archimedean-illustration)).
- Both factor through the Bloch--Wigner dilogarithm at a Bring shape
  parameter, corresponding to a depth-2 grouplike element of $\mathcal{H}_q$.

**Cross-reference: deeper-depth Bring instances (open)**

The depth correspondence predicts analogous canonical witnesses at every depth:

| Depth | Bring object | Predicted std-image |
|---|---|---|
| 2 | figure-8 in genus-4 ($4_1$) | $2\,\mathrm{Cl}_2(\pi/3) \approx 2.02988\ldots$ (confirmed) |
| 3 | $\mathrm{Li}_3$ at $\zeta_5$ ($S_5$-natural Bring root of unity) | $\mathrm{Cl}_3(2\pi/5) = \mathrm{Re}\,\mathrm{Li}_3(\zeta_5) \in \mathcal{P}_3/\mathcal{P}_2$; the imaginary part is [Tate-rational](#prop:bring-trilog-imaginary-tate-rational) |
| $n$ | $\mathrm{Li}_n^q$ at the $S_5$-orbit of $\zeta_5$ | weight-$n$ Goncharov motivic period |

**Depth-2 ceiling for hyperbolic 3-manifold volumes.** Every finite-volume
hyperbolic 3-manifold volume expressible as a finite sum of Bloch--Wigner
dilogarithms (such as the figure-8 knot, Borromean rings $= 8G$, and Whitehead
link) lies in period depth 2, with each ideal tetrahedron contributing one
$\mathrm{Li}_2$ factor. Different knots correspond to different shape
parameters at the same depth. A genuine depth-3 witness therefore
requires either (a) a trilog $\mathrm{Li}_3$ at an algebraic argument
or (b) a multiple zeta value such as $\zeta(3)$. A Chern--Simons invariant
does not qualify: it is [the other part of the same dilogarithm value as the
volume](#meqou-geometry-and-mass:thm:finite-volume-rogers-complex-volume), so it has depth 2. The Bring-natural
choice is (a) at the primitive 5th root of unity $\zeta_5$; see
[Bring trilog at $\zeta_5$ as depth-3 grouplike value (50-digit functional-equation cross-validated witness)](#conj:bring-trilog-depth-3-witness).
