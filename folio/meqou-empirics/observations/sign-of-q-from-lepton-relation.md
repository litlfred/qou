*Let $R$ be a commutative ring and $q \in R$ a unit.*

1. *Let $g_1, g_2, \dots$ be elements of an $R$-algebra that satisfy the braid relations and $g_i^2 = (q - q^{-1})\,g_i + 1$. Then the elements $-g_i$ satisfy the braid relations and the same quadratic relation with $-q$ in place of $q$. A word of length $k$ in the $-g_i$ is $(-1)^k$ times the same word in the $g_i$.*
2. *The normaliser $[3]_q!/q^3 = (1 + q^{-2})(1 + q^{-2} + q^{-4})$ and, for $\alpha \in R$, the equation $[9]_q\,[10]_q\,\alpha = q^{-1}$ do not change when $q$ is replaced by $-q$.*
3. *Let $R$ be ordered. If $(1 - q^{-1})^2 < 1$, then $q > 0$.*
4. *Let $R$ have no zero divisors and let $s \in R$ with $(1 - q^{-1})^2 = s^2$. Then $q\,(1 - s) = 1$ or $q\,(1 + s) = 1$.*

**The sign of $q_0$.** The Markov parameter $z = q^N/[N]_q$ of the trace on the Hecke algebra changes sign with $q$, as does each $g_i$ in item 1. So the trace of a braid word of length $k$ at $-q$ is $(-1)^k$ times its trace at $q$. The Borromean word has six crossings, so with item 2 the [Borromean observable](#meqou-foundations:def:f-bor-borromean-observable) $F_{\mathrm{Bor}}$ and the [coupling](#meqou-standard-model:prop:em-coupling-projection) take the same value at $q$ and at $-q$. Nor does [positivity of the trace](#meqou-foundations:prop:positive-trace-real-parameter) distinguish the two.

The [Planck constant](#meqou-foundations:def:quantum-planck-constant) $\hbar_q = 1 - q^{-1}$ does, since $\hbar_{-q} = 2 - \hbar_q$. In the [lepton relation](#conj:muon-lepton-relation) $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$, suppose that the mass ratio is larger than $\mathrm{Vol}(4_1)$. Then $\hbar_q^2 < 1$, and by item 3 a real $q$ is positive. The relation also [makes $q_0$ real](#prop:real-q-from-lepton-relation). So the sign follows from the lepton relation, which is itself a conjecture, and this inequality.

**What stays open.** Write $\hbar_q^2 = s^2$ with $0 < s < 1$. By item 4 the solutions are $q = 1/(1 - s) > 1$ and $q = 1/(1 + s) < 1$. Both are positive, and they are not inverse to each other, since their product is $1/(1 - s^2)$. The lepton relation alone does not choose between them. Together with the proton relation it gives [$q_0 > 1$](#prop:q-above-one-from-mass-relations).
