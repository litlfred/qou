The computation is the $c = 2$ case of the one used for the anchors
([selection-rule anchors](#prop:selection-rule-anchors-c1-c3)): evaluate each
$q$-dimension of a partition of $3$ by the $q$-hook-length formula
$\dim_q V_\lambda = [3]_q!/\prod_{\square} [h(\square)]_q$, using that conjugate
partitions share their hook lengths, and average.

The partitions of $3$ are the conjugate pair $(3) \leftrightarrow (1,1,1)$ and
the self-conjugate $(2,1)$. The hooks of $(3)$ are $3, 2, 1$, which exhaust
$[3]_q!$, so $(3)$ and $(1,1,1)$ each have $q$-dimension $1$. The hooks of
$(2,1)$ are $3, 1, 1$, so

$$
  \dim_q V_{(2,1)} = \frac{[3]_q [2]_q [1]_q}{[3]_q [1]_q [1]_q} = [2]_q = q + q^{-1}.
$$

At $q = 1$ this is $2$, the dimension of the standard representation of the
symmetric group $S_3$, which is the check that the deformation is the right
one. The average is

$$
  \mathrm{lw}(2)(q) = \frac{1 + [2]_q + 1}{3} = \frac{2 + q + q^{-1}}{3}
  = \frac{q^2 + 2q + 1}{3q} = \frac{(q+1)^2}{3q},
$$

where the third equality multiplies numerator and denominator by $q$, which is
nonzero because $q > 0$. The result is a Laurent polynomial in
$\mathbb{Z}[q, q^{-1}]$ divided by $3$, with no parameter beyond $q$. $\square$
