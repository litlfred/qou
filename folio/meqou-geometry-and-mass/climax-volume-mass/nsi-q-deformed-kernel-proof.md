The lemma makes two claims of different kinds: that the categorical mass of a
filament carries the kernel $[2]_q/(r^2 - \hbar_q^2)$ in place of $1/r^2$, and
that this kernel blows up at $r = \hbar_q$. The first is the lemma's
hypothesis (K), so the lemma is conditional on it; the second is an elementary
fact about a rational function and is proved below in full.

*The kernel identification (hypothesis (K)).* The $q$-deformed commutator
$[\hat{X}, \hat{P}]_q = \hat{X}\hat{P} - q\hat{P}\hat{X} = i\hbar_q$ is what
motivates the replacement: it puts a length scale $\hbar_q$ into the
position–momentum pairing, and the kernel $[2]_q/(r^2 - \hbar_q^2)$ is the
simplest deformation of $1/r^2$ that sees that scale, reduces to $2/r^2$, a multiple of the classical kernel, as
$q \to 1$ (where $\hbar_q \to 0$ and $[2]_q \to 2$), and
depends on $r$ only through $r^2$. Showing that the two-point contribution of
non-adjacent strands to $\mathfrak{m}(\varrho)$, computed from the
$q$-Hodge star ([Definition](#meqou-foundations:def:q-hodge-star)), equals this kernel would
turn (K) into a theorem; that computation is not carried out, and the
inheritance claim of the lemma is exactly (K).

*The hard singularity.* Write $r = \lvert \varrho(s) - \varrho(t) \rvert$ and
take $q$ real with $q \neq 0, 1$. Two facts about the constants come first.
Since $\hbar_q = 1 - q^{-1}$, it vanishes only at $q = 1$, so
$\hbar_q \neq 0$. Since $q \cdot [2]_q = q^2 + 1 > 0$, the numerator $[2]_q$
never vanishes. Now factor the denominator,

$$
  r^2 - \hbar_q^2 = (r - \hbar_q)(r + \hbar_q).
$$

As $r \to \hbar_q$ the second factor tends to $2\hbar_q \neq 0$, so it stays
bounded and bounded away from zero on a small enough neighbourhood (for
$\lvert r - \hbar_q \rvert < \lvert \hbar_q \rvert$ it lies between
$\lvert \hbar_q \rvert$ and $3 \lvert \hbar_q \rvert$). The first factor tends
to zero. A fixed nonzero numerator over a denominator tending to zero gives

$$
  \Bigl\lvert \frac{[2]_q}{r^2 - \hbar_q^2} \Bigr\rvert
  \;\ge\; \frac{\lvert [2]_q \rvert}{3 \lvert \hbar_q \rvert \,\lvert r - \hbar_q \rvert}
  \;\longrightarrow\; \infty
  \qquad (r \to \hbar_q).
$$

So the kernel has a simple pole at $r = \hbar_q$ (for $0 < q < 1$ the pole sits at
$r = \lvert \hbar_q \rvert$, the same argument applying to the factor
$r + \hbar_q$). The pole is simple, so the kernel changes sign across it. The
product of the kernel with $[2]_q$ is $[2]_q^2 / (r^2 - \hbar_q^2)$, which has the sign of
$r - \lvert \hbar_q \rvert$ because $r \geq 0$. For $q > 0$, where $[2]_q > 0$, the kernel is
positive for $r > \lvert \hbar_q \rvert$ and negative inside; for $q < 0$ the two signs are exchanged. The
singularity is a divergence of the absolute value, which is what "hard" means
in the statement; it is not by itself an infinite potential wall on both
sides. $\square$
