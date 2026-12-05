*Let $q > 1$, $h = q - q^{-1}$ and $[n]_q = (q^n - q^{-n})/(q - q^{-1})$. For a braid word $W$ and colours $k \ge 0$, let $\hat\omega_k$ be the normalised Markov state of the colour-$k$ tower, $\hat\omega_k = J_k/[k+1]_q^{\,n}$, and let*

$$
  \hat R_k(W) = \frac{\hat\omega_k(W^\dagger W)}{\hat\omega_k(W)^2}, \qquad x_k(W) = \frac{1}{\hat R_k(W)}
$$

*be the paired-word fidelity ratio and its inverse. The* mass tower in the colour–fidelity chart *is*

$$
  \mathcal M(W) = \sum_{k \ge 0} w_k\,\bigl(f\bigl(x_k(W)\bigr) - f(1)\bigr),
  \qquad
  w_k = \tau(P_k) = \frac{[k+1]_q}{[2]_q^{\,k}},
  \qquad
  f(x) = h\sum_{m \ge 0}\ln\bigl(1 + x\,q^{-(2m+1)}\bigr) = -\mathrm{Li}_2^q(-x),
$$

*where $P_k$ is the colour-$k$ Jones–Wenzl projector.*

This form is provisionally adopted for production. It remains under research, and its four ingredients have different status.

1. **The slot functional $f$ is derived.** It is the symmetric Jackson integral of $\ln(1+t)/t$ and the $K$-normalised trace-log on the Verma module $M(-\rho)$ ([radial trace-log](#prop:mtower-radial-trace-log)), given premise $P_f$, bar covariance of the slot functional. Premise $P_f$ and the log-determinant form of the radial factor follow once the slot carries the Molien colour measure, an adopted principle ([Verma origin](#conj:mtower-verma-origin)).
2. **The orientation $x_k = 1/\hat R_k$ is chosen.** When $\hat\omega_k$ is a positive state, Cauchy–Schwarz gives $\hat\omega_k(W)^2 \le \hat\omega_k(W^\dagger W)$. So $\hat R_k \ge 1$ and $x_k \in (0, 1]$, inside the disc of convergence of $f$. Requiring the argument to lie in that disc is a convention, not a derivation, so the orientation is an adopted principle. Among the tower charts tested, this is the only one whose entries stay in the base ring: $[k+1]_q$ enters only in a numerator. The chart is evaluated on fixed presentations of the nuclear words, and it depends on the presentation: it is not an invariant of the braid class. Each Markov stabilisation multiplies $\hat R_1$ by a universal factor, $c_+ = (q^2+1)(q^4+1)/q^6$ for a positive move and $c_- = q^6 c_+$ for a negative one, and stabilisation is normalised by these factors. Conjugation is the real obstruction. At real $q > 1$ the Hecke algebra has no linear dagger with $\sigma^\dagger = \sigma^{-1}$, so $(yWy^{-1})^\dagger(yWy^{-1})$ need not be conjugate to $W^\dagger W$, and $\hat R_k$ changes under conjugation. Of the functionals tested, only the linear trace $\tau$ is invariant under both Markov moves and conjugation.
3. **The colour weights $w_k$ are derived, given the ruled one-row sector.** The weight $w_k$ is the canonical Markov state, at $z = q^3/(q^2+1)$, applied to the Jones–Wenzl projector $P_k$, $w_k = [k+1]_q/[2]_q^{\,k} = \operatorname{qdim} V_k/(\operatorname{qdim} V_1)^k$, as the classification of mass states later in this section shows. It takes the same value on $P_k \otimes 1$ at every strand level. A copy of $V_k$ first realised at level $k + 2j$ would instead receive $w_k/[2]_q^{\,2j}$, so the only apparent freedom is the level of realisation. It is fixed: the colour-$k$ slot is computed on the $k$-cable through $P_k$, so its weight is read at level $k$, the first appearance, which is the one-row sector (former named choice N16). The weights are positive and invariant under $q \mapsto q^{-1}$, they lie in the base ring, and their total is finite: $\sum_{k\ge 0} w_k = [2]_q^2$. The level sum is the expected accumulated slot cost along the initial symmetric run of the Markov-trace walk: the law of the run is a theorem, and combining the levels additively is the additivity of a state on $K_0$.
4. **The vacuum mass is forced to be $0$; the sign is chosen.** Piece-locality, together with the unknot being the unit of connected sum, forces the vacuum mass to be $0$. This rules out the unsubtracted sum $\sum_k w_k f(x_k)$, which gives the unknot the mass $[2]_q^2 f(1) \ne 0$. Two subtracted forms satisfy it, and they differ by sign. The form above is the one adopted: every mass is $\le 0$, measured downward from the vacuum. Its sign agrees with the stretch principle, under which binding grows with the excess resistance $\hat R$ of the bound word over its pieces. That sign is a choice, not a derivation. The opposite form $\sum_k w_k\,(f(1) - f(x_k)) \ge 0$ would flip every binding, so the sign of the functional is open.

Premise $P_f$ follows from the identification of the slot with the framed one-strand tower, which in turn follows from the Molien colour measure adopted for the slot. The exclusion statistic is derived from positivity of the slot product. Chosen: the orientation (the overall sign of $f$) and the sign of the vacuum subtraction. The scale in MeV is the energy unit $U = m_e/f$, $f = q^2(q^2-1)/(q^4+1)$ (owner ruling 2026-12-04); the measured $Q_\beta(n)$ is a comparison value only.

**Cluster decomposition.** For unlinked pieces the mass is additive, $\mathcal M(A \sqcup B) = \mathcal M(A) + \mathcal M(B)$, derived from piece-locality on the split part of the canonical decomposition. Binding is therefore measured against the unlinked baseline, $B = \mathcal M(\text{pieces}) - \mathcal M(\text{bound})$. With the form above, a composite binds at colour $k$ exactly when $\kappa_k = x_k(\text{bound})/\prod x_k(\text{pieces}) < 1$, that is, when $\hat R_k(\text{bound}) > \prod \hat R_k(\text{pieces})$. A connected sum gives $\kappa_k = 1$, because $\hat R_k$ is multiplicative across it, and so it carries no binding. As an interpretation only, this is the stretch reading: binding is the excess resistance of the bound word over its pieces.

With $x_k \in [0,1]$ the series converges absolutely and $-f(1)\,[2]_q^2 \le \mathcal M(W) \le 0$, because $f$ is increasing and $0 \le f(x) \le x$ for $x \ge 0$. The vacuum, with every $x_k = 1$, has $\mathcal M = 0$.

The colour slots $f(x_k) - f(1)$ are the coefficients of a mass with values in the representation ring of $U_q(\mathfrak{sl}_2)$, and $\mathcal M$ is its image under the Markov state; that $K_0$-valued mass is defined after the assumed principles below.

Several of the principles used here are adopted by ruling rather than derived. They are listed, as relaxable assumptions, in the remark that follows.
