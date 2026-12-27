*Let $K$ be a commutative ring and $q \in K^\times$. On two neighbouring sites, each empty or holding one particle, let $T$ fix the states with $0$ or $2$ particles, move a particle on the left site to the right with weight $1$, and move a particle on the right site to the left with weight $q^{-2}$, leaving it with weight $1 - q^{-2}$. In the order (left occupied, right occupied) and with columns as initial states,*
$$
  T = \begin{pmatrix} 0 & q^{-2} \\ 1 & 1 - q^{-2} \end{pmatrix} .
$$

*(a) The columns of $T$ sum to $1$, $\det T = -q^{-2}$, and $\sigma = qT$ satisfies $\sigma^2 = (q - q^{-1})\,\sigma + 1$.*

*(b) On three sites, let $\sigma_1$ and $\sigma_2$ be $\sigma$ on the first and on the last two sites. Then $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$.*

*(c) Let each site have a state in $\{0,1,2\}$ and let $T_3$ exchange two neighbours with weight $1$ if the larger is on the left and with weight $q^{-2}$ if it is on the right, leaving them with the remaining weight. Let $P$ exchange the two sites. Then $\sigma = qT_3$ satisfies the relation in (a), and*
$$
  T_3 + P\,T_3\,P = (1 - q^{-2}) + (1 + q^{-2})\,P .
$$
*For $s = 1$ and $s = 2$ the map that sends a state $a$ to $1$ if $a \ge s$ and to $0$ otherwise carries $T_3$ to $T$.*

*(d) If $2$ and $q^2+1$ are units in $K$, then $\dfrac1{1+q^{-2}} - \dfrac12 = \dfrac{q^2-1}{2(q^2+1)}$, and this minus $\dfrac{q-1}{2q}$ is $\dfrac{(q-1)^2}{2q\,(q^2+1)}$. So the two agree only if $(q-1)^2 = 0$, and they differ for every positive $q \neq 1$ in an ordered field.*

For $q \ge 1$ in an ordered field the entries of $T$ are nonnegative, so $T$ is a stochastic matrix, and one crossing of the :refterm[Hecke algebra]{#hecke-algebra} is $q$ times one step of an asymmetric exclusion process. Its determinant is negative, while $\det\exp(tG) = \exp(t\operatorname{tr}G)$ is positive. So over the real numbers $T$ is not the time-$t$ map of a continuous-time process with constant rates: the step is discrete.

In (c) the direction-independent part of the step does not see the species, and each threshold class moves as in the one-species process.

Part (d) compares two numbers. The second eigenvalue of $T$ is $-q^{-2}$, and the left side is the number $1/(1-\lambda) - \tfrac12$ at $\lambda = -q^{-2}$, which plays the part of a viscosity in lattice models that relax by a factor $\lambda$ in each step. It is not the $\tfrac12\hbar_q = (q-1)/(2q)$ of [the $q$-Navier–Stokes viscosity](#rem:q-navier-stokes-viscosity), although the two agree to first order at $q = 1$. So this step does not derive that value.
