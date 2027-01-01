A chain at one generator lies in the span of $1$ and $\sigma$, and a linear expression in $\sigma$ is determined by its values at the two eigenvalues of $\sigma$. At each eigenvalue the chain is a plain product of numbers, so the traced volume becomes a sum of two products. The sign can then be read off.

**The chain at the two eigenvalues.** Put $h = q - q^{-1}$. Nucleon $i$ contributes the chain $X_i = \prod_j (\sigma_i + d_j)$, one factor for each nucleon $j$ after it, with $d_j = 0$ for two protons, $d_j = -h$ for two neutrons and $d_j = -\tfrac12 h$ for a mixed pair. The relation $\sigma_i^2 = h\sigma_i + 1$ reduces it to $X_i = a\,\sigma_i + b$. Only this relation is used in the reduction, so if $x$ is a number with $x^2 = hx + 1$, then replacing $\sigma_i$ by $x$ gives

$$
  a\,x + b = \prod_j (x + d_j).
$$

The numbers with $x^2 = hx + 1$ are $x = q$ and $x = -q^{-1}$.

**The traced volume.** By definition $\hat{V}_i = z a + b$ with $z = q^3/(q^2+1)$, that is, $z\,[2]_q = q^2$. Hence $[2]_q^2\,\hat{V}_i = q^2 [2]_q\, a + [2]_q^2\, b$. This is the combination

$$
  [2]_q^2\,\hat{V}_i = [3]_q\,(a q + b) + (-a q^{-1} + b),
$$

because $[3]_q\,q - q^{-1} = q^3 + q = q^2[2]_q$ and $[3]_q + 1 = [2]_q^2$. So for any numbers $d_j$

$$
  [2]_q^2\,\hat{V}_i = [3]_q \prod_j (q + d_j) + \prod_j (-q^{-1} + d_j).
$$

**Part 1.** The factors take only a few values. For two protons they are $q$ and $-q^{-1}$. For two neutrons they are $q - h = q^{-1}$ and $-q^{-1} - h = -q$: the two eigenvalues are exchanged, up to sign. For a mixed pair they are $q - \tfrac12 h = \tfrac12 [2]_q$ and $-q^{-1} - \tfrac12 h = -\tfrac12[2]_q$. A proton followed by $p$ protons and $n$ neutrons therefore has first product $q^p\,([2]_q/2)^n$ and second product $(-1)^{p+n} q^{-p}\,([2]_q/2)^n$. A neutron has first product $q^{-n}\,([2]_q/2)^p$ and second product $(-1)^{p+n} q^{n}\,([2]_q/2)^p$. Inserting these gives the two formulas.

**Part 2.** For a proton, $[3]_q\,q^p > 1 \geq q^{-p}$, because $[3]_q > 1$ and $q > 1$. So the bracket is positive whatever the sign in it. For a neutron, take the positive factor $q^{-n}$ out of the bracket. What is left is $[3]_q + (-1)^{p+n} q^{2n}$, which is positive when $p + n$ is even. Only neutrons can change the sign, because each later neutron divides the first product by $q$ and multiplies the second by $q$, while for a proton it is the other way round.

**Part 3.** The last nucleon has an empty chain, with volume $1$. For protons only, every factor of $P$ is positive by Part 2. In the alternating order with an even number of nucleons, each neutron is followed by some number of pairs (proton, neutron), so by an even number of nucleons, and every factor is again positive. With $2m + 1$ nucleons the last one is a proton. The neutron that has $n$ neutrons after it then has $n + 1$ protons after it, which makes $2n + 1$ nucleons, an odd number. Its volume is a positive factor times $[3]_q - q^{2n}$. The $m$ neutrons take the values $n = 0, 1, \ldots, m - 1$, and the protons contribute positive factors, which gives the product.

**Part 4.** For $A = 2, 4, 6$ this is Part 3 for even $A$. The factors for $n = 0$ and $n = 1$ are $[3]_q - 1 = q^2 + q^{-2}$ and $[3]_q - q^2 = 1 + q^{-2}$, both positive, so $P > 0$ for $A = 1, 3, 5$ as well. At $A = 7$ the only new factor is $[3]_q - q^4$, and it decides the sign. $\square$
