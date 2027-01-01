*Let $K$ be a commutative ring and $q \in K^\times$. On two neighbouring sites, each empty or holding one particle, let $T$ fix the states with $0$ or $2$ particles, move a particle on the left site to the right with weight $1$, and move a particle on the right site to the left with weight $q^{-2}$, leaving it with weight $1 - q^{-2}$. In the order (left occupied, right occupied) and with columns as initial states,*
$$
  T = \begin{pmatrix} 0 & q^{-2} \\ 1 & 1 - q^{-2} \end{pmatrix} .
$$

*(a) The columns of $T$ sum to $1$, $\det T = -q^{-2}$, and $\sigma = qT$ satisfies $\sigma^2 = (q - q^{-1})\,\sigma + 1$. If $K$ is linearly ordered, and the product of two positive elements is positive, then $T$ is not the square of a matrix over $K$.*

*Let now each site have a state in a linearly ordered set $\Omega$, for instance $\{0, 1\}$ for an empty and an occupied site, or $\{0, 1, 2\}$ for two species. One step exchanges two neighbours with weight $1$ if the larger is on the left and with weight $q^{-2}$ if it is on the right, leaving them with the remaining weight; equal neighbours stay. For a function $f$ of the two states let $(Ef)(a, b)$ be the mean of $f$ after one step from $(a, b)$:*
$$
  (Ef)(a,b) = \begin{cases} f(b,a) & a > b, \\ q^{-2} f(b,a) + (1 - q^{-2})\, f(a,b) & a < b, \\ f(a,b) & a = b. \end{cases}
$$

*(b) $E1 = 1$, and $\sigma = qE$ satisfies the relation in (a). On functions of the states of three sites let $E_1$ and $E_2$ be $E$ in the first and in the last two variables. Then $E_1E_2E_1 = E_2E_1E_2$. For $\Omega = \{0, 1\}$, on the states with one particle, $E$ is the transpose of $T$.*

*(c) Let $P$ exchange the two variables. Then*
$$
  E + P\,E\,P = (1 - q^{-2}) + (1 + q^{-2})\,P .
$$
*If $\pi$ is a monotone map from $\Omega$ to a linearly ordered set $\Omega'$, then $E(f \circ (\pi \times \pi)) = (Ef) \circ (\pi \times \pi)$ for every function $f$ on $\Omega' \times \Omega'$.*

*(d) If $2$ and $q^2+1$ are units in $K$, then $\dfrac1{1+q^{-2}} - \dfrac12 = \dfrac{q^2-1}{2(q^2+1)}$, and this minus $\dfrac{q-1}{2q}$ is $\dfrac{(q-1)^2}{2q\,(q^2+1)}$. So the two agree only if $(q-1)^2 = 0$, and they differ for every positive $q \neq 1$ in an ordered field.*

For $q \ge 1$ in an ordered ring $0 \le q^{-2} \le 1$, so $T$ is a stochastic matrix and $E$ takes nonnegative functions to nonnegative functions. One crossing of the :refterm[Hecke algebra]{#meqou-annexes:hecke-algebra} is then $q$ times one step of an asymmetric exclusion process. A continuous-time process with constant rates would have a time-$t$ map that is the square of its time-$t/2$ map. By (a) $T$ is not such a map: the step is discrete.

In (c) the direction-independent part of the step does not see the species. The threshold map that sends $a$ to $1$ if $a \ge s$ and to $0$ otherwise is monotone, so each threshold class moves as in the one-species process.

Part (d) compares two numbers. The second eigenvalue of $T$ is $-q^{-2}$, and the left side is the number $1/(1-\lambda) - \tfrac12$ at $\lambda = -q^{-2}$, which plays the part of a viscosity in lattice models that relax by a factor $\lambda$ in each step. It is not the $\tfrac12\hbar_q = (q-1)/(2q)$ of [the $q$-Navier–Stokes viscosity](#rem:q-navier-stokes-viscosity), although the two agree to first order at $q = 1$. So this step does not derive that value.
