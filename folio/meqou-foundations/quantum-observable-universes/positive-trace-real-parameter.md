Let $F$ be a commutative ordered ring that is Archimedean and in which every positive element is a unit. Let $K \neq 0$ be a commutative ring without zero divisors, with an involution $a \mapsto \bar a$ and a partial order in which the elements $\geq 0$ are the sums of elements $\bar a a$. Let $F \to K$ be a ring homomorphism that preserves and reflects the relation $\geq 0$, and whose image contains the **real** elements of $K$, those with $\bar a = a$. The example is $F = \mathbb{R}$, $K = \mathbb{C}$ with complex conjugation.

Let $q \in K$ be a unit such that $\delta = q + q^{-1}$ is a unit and is real. Let $\mathrm{TL}_n(q)$ be the Temperley–Lieb algebra on $n$ strands over $K$ with loop value $\delta$ and generators $e_i$. Let $x \mapsto x^*$ be the map on $\mathrm{TL}_n(q)$ that reverses products, conjugates scalars and fixes each $e_i$. Let $\mathrm{tr}$ be a normalised trace on the tower $\mathrm{TL}_1(q) \subset \mathrm{TL}_2(q) \subset \cdots$ with the Markov property $\mathrm{tr}(x e_n) = \delta^{-1}\,\mathrm{tr}(x)$ for $x \in \mathrm{TL}_n(q)$, as in [the theorem on the Markov trace](#thm:jones-markov-trace). Call $\mathrm{tr}$ **positive** if $\mathrm{tr}(x^* x) \geq 0$ for all $x$ on every number of strands, and **strictly positive** if in addition $\mathrm{tr}(x^* x) = 0$ only for $x = 0$.

1. If $\mathrm{tr}$ is positive, then $q$ is real, or $q^{2k} = 1$ for some $k \geq 3$. In the second case there is an element $p \neq 0$ on $k - 1$ strands with $\mathrm{tr}(p^* p) = 0$.
2. A strictly positive $\mathrm{tr}$ exists exactly when $q$ is real.

So strict positivity excludes the roots of unity other than $\pm 1$. Item 1 is the necessity half of the theorem of Vaughan F. R. Jones \cite{jones1983} on the index $\delta^2$: it is at least $4$, or equal to $4\cos^2(\pi/k)$ for an integer $k \geq 3$.

**What positivity leaves open.** The conclusion that $q$ is real does not change when $q$ is replaced by $q^{-1}$ or by $-q$. So strict positivity selects neither a sign nor one of $q$ and $q^{-1}$, and it gives no value of $q$.

**Positivity is a choice.** Even with antiparticle duals, non-degenerate Haar pairing, and a degree-two volume form, the conditions of a [quantum observable universe](#def:quantum-observable-universe) contain no involution and no positivity. Over $R = \mathbb{C}$ the [construction with a given loop value](#thm:universe-with-given-loop-value) gives a model, with a chosen frame, of its axioms N0 to N2 and W0 to W2 with $\delta = -(a^2 + a^{-2})$ for every $a \neq 0$ with $a^4 \neq -1$, that is with $q = -a^2$ any nonzero complex number other than $\pm i$. So these conditions do not imply that $q$ is real. That the Markov trace is strictly positive is a further condition on the model.

**Example.** For $q = e^{\pi i/3}$ we have $\delta = 1$ and $q^6 = 1$. On two strands $p = 1 - e_1$ satisfies $p^* p = p$ and $\mathrm{tr}(p) = 1 - \delta^{-1} = 0$.

**Remark.** The Archimedean property is needed. If $4 - \delta^2$ is a positive infinitesimal, then all the traces of projectors used in the proof are positive, although $\delta^2 < 4$.
