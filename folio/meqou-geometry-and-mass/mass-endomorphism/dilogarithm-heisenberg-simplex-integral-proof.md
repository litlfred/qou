The proof has three parts of different standing: an algebraic core, which is proved in Lean; the value of the integral, which comes from Fubini's theorem on paper; and the passage to the boundary, which applies Yekutieli's Stokes theorem and is cited.

**The algebraic core (proved in Lean).** Identify $H$ with triples by $(a, b, c) = \exp(c\, e_{01}) \exp(b\, e_1) \exp(a\, e_0)$. Since $e_{01}$ is central, $\exp(a e_0) \exp(b' e_1) = \exp(b' e_1) \exp(a e_0) \exp(a b'\, e_{01})$, so the product is $(a,b,c)(a',b',c') = (a+a', b+b', c+c'+ab')$. Two facts carry the argument. First, the commutator of $(a,0,0)$ and $(0,b,0)$ is the central element $(0,0,ab)$ (`hmul_comm_central`): the holonomy round a small rectangle is a central area element. Second, the ordered product of steps $(a_i, b_i, 0)$ is $(\sum_i a_i, \sum_i b_i, \sum_{i<j} a_i b_j)$ (`prod_steps`): the central coordinate of a holonomy is the discrete iterated sum, which is the Riemann sum of an iterated integral. Both hold over any commutative ring. Taking the limit of Riemann sums is ordinary analysis and is not formalised.

**The forced surface form.** The form $\alpha$ is closed, since each coefficient depends on one variable only. Its bracket term is
$$
\tfrac12 [\alpha \wedge \alpha] = [e_0, e_1]\, \frac{dt}{t} \wedge \frac{ds}{1+s} = -e_{01}\, \omega, \qquad \omega = \frac{ds \wedge dt}{(1+s)\,t}.
$$
So the curvature of $\alpha$ is $-e_{01}\,\omega$. In the inner crossed module the feedback map is the identity, so vanishing fake curvature leaves no choice: $\beta = -e_{01}\,\omega$. This $\beta$ takes values in the centre of $\mathfrak h$, so the twisting by $\alpha$ in the multiplicative integral acts trivially on it, and the multiplicative integral of a central form is the exponential of its ordinary integral:
$$
\mathrm{MI}\!\!\int_{\Delta_z} (\alpha, \beta) = \exp\Bigl(-e_{01} \int_{\Delta_z} \omega\Bigr).
$$

**The value (Fubini, on paper).** The integrand $\ln(1+t)/t$ is bounded near $t = 0$, so the integral converges, and integrating first in $s$ gives
$$
\int_{\Delta_z} \omega = \int_0^z \frac{dt}{t} \int_0^t \frac{ds}{1+s} = \int_0^z \frac{\ln(1+t)}{t}\, dt = -\mathrm{Li}_2(-z),
$$
the last step by termwise integration of $\ln(1+t) = \sum_{n \ge 1} (-1)^{n+1} t^n / n$, which converges for $0 < z < 1$. Hence the multiplicative integral is $\exp(\mathrm{Li}_2(-z)\, e_{01})$. The opposite orientation of $\Delta_z$ inverts it; that is the only convention involved.

**The boundary (Yekutieli's Stokes theorem, cited).** For $\varepsilon > 0$ let $\Delta_z^\varepsilon = \Delta_z \cap \{t > \varepsilon\}$. On this cut-off simplex both forms are smooth up to the boundary, and Yekutieli's two-dimensional Stokes theorem \cite{yekutieli2015} identifies the multiplicative integral of $(\alpha, \beta)$ over $\Delta_z^\varepsilon$ with the holonomy of $\alpha$ round $\partial \Delta_z^\varepsilon$, up to a central element by [the centrality of inertia](#meqou-foundations:prop:crossed-module-inertia-central); here the inertia element is trivial because $\mathrm{id}$ is injective. Let $\varepsilon \to 0$. The surface side converges to the integral computed above. On the boundary side, the edge $s = 0$ carries $e_0\, dt/t$, which is singular at $t = 0$, so the holonomy is taken from a tangential base point at $t = 0$ in Deligne's sense; the regularised holonomies converge to it. The diagonal edge $s = t$ carries $e_0\, dt/t + e_1\, dt/(1+t)$, the depth-two connection of Knizhnik and Zamolodchikov of $\mathbb P^1 \setminus \{0, -1, \infty\}$, and by `prod_steps` the central coordinate of its holonomy is the iterated integral in the limit. That the regularised boundary holonomy yields the dilogarithm in this way is the classical statement of \cite{hain1994}, which is the source cited for the proposition. ∎
