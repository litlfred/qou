Let $d$ be the exterior derivative on the forms $\Omega^\bullet(A)$ of an algebra $A$, with $d \circ d = 0$, and let $\pi_V$ be a vertical splitting of the forms, $\pi_H = \mathrm{id} - \pi_V$. Let the parameter of the [aether deformation parameter](#def:aether-parameter) vary: replace the scalar $q$ by a unit $\hat q$ of $A$, act on forms by multiplication by $\hat q^{-1}$, and put
$$
  T_q = \hat q^{-1}\pi_H + \pi_V, \qquad d_q = T_q \circ d, \qquad \ell = [d, \hat q^{-1}] = d \circ \hat q^{-1} - \hat q^{-1} \circ d .
$$
1. **The square.** In the ring of endomorphisms of the forms,
$$
  d_q \circ d_q = T_q \circ \bigl( (1 - \hat q^{-1})\, d \circ \pi_V \circ d + \ell \circ \pi_H \circ d \bigr).
$$
No commutativity and no idempotence of $\pi_V$ is used.
2. **Constant parameter.** If $\hat q^{-1}$ commutes with $d$, then $\ell = 0$ and $d_q \circ d_q = T_q \circ (1 - \hat q^{-1})\, d \circ \pi_V \circ d$, the [square of $d_q$](#prop:categorical-dq-squared) for a scalar $q$.
3. **Graded centrality.** Suppose $\hat q$ is *graded-central*: as an element of degree $0$ it commutes with every form, $\hat q\,\omega = \omega\,\hat q$. Suppose $d$ satisfies the Leibniz rule at $\hat q$ and $\hat q^{-1}$, $d(\hat q\,\omega) = d\hat q\,\omega + \hat q\,d\omega$, and $d(1) = 0$. Then $\ell$ is left multiplication by the $1$-form $d(\hat q^{-1})$, and
$$
  d(\hat q^{-1}) = -\hat q^{-2}\, d\hat q .
$$
If moreover $\pi_V = \varTheta \wedge \iota$ for a $1$-form $\varTheta$ and an $A$-linear contraction $\iota$, then $\pi_V$ commutes with multiplication by $\hat q^{-1}$, so $T_q = \hat q^{-1}\pi_H + \pi_V = \pi_H\hat q^{-1} + \pi_V$: the parameter may act before or after the splitting.
4. **On forms.** Under the hypotheses of item 3, for every form $\omega$,
$$
  d_q d_q\,\omega = T_q\Bigl( (1 - \hat q^{-1})\, d(\pi_V\, d\omega) - \hat q^{-2}\, d\hat q \wedge \pi_H\, d\omega \Bigr).
$$

The first term vanishes when $\hat q = 1$ or $d \circ \pi_V \circ d = 0$, and in general it does not: it comes from the failure of the splitting $\pi_V$ to commute with $d$, and its closed form as a contact-curvature term is the [curvature proposition](#prop:categorical-dq-squared-curvature). The second term is new: it is the gradient of the parameter, wedged with the horizontal part of $d\omega$, and it vanishes when $\hat q$ is constant. Graded centrality is what turns the commutator $\ell$ into a form: without it, left and right multiplication by $\hat q^{-1}$ are different operators, and $d(\hat q^{-1}) = -\hat q^{-1}\, d\hat q\, \hat q^{-1}$ cannot be simplified further. For the [Dirac operator](#prop:dirac-square-varying-parameter), which has degree $0$, centrality of $\hat q$ in $A$ suffices; for $d_q$, which raises the degree, the parameter must commute with forms of positive degree as well.
