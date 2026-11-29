No matter what choice of ordering $<$ we use, we will need to compute all commutators of $\delta_{x^{p^r}}$, $\delta_{y^{p^s}}$ and $\delta_{z^{p^t}}$ for $r, s, t\in\mathbb{Z}_{\ge 0}$. We do so in terms of the additive basis. Recalling that the co-multiplication map is the transpose of algebra multiplication of $\mathrm{Dist}(SL_2)$, let us begin by computing

$$
\delta_{x^{p^r}}\delta_{y^{p^s}} = \sum_{a,b,c\ge 0}\bigl\langle m(x)^a m(y)^b m(z)^c, \delta_{x^{p^r}}\otimes\delta_{y^{p^s}}\bigr\rangle\,\delta_{x^ay^bz^c}.
$$

To compute this pairing, we only need to consider the terms of $m(x)$, $m(y)$, $m(z)$ which may possibly contribute non-trivially to the pairing with $\delta_{x^{p^r}}\otimes\delta_{y^{p^s}}$, namely $x\otimes 1$ for $x$; $1\otimes y$, $x\otimes y$ for $y$; none for $z$. This allows us to write

$$
\delta_{x^{p^r}}\delta_{y^{p^s}} = \sum_{a,b\ge 0}\bigl\langle(1\otimes x)^a(1\otimes y + x\otimes y)^b, \delta_{x^{p^r}}\otimes\delta_{y^{p^s}}\bigr\rangle\,\delta_{x^ay^b} = \sum_{a,b\ge 0}\Bigl\langle(x^a\otimes 1)\Bigl(\sum_{b'=0}^b\binom{b}{b'}x^{b'}\otimes y^b\Bigr), \delta_{x^{p^r}}\otimes\delta_{y^{p^s}}\Bigr\rangle\,\delta_{x^ay^b}
$$

so that we only need to consider $b = p^s$ and we have

$$
\delta_{x^{p^r}}\delta_{y^{p^s}} = \sum_{a\ge 0}\Bigl\langle\sum_{b'=0}^{p^s}\binom{p^s}{b'}x^{a+b'}\otimes y^{p^s}, \delta_{x^{p^r}}\otimes\delta_{y^{p^s}}\Bigr\rangle\,\delta_{x^ay^{p^s}}.
$$

Now as $\binom{p^s}{b'}\ne 0 \bmod p$ if and only if $b' = 0$ or $b' = p^s$ we have either $a = p^r$ or $a = p^r - p^s$, so that

```tex
\[
\delta_{x^{p^r}}\delta_{y^{p^s}} = \begin{cases}\delta_{x^{p^r}y^{p^s}} & r < s,\\ \delta_{x^{p^r}y^{p^s}} + \delta_{x^{p^r-p^s}y^{p^s}} & r\ge s.\end{cases}
\]
```

We now compute $\delta_{y^{p^s}}\delta_{x^{p^r}}$ for which, as above, we only need to consider the contributing terms $1\otimes x$ for $x$; $y\otimes 1, -y\otimes x, y\otimes x^2, -y\otimes x^3,\dots$ for $y$; none for $z$, so that

$$
\delta_{y^{p^s}}\delta_{x^{p^r}} = \sum_{a,b\ge 0}\bigl\langle(1\otimes x)^a(y\otimes 1 - y\otimes x + y\otimes x^2 + \cdots)^b, \delta_{y^{p^s}}\otimes\delta_{x^{p^r}}\bigr\rangle\,\delta_{x^ay^b} = \sum_{a,b\ge 0}\bigl\langle y^b\otimes x^a(1 - x + x^2 - \cdots)^b, \delta_{y^{p^s}}\otimes\delta_{x^{p^r}}\bigr\rangle\,\delta_{x^ay^b}
$$

so that again we have $b = p^s$. Thus we have

$$
\delta_{y^{p^s}}\delta_{x^{p^r}} = \sum_{a\ge 0}\bigl\langle y^{p^s}\otimes x^a(1 - x^{p^s} + (x^2)^{p^s}\cdots), \delta_{y^{p^s}}\otimes\delta_{x^{p^r}}\bigr\rangle\,\delta_{x^ay^{p^s}} = \sum_{a\ge 0}\Bigl\langle y^{p^s}\otimes\Bigl(\sum_{k\ge 0}(-1)^k x^{a+kp^s}\Bigr), \delta_{y^{p^s}}\otimes\delta_{x^{p^r}}\Bigr\rangle\,\delta_{x^ay^{p^s}}.
$$

Thus we need that $a\ge 0$ and $k\ge 0$ satisfy $a = p^r - kp^s$ and so we have

$$
\delta_{y^{p^s}}\delta_{x^{p^r}} = \sum_{0\le k\le p^{r-s}}(-1)^k\,\delta_{x^{p^r-kp^s}y^{p^s}}.
$$

These two calculations let us compute the commutator as

```tex
\[
[\delta_{x^{p^r}}, \delta_{y^{p^s}}] = \begin{cases} 2\delta_{x^{p^r-p^s}y^{p^s}} + \sum_{2\le k\le p^{r-s}}(-1)^{k+1}\delta_{x^{p^r-kp^s}y^{p^s}} & r\ge s,\\ 0 & r < s.\end{cases}
\]
```

A similar calculation yields

```tex
\[
[\delta_{x^{p^r}}, \delta_{z^{p^t}}] = \begin{cases} -2\delta_{x^{p^r-p^t}z^{p^t}} + \sum_{2\le k\le p^{r-t}}(-1)^k\delta_{x^{p^r-kp^t}z^{p^t}} & r\ge t,\\ 0 & r < t.\end{cases}
\]
```

Finally, we compute the commutator of $\delta_{y^{p^s}}$ with $\delta_{z^{p^t}}$. First we compute $\delta_{y^{p^s}}\delta_{z^{p^t}}$ for which we only need to consider the terms $y\otimes z$ for $x$; $y\otimes 1$ for $y$; $1\otimes z$ for $z$, so that

$$
\delta_{y^{p^s}}\delta_{z^{p^t}} = \sum_{a,b,c\ge 0}\bigl\langle y^{a+b}\otimes z^{a+c}, \delta_{y^{p^s}}\otimes\delta_{z^{p^t}}\bigr\rangle\,\delta_{x^ay^bz^c}.
$$

Thus we must have $a + b = p^s$ and $a + c = p^t$. This is equivalent to $b = p^s - a\ge 0$ and $c = p^t - a\ge 0$. We may thus write

$$
\delta_{y^{p^s}}\delta_{z^{p^t}} = \sum_{0\le a\le\min\{p^s, p^t\}}\delta_{x^ay^{p^s-a}z^{p^t-a}}.
$$

To compute the product $\delta_{z^{p^t}}\delta_{y^{p^s}}$ we only need to consider the terms: none for $x$; $1\otimes y$ for $y$; $z\otimes 1$ for $z$, from which it easily follows that $\delta_{z^{p^t}}\delta_{y^{p^s}} = \delta_{y^{p^s}z^{p^t}}$. We thus have the commutator is given by

$$
[\delta_{y^{p^s}}, \delta_{x^{p^t}}] = \sum_{1\le a\le\min\{p^s, p^t\}}\delta_{x^ay^{p^s-a}z^{p^t-a}}.
$$

> **Erratum E6.31.** In the first computation the factor $(1\otimes x)^a$ should be $(x\otimes 1)^a$ (the next expression has $x^a\otimes 1$, which is right: the term of $m(x)$ used is $x\otimes 1$). The last commutator is printed $[\delta_{y^{p^s}}, \delta_{x^{p^t}}]$; it is $[\delta_{y^{p^s}}, \delta_{z^{p^t}}]$. For $r < s$ the sum for $\delta_{y^{p^s}}\delta_{x^{p^r}}$ has only the term $k = 0$. Typographical: "Now matter" for "No matter", "paring" for "pairing", an unclosed brace in "$\min\{p^s, p^t$". The editor re-derived all three commutators from the corrected co-multiplication and they agree with the thesis.
