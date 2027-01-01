*Let $H_n(q)$ be the Iwahori–Hecke algebra over a field $K$ of any characteristic at generic $q$ ($q \neq 0$, not a root of unity), and let*

$$
  e_\lambda \;=\; \sum_{T \in \mathrm{SYT}(\lambda)} \; \prod_{k=1}^{n} \; \prod_{\substack{|d| \le n-1 \\ d \neq c_T(k)}} \frac{J_k - q^{2d}}{q^{2 c_T(k)} - q^{2d}}
$$

*be the Murphy–Lagrange element attached to a partition $\lambda \vdash n$, built from the Jucys–Murphy elements $J_1, \ldots, J_n$, where $c_T(k)$ is the content $j - i$ of the box of $T$ holding $k$ and $q^{2 c_T(k)}$ is its $q$-content. The inner product runs over every content $d$ a box of a partition of $n$ can have, so each factor is a Lagrange projector onto the eigenvalue $q^{2 c_T(k)}$ of $J_k$. Call a map $\varphi : H_n(q) \to H_n(q)$ a *bar map* if it is a ring endomorphism that is semilinear over a ring endomorphism $\tau$ of $K$ with $\tau(q) = q^{-1}$ (that is, $\varphi(a x) = \tau(a)\,\varphi(x)$ for $a \in K$) and sends $\sigma_i \mapsto \sigma_i^{-1}$; the :refterm[bar involution]{#meqou-foundations:bar-involution} is the model case. Let $\#$ be the sign twist ($\sigma_i \mapsto -\sigma_i^{-1}$, $K$-linear, $q$ fixed). Then the four cross-checks*

1. *sum-to-identity — $\sum_{\lambda \vdash n} e_\lambda = 1$;*
2. *orthogonality — $e_\lambda e_\mu = \delta_{\lambda\mu} \, e_\lambda$, in particular idempotency $e_\lambda^2 = e_\lambda$;*
3. *bar-invariance — every bar map $\varphi$ fixes every $e_\lambda$, self-conjugate or not: $\varphi(e_\lambda) = e_\lambda$;*
4. *conjugate pairing — $\#(e_\lambda) = e_{\lambda'}$ for every $\lambda$, so $\#$ fixes $e_\lambda$ exactly when $\lambda = \lambda'$*

*all hold. In particular each $e_\lambda$ is a central idempotent, and these are the central primitive idempotents of the Wedderburn blocks.*

**Remarks**

**Ground field.** No hypothesis on the characteristic is needed. The Wedderburn isomorphism is built by sending each block's matrix units to Lagrange polynomials in the Jucys–Murphy elements, which needs only that distinct tableaux have distinct content vectors and that $q^{2m} \neq 1$ for $0 < m \le 2n$. In particular the theorem holds over $K = \operatorname{Frac} R[q, q^{-1}]$ for any integral domain $R$, which covers $\mathbb{Q}(q)$ and $\mathbb{F}_p(q)$. Over $R[q, q^{-1}]$ itself $e_\lambda$ is not defined, because the denominators $q^{2m} - 1$ are not units.

**Which fields carry a bar map.** Exactly those with a ring endomorphism $\tau$ with $\tau(q) = q^{-1}$: each such $\tau$ gives a bar map. The model case is $K = k(q)$, the field of fractions of $k[q, q^{-1}]$ for an integral domain $k$. There $\tau$ exchanges $q$ and $q^{-1}$, and the bar map is an involution. It sends $T_w$ to $T_{w^{-1}}^{-1}$ and fixes every $e_\lambda$. [Which braid words it fixes](#prop:bar-fixed-normal-forms) is a separate question.

**The algebras at $q$ and at $q^{-1}$.** Other fields, such as $\mathbb{Q}$, have no such $\tau$ for generic $q$. For every field $K$ and every $q$ as in the theorem there is instead an isomorphism of $K$-algebras $H_n(q) \to H_n(q^{-1})$ with $\sigma_i \mapsto \sigma_i^{-1}$, and it sends $e_\lambda$ to the element $e_\lambda$ of $H_n(q^{-1})$. The isomorphism exists over every commutative ring in which $q$ is a unit.

**The involution pairing $\lambda$ with $\lambda'$.** A bar map fixes every $e_\lambda$, so $\varphi(e_\lambda) = e_{\lambda'}$ fails already at $n = 2$ whenever $\lambda \neq \lambda'$. The sign twist pairs $\lambda$ with $\lambda'$ and relates the Markov trace at $q$ to the trace at $-q^{-1}$.

**Content range in the inner product.** Taking the inner product over all admissible contents $|d| \le n-1$ rather than over the boxes of $\lambda$ avoids repeated factors when two boxes on the same diagonal share a content (for example $\lambda = (2,2)$).
