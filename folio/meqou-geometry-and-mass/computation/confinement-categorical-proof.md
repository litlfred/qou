Transport everything along the Wedderburn isomorphism
$\Phi : A \xrightarrow{\sim} \prod_\lambda \mathrm{Mat}_{f^\lambda}(K)$,
which holds because $q$ is not a root of unity. Write $x_\lambda$ for the
$\lambda$-block of $\Phi(x)$, so $\mathrm{tr}(\rho_\lambda x) =
\mathrm{tr}(x_\lambda)$, and $\pi_Z(x) = \Phi^{-1}\bigl((\mathrm{tr}(x_\lambda)/f^\lambda)\,
1_\lambda\bigr)_\lambda$ as in the statement. This uses $f^\lambda \neq 0$ in $K$.

$(1)$ Each block of $\Phi(\pi_Z(x))$ is a scalar matrix, and scalar
matrices commute with everything in their block, so $\Phi(\pi_Z(x))$ is
central in the product and $\pi_Z(x) \in Z(A)$. It equals
$\sum_\lambda (\mathrm{tr}(x_\lambda)/f^\lambda)\, e_\lambda$.

$(2)$ A trace on a matrix algebra $\mathrm{Mat}_f(K)$ is a scalar multiple
of $\mathrm{tr}$, because it vanishes on commutators and the commutators
together with one diagonal unit span. Hence $\tau \circ \Phi^{-1}$ is a sum
of block traces $\sum_\lambda c_\lambda\, \mathrm{tr}(x_\lambda)$, and
evaluating at $e_\lambda$ gives $c_\lambda f^\lambda = \tau(e_\lambda) =
\mu_\lambda$. So
$\tau(x) = \sum_\lambda \mu_\lambda\, \mathrm{tr}(x_\lambda)/f^\lambda$.
The same formula applied to $\pi_Z(x)$, whose $\lambda$-block has trace
$\mathrm{tr}(x_\lambda)$, gives $\tau(\pi_Z(x)) = \tau(x)$.

$(3)$ If $x$ is central, each $x_\lambda$ commutes with all of
$\mathrm{Mat}_{f^\lambda}(K)$ and is therefore a scalar $s_\lambda\, 1$.
Then $\mathrm{tr}(x_\lambda)/f^\lambda = s_\lambda$ and $\pi_Z(x) = x$. $\square$

Reading $Z(A)$ as the $E_\infty^{0,0}$ page of
the GB-filtration spectral sequence additionally uses
$\mathrm{HH}^k(A) = 0$ for $k \geq 1$
([spectral sequence collapse](#prop:spectral-sequence-collapse)); that
reading is not part of the proof.
