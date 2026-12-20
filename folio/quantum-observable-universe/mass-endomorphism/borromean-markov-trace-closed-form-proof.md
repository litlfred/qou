The trace is computed directly in $H_3(q)$: multiply the braid word out with the Hecke relation, apply the Markov trace to the resulting normal form, and then impose the Markov parameter. Everything is a polynomial identity until the very last step, where the relation defining $z$ turns $(h^2 + 4)\,z(z - h)$ into $1$.

**Multiplying out the braid**

In $H_3(q)$ the generators satisfy $\sigma_i^2 = h\,\sigma_i + 1$ with $h = q - q^{-1}$, so $\sigma_i^{-1} = \sigma_i - h$, and $\mathrm{tr}_M$ is the Markov trace with $\mathrm{tr}_M(1) = 1$ and $\mathrm{tr}_M(x\sigma_2) = z\,\mathrm{tr}_M(x)$ for $x \in H_2(q)$. Write elements in the normal-form basis $1, \sigma_1, \sigma_2, \sigma_2\sigma_1, \sigma_1\sigma_2, \sigma_1\sigma_2\sigma_1$, on which the trace takes the values $1, z, z, z^2, z^2, hz^2 + z$.

One factor $\sigma_1^{-1}\sigma_2 = \sigma_1\sigma_2 - h\sigma_2$ is already in normal form. Multiplying by a second factor and reducing every $\sigma_i^2$ with the Hecke relation gives

$$
  (\sigma_1^{-1}\sigma_2)^2 = h^2 - h\,\sigma_1 + h^3\sigma_2 + \sigma_2\sigma_1 - h^2 \sigma_1\sigma_2,
$$

and a third factor gives

$$
  \beta_{\mathrm{Bor}} = (\sigma_1^{-1}\sigma_2)^3
  = (1 - h^4) + h^3\sigma_1 - (h^5 + h^3)\sigma_2 - h^2\,\sigma_2\sigma_1 + (h^4 + h^2)\,\sigma_1\sigma_2 .
$$

The longest word $\sigma_1\sigma_2\sigma_1$ does not occur: the cube of $\sigma_1^{-1}\sigma_2$ reduces entirely into words of length at most two.

**Evaluating the trace**

Applying the trace coefficient by coefficient,

$$
  \mathrm{tr}_M(\beta_{\mathrm{Bor}})
  = (1 - h^4) + h^3 z - (h^5 + h^3) z - h^2 z^2 + (h^4 + h^2) z^2
  = 1 - h^4 - h^5 z + h^4 z^2 ,
$$

for every value of the Markov parameter $z$. In particular $\mathrm{tr}_M(\beta_{\mathrm{Bor}}) - 1 = h^4\,(z^2 - hz - 1)$: there is no correction below order $h^4$, whatever $z$ is.

**Imposing the Markov parameter**

At the Markov parameter $z = q^3/(q^2 + 1)$, put $s = q + q^{-1}$, so that $s^2 = h^2 + 4$. Then $s z = q^2$ and $s(z - h) = q^2 - (q + q^{-1})(q - q^{-1}) = q^{-2}$, and multiplying the two,

$$
  (h^2 + 4)\, z (z - h) = s z \cdot s(z - h) = q^2 q^{-2} = 1 .
$$

Multiplying the trace by $h^2 + 4$ and using this,

$$
  (h^2 + 4)\,\mathrm{tr}_M(\beta_{\mathrm{Bor}})
  = (h^2 + 4)(1 - h^4) + h^4 \cdot (h^2 + 4) z (z - h)
  = (h^2 + 4)(1 - h^4) + h^4
  = 4 + h^2 - 3h^4 - h^6 ,
$$

which is the closed form. $\square$

**Remarks (not used in the proof)**

**Cross-check with the Jones polynomial.** The Jones polynomial of the Borromean rings is
\cite{murasugi1996}:

$$
  V(\mathcal{B}_3, t)
  = -t^{-3} + 3t^{-2} - 2t^{-1} + 4 - 2t + 3t^2 - t^3.
$$

Setting $t = q^2$ and introducing $u := q^2 + q^{-2}$, this becomes
a polynomial in $u$:

