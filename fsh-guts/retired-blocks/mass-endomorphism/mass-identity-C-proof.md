**Proof sketch.** The formula below defines $\mathfrak{m}(\varrho)$ by a multiplicative integral but does not derive it from the mass identity, and the appeal to the nonabelian Stokes theorem is not justified: one must check that the pair $(\nabla_A q, L \wedge F^+)$ is a Kapranov--Yekutieli connection--curvature pair satisfying that theorem's flatness hypothesis on $\Sigma$, and that the resulting holonomy is the one entering the mass identity.

Let $\varrho$ be a closed cycle encircling a vortex filament
and let $\Sigma$ be a surface with $\partial\Sigma = \varrho$. The
categorical mass ([mass identity](#def:mass-identity)) is realised as
Yekutieli's nonabelian multiplicative integral \cite{yekutieli2015}:

$$
  \mathfrak{m}(\varrho) = 
  \left\lVert
  \mathrm{MI}\!\!\int_\Sigma
  \bigl(\nabla_A q, L \wedge F^+\bigr)
  \right\rVert,
$$

where $\mathrm{MI}\!\int_\Sigma$ denotes the $2$-dimensional twisted
nonabelian multiplicative integral, the integrand is the
connection--curvature pair $(\nabla_A q, L \wedge F^+)$ satisfying
the :refterm[quantum flatness]{#quantum-flatness} equation ([quantum-flatness relation](#def:quantum-flatness)), and
$\lVert\cdot\rVert$ is the Killing-form norm on $\mathfrak{su}(2)$.
By the nonabelian Stokes theorem \cite{yekutieli2015}, this reduces to
the holonomy:

$$
  \mathfrak{m}(\varrho) = 
  \bigl\lVert
  \mathrm{Hol}_{\nabla_A}\!\bigl(\varrho; \mathfrak{G}\bigr)
  \bigr\rVert.
$$
