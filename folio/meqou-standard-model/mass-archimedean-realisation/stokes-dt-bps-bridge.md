Let $K \subseteq S^3$ be a hyperbolic knot and $x$ the holonomy parameter of its state integral. Let $\sigma_1, \dots, \sigma_r$ be the branches of the curve of critical points of the integrand, where $\sigma_1$ belongs to the hyperbolic structure.
The perturbative series at these branches form a vector $\Phi(x;\tau)$. Let $S^+(x;q)$ be the Stokes matrix that relates the Borel sums of $\Phi$ just below the positive real axis and just above the negative real axis, across the singularities on the positive real axis and in the open upper half plane
\cite[§1.4, §2.2, eq.~(33)]{garoufalidis-gu-marino2023peacock}. Let
$$
  \mathrm{Ind}_K(m,\zeta;q) = \sum_{e \in \mathbb{Z}} I_K(m,e)(q)\,\zeta^e
$$
be the rotated $3$d index of the knot complement, where $q = t^2$ and the series are in $t$ \cite{dimofte-gaiotto-gukov2014,garoufalidis-hodgson-rubinstein-segerman2015}.

**Conjecture** \cite[Conjecture~4]{garoufalidis-gu-marino2023peacock}. *There are invertible matrices $L$ and $R$ over $\mathbb{Z}(x, t)$ with*
$$
  S^+(x;q) = L \cdot \Bigl( \mathrm{Ind}_K\bigl(j-i,\, t^{i+j}x;\, q\bigr) \Bigr)_{i,j = 0, \dots, r-1} \cdot R ,
$$
*and the first entry is an index without any factor:*
$$
  S^+_{\sigma_1\sigma_1}(x;q) = \mathrm{Ind}_K(0,x;q) .
$$

**What is assumed.** That $S^+$ exists with entries in $\mathbb{Z}[x^{\pm1}][[q]]$ is part of the conjecture. It needs the Borel transform of $\Phi$ to continue with singularities only at the expected points, which is Conjecture 3(a) and (b) of the source. The
source prints the ring $\mathbb{Z}(x,q)$ in the conjecture and notes later that $t$ has to be allowed \cite[footnote~1, eq.~(199)]{garoufalidis-gu-marino2023peacock}. For $5_2$ it notes that, with the conventions for the index in \cite{beem-dimofte-pasquetti2014}, the second argument is $t^{-(i+j)}x^{-1}$, up to a diagonal prefactor \cite[footnote~2, eq.~(314)]{garoufalidis-gu-marino2023peacock}. By the symmetry $I_K(m,e) = I_K(-m,-e)$ this
exchanges $i$ and $j$, so the order of the indices depends on conventions. The statement about the first entry is not affected.

**What is known**

* *The knots $4_1$ and $5_2$.* The source gives explicit $q$-series for $S^+$ and proves the relation for them \cite[§5.4, §6.4]{garoufalidis-gu-marino2023peacock}. It uses the formula for the index as a sum of products of two holomorphic blocks \cite{beem-dimofte-pasquetti2014}. That these series are the
  Stokes matrices of $\Phi$ is a further conjecture of the source, with numerical evidence \cite[Conjectures~19, 26]{garoufalidis-gu-marino2023peacock}. For $x = 1$ Fantini and Wheeler proved Borel summability for $4_1$ and $5_2$ and computed the Stokes matrices of $4_1$ \cite{fantini-wheeler2024}.
  For one of the two series of $4_1$ [all singularities of the Borel transform](#meqou-geometry-and-mass:thm:figure-eight-borel-all-singularities) are also determined here: the constants are $3$ and the coefficients of $1 - 1/S^+_{11}$ and $-S^+_{21}/S^+_{11}$.
* *The first entry for $4_1$ at $x = 1$.* The sum over the charges of two tetrahedra [is equal to the series $S^+_{11}$ in every degree](#meqou-geometry-and-mass:prop:figure-eight-index-stokes-entry). This is proved without holomorphic blocks.
* *The constants.* The constant $3$ of $4_1$ [comes from two coefficients of index series](#meqou-geometry-and-mass:prop:figure-eight-constant-from-index), $3 = 2 \cdot 1 - (-1)$. The constants $4$ and $-3$ of $5_2$ [come from index sums as well](#meqou-geometry-and-mass:prop:fivetwo-constants-from-index), in a
  normalisation that is an input there.

**The matrix and the Stokes constants.** The Stokes constants are not the entries of $S^+$. The matrix is an ordered product with a factor $1 + S\,x^{\ell}q^{k}E_{\sigma\sigma'}$ for each singularity, where $E_{\sigma\sigma'}$ is a matrix unit. The Stokes constants are the integers $S$ in these factors, and $\sigma = \sigma'$ occurs. They are determined by $S^+$ \cite[Lemma~8]{garoufalidis-gu-marino2023peacock}. For $4_1$ the
constants that belong to the pair $(\sigma_1,\sigma_1)$ are the coefficients of $S^+_{\sigma_1\sigma_1} - 1$, so by the conjecture they are coefficients of the index. For $(\sigma_1,\sigma_2)$ one has to divide by $S^+_{\sigma_1\sigma_1}$ first \cite[eqs.~(189)--(192)]{garoufalidis-gu-marino2023peacock}.

**Stokes constants and BPS states**

The source also conjectures that the Stokes constants are integers that correspond to Donaldson--Thomas invariants and to BPS degeneracies \cite[Conjecture~3(d)]{garoufalidis-gu-marino2023peacock}. It refers to the invariants of Kontsevich and Soibelman, to the degeneracies of Gaiotto, Moore and Neitzke, and to the BPS states of the three-dimensional theory of the knot complement, but it names no category and no lattice of charges. The conjecture above is the more precise form. Its left side is defined as soon as Conjecture 3(a) and (b) holds, and its
right side always when the index exists, because the index is a lattice sum over the tetrahedra of a triangulation and is computed without any Stokes constant.

One may ask for a space whose dimension is the index. As ordinary dimensions this is impossible, since the index can have negative coefficients, as for $4_1$. As an Euler characteristic it is [possible whenever the index sum satisfies a finiteness condition](#meqou-geometry-and-mass:prop:triangulation-states-euler), but the space found in this way depends on the
triangulation. A space of BPS states that depends on the knot alone is not constructed here. For closed three-manifolds such a space is proposed in \cite{gukov-pei-putrov-vafa2017}.

**A different count.** The coloured HOMFLY-PT homology of a knot is related to open BPS states \cite{gukov-stosic2012}, and it gives other numbers. By the conjectural correspondence between knots and quivers \cite{kucharski-reineke-stosic-sulkowski2017} each generator of the homology is a node of a quiver. The quiver of $4_1$ has
five nodes \cite{singh-physrevd108106023}, and $5 = \det(4_1)$. So this count is $5$ and not $3$.
