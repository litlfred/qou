The proposition compares two candidate ways of turning a trace ratio $t$ into a binding energy. The reason one of them is preferred is structural: trace ratios of independent pieces multiply, while energies of independent pieces add, so the map between them should turn products into sums. The logarithm does this exactly. The proof checks that, measures exactly how far the linear candidate is from doing it, and then records a separate bound on the linear candidate.

**The logarithm is extensive.** For $x, y > 0$, $\ln(xy) = \ln x + \ln y$, and multiplying by $-\alpha$ gives $-\alpha\ln(xy) = (-\alpha\ln x) + (-\alpha\ln y)$. So the binding assigned to two independent bonds together is the sum of the bindings assigned to each.

**The linear form fails by an exact amount.** Expanding,

$$
  \alpha(1 - xy) - \alpha(1 - x) - \alpha(1 - y)
  = \alpha\,(-1 - xy + x + y)
  = -\alpha\,(1 - x)(1 - y).
$$

With $\alpha > 0$, this defect is zero exactly when $x = 1$ or $y = 1$. A bond with trace ratio $1$ contributes no binding at all, so the linear form is additive only when one of the two bonds is inert. For any pair of bonds that both bind, the defect is nonzero and the linear form is not extensive. Since the defect is an identity in $x$, $y$ and $\alpha$, the conclusion holds at every $q$.

**The ceiling.** The atom trace $t_{\mathrm{atom}}$ is positive, so $\alpha(t_{\mathrm{free}} - t_{\mathrm{atom}}) < \alpha\,t_{\mathrm{free}}$. The linear form can never assign a binding larger than $\alpha\,t_{\mathrm{free}}$, however many bonds the atom has. This bound uses only positivity and is independent of the extensivity argument.

**How this connects to uniqueness.** The comparison above shows that, of the two candidates, the logarithm is the one that turns the multiplicative structure $t_{\mathrm{atom}} = t_{\mathrm{free}}\prod_k \mu_k$ of the [mass identity](#meqou-geometry-and-mass:def:mass-identity) into a sum. That every continuous map with this property is a constant multiple of the logarithm is [the logarithm's uniqueness](#prop:cauchy-log-uniqueness), and the two results together say the logarithmic form is forced. The [Markov stabilisation condition](#prop:markov-stabilisation-needs-a-fresh-generator) is what makes the bond factorisation available in the first place, since each interface generator then contributes its own factor $\mu_k$.
