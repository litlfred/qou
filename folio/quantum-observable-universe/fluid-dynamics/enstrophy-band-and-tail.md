*Let $K$ be an ordered commutative ring. All quantities below are elements of $K$.*

*(a) Let $E_n \ge 0$ and $\Omega_n \geq 0$ in $K$ and $\delta\nu \ge 0$ with $E_{n+1} \le E_n - \delta\nu\,\Omega_n$ for all $n \ge 0$. Then $\delta\nu\sum_{i<n}\Omega_i \le E_0$ for all $n$. If moreover $\Omega_n \le k_{\max}^2\,E_n$ for all $n$, then $\Omega_n \le k_{\max}^2\,E_0$.*

*(b) Let $e_0, \dots, e_{m-1} \ge 0$ be the energies of $m$ modes with wavenumbers $k_0, \dots, k_{m-1}$, let $B \ge 0$, and suppose $k_n^2 \le \beta^2$ for $n \le B$. Then*
$$
  \sum_{B<n<m}k_n^2\,e_n \;\le\; \sum_{n<m}k_n^2\,e_n \;\le\; \beta^2\sum_{n<m}e_n + \sum_{B<n<m}k_n^2\,e_n .
$$

*(c) Let $\varepsilon > 0$, $2(1+\varepsilon)\,\nu = \varepsilon$ and $\delta\nu S \le E_0$. Then $\delta\varepsilon S \le 2(1+\varepsilon)\,E_0$.*

Part (a) is a discrete form of Leray's energy inequality. In a system with finitely many modes it bounds the enstrophy for all time, for data of any size, with a constant that grows with the largest wavenumber.

The question in [Part A of the regularity-breakdown conjecture](#conj:regularity-breakdown) is what remains of such a bound as $q \to 1^+$. By (b), if the energy is bounded and the wavenumbers up to a fixed $B$ stay bounded, the enstrophies of a family of systems are bounded if and only if the tails above $B$ are. So, as long as the energy stays bounded, a divergence as $q \to 1^+$ is a divergence of the tail. Part (c), for $\nu = \nu_q = (q-1)/(2q)$ and $\varepsilon = q-1$, shows how the bound in (a) is lost: the accumulated enstrophy $S$ is controlled only up to a factor $1/\varepsilon$, because this viscosity vanishes at $q = 1$. None of the parts decides whether the tail diverges.
