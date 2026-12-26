*Let $H_n(q)$ be the Iwahori–Hecke algebra over a field $K$ of any characteristic at generic $q$ ($q \neq 0$, not a root of unity), and let*

$$
  e_\lambda \;=\; \sum_{T \in \mathrm{SYT}(\lambda)} \; \prod_{k=1}^{n} \; \prod_{\substack{|d| \le n-1 \\ d \neq c_T(k)}} \frac{J_k - q^{2d}}{q^{2 c_T(k)} - q^{2d}}
$$

*be the Murphy–Lagrange element attached to a partition $\lambda \vdash n$, built from the Jucys–Murphy elements $J_1, \ldots, J_n$, where $c_T(k)$ is the content $j - i$ of the box of $T$ holding $k$ and $q^{2 c_T(k)}$ is its $q$-content. The inner product runs over every content $d$ a box of a partition of $n$ can have, so each factor is a Lagrange projector onto the eigenvalue $q^{2 c_T(k)}$ of $J_k$. Call a map $\varphi : H_n(q) \to H_n(q)$ a *bar map* if it is a ring endomorphism that is semilinear over a ring endomorphism $\tau$ of $K$ with $\tau(q) = q^{-1}$ (that is, $\varphi(a x) = \tau(a)\,\varphi(x)$ for $a \in K$) and sends $\sigma_i \mapsto \sigma_i^{-1}$; the :refterm[bar involution]{#bar-involution} is the model case. Let $\#$ be the sign twist ($\sigma_i \mapsto -\sigma_i^{-1}$, $K$-linear, $q$ fixed). Then the four cross-checks*

1. *sum-to-identity — $\sum_{\lambda \vdash n} e_\lambda = 1$;*
2. *orthogonality — $e_\lambda e_\mu = \delta_{\lambda\mu} \, e_\lambda$, in particular idempotency $e_\lambda^2 = e_\lambda$;*
3. *bar-invariance — every bar map $\varphi$ fixes every $e_\lambda$, self-conjugate or not: $\varphi(e_\lambda) = e_\lambda$;*
4. *conjugate pairing — $\#(e_\lambda) = e_{\lambda'}$ for every $\lambda$, so $\#$ fixes $e_\lambda$ exactly when $\lambda = \lambda'$*

*all hold. In particular each $e_\lambda$ is a central idempotent, and these are the central primitive idempotents of the Wedderburn blocks.*

**Remarks**

**Ground field.** No hypothesis on the characteristic is needed. The Wedderburn isomorphism is built by sending each block's matrix units to Lagrange polynomials in the Jucys–Murphy elements, which needs only that distinct tableaux have distinct content vectors and that $q^{2m} \neq 1$ for $0 < m \le 2n$. In particular the theorem holds over $K = \operatorname{Frac} R[q, q^{-1}]$ for any integral domain $R$, which covers $\mathbb{Q}(q)$ and $\mathbb{F}_p(q)$. Over $R[q, q^{-1}]$ itself $e_\lambda$ is not defined, because the denominators $q^{2m} - 1$ are not units.

**Which fields carry a bar map.** Cross-check 3 is a statement about every bar map and does not assert that one exists. When $K = k(q)$ with $q$ transcendental over $k$, the field automorphism $q \mapsto q^{-1}$ of $k(q)$ extends to the usual bar involution $T_w \mapsto T_{w^{-1}}^{-1}$ of $H_n(q)$, which is a bar map; that construction is standard but is not formalised here. For other fields $K$ one may instead compare $H_n(K, q)$ with $H_n(K, q^{-1})$ by a $K$-linear isomorphism; that reading is a different statement and is not proved here.

**The involution pairing $\lambda$ with $\lambda'$.** A bar map fixes every $e_\lambda$, so $\varphi(e_\lambda) = e_{\lambda'}$ fails already at $n = 2$ whenever $\lambda \neq \lambda'$. The sign twist pairs $\lambda$ with $\lambda'$ and relates the Markov trace at $q$ to the trace at $-q^{-1}$.

**Content range in the inner product.** Taking the inner product over all admissible contents $|d| \le n-1$ rather than over the boxes of $\lambda$ avoids repeated factors when two boxes on the same diagonal share a content (for example $\lambda = (2,2)$).
