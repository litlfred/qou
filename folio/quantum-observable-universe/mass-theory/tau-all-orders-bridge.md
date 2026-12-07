*Let $\alpha_k$ be the algebraic $h^k$-coefficient of the $Q_8$ multiplicative-integral trace, and let $\kappa_k$ be the $h^k$-coefficient of the Markov-trace expansion. Exactly one of the following holds:*

1. *(**Order-mixing**.) The fibre functor $\tau$ acts as a non-constant, order-mixing linear map converting $\alpha_\bullet$ to $\kappa_\bullet$ at every order.*
2. *(**Distinct invariants**.) No such global relation exists. The algebraic trace and Markov trace evaluate categorically distinct invariants that coincidentally share only their $h^2$ coefficient.*

### Empirical sharpening

Computations up to $h^8$ resolve the structure. The algebraic series truncates precisely at $h^4$ ($\alpha_6 = \alpha_8 = 0$), whereas the Markov series continues infinitely. This abrupt asymmetry strongly supports hypothesis 2.

Furthermore, per-row linear fitting solves any target sequence underdeterminedly because higher-order algebraic terms vanish. To be meaningful, an order-mixing relation must follow a single, rigidly banded convolution kernel. The absence of a constant kernel (failing at $h^4$) isolates the open question: does a wider, fixed-band finite convolution successfully bridge the complete series?

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It applies $q$-deformation identities over an abstract coefficient ring and specializes them to real-valued observables at $q_0$.

**Lean statement.** `tauDistinctInvariants_of_finite_support` says: if $\alpha_j = 0$ for all $j$ beyond some $M$, and $\kappa_k \ne 0$ for arbitrarily large $k$, then every finitely supported kernel $f$ fails the bridge $\kappa_k = \sum_{j\le k} f(k-j)\,\alpha_j$ at some order $k$. `tau_all_orders_bridge_of_finite_support` concludes that the dichotomy then holds through hypothesis (2). The open question therefore reduces to the support of the actual Borromean sequences $\alpha$ and $\kappa$ (conjecture audit M2, 2026-11-28).
