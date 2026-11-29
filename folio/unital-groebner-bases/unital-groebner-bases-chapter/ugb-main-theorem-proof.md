Now we may proceed with the proof of our theorem.

Let $f$ be an element of $A$. Then the
[division algorithm](#def:division-algorithm) allows us to write:

$$
f = r + \tilde{f}
$$

with $r \in O(I)$ and $\tilde{f} \in I$. By ([Lemma 6](#lem:generator-choice))
we see that we can take $r \in \tilde{O}(\mathcal{G})$. As $f$ is arbitrary in
$A$, we then have

$$
A = I + \tilde{O}(\mathcal{G})
$$

The theorem will follow if we can show that this sum is direct, which in turn
will follow from showing that $r$ is unique. So suppose that the division
algorithm produces two representations for $f$:

$$
f = \tilde{f} + r = \tilde{f}' + r'
$$

Then we have $\tilde{f} - \tilde{f}' \in I$ so that $r - r' \in I$. Now assume
that $r - r' \ne 0$, then ([Lemma 6](#lem:generator-choice)) shows that if there
is some $h \in I$ such that $\LT(h) \mid r - r'$ then there is some
$g_{\gamma} \in \mathcal{G}$ such that $\LT(g_{\gamma}) \mid r - r'$. But then,
by construction of $r$ and $r'$, we know that there is no such $g_{\gamma}$ and
we will have a contradiction by taking $h = r - r'$.

*Editorial note.* The source writes "$\tilde(f) \in I$"; it is
$\tilde{f} \in I$.
