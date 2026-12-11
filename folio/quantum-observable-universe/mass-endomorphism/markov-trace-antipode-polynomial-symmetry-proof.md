**Proof.** Multiplying $p(1/q)$ by $q^{20}$ reverses the coefficient list of a polynomial of degree $20$: the coefficient of $q^k$ in $q^{20} p(1/q)$ is the coefficient $c_{20-k}$ of $q^{20-k}$ in $p(q)$. So the identity says that reversing the list negates it, and it is enough to check the six non-zero coefficients in pairs.

Substituting $q \mapsto 1/q$ and multiplying by $q^{20}$ sends each monomial $q^k$ to $q^{20-k}$:

$$
  q^{20} \cdot p(1/q) \;=\; 1 + q^{2} + 2 q^{8} - 2 q^{12} - q^{18} - q^{20}.
$$

The non-zero coefficients of $p$ sit in the three exchanged pairs of degrees $(0, 20)$, $(2, 18)$ and $(8, 12)$, with values $(-1, 1)$, $(-1, 1)$ and $(-2, 2)$. In each pair the two coefficients are negatives of each other, so $c_k = -c_{20-k}$ for every $k$ (the remaining coefficients are zero on both sides). Hence the reversed polynomial is

$$
  -p(q) \;=\; -q^{20} - q^{18} - 2 q^{12} + 2 q^{8} + q^{2} + 1 ,
$$

which agrees term by term with the display above. $\square$
