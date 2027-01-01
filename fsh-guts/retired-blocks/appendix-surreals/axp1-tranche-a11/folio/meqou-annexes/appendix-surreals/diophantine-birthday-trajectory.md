*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Diophantine birthday-trajectory theorem](#meqou-geometry-and-mass:thm:diophantine-birthday-growth); this annex entry preserves the original cross-reference target and annex context.

**Archimedean specialisation.** ## What "separated by birthday trajectory" can and cannot mean

Liouville and Roth separate many transcendental numbers from the algebraic ones by how well rationals approximate them. Can the surreal birthday do the same? As a statement about the birthday of the number itself, this is **impossible**.

The axiom $\mathrm{birthday}(\iota r) \le \omega$ places every real, algebraic and transcendental alike, inside $[0,\omega]$. In Conway's surreals the collapse is total: the dyadic rationals are born strictly before day $\omega$ and **every other real is born exactly on day $\omega$**, so

$$
  \mathrm{birthday}(\sqrt{2}) \;=\; \omega \;=\; \mathrm{birthday}(\pi).
$$

Two numbers with equal birthday are indistinguishable to every predicate of the birthday, so no criterion phrased in $\mathrm{birthday} \circ \iota$ can separate them, however cleverly chosen.

**The birthdays of the approximants do not separate either**

The next candidate is the growth of the birthdays of the dyadic rationals nearest to $\alpha$. A dyadic rational $a/2^k$ with $a$ odd, $k \ge 1$ and $j < a/2^k < j+1$, where $j \ge 0$ is an integer, is born exactly on day $j + k + 1$: the integer part costs $j+1$ days, and each binary digit one more. By symmetry the same holds for $-a/2^k$. If $|\alpha| \le j$ and $a/2^k$ is a dyadic of level $k$ nearest to $\alpha$, then

$$
  \mathrm{birthday}\!\left(\frac{a}{2^k}\right) \;\le\; j + k .
$$

So among denominators up to $n$ the birthday is at most $j + \log_2 n$, for every real $\alpha$. The bound depends on the size of $\alpha$ and on nothing else: a Liouville number obeys the same bound as $\sqrt{2}$.

**Where the information is**

Liouville and Roth are about how fast rationals approximate $\alpha$, which in surreal terms is the shape of the **sign expansion** — the path — not the ordinal at which it terminates.

**The obstruction does not transfer**

Moving to trajectories invites the same collapse a second time. Two reals whose sign expansions share a tail differ by a dyadic rational, so any criterion that is a function of the *trajectory* must be invariant under adding a rational. That is exactly the kind of blanket invariance which flattened the birthday version.

It survives, and for a reason that is a theorem:

| criterion | invariant under the ambiguity | constant on the irrationals |
|---|---|---|
| $\mathrm{birthday} \circ \iota$ | — | **yes** — separates nothing |
| $\mathrm{LiouvilleWith}\ p$ | yes | **no** — separates |

Approximability to order $p$ is invariant under a rational shift *and* takes both truth values. So the redirection moves to a criterion that survives the invariance its own encoding forces.

**What Liouville and Roth give**

**One direction is Liouville's theorem.** Liouville's theorem — a real approximable to every order is transcendental — is a classical theorem, with $\sum 2^{-n!}$ as a concrete example.

**Roth sharpens the same direction, not the converse.** An algebraic irrational has approximation exponent exactly $2$, so approximability to any order $p>2$ already forces transcendence, improving Liouville's degree-dependent bound. It says nothing about reals that approximate *slowly*. The naive converse — that slow approximation implies algebraicity — is **false at every $p$**, since almost every real is transcendental with exponent exactly $2$.

**The bridge, and where the exponent actually lives**

The sign expansion of a real is the greedy bisection: emit $+$ when the current value undershoots $\alpha$, $-$ otherwise. It provably brackets $\alpha$ at every step, and once bracketed each further sign halves the bracket, giving

$$
  \bigl\lvert \alpha - v_{n+k} \bigr\rvert \;\le\; \frac{\mathrm{gap}_n}{2^{k}} .
$$

**That rate alone certifies nothing.** The error falls as $2^{-k}$ but the denominator grows as $2^{k}$ too, so it is approximation of exponent $1$ — and *every* real is approximable to order $1$ for free.

The exponent lives in the **run structure**. A $+$ keeps the upper bound and raises the lower; a $-$ does the reverse. So a run of $k$ identical signs **freezes one endpoint** while the bracket keeps halving, leaving a rational fixed *before the run began* that approximates $\alpha$ to accuracy $2^{-k}$ better:

$$
  \Bigl\lvert \alpha - \frac{m}{2^{n}} \Bigr\rvert \;\le\; \frac{\mathrm{gap}_n}{2^{k}} ,
$$

with the denominator pinned by the invariant that every bound after $n$ steps is a dyadic over $2^n$. Accuracy decouples from denominator, which is precisely what an approximation exponent above $1$ means.

Measuring the run against $n$ rather than absolutely turns this into an exponent: a run of length $k \ge n t$ gives $\lvert \alpha - m/2^n \rvert \le 1/(2^n)^t$. And that closes the loop to the standard predicate —

$$
  \Bigl(\text{runs of length } \ge n t \text{ for infinitely many } n\Bigr)
  \;\wedge\;
  \alpha \notin \mathbb{Q}
  \quad\Longrightarrow\quad
  \mathrm{LiouvilleWith}\ t\ \alpha .
$$

So the trajectory picture's central assertion — that run structure in the sign expansion controls the Diophantine exponent — is a proved implication. Irrationality is not a technicality here: a rational $\alpha$ eventually *is* one of its own dyadic approximants, and the standard predicate excludes that case by definition.

**The remaining input is Roth's theorem**

What makes the criterion separate is **Thue–Siegel–Roth**: an algebraic irrational has approximation exponent exactly $2$, hence is not approximable to any order $p > 2$. Granting that, "approximable to order $3$" does what a separation must — it fails on *every* algebraic irrational and holds on an exhibited transcendental:

$$
  \text{Roth}
  \;\Longrightarrow\;
  \Bigl(\ \forall\, \alpha \ \text{algebraic irrational},\ \ \neg\,\mathrm{LiouvilleWith}\,3\,\alpha \Bigr)
  \ \wedge\
  \mathrm{LiouvilleWith}\,3\Bigl(\textstyle\sum_{n} 2^{-n!}\Bigr).
$$

The second conjunct is unconditional; the first is exactly Roth.

Roth proved it in 1955.

A name collision needs care. Searching a formal library for "Roth's theorem" *succeeds* — and returns the **additive-combinatorics** result on three-term arithmetic progressions, an unrelated theorem sharing the name. Thue–Siegel–Roth is absent, and a search by name says otherwise.

So the surreal side is not the obstacle. The birthday bound above is proved in Conway's surreals. It does not follow from the birthday axioms alone: it needs a per-step bound on $\mathrm{birthday}(x/2)$, which the axioms neither supply nor imply.
