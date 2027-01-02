The figure-8 knot $4_1$ is the hyperbolic knot whose complement has the smallest volume
\cite{cao-meyerhoff2001} and illustrates the
dual existence implied by
[Uniqueness of the archimedean realization functor (Bloch-Suslin pentagon, conditional)](#prop:archimedean-functor-uniqueness):
*algebraic / motivic in the :refterm[aether]{#meqou-annexes:aether}, transcendental in the
laboratory*.

**Embedding in :refterm[Bring's surface]{#meqou-foundations:brings-surface}.** The figure-8 knot embeds smoothly
into Bring's surface (genus $4$) as the amphichiral mass mechanism.
Its braid word $\sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1}$ realises
on $3$ strands and the braid closure reproduces $4_1$ inside the
genus-$4$ handlebody. The amphichirality
$4_1 \cong 4_1^{\,\text{mirror}}$, equivalently invariance under
the :refterm[bar involution]{#meqou-foundations:bar-involution} $q \mapsto q^{-1}$, is what selects the
figure-8 as a *mass* invariant rather than a chirality invariant.

**Pre-archimedean (aether) representation.**
On the algebraic side, $4_1$ has a rigorous motivic
representation via its :refterm[Hecke normal form]{#meqou-foundations:hecke-normal-form}. The
[algebraic quantum volume](#meqou-geometry-and-mass:def:algebraic-quantum-volume) of $4_1$
is a finite product of Laurent polynomials. In spite of its name it is not
a volume of a space, and it is not [the volume form or the quantum size of a
strand](#meqou-foundations:rem:link-diagram-conventions). It is

$$
  \mathrm{Vol}_q(4_1)
  \;=\;
  \prod_{i=0}^{2} \hat{V}_i(q)
  \;\in\;
  \mathbb{Z}[q^{\pm 1/2}],
$$

with the $\hat{V}_i(q)$ explicitly determined by the three-strand
braid word above (cf.
[Exact factorization of the nuclear Markov trace](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)).
At this level no $\pi$, no $\zeta$-values, no real-analytic
transcendentals appear: the entire object is a Laurent polynomial
in $q^{\pm 1/2}$ and lies in the aether ring $R$.

**Archimedean (laboratory) image.**
Apply the archimedean realization functor $\tau_{\text{arch}} =
\pi_\infty \circ \tau$
([archimedean realization functor](#def:archimedean-realization-functor)).
In this paper's reading, the image of $\mathrm{Vol}_q(4_1)$ under
$\tau_{\text{arch}}$ in the Faddeev-Kashaev quasi-classical limit is the
*hyperbolic volume* of the figure-8 knot complement $S^3 \setminus 4_1$.
This reading is not proved. For the Kashaev invariant of $4_1$ the growth rate
[is this volume](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture),
which is the case $4_1$ of the
[Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture) \cite{kashaev1997,murakami-murakami2001}.
The volume evaluates as the transcendental

$$
  \boxed{\;
    \mathrm{Vol}(4_1)
    \;=\;
    2\,D(\mathrm{e}^{i\pi/3})
    \;=\;
    2\,\mathrm{Cl}_2\!\left(\tfrac{\pi}{3}\right)
    \;\approx\;
    {{ qou.computations.q-pinning-50-digit.calibration_inputs.Vol_4_1_str | precision: 6 }}\ldots
  \;}
$$

where $D$ is the Bloch-Wigner dilogarithm and $\mathrm{Cl}_2$ is
the Clausen function. The transcendence of $\mathrm{Cl}_2(\pi/3)$
is conjectural in number theory but the *form* of the answer is
forced by [Bloch-Suslin pentagon-uniqueness](#prop:archimedean-functor-uniqueness): any archimedean
realization of the aether's pentagon-coherent class must
factor through $D$, and the figure-8's two-ideal-tetrahedron
triangulation pins down the specific shape parameter $z = e^{i\pi/3}$.

**The dichotomy in one line.**
The motivic side guarantees exact, $q$-rational algebraic
relationships governing particle interactions; $\tau_{\text{arch}}$
supplies the transcendental continuum required for geometric
measurement. Both pictures are needed:

| Side | Object for $4_1$ | Lives in | Role |
|---|---|---|---|
| Pre-archimedean | $\mathrm{Vol}_q(4_1) = \prod_i \hat{V}_i(q)$ | $\mathbb{Z}[q^{\pm 1/2}]$ | Exact algebraic identities, mass-formula state sum, Hecke trace |
| Archimedean | $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ | $\mathbb{R}$ (transcendental) | Laboratory mass-scale, Higgs-like amphichiral mechanism |

Conditionally on
[Uniqueness of the archimedean realization functor (Bloch-Suslin pentagon, conditional)](#prop:archimedean-functor-uniqueness),
the bridge between the two columns factors through the Bloch--Wigner dilogarithm $D$.

The value ${{ qou.computations.q-pinning-50-digit.calibration_inputs.Vol_4_1_str | precision: 6 }}\ldots =
2\,\mathrm{Cl}_2(\pi/3)$ is the volume of the standard triangulation
by two regular ideal tetrahedra \cite{thurston1978}.
