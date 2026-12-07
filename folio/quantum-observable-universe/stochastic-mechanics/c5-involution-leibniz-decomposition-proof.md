The idea is that $b(q)^2$ is "one minus something small": its numerator $q^4 + q^2 + 1$ is the square $(q^2+1)^2$ minus $q^2$. Dividing by $(q^2+1)^2$ turns that $q^2/(q^2+1)^2$ into $1/[2]_q^2$, because $[2]_q = (q^2+1)/q$. The closed form for $c_5^{\mathrm{dec}}$ is then one substitution.

**Step 1. $b(q)^2 = 1 - 1/[2]_q^2$.** For $q \ne 0$ and $q^2 + 1 \ne 0$, $[2]_q = q + q^{-1} = (q^2 + 1)/q$, so $1/[2]_q^2 = q^2/(q^2+1)^2$. Hence
$$
  1 - \frac{1}{[2]_q^2} = \frac{(q^2+1)^2 - q^2}{(q^2+1)^2} = \frac{q^4 + q^2 + 1}{(q^2+1)^2} = b(q)^2 .
$$

**Step 2. The closed form.** By definition $c_5^{\mathrm{dec}} = -b(q)^2 - \tfrac12$. Substituting Step 1,
$$
  c_5^{\mathrm{dec}}(q) = -\Bigl(1 - \frac{1}{[2]_q^2}\Bigr) - \frac12 = -\frac32 + \frac{1}{[2]_q^2}. \qquad \square
$$

**The silver ratio.** At $q = 1 + \sqrt2$, $q^{-1} = \sqrt2 - 1$, so $[2]_q = 2\sqrt2$ and $[2]_q^2 = 8$. Step 1 gives $b^2 = 7/8$, so the pure-$\sigma$ part is $-7/8$, and Step 2 gives $c_5^{\mathrm{dec}} = -11/8$. At $q = 1$, $[2]_q = 2$ and $c_5^{\mathrm{dec}} = -5/4$.

Since $[2]_q^2 = h^2 + 4$ with $h = q - q^{-1}$, the closed form is also $-\tfrac32 + 1/(h^2 + 4)$: an even function of $h$, so unchanged by the bar involution $h \mapsto -h$, lying in $(-\tfrac32, -\tfrac54]$ for real $h$ with its maximum at $h = 0$.

Nothing here identifies $c_5^{\mathrm{dec}}$ with the ladder coefficient $c_5$; the statement does not claim it. In Lean, Step 1 is `hoefsmit_b_squared_eq_one_minus_inv_quantum_two_squared` and Step 2 is `c5_decomposition_via_quantum_two` in `QOU.BraidKnot`; the silver-ratio values are `b_squared_at_silver_ratio` and `c5_at_silver_ratio_is_minus_11_over_8`.