$$
  V = -u^3 + 3u^2 + u - 2.
$$

For a 3-component link, the Markov trace is $\mathrm{tr}_M =
V / [2]_q^2$ where $[2]_q^2 = (q + q^{-1})^2 = u + 2$. Polynomial
long division yields:

$$
  \frac{V}{u + 2}
  = -u^2 + 5u - 9 + \frac{16}{u + 2}.
$$

Substituting $u = h^2 + 2$ (where $h = q - q^{-1}$, so
$q^2 + q^{-2} = h^2 + 2$):

$$
  \mathrm{tr}_M
  = -(h^2 + 2)^2 + 5(h^2 + 2) - 9 + \frac{16}{h^2 + 4}
  = \frac{4 + h^2 - 3h^4 - h^6}{h^2 + 4}.
$$

**The $h$-expansion.**

Taylor-expanding around $h = 0$:

$$
  \mathrm{tr}_M
  = 1
    + \underbrace{0}_{\text{no } h^2}
    \cdot h^2
    - \underbrace{\frac{3}{4}}_{h^4} \cdot h^4
    - \underbrace{\frac{1}{16}}_{h^6} \cdot h^6
    + \underbrace{\frac{1}{64}}_{h^8} \cdot h^8
    + \cdots
$$

The series is **purely even** in $h$ (the numerator and denominator
are both even polynomials in $h$). The higher-order coefficients
follow a geometric tail from the remainder term $16/(h^2 + 4)$.

**The $h^2$ coefficient.**

The numerator has an $h^2$ coefficient $+1$, and the denominator's
$h^2$ coefficient, also $+1$, cancels it exactly:

$$
  \frac{4 + h^2 - 3h^4 - h^6}{4 + h^2}
  = \frac{(4 + h^2) + (-3h^4 - h^6)}{4 + h^2}
  = 1 + \frac{-3h^4 - h^6}{h^2 + 4}.
$$

The first non-trivial correction appears at $h^4$ with coefficient
$-3/4$. This is the lowest-order term in which the trace of
$\mathcal{B}_3$ differs from that of the 3-component unlink, whose trace is $1$.

**Per-representation reading.**

The three irreps of $S_3$ / $H_3(q)$ contribute distinctly to the
Frobenius expansion $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi^\lambda$.

