The idea is that the pair contribution is, by its definition, a finite sum
of two-factor terms of the level-$n$ trace, and hypothesis (I) of the lemma
evaluates each of those terms exactly. So the proof reduces to checking that
the sum runs over each unordered pair once and that no step replaces an
equality by a bound.

*Where the pair terms come from.* By the Markov-trace factorization theorem
([Exact factorization of the nuclear Markov trace](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)),
the level-$n$ Markov trace of a product of factors decomposes as a sum over
subset structures, each weighted by a power of the Markov parameter $z$.
The pair contribution $\mathrm{pairs}_n$ is the part of this sum carried by
the two-element subsets $\{i, j\}$ of the $N_n$ centres, so it is a sum of
$\binom{N_n}{2}$ terms, finite because $N_n$ is.

*Why the weight is $z^2$.* For a two-factor subset the weight is that of a
pair of generators, $\mathrm{tr}_M(\sigma_i \sigma_j) = z^2$ for $i < j$
([All-pairs Markov-trace identity](#prop:markov-pair-z2)): the larger
generator $\sigma_j$ does not occur in $\sigma_i$, so the Markov property
peels it off as a factor $z$, and $\mathrm{tr}_M(\sigma_i) = z$ supplies the
other. This holds whether or not $i$ and $j$ are adjacent, so every pair in
$\mathcal{P}_n$ carries the same weight. Hypothesis (I) says that the rest
of the pair term is $-\mathrm{Li}_2^q(-|\hat V_i^{(n)} \hat V_j^{(n)}|)$; the proof
uses this as given and does not derive it.

*Each unordered pair once.* By
[pair commutation at the traced-volume level](#lem:vhat-pair-commutation-trace),
$|\hat V_i^{(n)} \hat V_j^{(n)}| = |\hat V_j^{(n)} \hat V_i^{(n)}|$, so the
term attached to a pair does not depend on the order of its two centres,
and indexing by $i < j$ counts each subset $\{i, j\}$ exactly once.

*Summation.* Replacing each of the finitely many pair terms by its value
from (I) and adding gives

$$
  \mathrm{pairs}_n
  \;=\;
  -z^2 \sum_{(i, j) \in \mathcal{P}_n}
    \mathrm{Li}_2^q\!\bigl(-\bigl|\hat V_i^{(n)} \hat V_j^{(n)}\bigr|\bigr).
$$

Each step is an equality: the decomposition of the trace, the Markov
peeling, the identification (I) and a finite sum. This is why the formula
is an equality rather than a bound. $\square$
