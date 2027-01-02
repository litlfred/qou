*Let $\mathfrak h$ be the real Heisenberg Lie algebra with basis $e_0, e_1, e_{01} = [e_0, e_1]$, where $e_{01}$ is central, let $H = \exp \mathfrak h$, and let $(H, H, \mathrm{Ad}, \mathrm{id})$ be its inner crossed module. On the $(s,t)$-plane let*
$$
\alpha = e_0\,\frac{dt}{t} + e_1\,\frac{ds}{1+s},
$$
*and for $0 < z < 1$ let $\Delta_z = \{0 < s < t < z\}$, oriented by $ds \wedge dt$. Vanishing fake curvature forces $\beta = -e_{01}\, ds \wedge dt / ((1+s)t)$, and*
$$
\mathrm{MI}\!\!\int_{\Delta_z} (\alpha, \beta) = \exp\bigl(\mathrm{Li}_2(-z)\, e_{01}\bigr),
$$
*where $\mathrm{Li}_2(x) = \sum_{n \ge 1} x^n / n^2$. By the two-dimensional Stokes theorem this is the holonomy of $\alpha$ round $\partial \Delta_z$, with a tangential base point at $t = 0$. Its diagonal edge $s = t$ carries the depth-two connection of Knizhnik and Zamolodchikov $e_0\, dt/t + e_1\, dt/(1+t)$ of $\mathbb P^1 \setminus \{0, -1, \infty\}$.*

The three missing points are $0$, $-1$, $\infty$, because the variable is $-z$. The substitution $z \mapsto -z$ gives $\mathrm{Li}_2(z)$ and the points $0$, $1$, $\infty$, which is the convention of [the Bloch group](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class).

This is the classical description of the dilogarithm through the Heisenberg quotient of the unipotent fundamental group of $\mathbb P^1$ minus three points \cite{hain1994,kim2005-motivic-siegel}, written as a multiplicative integral over a surface with boundary \cite{yekutieli2015}; the underlying $R$-point unit-equation locus on the thrice-punctured exceptional divisor $\mathbb{P}(V) \setminus \{0, 1, \infty\}$ is established over any commutative ring in [the thrice-punctured exceptional divisor proposition](#meqou-foundations:prop:thrice-punctured-exceptional-divisor). The endpoint $z$ is a free variable, and the surface is a simplex with boundary, not an exceptional divisor. The proposition is not a mass and not part of one: the mass is the closed braid trace of [the mass identity](#def:mass-identity). The $q$-version is in [the remark that follows](#rem:dilogarithm-heisenberg-q-version).
