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
2. *Suppose the gravity term of an action is the Palatini four-form $\tfrac12\,\varepsilon_{abcd}\, e^a \wedge e^b \wedge R^{cd}$, with a central frame $e$, and that its first-order variation in the frame is the contraction in item 1. Then the trace term of the resulting field equation enters with coefficient $-\tfrac12$.*

*Proof.* The sum over $b$ alone is the generalised Kronecker delta: $\sum_b \varepsilon_{abcd}\,\varepsilon^{fbmn} = \delta^{fmn}_{acd}$, the determinant of the $3 \times 3$ matrix of Kronecker deltas with rows $f, m, n$ and columns $a, c, d$. Expanding the determinant gives six terms. Contracting each with $R^{cd}_{mn}$ and using the two antisymmetries gives $2\,\delta^f_a\,\mathrm{Scal}$ from the first two terms and $-\mathrm{Ric}^f_a$ from each of the other four. The components with $c = d$ or $m = n$ vanish, since antisymmetry gives $2R^{cc}_{mn} = 0$ and $2$ is invertible. Dividing by $4$ gives the second form. Item 2 is item 1 read through its hypothesis. $\square$

The Palatini four-form is a choice, not a consequence of the categorical action: it is entry N26 of the [register of named choices](#sec:introduction-named-choices). In Lorentzian signature, raising all four indices of $\varepsilon$ contributes one overall sign, which does not change the ratio of the two terms.
