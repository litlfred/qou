*Let $q > 1$, $h = q - q^{-1}$, $[n]_q$ the symmetric $q$-integer, and $F(x) = h\sum_{m \ge 0}\ln(1 + x\,q^{-(2m+1)}) = -\mathrm{Li}_2^q(-x)$ ([the $q$-base proposition](#prop:mtower-q-base)).*

1. *(Symmetric Jackson integral.) For $x \ge 0$, $F(x) = h\sum_{m\ge 0}\ln(1 + x\,q^{-(2m+1)})$ solves the symmetric $q$-difference equation*
$$
  F(qx) - F(x/q) = h\,\ln(1+x), \qquad F(0) = 0,
$$
*so $F$ is the symmetric Jackson integral of $\ln(1+t)/t$. A solution continuous at $0$ is unique, and its power-series coefficients are forced to be $(-1)^{n+1}/(n\,[n]_q)$.*
2. *(Nodes and weight.) The node $q^{-(2m+1)}$ is the geometric midpoint of the Jackson cell $[q^{-2m-2}, q^{-2m}]$, and (cell width)/(node) $= h$. The exponent $-1$ of the offset is the fixed point of the shifted Weyl action $\lambda \mapsto -\lambda - 2$ of $\mathfrak{sl}_2$, that is $-\rho$.*

3. *(Verma trace-log.) Let $K$ act on the weight spaces $m = 0, 1, 2, \dots$ of the Verma module $M(-\rho)$ of $U_q(\mathfrak{sl}_2)$ by $q^{-(2m+1)}$. Then*
$$
  F(x) = \frac{\mathrm{Tr}_{M(-\rho)}\ln(1 + xK)}{\mathrm{Tr}_{M(-\rho)}K}, \qquad h = \frac{1}{\mathrm{Tr}_{M(-\rho)}K}.
$$
4. *(Selection by bar covariance.) On the Verma module $M(\lambda)$, with $K$-weights $q^{\lambda - 2m}$, the $K$-normalised log-determinant has coefficients $q^{(n-1)(\lambda+1)}/(n\,[n]_q)$. These are invariant under $q \mapsto q^{-1}$ if and only if $\lambda = -1 = -\rho$. A framing prefactor $(1+q^2)^n q^{an+bw}$ is invariant under both Markov stabilisations at $z = q^3/(q^2+1)$ if and only if $a = -1$, $b = -2$, which is the framing $q^{-n-2w}$ of [the mass identity](#def:mass-identity); its per-strand factor $(1+q^2)q^{a}$ is bar invariant if and only if $a = -1$.*

Items (1)–(4) are identities. What they show about the mass tower is conditional on one premise.

**Premise $P_f$ (bar covariance of the slot functional).** The slot functional $f$ is covariant under the bar involution $\sigma \mapsto \sigma^{-1}$, $q \mapsto q^{-1}$: its coefficients are invariant under $q \mapsto q^{-1}$.

The rest of the tower is bar covariant by theorem. At the Markov parameter $z = q^3/(q^2+1)$ the Markov trace satisfies $\tau(\bar x) = \overline{\tau(x)}$ on every $H_n$, because $\overline{z} = z - h$ is exactly the Markov step for $\sigma^{-1} = \sigma - h$; induction over the normal form does the rest. The fidelity ratios of the colour tower inherit this covariance. The Temperley–Lieb generator $e = q - \sigma$ is bar invariant, and so is every Jones–Wenzl projector. This follows by induction along the Wenzl recursion $P_{k+1} = P_k - ([k]_q/[k+1]_q)\,P_k e_k P_k$, over any ring in which the $[k+1]_q$ are units, such as $\mathbb{Q}(q)$ or a localisation of the base ring. They are not units of the base ring itself. The colour weights $[k+1]_q/[2]_q^{\,k}$ are bar invariant because the $q$-integers are. Since the mass identity is linear and applies no logarithm, it says nothing about a nonlinear $f$, so $P_f$ remains a premise.

Granting $P_f$, item (4) selects $\lambda = -\rho$ and the symmetric $q$-integer. The framing that $P_f$ forces is the same one Markov stabilisation forces, so the two are a single principle. Then items (1)–(3) identify the tower term with $F = -\mathrm{Li}_2^q(-\,\cdot\,)$. One further step is assumed, not derived: that the radial factor is a $K$-normalised log-determinant over a Verma module at all.

The $q$-difference equation of item (1) is a known identity. With $s = q^{-1}$, $\prod_m(1 + x\,q^{-(2m+1)})$ is the inverse of Fock and Goncharov's quantum dilogarithm $\Psi_s(x)$, and (1) is their functional equation $\Psi_s(s^2x) = (1 + sx)\,\Psi_s(x)$. The proof here is independent of theirs. They normalise by $\ln q^2$ (the classical limit), whereas the tower uses $h = q - q^{-1}$.

The identification is with the *symmetric* Jackson integral. The bar symmetry of $f$ is formal, a statement about its coefficients: the convergent product form exists only for $q > 1$. Two other readings are refuted. The Woronowicz Haar state of $SU_q(2)$ has coefficients $q^j/(j\,[j+1]_q) \ne 1/(j\,[j]_q)$, so it gives a different functional. The plain (non-symmetric) Jackson integral gives $q^{-1}F(qx)$. The quantum pentagon identity cannot be applied to adjacent Hecke letters either: the trivial character $\sigma_i \mapsto q$ forces any $q$-Weyl relation $X_1X_0 = r\,X_0X_1$ between them to have $r = 1$.
