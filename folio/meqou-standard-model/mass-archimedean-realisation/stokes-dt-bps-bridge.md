Let $K \subseteq S^3$ be a hyperbolic knot and $x$ the holonomy parameter of its state integral. Let $\sigma_1, \dots, \sigma_r$ be the branches of the curve of critical points of the integrand, where $\sigma_1$ belongs to the hyperbolic structure.
The perturbative series at these branches form a vector $\Phi(x;\tau)$. Let $S^+(x;q)$ be the Stokes matrix that relates the Borel sums of $\Phi$ just below the positive real axis and just above the negative real axis, across the singularities of the upper half plane
\cite[§1.4, §2.2, eq.~(33)]{garoufalidis-gu-marino2023peacock}. Let
$$
  \mathrm{Ind}_K(m,\zeta;q) = \sum_{e \in \mathbb{Z}} I_K(m,e)(q)\,\zeta^e
$$
be the rotated $3$d index of the knot complement \cite{dimofte-gaiotto-gukov2014,garoufalidis-hodgson-rubinstein-segerman2015}.

**Conjecture** \cite[Conjecture~4]{garoufalidis-gu-marino2023peacock}. *There are invertible matrices $L$ and $R$ over $\mathbb{Z}(x, q^{1/2})$ with*
$$
  S^+(x;q) = L \cdot \Bigl( \mathrm{Ind}_K\bigl(j-i,\, q^{(i+j)/2}x;\, q\bigr) \Bigr)_{i,j = 0, \dots, r-1} \cdot R ,
$$
*and the first entry is an index without any factor:*
$$
  S^+_{\sigma_1\sigma_1}(x;q) = \mathrm{Ind}_K(0,x;q) .
$$

**What is assumed.** That $S^+$ exists with entries in $\mathbb{Z}[x^{\pm1}][[q]]$ is part of the conjecture. It needs the Borel transform of $\Phi$ to continue with singularities only at the expected points, which is Conjecture 3(a) and (b) of the source. The
source prints the ring $\mathbb{Z}(x,q)$ in the conjecture and notes later that $q^{1/2}$ has to be allowed \cite[footnote to eq.~(199)]{garoufalidis-gu-marino2023peacock}.

**What is known**

* *The knots $4_1$ and $5_2$.* The source gives explicit $q$-series for $S^+$ and proves the relation for them \cite[§5.4, §6.4]{garoufalidis-gu-marino2023peacock}. It uses the formula for the index as a sum of products of two holomorphic blocks \cite{beem-dimofte-pasquetti2014}. That these series are the
  Stokes matrices of $\Phi$ is a further conjecture of the source, with numerical evidence. For $x = 1$ Fantini and Wheeler proved Borel summability and computed Stokes matrices \cite{fantini-wheeler2024}, and for $4_1$ the first column of $S^+$ is shown to consist of Stokes data [in this work](#meqou-geometry-and-mass:thm:figure-eight-borel-all-singularities).
* *The first entry for $4_1$ at $x = 1$.* The sum over the charges of two tetrahedra [is equal to the series $S^+_{11}$ in every degree](#meqou-geometry-and-mass:prop:figure-eight-index-stokes-entry). This is proved without holomorphic blocks.
* *The constants.* The constant $3$ of $4_1$ [comes from two coefficients of index series](#meqou-geometry-and-mass:prop:figure-eight-constant-from-index), $3 = 2 \cdot 1 - (-1)$. The constants $4$ and $-3$ of $5_2$ [come from index sums as well](#meqou-geometry-and-mass:prop:fivetwo-constants-from-index), in a
  normalisation that is an input there.

**The matrix and the Stokes constants.** The Stokes constants are not the entries of $S^+$. The matrix is an ordered product of elementary matrices, one for each singularity, and the constants are the off-diagonal entries of these factors. They are determined by $S^+$ \cite[Lemma~8]{garoufalidis-gu-marino2023peacock}. For $4_1$ the
constants that belong to the pair $(\sigma_1,\sigma_1)$ are the coefficients of $S^+_{\sigma_1\sigma_1} - 1$, so by the conjecture they are coefficients of the index. For $(\sigma_1,\sigma_2)$ one has to divide by $S^+_{\sigma_1\sigma_1}$ first \cite[eqs.~(189)--(192)]{garoufalidis-gu-marino2023peacock}.

**Stokes constants and BPS states**

The source also conjectures that the Stokes constants are integers that correspond to Donaldson--Thomas invariants and to BPS degeneracies \cite[Conjecture~3(d)]{garoufalidis-gu-marino2023peacock}. It does not say which Donaldson--Thomas theory or which charge belongs to a given constant. The conjecture above is the form in which both
sides are defined, because the index is a lattice sum over the tetrahedra of a triangulation and is computed without any Stokes constant.

One may ask for a space whose dimension is the index. As ordinary dimensions this is impossible, since the index has negative coefficients. As an Euler characteristic it is [possible for every triangulation](#meqou-geometry-and-mass:prop:triangulation-states-euler), but the space found in this way depends on the
triangulation. A space of BPS states that depends on the knot alone is not constructed here. For closed three-manifolds such a space is proposed in \cite{gukov-pei-putrov-vafa2017}.

**A different count.** The coloured HOMFLY-PT homology of a knot is related to open BPS states \cite{gukov-stosic2012}, and it gives other numbers. By the correspondence between knots and quivers \cite{kucharski-reineke-stosic-sulkowski2017} each generator of the homology is a node of a quiver. The quiver of $4_1$ has
five nodes \cite{singh-physrevd108106023}, and $5 = \det(4_1)$. So these open BPS states do not count the constant $3$.
