Let $\Gamma$ be the vertex graph of the regular map $\{5,4\}$ of :refterm[Bring's surface]{#meqou-foundations:brings-surface}, with $V = 30$, $E = 60$ and $F = 24$, and let $\Gamma^{*}$ be its dual, with one vertex for each pentagon. The explicit spanning tree used for the first cohomology and for the non-abelian Stokes traversal is one instance of a **tree–cotree decomposition** \cite{eppstein2003}. Choose a spanning tree $T$ of $\Gamma$ ($V - 1 = 29$ edges) and a spanning tree $C$ of $\Gamma^{*}$ that uses none of the edges dual to $T$ ($F - 1 = 23$ edges). Exactly
$$
  E - (V - 1) - (F - 1) = 2 - \chi = 2g = 8
$$
edges remain, and their fundamental cycles give a basis of $H_1$.

By Kirchhoff's matrix-tree theorem \cite{biggs1993}, the number of spanning trees is the product of the nonzero Laplace eigenvalues divided by the number of vertices. For $\Gamma$, whose spectrum is given in [the discrete sunset](#prop:bring-discrete-sunset), this is
$$
  \tau(\Gamma) = \tfrac{1}{30}\, 2^{11}\, 4^{5}\, 5^{4}\, 6^{5}\, 7^{4} = 2^{25}\, 3^{4}\, 5^{3}\, 7^{4}.
$$
The dual graph is $5$-regular, and its Laplacian $\Delta_{\Gamma^{*}} = d_1 d_1^{\mathsf T}$ satisfies
$$
  \Delta_{\Gamma^{*}}\,(\Delta_{\Gamma^{*}} - 4)(\Delta_{\Gamma^{*}} - 6)(\Delta_{\Gamma^{*}} - 10)\,(\Delta_{\Gamma^{*}}^{2} - 10\,\Delta_{\Gamma^{*}} + 20) = 0,
$$
with no factor redundant. The power traces $\operatorname{tr}\Delta_{\Gamma^{*}}^{k} = 24, 120, 720, 4800, 34560$ ($k = 0, \dots, 4$) then fix the multiplicities, so the spectrum is $\{0, 4^{5}, 6^{5}, 10, (5 - \sqrt{5})^{6}, (5 + \sqrt{5})^{6}\}$. Under $S_5$ the eigenspaces are the trivial type, $[3,2]$, $[2,2,1]$, the sign, and $[3,1,1]$ for each of the conjugate pair $5 \pm \sqrt{5}$. The golden pair is the only irrational part of either spectrum. Hence $\tau(\Gamma^{*}) = \tfrac{1}{24}\, 4^{5}\, 6^{5}\, 10 \cdot 20^{6} = 2^{25}\, 3^{4}\, 5^{7}$. For a planar map the two counts agree, because $T \mapsto$ (the complement of $T$, dualised) is a bijection. At genus $4$ they differ, and the ratio is exactly
$$
  \frac{\tau(\Gamma)}{\tau(\Gamma^{*})} = \Bigl(\frac{7}{5}\Bigr)^{4}.
$$
The prime $7$ enters $\tau(\Gamma)$ only through the eigenvalue $7$ of $\Delta_\Gamma$ on the four-dimensional type $[2,1^3]^-$, and the dual spectrum has no counterpart. Whether this ratio has a cohomological meaning is an open question.

**Top-down algebraic uniqueness and convention invariance on Bring's tessellation.** Four uncounted structural identifications and three conventions satisfy exact algebraic locks independent of downstream phenomenology: (i) the genus-bounded torus-link window $0 < k - 1 < 4$ uniquely selects $k \in \{2, 3, 4\}$ with genus sum $1 + 2 + 3 = 6 = -\chi(\Sigma_4)$ and strict quantum-dimension ordering $[4]_q < [6]_q < [8]_q$; (ii) the $\{5, 4\}$ tessellation of Bring's surface satisfies $30 - 60 + 24 = -6$, $S_5$ flag transitivity $5 \times 24 = 120$, and the shared-lid axis-cut value $144/[2]_q$; (iii) commutator collapse on $\Lambda^3 W$ and $1 + 1$-dimensional hyperbolic boost invariance $(c_h E - s_h p)^2 - (-s_h E + c_h p)^2 = E^2 - p^2$ lock the inertial readout up to uniform scale; and (iv) observable combinations are strictly invariant under the root swap $q \leftrightarrow q^{-1}$ on the bar-even subring $\mathbb{Z}[\delta]$ (with $\mathfrak{sl}_N$ Markov shift $z_N(q) - h = z_N(q^{-1})$ for $N = 2, 3, 5$), under binary charge-sign reflection $\varepsilon \mapsto -\varepsilon$ ($\varepsilon^2 = 1$, $\dim\Lambda^{\mathrm{even}} \mathbf{5} = \dim\Lambda^{\mathrm{odd}} \mathbf{5} = 16$), and under ribbon-Markov normalization changes $z_{\mathrm{OJ}} = (-q^3)\,z$.
