**Proof sketch.** The upper bound is proved below from the closed form, but the strict lower bound is not: it treats the splitting as $M_N$ times the positive aether factor up to a correction of order $(\Delta m/M_N)^2$, and no bound on that correction is given showing it cannot cancel the leading term.

Two ingredients:

1. **Positivity** (lower bound). By :refterm[aether]{#aether} construction,
 $q > 1$ implies $(q-1)^2 > 0$ and $1 - q^{-4} > 0$. Their
 product is positive; division by $3$ preserves the sign. By
 [Aether-pure derivation of the dressed-quark mass splitting](flavor-dressed-mass-from-substrate-split.md)
 the splitting $\mu_{\mathfrak{d}} - \mu_{\mathfrak{u}}$ is
 $M_N$ times this positive aether factor (modulo
 $O((\Delta m / M_N)^2)$, which is below the leading term), so
 the difference is strictly positive.

2. **Upper bound.** The aether factor satisfies
 $$
     \frac{(q - 1)^2 (1 - q^{-4})}{3}
     \;<\;
     \hbar_q^2 \cdot h_q \cdot [2]_q
     \;=\;
     \frac{(q-1)^2}{q^2} \cdot (q - q^{-1}) \cdot (q + q^{-1})
     \;=\;
     \frac{(q-1)^2 (q^4 - 1)}{q^4}.
   $$
 Both expressions share the numerator $(q-1)^2$; their ratio is
 $$
     \frac{(1 - q^{-4}) / 3}{(q^4 - 1)/q^4}
     \;=\;
     \frac{(q^4 - 1)/(3 q^4)}{(q^4 - 1)/q^4}
     \;=\;
     \frac{1}{3},
   $$
 The aether factor of the proposition equals $1/3$ of the
 bound expression times the Skein factor of the canonical Markov trace
 $q(q^2+1)/(q^4+1)$. That factor is at most $1$ for $q > 0$,
 because
 $$
     q^4 + 1 - q(q^2 + 1) = (q - 1)(q^3 - 1) \;\ge\; 0 .
 $$
 So the splitting is at most $\tfrac13 M_N \hbar_q^2 h_q [2]_q$,
 which is strictly below $M_N \hbar_q^2 h_q [2]_q$.

## Tightness

The bound is **not** tight: the slack-ratio identity above shows
that the realised splitting is exactly $(1/3) \cdot
q(q^2+1)/(q^4+1)$ of the bound (plus a small higher-order
correction). The sharper bound
factor $q(q^2+1)/(q^4+1)$ equals $1$ only at $q = 1$. The dominant factor is the explicit $1/3$ baked
into the aether formula of
[Aether-pure derivation of the $u$--$d$ flavor split](flavor-split-substrate.md).
Tightening would require either:

- A finer aether factor that absorbs the $1/3$ directly into
 the categorical derivation (rather than as an artefact of the
 closed-form algebra).
- A different categorical bound source (e.g.
 [Hecke convergence bound: $\mathrm{MAE}(H_k) \leq C \cdot r^{-(k-3)}$](hecke-convergence-bound.md)
 applied to the splitting word), which would need a separate
 argument.

## Per-flavor bounds (out of scope)

This theorem does not assert per-flavor bounds
$0 < \mu_q < c \cdot M_N$. Such bounds require additional
non-aether inputs (the nucleon-baryon sum rule for the average
$\bar\mu$); see
[Dressed-quark numerology at $q_0$](../observations/dressed-quark-numerology-at-q0.md). $\square$
