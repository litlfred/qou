**Proof sketch.** The argument below is conditional on one identification
that is not derived: (I) the two-factor subset term of the level-$n$ trace,
for a pair $(i, j)$, equals $z^2\,\Phi_q(|\hat V_i^{(n)} \hat V_j^{(n)}|)$.
The sketch explains where the two ingredients of (I) come from, and then
shows that, granted (I), summing over pairs gives the stated formula with
no inequality anywhere.

*The weight $z^2$.* By the Markov-trace factorization theorem
([Exact factorization of the nuclear Markov trace](#thm:markov-trace-factorization)),
the level-$n$ Markov trace of a product of factors decomposes as a sum over
subset structures, each weighted by a power of the Markov parameter $z$.
For a two-factor subset the weight is that of a pair of generators,
$\mathrm{tr}_M(\sigma_i \sigma_j) = z^2$ for $i < j$
([All-pairs Markov-trace identity](#prop:markov-pair-z2)): the larger
generator $\sigma_j$ does not occur in $\sigma_i$, so the Markov property
peels it off as a factor $z$, and $\mathrm{tr}_M(\sigma_i) = z$ supplies the
other. This holds whether or not $i$ and $j$ are adjacent.

*The term $\Phi_q$.* The quantum dilogarithm $\Phi_q$ evaluated at the
absolute value of the pair product $|\hat V_i^{(n)} \hat V_j^{(n)}|$ is the
regularized contribution of the pair to the jet-tower mass. That this
regularized volume is what multiplies the weight $z^2$ in the factorization
is the content of (I), and the sketch does not show it.

*Summation.* By
[pair commutation at the traced-volume level](#lem:vhat-pair-commutation-trace),
$|\hat V_i^{(n)} \hat V_j^{(n)}| = |\hat V_j^{(n)} \hat V_i^{(n)}|$, so the
term attached to a pair does not depend on the order of its two centres,
and summing over the unordered pairs of $\mathcal{P}_n$ counts each pair
once. Granted (I), each pair contributes exactly
$z^2\,\Phi_q(|\hat V_i^{(n)} \hat V_j^{(n)}|)$, and adding these terms gives

$$
  \mathrm{pairs}_n
  \;=\;
  z^2 \sum_{(i, j) \in \mathcal{P}_n}
    \Phi_q\!\bigl(\bigl|\hat V_i^{(n)} \hat V_j^{(n)}\bigr|\bigr).
$$

Every step after (I) is an equality, which is why the formula is an
equality rather than a bound. $\square$
