Theorems 2 and 8 hold over any commutative ring, so they cover algebras over
$k[[h]]$ as long as every element is a finite sum. Quantum groups do not stay
within finite sums. Their relations, such as $[E, F] = \sinh(hH)/\sinh(h)$,
are infinite series. The algebra is then a completion, where division by the
relations need not stop but converges $h$-adically. This section extends both
theorems to that setting.

The idea is to work modulo $h$, where the classical theory applies, and then
climb back up. The [setting](#def:ugb-hadic-setting) is an $h$-adically
complete algebra $\hat A$ that reduces modulo $h$ to a monomial algebra, with
relations $\mathcal{G}$ that reduce to a unital Gröbner basis. The
[lifting lemma](#lem:ugb-adic-topological-basis) says when a basis modulo $h$
lifts to a topological basis. The [main theorem](#thm:ugb-hadic-groebner)
applies it to $\hat A/\bar I$, where $\bar I$ is the closed ideal of the
relations. The normal words always span $\hat A/\bar I$ topologically. They
form a topological basis exactly when $\hat A/\bar I$ has no $h$-torsion,
and that holds exactly when the $S$-polynomials reduce to zero
$h$-adically, with multiples of $h$ counted as lower terms. This last
condition is the [Buchberger test](#thm:buchberger) read $h$-adically
\cite{hellstrom2007diamond}.

Throughout, $R$ is a commutative ring and $h \in R$.
