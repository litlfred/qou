The idea is that, once all the local orders live in one ordered group and only finitely many of them are nonzero, the global order is an ordinary finite sum, and finite sums in an ordered abelian group behave the way sums of numbers do: they add termwise, and they respect inequalities.

**Step 1. The global order is well defined.** Fix an adelic observable $f = (f_v)_v$ and let $S$ be the finite set of places $v$ with $\ordw_v(f_v) \neq 0$. Every place outside $S$ contributes $0$, so $\sum_v \ordw_v(f_v)$ is the finite sum $\sum_{v \in S} \ordw_v(f_v)$ in $\Gamma$. Enlarging $S$ by places with zero order does not change it, so for two observables one may use a common finite set containing both of their active places.

**Step 2. Additivity over places.** Let $a = (a_v)$ and $b = (b_v)$ be two families of local orders, both zero outside a common finite set $S$. Their termwise sum $a + b$ is again such a family, and since $\Gamma$ is abelian a finite sum can be split termwise:
$$
  \sum_{v \in S} (a_v + b_v) = \sum_{v \in S} a_v + \sum_{v \in S} b_v .
$$
So the global order of a termwise sum is the sum of the global orders. When the local orders are valuations, so that the order of a product $f_v g_v$ is $\ordw_v(f_v) + \ordw_v(g_v)$, this reads $\ordw_{\mathbb{A}}(fg) = \ordw_{\mathbb{A}}(f) + \ordw_{\mathbb{A}}(g)$.

**Step 3. Squeeze coherence.** Here squeeze coherence means: if $\ordw_v(g_v) \le \ordw_v(f_v)$ at every place, with strict inequality at one place $v_0$, then $\ordw_{\mathbb{A}}(g) < \ordw_{\mathbb{A}}(f)$. In an ordered abelian group, adding inequalities gives an inequality, and if one of the added inequalities is strict so is the sum, because $x < y$ and $x' \le y'$ give $x + x' < y + x' \le y + y'$. Applying this term by term over $S$ gives the strict global inequality. So a squeeze proved separately at each place passes to the adelic order. $\square$

**Relation to Tate's thesis.** Tate writes the global zeta integral as a restricted product of local zeta integrals $\zeta_v(f_v, s)$, one per place \cite{tate1967}. Here the global :refterm[Reeb infinitesimal]{#reeb-epsilon} is the restricted product of the local $\varepsilon_v$, and taking orders turns that product into the sum of Step 2.

**What the hypothesis costs.** The sum in Step 1 only makes sense because every $\ordw_v$, including the archimedean place, takes values in the same group $\Gamma$. That is a real assumption: it asks the local surreal orders to be commensurable, one coherent filtration across all places. Without it there is no global order to speak of.

In Lean, `QOU.AlgebraicSubstrate` defines the global order as the finite sum `globalOrd` over the active set; Step 2 is `adelic_reeb_order_additive` and Step 3 is `adelic_reeb_squeeze_local_to_global`, both over an arbitrary linearly ordered abelian group.