The decomposition depends on the normalisation of the trace. Here it is the Jones-closure normalisation $\mathrm{tr}_M = V_{\mathrm{Jones}}/[2]_q^{\,c-1}$ of the closed form above, whose weights are $y_{(3)} = [4]_q/[2]_q^3$, $y_{(2,1)} = 1/[2]_q^2$ and $y_{(1^3)} = 0$ ([Closed-form Jones/Temperley–Lieb weights on $H_3(q)$ (Borromean Jones polynomial)](#prop:h3-markov-wenzl-weights)). The Wenzl-bridge (Ocneanu) normalisation has non-zero weights on all three partitions and gives a different trace value on $\beta_{\mathrm{Bor}}$, so its per-partition numbers do not apply to the closed form.

In this convention the per-partition decomposition is:

- **$\lambda = (3)$ [trivial, dim 1]:** $\chi^{(3)}(\beta_{\mathrm{Bor}}) = 1$
  exactly for all $q$ (writhe-zero braid, trivial eigenvalue $q^0 = 1$);
  weight $y_{(3)} = [4]_q/[2]_q^3$.
  Per-partition $h^2$ coefficient of $y_{(3)} \cdot \chi^{(3)}$: $\;+1/8$.

- **$\lambda = (1^3)$ [sign, dim 1]:** $\chi^{(1^3)}(\beta_{\mathrm{Bor}}) = 1$
  exactly (writhe-zero, sign eigenvalue $(-q^{-1})^0 = 1$); weight
  $y_{(1^3)} = 0$ identically, because the Jones polynomial factors
  through the Temperley–Lieb quotient, which annihilates the 3-row partition.
  Per-partition $h^2$ coefficient: $\;0$.

- **$\lambda = (2,1)$ [standard, dim 2]:** The one irreducible of dimension greater than one, with exact rational character

  $$
    \chi^{(2,1)}(\beta_{\mathrm{Bor}})
    = \frac{-q^{12} + 3q^{10} - 3q^8 + 4q^6 - 3q^4 + 3q^2 - 1}{q^6}
    \;=\; 2 - 3h^4 - h^6;
  $$

  weight $y_{(2,1)} = 1/[2]_q^2$. Since the other two contributions are
  $y_{(3)}$ and $0$, every correction term beyond those of $y_{(3)}$ comes from this partition.
  Per-partition $h^2$ coefficient of $y_{(2,1)} \cdot \chi^{(2,1)}$: $\;-1/8$.

The $h^2$ budget is exact:

$$
  \underbrace{\frac{1}{8}}_{(3)}
  \;+\; \underbrace{\left(-\frac{1}{8}\right)}_{(2,1)}
  \;+\; \underbrace{0}_{(1^3)}
  \;=\; 0.
$$

**Vanishing of $h^2$ through the characters.**

The cancellation follows from one universal fact and two facts about this braid:

**Fact 1 (universal).** The Markov trace normalization
$\sum_\lambda y_\lambda(q) \cdot d_\lambda = 1$ holds identically
in $q$ (it is $\mathrm{tr}_M(1) = 1$). Differentiating twice in $h$ at $h = 0$:

$$
  \sum_\lambda \bigl[h^2\text{-coeff of } y_\lambda\bigr] \cdot d_\lambda = 0.
$$

This identity is independent of the braid: it constrains the weights alone.

**Fact 2 (Borromean-specific).** The braid $\beta_{\mathrm{Bor}} =
(\sigma_1^{-1}\sigma_2)^3$ maps under $\pi\colon B_3 \to S_3$ to
$(s_1 s_2)^3 = (1\,2\,3)^3 = \mathrm{id}$. Since it also has
writhe $= 3 \cdot 1 + 3 \cdot (-1) = 0$, the one-dimensional
characters satisfy $\chi^{(3)}(\beta_{\mathrm{Bor}}) =
\chi^{(1^3)}(\beta_{\mathrm{Bor}}) = 1$ *exactly*. At $q = 1$
(i.e. $h = 0$), the standard character evaluates to
$\chi^{(2,1)}(\mathrm{id}) = d_{(2,1)} = 2$.

**Fact 3 (Borromean-specific).** The standard character has no
$h^2$ term: $\chi^{(2,1)}(\beta_{\mathrm{Bor}}) = 2 - 3h^4 - h^6$.

Combining: write $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi^\lambda$
and take the $h^2$ coefficient. It is

$$
  \sum_\lambda \bigl[h^2\bigr] y_\lambda \cdot \chi^\lambda\big|_{h=0}
  \;+\; \sum_\lambda y_\lambda\big|_{h=0} \cdot \bigl[h^2\bigr] \chi^\lambda .
$$

The first sum is $\sum_\lambda [h^2]y_\lambda \cdot d_\lambda = 0$ by
Facts 1 and 2. In the second sum the one-dimensional characters are
constant, so only $y_{(2,1)}|_{h=0} \cdot [h^2]\chi^{(2,1)}$ survives,
and it vanishes by Fact 3.

**Conditions for $h^2 = 0$ in general.**

The argument needs three conditions on $\beta \in B_n$:

1. **Pure braid**: $\pi(\beta) = \mathrm{id} \in S_n$
   (so $\chi^\lambda(\beta)|_{q=1} = d_\lambda$ for all $\lambda$).
2. **Writhe zero**: equal positive and negative crossings
   (so 1-dimensional characters are identically $1$).
3. **No $h^2$ term in the multi-dimensional characters**:
   $[h^2]\chi^\lambda(\beta) = 0$ for every $\lambda$ with
   $y_\lambda|_{h=0} \neq 0$ and $d_\lambda > 1$.

Conditions 1 and 2 alone do not suffice, even at $H_3$. The pure,
writhe-zero braid $\sigma_1^2 \sigma_2^{-2}$ has
$\chi^{(2,1)} = 2 + 3h^2 + h^4$ and
$\mathrm{tr}_M = 1 + \tfrac34 h^2 + O(h^4)$ at $z = q^{3}/(q^{2}+1)$.
