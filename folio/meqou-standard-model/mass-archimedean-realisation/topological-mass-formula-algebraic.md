*Let $\beta \in H_n(R, q)$ be the :refterm[Hecke normal form]{#meqou-foundations:hecke-normal-form} of a closed braid, with the Markov trace at $z = q^{3}/(q^{2}+1)$ and $h = q - q^{-1}$. Then:*

1. *(Pre-$\tau$ object.) The algebraic quantum volume $\mathrm{Vol}_q(\beta) = \mathrm{tr}_M(\beta)$ lies in $\mathbb{Z}[q^{\pm 1}][(q^{2}+1)^{-1}] \subset \mathbb{Q}(q)$. This holds for every $\beta \in H_n(q)$ with coefficients in $\mathbb{Z}[h]$, in particular for the image of every braid.*
2. *(Closed form.) Wherever $\hbar_q^{2}$ is a unit, the element*

$$
  \mathfrak{m}_{\mathrm{alg}}(\beta)
  \;=\;
  \frac{\Phi_1(\beta)}{\hbar_q^{2}}
$$

   *is the unique element $\mathfrak{m}$ with $\mathfrak{m}\,\hbar_q^{2} = \Phi_1(\beta)$. At the archimedean place, when $\mathrm{Vol}_{q_0}(\beta) \neq 0$, its input is $\Phi_1(\beta) = \tau_{\mathrm{arch}}\bigl(\mathrm{Vol}_q(\beta)\bigr)$, the regulator readout of the Bloch class of $\beta$ (for $4_1$, $\mathrm{Vol}(4_1)$); no logarithm is taken.*

*Both items are unconditional; item 1 rests on the proved [cleared mass trace](#prop:full-pole-structure-mass-trace), item 1. The absolute value and the logarithm are archimedean operations and are applied only after the specialisation $q \mapsto q_0$.*

The :refterm[algebraic quantum volume]{#meqou-geometry-and-mass:algebraic-quantum-volume} is a polynomial in $z = q^{3}/(q^{2}+1)$ with coefficients in $\mathbb{Z}[h]$ ([cleared mass trace](#prop:full-pole-structure-mass-trace)). Computing it needs no complex-analytic limit. Identifying $\Phi_1$ with the hyperbolic volume $\mathrm{Vol}(K)$ of a general hyperbolic knot is a separate step, and it rests on the volume conjecture. With that identification $\mathfrak{m}_{\mathrm{alg}}$ is the [vacuum volume scale](#def:vacuum-volume-scale) of $K$, which is [not the mass](#prop:vacuum-volume-scale-not-mass) of its braid class.
