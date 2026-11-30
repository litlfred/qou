*Let $q > 1$, $h = q - q^{-1}$ and $[n]_q = (q^n - q^{-n})/(q - q^{-1})$. For a braid word $W$ and colours $k \ge 0$, let $\hat\omega_k$ be the normalised Markov state of the colour-$k$ tower, $\hat\omega_k = J_k/[k+1]_q^{\,n}$, and let*

$$
  \hat R_k(W) = \frac{\hat\omega_k(W^\dagger W)}{\hat\omega_k(W)^2}, \qquad x_k(W) = \frac{1}{\hat R_k(W)}
$$

*be the paired-word fidelity ratio and its inverse. The* mass tower in the colour–fidelity chart *is*

$$
  \mathcal M(W) = \sum_{k \ge 0} w_k\, f\bigl(x_k(W)\bigr),
  \qquad
  w_k = \tau(P_k) = \frac{[k+1]_q}{[2]_q^{\,k}},
  \qquad
  f(x) = h\sum_{m \ge 0}\ln\bigl(1 + x\,q^{-(2m+1)}\bigr) = -\mathrm{Li}_2^q(-x),
$$

*where $P_k$ is the colour-$k$ Jones–Wenzl projector. Its* vacuum-subtracted form *is $\mathcal M(W) - f(1)\sum_k w_k = \sum_k w_k\bigl(f(x_k) - f(1)\bigr)$.*

This form is provisionally adopted for production, with the unsubtracted vacuum form and the colour weights $w_k$ as a provisional principle. It remains under research, and its four ingredients have different status.

1. **The slot functional $f$ is derived**, conditional on premise $P_f$, bar covariance of the slot functional. It is the symmetric Jackson integral of $\ln(1+t)/t$ and the $K$-normalised trace-log on the Verma module $M(-\rho)$ ([radial trace-log](#prop:mtower-radial-trace-log)). Premise $P_f$ and the log-determinant form of the radial factor are conjectural ([Verma origin](#conj:mtower-verma-origin)).
2. **The orientation $x_k = 1/\hat R_k$ is forced.** When $\hat\omega_k$ is a positive state, Cauchy–Schwarz gives $\hat\omega_k(W)^2 \le \hat\omega_k(W^\dagger W)$. So $\hat R_k \ge 1$ and $x_k \in (0, 1]$, inside the disc of convergence of $f$. Among the tower charts tested, this is the only one whose entries stay in the base ring: $[k+1]_q$ enters only in a numerator. The chart is evaluated on fixed presentations of the nuclear words, and it depends on the presentation: it is not an invariant of the braid class. Each Markov stabilisation multiplies $\hat R_1$ by a universal factor, $c_+ = (q^2+1)(q^4+1)/q^6$ for a positive move and $c_- = q^6 c_+$ for a negative one, and stabilisation is normalised by these factors. Conjugation is the real obstruction. At real $q > 1$ the Hecke algebra has no linear dagger with $\sigma^\dagger = \sigma^{-1}$, so $(yWy^{-1})^\dagger(yWy^{-1})$ need not be conjugate to $W^\dagger W$, and $\hat R_k$ changes under conjugation. Of the functionals tested, only the linear trace $\tau$ is invariant under both Markov moves and conjugation.
3. **The colour weights $w_k$ are a named choice, adopted as a provisional principle.** They are positive and invariant under $q \mapsto q^{-1}$, they lie in the base ring, and their total is finite: $\sum_{k\ge 0} w_k = [2]_q^2$. Of the candidates tested, they are the only ones meeting every derived constraint, but they are not forced. Combining the colour levels with these weights is itself a choice. The level sum is the expected accumulated slot cost along the initial symmetric run of the Markov-trace walk. This is derived from per-level additivity and the trace as path measure, given one further reading: that $P_k$ records that the walk is still symmetric at level $k$.
4. **The vacuum convention is provisionally the unsubtracted form; its derivation is open.** The unsubtracted $\mathcal M$ is non-negative. The subtracted form's sign is not forced, and switching between the two flips every binding. Piece-locality, together with the unknot being the unit of connected sum, forces the vacuum mass to be $0$. The unsubtracted form gives the unknot the mass $[2]_q^2 f(1) \ne 0$, so it is inconsistent with piece-locality: the provisional choice conflicts with a ruled principle. The two subtracted forms (vacuum-subtracted, and its negative) both satisfy it, and the choice between them is open.

Still to be derived: how the colour levels are combined, the vacuum form, and premise $P_f$. The scale in MeV is not derived but chosen: the binding unit is the calibration $Q_\beta(n)$.

With $x_k \in [0,1]$ the series converges absolutely and $0 \le \mathcal M(W) \le [2]_q^2$, because $0 \le f(x) \le x$ for $x \ge 0$.
