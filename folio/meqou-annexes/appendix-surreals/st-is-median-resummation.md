**Archimedean specialisation.** The standard-part map $\mathrm{st}$
([standard-part functor](#meqou-foundations:def:surreal-standard-part-functor)) and the median
resummation $\mathcal{L}^{\mathrm{med}}$ of
[Écalle–Borel resummation](#def:ecalle-borel-resummation) compute the
same value wherever both are defined. The identification
is stated here.

Concretely: let $\tilde f$ be a Gevrey-1 transseries whose Borel
transform admits lateral Laplace sums along a Stokes ray. The two
lateral sums $\mathcal{L}^{\theta^\pm}\tilde f$ disagree by exponentially
small terms; the median sum $\mathcal{L}^{\mathrm{med}}\tilde f$ is the
unique real single-valued average. On the surreal side, the same
$\tilde f$ is a transseries in the sense of Berarducci–Mantova
\cite{berarducci-mantova2018}, hence, by composition with surreal germs \cite{berarducci-mantova2019}, evaluates at a positive infinitesimal
(or, for asymptotic-in-$n$ series, at $n = \omega$) to a finite element
of $\mathbf{No}$, and $\mathrm{st}$ projects that element to
$\mathbb{R}$. Selecting the real single-valued representative is
what $\mathrm{st}$ does to the finite surreal value:

$$
  \mathrm{st}\bigl(\tilde f\,\big|_{\,\varepsilon}\bigr)
  \;=\; \mathcal{L}^{\mathrm{med}}\tilde f ,
$$

read as an identity of the two selection rules, not as a new theorem:
each side is the unique real, single-valued value compatible with the
asymptotics of $\tilde f$ (Watson/Nevanlinna–Sokal uniqueness supplies
the analytic half; the valuation quotient
$\mathcal{O}/\mathfrak{m} \cong \mathbb{R}$ supplies the surreal half). A concrete class on which median resummation is proved to exist: for elements of the :refterm[Habiro ring]{#meqou-geometry-and-mass:habiro-ring} that arise from partial theta series through strange identities, the Borel transform of the associated series is resurgent, and its median resummation is analytic on $\mathrm{Re}(x) > 0$ with radial limits at the points $\tfrac{1}{2\pi i}\mathbb{Q}$ of its natural boundary \cite[Thm. 1.2]{crew2023}. A second class: for the holomorphic quantum modular forms $g$ of their Types 4 and 5, $g$ equals the median resummation $\mathcal{S}^{\pi/2}_{\mathrm{med}}$ of its asymptotic expansion at a rational point $-d/c$ \cite[§3.2]{mcspirit-rolen2025}.

**A second condition for transseries.** Watson/Nevanlinna–Sokal uniqueness is a statement about one Borel-summable series. A transseries $\Phi = \sum_{\ell} y^{\ell}\,\varphi_{\ell}(g)$ is a sum over non-perturbative sectors, and its lateral resummation $s_{\pm}(\Phi) = \sum_{\ell} y^{\ell}\,s_{\pm}(\varphi_{\ell})(g)$ is itself an infinite sum that can diverge. Reorganising by fixed power $n$ of the coupling gives the partial series $G_n(y) = \sum_{\ell} a_{n,\ell}\,y^{\ell}$; when all the $G_n$ converge with a common radius $R$, the resummed transseries is expected to converge to a well-defined function, which is proved for non-linear ODEs and is otherwise a heuristic \cite[§§1--2]{arxiv-2302.08363v2}. The identification above is therefore conditional on that convergence, which it uses for a transseries $\tilde f$ in addition to one-series uniqueness. For the figure-eight complement the Andersen–Kashaev state integral is written there as a lateral Borel resummation of an explicit transseries with two :refterm[instanton]{#meqou-foundations:categorical-instanton} towers whose action is the hyperbolic volume $V = 2.029883\ldots$; the partial series factorise as $G^{i}_n(y) = a_n M_i(y)$ with $M_{1,2}$ convergent of radius $1$, so every partial series converges with the same radius \cite[§4]{arxiv-2302.08363v2}. Whether the transseries of the :refterm[aether]{#aether} satisfies the same common-radius condition is not checked here.

Three consequences:

1. **Directionality of the citation graph.** Resurgence-side blocks and
   witnesses (the alien datum, Borel-singularity probes, saddle
   transseries) may cite this result when they take a real value of a
   resummed series; the surreal appendix does not restate the
   analytic machinery.
2. **The Kashaev application.** The volume conjecture is equivalent to
   [a standard-part identity at every infinite index](#prop:kashaev-standard-part).
   Where the Kashaev invariants have a transseries expansion, the identification
   above reads that standard part as the leading term of the median
   resummation.
3. **Scope.** The identification is language-level: it names one
   operation consistently across the two vocabularies. It does not
   enlarge the class of summable series and does not touch the genuinely
   geometric inputs (hyperbolic volume).
