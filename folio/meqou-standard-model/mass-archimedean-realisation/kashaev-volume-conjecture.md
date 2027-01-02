The **Kashaev–Murakami–Murakami volume conjecture (KVC)** asserts that, for every
hyperbolic knot $K \subseteq S^3$, that is, for every knot whose complement has a complete hyperbolic structure of finite volume, the Kashaev limit of the colored
Jones polynomial exists and is the hyperbolic volume of the complement,

$$
  \mathrm{Vol}_{\mathrm{hyp}}(S^3 \setminus K)
  \;=\;
  2\pi \cdot \lim_{N \to \infty}
  \frac{\log \lvert J_N(K)\rvert}{N},
  \qquad
  J_N(K)\big\vert_{q = \exp(2\pi i / N)}.
$$

Here $J_N$ is the $N$-dimensional colored Jones polynomial with the value $1$ on the unknot. The volume is a number that [depends only on the knot](#thm:volume-conjecture-well-posed).
The same statement makes sense for a hyperbolic link; it is then an assertion about that link, and not part of the conjecture.

The conjecture says nothing about knots that are not hyperbolic. Their hyperbolic volume is $0$ by convention, but the limit need not be $0$: for a
[connected sum of $d$ figure-eight knots](#thm:coloured-jones-connected-sum-volume) it is $d\,\mathrm{Vol}(4_1)$. That value is $v_3 \lVert S^3 \setminus K \rVert$, the simplicial volume \cite{murakami-murakami2001}, which equals $\mathrm{Vol}_{\mathrm{hyp}}$ on hyperbolic knots and is $0$ on torus knots ([simplicial volume zero](#meqou-geometry-and-mass:prop:torus-link-simplicial-volume-zero)). KVC was conjectured by Kashaev [`kashaev1997`] and reformulated
in terms of the colored Jones polynomial by Murakami–Murakami
[`murakami-murakami2001`]. It is **open in general**. For the Kashaev invariant it is proved for
the figure-eight knot $4_1$ \cite{andersen-hansen2006} and the Borromean
rings \cite{garoufalidis-le-2011, vanderveen2008},
for $5_2$ (\cite{ohtsuki2016}, with [another proof here](#thm:volume-conjecture-five-two)), for the knots $6_1, 6_2, 6_3$
\cite{ohtsuki-yokota2018}, for the hyperbolic knots with seven crossings
\cite{ohtsuki2017-seven-crossings}, and for the twist knots
$\mathcal{K}_p$ with $p \geq 6$ \cite[Cor. 1.4]{chen-zhu-twist-knots-ii-2023}.
The cited proofs give a full asymptotic expansion whose leading term is the
volume together with the Chern–Simons invariant, modulo
$\pi^2\sqrt{-1}\,\mathbb{Z}$. Torus knots are not hyperbolic; for them the
Kashaev invariant [grows at most like $N^{3/2}$](#meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero)
\cite{kashaev-tirkkonen2014}, so the limit is $0$, which is
$v_3 \lVert S^3 \setminus K \rVert$.

For the closed braids that represent [$4_1$, $5_2$](#thm:volume-conjecture-four-one-five-two) and [the Borromean rings](#thm:volume-conjecture-well-posed) the conjecture is
proved here in full: the volume and the polynomials are computed for the same link, and its drawings are compared by a proof.

Inside QOU, KVC is the consistency statement that the archimedean
realisation functor $\tau_{\mathrm{arch}} = \pi_\infty \circ \tau$
([archimedean realization functor](#def:archimedean-realization-functor))
applied to the algebraic quantum volume
([algebraic quantum volume](#meqou-geometry-and-mass:def:algebraic-quantum-volume))
recovers the hyperbolic volume; this is the content of the per-block
[Kashaev as archimedean realization](#rem:kashaev-as-archimedean-realization)
remark.

**KVC as an explicit hypothesis**

KVC is used throughout as an explicit hypothesis. Every downstream
result that depends on it is conditional on KVC — and only on KVC
restricted to the knots involved. Such a result becomes unconditional for a knot family
(figure-eight, torus, etc.) exactly where KVC is actually proved.

The conjecture itself remains open at the level of $\pi_0$ —
no claim of proof is made by stating it as a hypothesis.

**Motivic perspective**

KVC is, in motivic language, a **regulator statement**: the
hyperbolic volume of $S^3 \setminus K$ is the image of a class in
the Bloch group $\mathcal{B}(\mathbb{C})$ under the Borel/Beilinson
regulator $r_\infty$, and the colored Jones polynomial at
$q = \exp(2\pi i / N)$ is the $q$-deformed avatar of that class
[`zagier1986`, `neumann-zagier1985`]. KVC, in this presentation, is
the assertion that the $q$-deformed regulator agrees with the
classical one in the Kashaev limit. The terms of the mass tower are
not defined as such regulator values: they are $q$-dilogarithms at
real arguments. For one or two letters of a braid word they are
[not multiples of the volume of the smoothed link](#prop:short-smoothings-volume-zero),
if the argument is not zero and lies in the range of convergence
given there.

**Two published neighbours of the statement**

Gukov's generalised volume conjecture is a one-parameter family that contains this statement. It predicts the limit of $\log J_N(K, e^{2\pi i/k})/k$ as $N, k \to \infty$ with $N/k$ fixed, as $\tfrac{1}{2\pi}\big(\mathrm{Vol}(l,m) + i\,2\pi^2\,\mathrm{CS}(l,m)\big)$ evaluated on the zero locus of the A-polynomial, and it reduces to the volume conjecture at $m = 1$ \cite[§5.2, eqs. (5.12)--(5.13)]{arxiv-hep-th-0306165v1}. For $4_1$ the source checks the real part of the family \cite[§5.3]{arxiv-hep-th-0306165v1}. The figure-eight case of the conjecture above is therefore the $m = 1$ member of that family.

Baseilhac and Ben Aribi prove a volume-conjecture statement for the quantum hyperbolic invariants $H_N(M,\rho,h_\rho,k_c)$ of the figure-eight complement $M$, for odd $N \ge 3$. For every character $\rho$ on the geometric component and every charge weight, $\lim_{N\to\infty} \tfrac{2\pi}{N}\,\mathrm{Log}\,\lvert H_N\rvert$ equals $\mathrm{Vol}(M)$ when $h_\rho(\lambda_K) \in 2\pi i(2\mathbb{Z}+1)$ and equals $0$ when $h_\rho(\lambda_K) \in 4\pi i\,\mathbb{Z}$, where $\lambda_K$ is the canonical longitude \cite[§1.1, Thm. 1.1]{baseilhac2026}. The limit does not depend on $\rho$. These invariants of the cusped manifold are not the Kashaev invariant of the conjecture: the Kashaev invariant $\langle L\rangle_N$ coincides with the quantum hyperbolic invariant of the pair $(S^3, L)$, and the source relates the invariant of $S^3 \setminus 4_1$ to $\langle 4_1\rangle_N$ only through a discrete Laplace-transform type formula \cite[§1.1 and App. A]{baseilhac2026}. The theorem is therefore a statement about a neighbouring sequence, and it does not supply an instance of the conjecture as stated; whether the parity case (a) holds at a given choice of longitude logarithm is a separate check.
