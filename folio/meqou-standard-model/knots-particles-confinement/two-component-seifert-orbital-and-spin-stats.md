On the primary electron braid $e^- = \sigma_0\sigma_1\sigma_0 \in B_3$ ([electron knot](#def:electron-knot)) and its stabilized shell ladder $e_n = \sigma_0\sigma_1\sigma_0\,\sigma_2\cdots\sigma_n \in B_{n+2}$ ([the shell–writhe correspondence](#meqou-empirics:conj:hydrogen-shell-writhe), [electron shells as closed sub-Hopf links](#meqou-empirics:rem:electron-shells-hopf), and [hydrogen orbitals](#meqou-empirics:rem:hydrogen-orbitals)), closing the braid yields a two-component Hopf link rather than a single-component torus knot. Both the $(2\ell + 1)$ subshell multiplicity with electric-dipole selection rules and the fermionic $2\pi$-rotation sign — which [the two-strand torus knot–link rule](#prop:fermion-boson-knot-link) left undecided outside $B_2$ — read directly off the algebraic braid word and its $U_q(\mathfrak{sl}_2)$ spinor representation without invoking single-component normal-bundle Fourier modes or square roots.

*Let $n \ge 1$, let $B_{n+2}$ act on strands $\{0, 1, \dots, n+1\}$ through the canonical permutation homomorphism $\pi \colon B_{n+2} \to \mathfrak{S}_{n+2}$ sending $\sigma_i \mapsto (i, i+1)$ \cite{kassel2008}, and let $R$ be any commutative ring with unit $q \in R^\times$. Then:*

1. ***Exact two-cycle invariance under :refterm[photon]{#photon} curls and internal full twists.*** *The permutation $\pi(e_n)$ fixes strand $1$ uniquely and permutes the remaining $n + 1$ strands in the single $(n+1)$-cycle $(0, 2, 3, \dots, n+1)$, partitioning $\{0, \dots, n+1\}$ into $r = 2$ disjoint cycles of lengths $1$ and $n + 1$ with permutation sign $\mathrm{sgn}\,\pi(e_n) = (-1)^n$. Appending any sequence of $\ell$ internal full-twist pairs $\sigma_{i_1}^2 \cdots \sigma_{i_\ell}^2$, each with $\pi(\sigma_i^2) = 1$ \cite{kassel2008}, produces a decorated positive word $w_{n,\ell} \in B_{n+2}$ of strand count $s = n + 2$ and crossing count $c = n + 2 + 2\ell$ with identical permutation $\pi(w_{n,\ell}) = \pi(e_n)$ ($r = 2$).*

2. ***Seifert genus $g = \ell$, first Betti rank $b_1 = 2\ell + 1$, $n^2$ multiplicity, and $\Delta\ell = \pm 1$ selection rules.*** *On the connected Seifert surface $\Sigma_{n,\ell}$ built from $s = n + 2$ Seifert disks and $c = n + 2 + 2\ell$ half-twisted bands (Seifert's algorithm \cite{seifert1935}, in the braid form of \cite{bennequin1983}), the Euler characteristic $\chi(\Sigma_{n,\ell}) = s - c = -2\ell = 2 - 2g - r$ ($r = 2$) determines the Seifert genus and integral first Betti rank directly from $(s, c)$:*

$$
  g(\Sigma_{n,\ell}) \;=\; \frac{c - s}{2} \;=\; \ell,
  \qquad
  b_1(\Sigma_{n,\ell}) \;=\; \mathrm{rank}\,H_1(\Sigma_{n,\ell}; \mathbb{Z}) \;=\; 1 - \chi(\Sigma_{n,\ell}) \;=\; c - s + 1 \;=\; 2\ell + 1,
$$

*with $g = 0$ and $b_1 = 1$ (an annulus) on the undecorated curl word $e_n$. Summing $b_1(\Sigma_{n,\ell}) = \lvert\{-\ell, \dots, +\ell\}\rvert = 2\ell + 1$ across the $n$ subshells $0 \le \ell \le n - 1$ gives*

$$
  \sum_{\ell=0}^{n-1} b_1(\Sigma_{n,\ell}) \;=\; \sum_{\ell=0}^{n-1} (2\ell + 1) \;=\; n^2,
  \qquad
  2 \sum_{\ell=0}^{n-1} (2\ell + 1) \;=\; 2n^2,
$$

*and inserting or resolving a single internal full-twist pair ($\lvert c' - c\rvert = 2$ at fixed $s$ and $r = 2$) holds if and only if $\lvert g' - g\rvert = 1$ ($\Delta\ell = \pm 1$, forbidding $\Delta\ell = 0$ and $\lvert\Delta\ell\rvert \ge 2$) while negating spatial parity $(-1)^{g'} = -(-1)^g$.*

3. ***Denominator- and root-free Chebyshev shell :refterm[transfer matrix]{#transfer-matrix-operator} over $R$.*** *The $2 \times 2$ photon–electron transfer matrix*

$$
  T_{\gamma e}(q) \;=\; \begin{pmatrix} q - q^{-1} & 1 \\ 1 & 0 \end{pmatrix} \;\in\; \mathrm{Mat}_2(R)
$$

*has $\det T_{\gamma e}(q) = -1$, trace $q - q^{-1}$, exact square discriminant $(q - q^{-1})^2 + 4 = (q + q^{-1})^2$, factored Hecke annihilator $\bigl(T_{\gamma e}(q) - q I_2\bigr)\bigl(T_{\gamma e}(q) + q^{-1} I_2\bigr) = 0$ (eigenvalues $q$ and $-q^{-1}$ in $R$), and exact shell-amplitude recurrence $\widehat{V}(k + 2) = (q - q^{-1})\widehat{V}(k + 1) + \widehat{V}(k)$ for $\widehat{V}(k) = (T_{\gamma e}(q)^k v_0)_0$.*

4. ***Reshetikhin–Turaev $2\pi$-ribbon twist and spin–statistics across matter–boson composites.*** *In $U_q(\mathfrak{sl}_2)$ representation theory \cite{reshetikhin-turaev1990,kassel1995}, let $\varepsilon_{2\pi}(2j) = (-1)^{2j} \in R$ be the topological $2\pi$-ribbon twist sign on spin-$j$ irreducibles ($2j \in \mathbb{N}$). Clebsch–Gordan admissibility $2j \equiv 2j_1 + 2j_2 \pmod 2$ makes $\varepsilon_{2\pi}$ multiplicative across tensor products. So, if $R$ is an integral domain and $q$ is not a root of unity, every irreducible summand $V_j$ occurring in $V_{1/2}^{\otimes m_{\mathrm{matter}}} \otimes \bigotimes_{r} V_{s_r}$ ($s_r \in \mathbb{N}$ integer-spin gauge or curl bosons) satisfies*

$$
  \varepsilon_{2\pi}(2j) \;=\; (-1)^{m_{\mathrm{matter}}} \;\in\; R,
$$

*depending solely on the fundamental spinor-strand count $m_{\mathrm{matter}}$ and remaining invariant under adjoining all $n - 1$ spin-$1$ photon curls on $e_n$ and all $\ell$ internal full twists. Over $\mathbb{Z}$, this assigns $-1$ (fermion) to $e_1 \in B_3$ (both $V_{1/2}$ hook and $V_{3/2}$ quartet channels of $V_{1/2}^{\otimes 3}$), to every excited shell $e_n$, to individual quarks ($m_{\mathrm{matter}} = 3$), to three-component Borromean nucleons ($3$ quarks or $9$ sub-strands), and to ${}^3\mathrm{He}$ / ${}^3\mathrm{H}$ ($9$ or $27$), while assigning $+1$ (boson) to spin-$1$ photons ($m_{\mathrm{matter}} = 0$), quark–antiquark mesons ($6$), ${}^2\mathrm{H}$ ($6$ or $18$), and ${}^4\mathrm{He}$ ($12$ or $36$).*
