On the primary electron braid $e^- = \sigma_0\sigma_1\sigma_0 \in B_3$ ([electron knot](#def:electron-knot)) and its stabilized shell ladder $e_n = \sigma_0\sigma_1\sigma_0\,\sigma_2\cdots\sigma_n \in B_{n+2}$ ([the shell–writhe correspondence](#meqou-empirics:prop:hydrogen-shell-writhe), [electron shells as closed sub-Hopf links](#meqou-empirics:rem:electron-shells-hopf), and [hydrogen orbitals](#meqou-empirics:rem:hydrogen-orbitals)), closing the braid yields a two-component Hopf link rather than a single-component torus knot. Both the $(2\ell + 1)$ subshell multiplicity with electric-dipole selection rules and the fermionic $2\pi$-rotation sign — which [the two-strand torus knot–link rule](#prop:fermion-boson-knot-link) left undecided outside $B_2$ — read directly off the algebraic braid word and its $U_q(\mathfrak{sl}_2)$ spinor representation without invoking single-component normal-bundle Fourier modes or square roots.

*Let $n \ge 1$, let $B_{n+2}$ act on strands $\{0, 1, \dots, n+1\}$ through the canonical permutation homomorphism $\pi \colon B_{n+2} \to \mathfrak{S}_{n+2}$ sending $\sigma_i \mapsto (i, i+1)$ \cite{kassel2008}, and let $R$ be any commutative ring with unit $q \in R^\times$. Then:*

1. ***Exact two-cycle invariance under :refterm[photon]{#photon} curls and internal full twists.*** *The permutation $\pi(e_n)$ fixes strand $1$ uniquely and permutes the remaining $n + 1$ strands in the single $(n+1)$-cycle $(0, 2, 3, \dots, n+1)$, partitioning $\{0, \dots, n+1\}$ into $r = 2$ disjoint cycles of lengths $1$ and $n + 1$ with permutation sign $\mathrm{sgn}\,\pi(e_n) = (-1)^n$. Appending any sequence of $\ell$ internal full-twist pairs $\sigma_{i_1}^2 \cdots \sigma_{i_\ell}^2$, each with $\pi(\sigma_i^2) = 1$ \cite{kassel2008}, produces a decorated positive word $w_{n,\ell} \in B_{n+2}$ of strand count $s = n + 2$ and crossing count $c = n + 2 + 2\ell$ with identical permutation $\pi(w_{n,\ell}) = \pi(e_n)$ ($r = 2$).*

2. ***Genus, first Betti number and shell sum from the two Euler relations.*** *Let $s = n + 2$, $c = n + 2 + 2\ell$ and $r = 2$, and let $g, b_1 \in \mathbb{N}$ satisfy*

$$s - c = 2 - 2g - r, \qquad 1 - b_1 = s - c.$$

*Then $g = \ell$ and $b_1 = 2\ell + 1$; in particular $g = 0$ and $b_1 = 1$ at $\ell = 0$. Moreover $\sum_{\ell=0}^{n-1}(2\ell + 1) = n^2$. For crossing counts $c, c' \ge s$ of the same parity as $s$, put $g = (c - s)/2$ and $g' = (c' - s)/2$: then $\lvert c' - c\rvert = 2$ if and only if $\lvert g' - g\rvert = 1$, and in that case $(-1)^{g'} = -(-1)^g$.*

3. ***Denominator- and root-free Chebyshev shell :refterm[transfer matrix]{#transfer-matrix-operator} over $R$.*** *The $2 \times 2$ photon–electron transfer matrix*

$$
  T_{\gamma e}(q) \;=\; \begin{pmatrix} q - q^{-1} & 1 \\ 1 & 0 \end{pmatrix} \;\in\; \mathrm{Mat}_2(R)
$$

*has $\det T_{\gamma e}(q) = -1$, trace $q - q^{-1}$, exact square discriminant $(q - q^{-1})^2 + 4 = (q + q^{-1})^2$, factored Hecke annihilator $\bigl(T_{\gamma e}(q) - q I_2\bigr)\bigl(T_{\gamma e}(q) + q^{-1} I_2\bigr) = 0$ (eigenvalues $q$ and $-q^{-1}$ in $R$), and exact shell-amplitude recurrence $\widehat{V}(k + 2) = (q - q^{-1})\widehat{V}(k + 1) + \widehat{V}(k)$ for $\widehat{V}(k) = (T_{\gamma e}(q)^k v_0)_0$.*

4. ***Sign of the spins reached by the Clebsch–Gordan rule.*** *Say that $c \in \mathbb{N}$ is admissible for $a, b \in \mathbb{N}$ if $c \le a + b$, $a \le b + c$, $b \le a + c$ and $c \equiv a + b \pmod 2$, and that $2j$ is reached from a finite list of natural numbers if it is obtained from $0$ by coupling the entries one at a time through admissible triples. If $2j$ is reached from a list of $m$ entries equal to $1$ and any number of even entries, then $(-1)^{2j} = (-1)^m$ in $R$. Both $1$ and $3$ are reached from $(1, 1, 1)$.*

**The surface.** Seifert's algorithm \cite{seifert1935}, in the braid form of \cite{bennequin1983}, gives the closure of $w_{n,\ell}$ a surface made of $s$ disks and $c$ half-twisted bands. It is connected, because every generator of $B_{n+2}$ occurs in the word, and it has $r = 2$ boundary circles by item 1. For such a surface the two relations of item 2 hold, with $g$ its genus and $b_1$ the rank of its first homology. So this surface has genus $\ell$ and first Betti number $2\ell + 1$.

**The modules.** For generic $q$ the admissible triples are the Clebsch–Gordan rule for the irreducible $U_q(\mathfrak{sl}_2)$-modules \cite{kassel1995}: $V_j$ is a summand of $V_{j_1} \otimes V_{j_2}$ exactly when $2j$ is admissible for $2j_1, 2j_2$. So every summand of $V_{1/2}^{\otimes m}$ tensored with integer-spin modules has sign $(-1)^m$, which is read as its $2\pi$-rotation sign \cite{reshetikhin-turaev1990}.

**Reading: particles and nuclei.** Counting spin-$1/2$ strands gives $-1$ for $e_1$ and every $e_n$ ($m = 3$), for a quark ($3$), for a nucleon ($3$ or $9$) and for ${}^3\mathrm{He}$ and ${}^3\mathrm{H}$ ($9$ or $27$). It gives $+1$ for the photon ($0$), a meson ($6$), ${}^2\mathrm{H}$ ($6$ or $18$) and ${}^4\mathrm{He}$ ($12$ or $36$). Internal full twists do not change the strand count. The strand counts are the model's assignments.
