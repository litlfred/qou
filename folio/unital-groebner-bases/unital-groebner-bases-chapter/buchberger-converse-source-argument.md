The source's proof of [Theorem 8](#thm:buchberger), which argues its converse
direction: if all $S$-polynomials reduce to zero, every element of $I$ has a
Gröbner representation. It is kept as printed, with the editorial notes of the
restoration. The [proof of Theorem 8](#prf:buchberger) proves that direction by
the same descent on the top monomial, organised without Proposition 7.

We show that if all $S$-polynomials reduce to zero and $f \in I$ then $f$ has a
Gröbner basis representation — i.e. a representation satisfying
([Definition 5.1](#def:groebner-basis)). As $\mathcal{G}$ generates $I$ we may
choose a representation of $f$ as:

$$
f = \sum_i h_i \cdot g_{\gamma_i} \cdot h_i' \qquad h_i, h_i' \in A \qquad \gamma_i \in \Gamma \tag{2}
$$

As $A$ has an $R$-basis given by $\mathcal{B}$ then we may write
$h_i = \sum_{k \in K} c_k \beta_k$, $h_i' = \sum_{k' \in K'} c'_{k'} \beta'_{k'}$
with $c_k, c'_{k'} \in R^{\ast}$ and $\beta_k, \beta'_{k'} \in \mathcal{B}$, so
that we have:

$$
f = \sum_{i,k,k'} c_k c'_{k'} \beta_k \cdot g_i \cdot \beta'_{k'}
$$

If for some representation of $f$ as in (Equation 2) we have for all
$\beta_k \cdot g_i \cdot \beta'_{k'} \ne 0$ that
$\LM(\beta_k \cdot g_i \cdot \beta'_{k'}) \le \LM(f)$ then we are done.
Otherwise, let us suppose that for all such representations of $f$ we have the
maximal term appearing $\alpha := \max\{ \LM(h_i \cdot g_i \cdot h'_i) \}$ is
such that $\alpha > \LM(f)$. Over all such representations we may choose one so
that $\alpha$ is minimal. We will now produce a new representation for $f$ whose
corresponding maximal term is strictly less than $\alpha$, thereby obtaining a
contradiction. To this end, let us define
$T := \{ i \mid \LM(h_i \cdot g_i \cdot h'_i) = \alpha \}$ and:

```tex
\begin{align*}
g &:= \sum_{i \in T} \LT(h_i) \cdot g_i \cdot \LT(h_i') \\
  &= \sum_{i \in T} \LC(h_i) \LC(h'_i) \LM(h_i) \cdot g_i \cdot \LM(h'_i)
\end{align*}
```

so that each term of $f - g$ has leading monomial less than $\alpha$. As
$\mathcal{G}$ is assumed to be unital, we have that
$a_i := \LC(\LM(h_i) \cdot g_i \cdot \LM(h'_i)) \in R^{\times}$ so that we may
apply to ([Proposition 7](#prop:s-polynomial-decomposition)) to $g$ and write:

$$
g = \sum_{i \ne j \in T} d_{i,j} S_{i,j} \tag{3}
$$

where the $S_{i,j}$ are the $S$-polynomials about
$\LM(h_i) \cdot g_i \cdot \LM(h'_i)$ and $\LM(h_j) \cdot g_j \cdot \LM(h'_j)$
given by:

$$
S_{i,j} := \frac{1}{a_i} \LM(h_i) \cdot g_i \cdot \LM(h'_i) - \frac{1}{a_j} \LM(h_j) \cdot g_j \cdot \LM(h'_j)
$$

But then, the $S_{i,j}$'s are also $S$-polynomials about $g_i$ and $g_j$, so
that we have, by assumption, that they reduce to zero on the division
algorithm, i.e. that:

$$
S_{i,j} = \sum_l \lambda_{l_{i,j}} u_{l_{i,j}} \cdot g_{l_{i,j}} \cdot v_{l_{i,j}} \qquad u_{l_{i,j}}, v_{l_{i,j}} \in \mathcal{B}, \ \lambda_{l_{i,j}} \in R^{\ast}, \ g_{l_{i,j}} \in \mathcal{G} \tag{4}
$$

As $\LM(S_{i,j}) < \alpha$ we see that by substituting (Equation 4) into
(Equation 3) we are able to write $g$, and thus $f$, in the form of
(Equation 2) such that the leading monomial of each term is strictly less than
$\alpha$, our desired contradiction.

*Editorial notes.* (a) The source writes the expansion of the right-hand factor
as "$h_i = \sum_{k' \in K'} c'_{k'} \beta'_{k'}$"; it is $h_i'$. (b) In the
second term of $S_{i,j}$ the source writes $\LM(h_i) \cdot g_j \cdot \LM(h'_j)$;
it is $\LM(h_j)$. (c) The source repeats "the the" before "$S$-polynomials";
one is written. (d) As in the source, $g_i$ abbreviates $g_{\gamma_i}$. (e) The step "the $S_{i,j}$'s are also $S$-polynomials about $g_i$ and
$g_j$" holds only when $\LT(\LM(h_i) \cdot g_i \cdot \LM(h'_i))$ equals
$\LT(\LM(h_i) \cdot \LT(g_i) \cdot \LM(h'_i))$, which can fail when a product of
basis elements vanishes; this is where the argument needs the correction stated
in the editorial note of [Theorem 8](#thm:buchberger).
