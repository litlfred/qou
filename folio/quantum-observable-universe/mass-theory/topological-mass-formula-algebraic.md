*Let $\beta \in H_n(R, q)$ be the :refterm[Hecke normal form]{#hecke-normal-form} of a closed braid, with the Markov trace at $z = q^{3}/(q^{2}+1)$ and $h = q - q^{-1}$. Then:*

1. *(Pre-$\tau$ object, conditional.) Assume (i) the Hecke normal-form expansion: $\beta = \sum_{w} c_w\,T_w$ is a finite combination of standard basis elements $T_w$ with coefficients $c_w \in \mathbb{Z}[h]$, so that $\mathrm{tr}_M(\beta) = \sum_w c_w\,\mathrm{tr}_M(T_w)$ by linearity of the trace; and (ii) item 1 of the [cleared mass trace conjecture](#conj:full-pole-structure-mass-trace): $\mathrm{tr}_M(T_w)$ is a polynomial in $z$ with coefficients in $\mathbb{Z}[h]$ for every standard basis element $T_w$. Then the algebraic quantum volume $\mathrm{Vol}_q(\beta) = \mathrm{tr}_M(\beta)$ lies in $\mathbb{Z}[q^{\pm 1}][(q^{2}+1)^{-1}] \subset \mathbb{Q}(q)$.*
2. *(Closed form.) Wherever $\hbar_q^{2}$ is a unit, the categorical mass*

$$
  \mathfrak{m}_{\mathrm{alg}}(\beta)
  \;=\;
  \frac{\Phi_1(\beta)}{\hbar_q^{2}}
$$

   *is the unique element $\mathfrak{m}$ with $\mathfrak{m}\,\hbar_q^{2} = \Phi_1(\beta)$. At the archimedean place, when $\mathrm{Vol}_{q_0}(\beta) \neq 0$, its input is $\Phi_1(\beta) = \tau_{\mathrm{arch}}\bigl(\mathrm{Vol}_q(\beta)\bigr) = \ln\bigl\lvert\mathrm{Vol}_{q_0}(\beta)\bigr\rvert$.*

*Item 1 is conditional on the [cleared mass trace conjecture](#conj:full-pole-structure-mass-trace), which is not proved; item 2 is unconditional. The absolute value and the logarithm are archimedean operations and are applied only after the specialisation $q \mapsto q_0$.*

The :refterm[algebraic quantum volume]{#algebraic-quantum-volume} is a polynomial in $z = q^{3}/(q^{2}+1)$ with coefficients in $\mathbb{Z}[h]$ ([cleared mass trace](#conj:full-pole-structure-mass-trace)). Computing it needs no complex-analytic limit. Identifying $\Phi_1$ with the hyperbolic volume $\mathrm{Vol}(K)$ is a separate step, and it rests on the volume conjecture ([topological mass formula](#conj:topological-mass-formula)).
