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
