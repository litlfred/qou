The figure-eight knot $4_1$ (the Higgs mass mechanism) is amphichiral: it is isotopic to its mirror image. Indeed $4_1$ is the closure of $(\sigma_0\sigma_1^{-1})^2$, and its mirror image is the closure of $(\sigma_0^{-1}\sigma_1)^2$. Conjugation by $\Delta = \sigma_0\sigma_1\sigma_0$ exchanges $\sigma_0$ and $\sigma_1$ and turns this into $(\sigma_1^{-1}\sigma_0)^2$, which is conjugate to $(\sigma_0\sigma_1^{-1})^2$ by $\sigma_1$; and conjugate braids have [isotopic closures](#meqou-foundations:prop:markov-theorem). Edward Witten analysed this symmetry in complex Chern--Simons theory \cite[§5.3]{witten2011}. The symmetry shows in three of its invariants:

1. Its colored Jones polynomials are fixed by the :refterm[bar-involution]{#meqou-foundations:bar-involution} $q \mapsto q^{-1}$:
   $$
     J_N(4_1; q) = J_N(4_1; q^{-1}) \qquad (\forall N).
   $$
   This is an identity of Laurent polynomials, so it holds over any commutative ring with a bar-involution.
2. Its Chern--Simons invariant is $0$ modulo $\pi^2$, [as its ideal triangulation shows](#meqou-geometry-and-mass:prop:figure-eight-cs-vanishing). So its complex volume $\mathbb{V}(4_1) = \mathrm{Vol}(4_1) + i\,\mathrm{CS}(4_1)$ is real:
   $$
     \mathrm{CS}(4_1) = 0,
     \qquad
     \mathbb{V}(4_1) = \mathrm{Vol}(4_1) \approx 2.0299.
   $$
3. Its invariant trace field $\mathbb{Q}(\sqrt{-3})$ and invariant quaternion algebra are closed under complex conjugation, as the amphicheirality criterion of Walter D. Neumann and Alan W. Reid requires \cite[§3.2, Prop.~3.4]{neumann-reid}.

Item 2 does not use the volume conjecture. The complex volume is the asymptotic growth rate of $J_N(4_1; e^{2\pi i/N})$ in the normalisation of Rinat M. Kashaev \cite{kashaev1997} and Hitoshi Murakami and Jun Murakami \cite[Theorem~4.9, Conjecture~5.1]{murakami-murakami2001}, with its complexification in \cite{murakami-murakami-okamoto-takata-yokota2002}. Under that conjecture, item 1 and item 2 are two faces of the same symmetry, but item 2 is proved here from the geometry. A reading of this result for the decay sector is in [the self-dual Higgs remark](#rem:self-dual-higgs-real-volume-reading).
