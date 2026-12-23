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

*Editorial notes.* (a) The source writes "$\tilde(f) \in I$"; it is
$\tilde{f} \in I$. (b) Here $\tilde{O}(\mathcal{G})$ is the module of the
statement, spanned by the monomials that are not the leading monomial of any
element of $I$. The division algorithm reaches it for two reasons: the leading
coefficients of the nonzero products $u g v$ are units, so that every monomial
$\LM(u g v)$ can be cancelled, and $\mathcal{G}$ is a Gröbner basis, so that every
$\LM(h)$ with $h \in I$, $h \ne 0$, is such a monomial
([Lemma 6](#lem:generator-choice)). (c) The sum is direct because
$I \cap \tilde{O}(\mathcal{G}) = 0$: an element $h \ne 0$ of both would have a
leading monomial $\LM(h)$ with $h \in I$, and this monomial does not occur in any
element of $\tilde{O}(\mathcal{G})$. This is the argument above with
$h = r - r'$. (d) Part (1) follows from part (2): the projection of
$A = I \oplus \tilde{O}(\mathcal{G})$ onto the second summand is $R$-linear and
surjective with kernel $I$, so it induces $A/I \simeq \tilde{O}(\mathcal{G})$, and
$\tilde{O}(\mathcal{G})$ is free on the monomials that span it.
