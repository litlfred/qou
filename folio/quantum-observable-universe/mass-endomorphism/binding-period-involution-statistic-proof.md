The identity rests on one observation: each balanced quantum dimension is,
up to an explicit power of $q$, Stanley's fake degree evaluated at $q^2$.
The fake degree is the major-index generating function of standard Young
tableaux, and RSK matches tableaux with involutions while preserving
descents. Summing over shapes turns the dimension sum into the involution
statistic. The two combinatorial inputs are the q-hook-length formula and
the descent preservation of RSK on involutions; the remaining step rewrites
the balanced convention into Stanley's. All three steps are checked in Lean.

Write $b(\lambda) = \sum_{i \geq 1} (i-1)\lambda_i$, so that
$\mathrm{content}(\lambda) = b(\lambda') - b(\lambda)$ with $\lambda'$ the
conjugate partition, and let
$[k]_q = 1 + q + \cdots + q^{k-1}$ denote the unbalanced quantum integer and
$\tilde f^{\lambda}(q) = q^{b(\lambda)} [n]_q! / \prod_{c \in \lambda} [h(c)]_q$
the fake degree of $\lambda \vdash n$ \cite{stanley1999}.

**Step 1 (balanced twist).** Each balanced integer is an unbalanced one in
$q^2$ shifted to be symmetric about zero:
$[k] = (q^k - q^{-k})/(q - q^{-1}) = q^{-(k-1)}[k]_{q^2}$. Applying this to
every factor of $\dim_q^{\mathrm{bal}}(\lambda)$, the numerator contributes
$q^{-\sum_k (k-1)} = q^{-n(n-1)/2}$ and the denominator
$q^{+\sum_c (h(c)-1)}$. By the hook-length identity
$\sum_{c \in \lambda} h(c) = b(\lambda) + b(\lambda') + n$ the latter is
$q^{b(\lambda) + b(\lambda')}$; splitting it as
$q^{2b(\lambda)} \cdot q^{b(\lambda') - b(\lambda)}$, the first factor is exactly
the prefactor of the fake degree at $q^2$ and the second is
$q^{\mathrm{content}(\lambda)}$:

$$
\dim_q^{\mathrm{bal}}(\lambda)
= q^{\sum_{c}(h(c)-1) \, - \, \sum_{k=1}^{n}(k-1)}
  \cdot \frac{\prod_{k=1}^{n}[k]_{q^2}}{\prod_{c \in \lambda}[h(c)]_{q^2}}
= q^{\,\mathrm{content}(\lambda) - n(n-1)/2}\; \tilde f^{\lambda}(q^2).
$$

**Step 2 (q-hook-maj).** The fake degree has a combinatorial meaning.
Stanley's formula gives, for every $\lambda \vdash n$,
$\sum_{T \in \mathrm{SYT}(\lambda)} q^{\mathrm{maj}(T)} = \tilde f^{\lambda}(q)$
\cite[Cor.~7.21.5]{stanley1999}.

**Step 3 (descent preservation on involutions).** It remains to move the
major index from tableaux to involutions. RSK restricts to a
bijection $w \mapsto P(w)$ from the involutions of RSK shape $\lambda$ onto
$\mathrm{SYT}(\lambda)$, and $\mathrm{Des}(w) = \mathrm{Des}(P(w))$
(Schützenberger) \cite{sagan2001} \cite[§7.13, Lemma~7.23.1]{stanley1999}; hence $\mathrm{maj}(w) = \mathrm{maj}(P(w))$ and

$$
\sum_{w \in \mathrm{Inv}(S_n),\; \lambda(w) = \lambda} q^{\,2\,\mathrm{maj}(w)}
= \tilde f^{\lambda}(q^2).
$$

Multiplying by $q^{\mathrm{content}(\lambda)}$, summing over $\lambda \vdash n$,
and applying Step 1 termwise yields
$\sum_{w} q^{2\,\mathrm{maj}(w) + \mathrm{content}(\lambda(w))}
= \sum_{\lambda \vdash n} q^{\mathrm{content}(\lambda)} \tilde f^{\lambda}(q^2)
= q^{n(n-1)/2} S^{\mathrm{bal}}(n; q)$. The $q = 1$ specialisation counts the
standard Young tableaux, $\sum_{\lambda \vdash n} f^{\lambda} = I(n)$ with
$f^{\lambda} = \tilde f^{\lambda}(1)$ their number per shape. $\blacksquare$
