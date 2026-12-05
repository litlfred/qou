**Proposition.** *Let $R$ be a commutative ring in which $2$ is invertible and let $M$ be an $R$-module. For indices $a, b, c, d, m, n \in \{0, 1, 2, 3\}$ let $R^{cd}_{mn} \in M$ be antisymmetric in $c, d$ and in $m, n$, and write*
$$
  \mathrm{Ric}^c_m = \sum_d R^{cd}_{md}, \qquad \mathrm{Scal} = \sum_{c, d} R^{cd}_{cd},
$$
*with $\varepsilon$ the Levi-Civita symbol and indices raised and lowered trivially.*

1. *For all $a, f$,*
$$
  \sum_{b, c, d, m, n} \varepsilon_{abcd}\,\varepsilon^{fbmn} R^{cd}_{mn} = 2\,\delta^f_a\,\mathrm{Scal} - 4\,\mathrm{Ric}^f_a,
  \qquad\text{so}\qquad
  \tfrac14 \sum_{b, c, d, m, n} \varepsilon_{abcd}\,\varepsilon^{fbmn} R^{cd}_{mn} = -\bigl(\mathrm{Ric}^f_a - \tfrac12\,\delta^f_a\,\mathrm{Scal}\bigr).
$$
2. *Let $e^0, \dots, e^3$ be a frame of one-forms with central coefficients, $\mathrm{vol} = e^0 \wedge e^1 \wedge e^2 \wedge e^3$, and $R^{cd} = \tfrac12 \sum_{m,n} R^{cd}_{mn}\, e^m \wedge e^n$ curvature two-forms held fixed. Vary the frame by $\delta e^a = \sum_f h^a_f\, e^f$. The first-order variation of the Palatini four-form $\tfrac14\,\varepsilon_{abcd}\, e^a \wedge e^b \wedge R^{cd}$ is*
$$
  -\sum_{a, f} h^a_f \bigl(\mathrm{Ric}^f_a - \tfrac12\,\delta^f_a\,\mathrm{Scal}\bigr)\, \mathrm{vol},
$$
*so the trace term of the resulting field equation enters with coefficient $-\tfrac12$.*

*Proof.* The sum over $b$ alone is the generalised Kronecker delta: $\sum_b \varepsilon_{abcd}\,\varepsilon^{fbmn} = \delta^{fmn}_{acd}$, the determinant of the $3 \times 3$ matrix of Kronecker deltas with rows $f, m, n$ and columns $a, c, d$. Expanding the determinant gives six terms. Contracting each with $R^{cd}_{mn}$ and using the two antisymmetries gives $2\,\delta^f_a\,\mathrm{Scal}$ from the first two terms and $-\mathrm{Ric}^f_a$ from each of the other four. The components with $c = d$ or $m = n$ vanish, since antisymmetry gives $2R^{cc}_{mn} = 0$ and $2$ is invertible. Dividing by $4$ gives the second form. For item 2, write $e^i \wedge e^j \wedge e^k \wedge e^l = \varepsilon^{ijkl}\,\mathrm{vol}$. Replacing $e^a$ by $e^a + \delta e^a$ in the two frame slots gives the four-form plus a part linear in $h$ plus a part quadratic in $h$; the linear part is the first-order variation. Its two slots contribute equally, since exchanging $a$ and $b$ changes the sign of both Levi-Civita symbols. Expanding $\delta e^a$ and $R^{cd}$ in the frame turns the linear part into $\tfrac14 \sum_{a, f} h^a_f \sum_{b, c, d, m, n} \varepsilon_{abcd}\,\varepsilon^{fbmn} R^{cd}_{mn}\,\mathrm{vol}$, and item 1 gives the stated form. $\square$

The Palatini four-form is not produced by the categorical action alone. It follows from named choice N28 of the [register of named choices](#sec:introduction-named-choices), which identifies the action's gravity summand $\mathrm{tr}(q \cdot R_{\int})$ with this four-form; the former choice N27 is retired as derived from N28. In Lorentzian signature, raising all four indices of $\varepsilon$ contributes one overall sign, which does not change the ratio of the two terms.
