The idea is to push the word down to the six-element basis of $H_3(q)$, where the three trace axioms give every value directly. Powers of a single generator collapse to linear combinations of $\sigma_i$ and $1$ by the Hecke quadratic, so $\sigma_1^7\sigma_2^4$ becomes a combination of $1, \sigma_1, \sigma_2, \sigma_1\sigma_2$ with coefficients in $\mathbb{Z}[h]$; the trace of each is a power of $z$, and the denominator is then read off from the $q$-adic orders of the pieces.

**Step 1: Hecke-power recurrence.** One applies the Hecke quadratic relation iteratively. One sets $\sigma_i^k = a_k\sigma_i + b_k$ with $a_k, b_k \in \mathbb{Z}[h]$. Multiplying by $\sigma_i$ yields:

$$
  \sigma_i^{k+1} = a_k\sigma_i^2 + b_k\sigma_i = a_k(h\sigma_i + 1) + b_k\sigma_i = (h a_k + b_k)\sigma_i + a_k.
$$

Thus $a_{k+1} = h a_k + b_k$ and $b_{k+1} = a_k$, with initial conditions $a_0 = 0$ and $b_0 = 1$. See [Table 1](#tbl:markov-trace-axiomatic-closed-form-table1-data) for the direct enumeration.

**Step 2: Expansion of the :refterm[proton]{#categorical-proton} word.** Using the recurrence, one expands:

$$
  \sigma_1^7 \sigma_2^4 \;=\; (a_7 \sigma_1 + b_7)(a_4 \sigma_2 + b_4)
   \;=\; a_7 a_4 \,\sigma_1\sigma_2 \;+\; a_7 b_4 \,\sigma_1 \;+\; b_7 a_4 \,\sigma_2 \;+\; b_7 b_4.
$$

The coefficients $a_k, b_k \in \mathbb{Z}[h] \subset \mathbb{Z}[q, q^{-1}]$ are Laurent polynomial scalars. They commute with the basis elements of $H_3(q)$.

**Step 3: Markov-trace values on the $H_3$ basis.** The axioms and cyclicity uniquely fix the trace on the canonical reduced-word basis $\{1, \sigma_1, \sigma_2, \sigma_1\sigma_2, \sigma_2\sigma_1, \sigma_1\sigma_2\sigma_1\}$ of $H_3(q)$. See [Table 2](#tbl:markov-trace-axiomatic-closed-form-table2-data).

The last entry uses cyclicity and the Hecke quadratic only. Cyclicity gives $\mathrm{tr}_M(\sigma_1\sigma_2\sigma_1) = \mathrm{tr}_M(\sigma_2\sigma_1\sigma_1) = \mathrm{tr}_M(\sigma_2\sigma_1^2)$. Substituting $\sigma_1^2 = h\sigma_1 + 1$ gives $h\,\mathrm{tr}_M(\sigma_2\sigma_1) + \mathrm{tr}_M(\sigma_2)$. By cyclicity and the Markov axiom with $\alpha = \sigma_1 \in H_2$, $\mathrm{tr}_M(\sigma_2\sigma_1) = \mathrm{tr}_M(\sigma_1\sigma_2) = z\,\mathrm{tr}_M(\sigma_1) = z^2$, and $\mathrm{tr}_M(\sigma_2) = z\,\mathrm{tr}_M(1) = z$. Hence $\mathrm{tr}_M(\sigma_1\sigma_2\sigma_1) = h z^2 + z$. The braid relation $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$ is consistent with this value and is not needed to obtain it.

**Step 4: Linear combination.** One applies $\mathrm{tr}_M$ to the expansion in Step 2 and reads off the basis values:

$$
  \mathrm{tr}_M(\sigma_1^7\sigma_2^4)
   \;=\; a_7 a_4 \cdot z^2 \;+\; a_7 b_4 \cdot z \;+\; b_7 a_4 \cdot z \;+\; b_7 b_4 \cdot 1.
$$

**Step 5: The denominator.** By induction, $a_k$ is a monic polynomial in $h$ of degree $k-1$ for $k \geq 1$, and $b_k = a_{k-1}$. Since $h^m = (-1)^m q^{-m} + (\text{higher powers of } q)$, the lowest power of $q$ in $a_k$ is $q^{-(k-1)}$, with coefficient $(-1)^{k-1}$. As $z = q^3/(q^2+1)$ has $q$-adic order $3$, the three summands $a_7a_4z^2$, $(a_7b_4 + b_7a_4)z$ and $b_7b_4$ have $q$-adic orders $-3$, $-5$ and $-7$, and denominators dividing $q^3(q^2+1)^2$, $q^5(q^2+1)$ and $q^7$ respectively. Hence $N := q^7(q^2+1)^2\,\mathrm{tr}_M(\sigma_1^7\sigma_2^4)$ lies in $\mathbb{Z}[q]$, and it remains to show that $N$ is prime to $q$ and to $q^2+1$. The constant term of $N$ is the coefficient of $q^{-7}$ in $b_7b_4 = a_6a_3$, namely $(-1)^5(-1)^2 = -1 \neq 0$. At $q = i$ one has $h = 2i$, and the recurrence $a_{k+1} = 2i\,a_k + a_{k-1}$ gives $a_k(2i) = k\,i^{k-1}$; since the last two summands of $N$ carry the factor $q^2+1$, $N(i) = i^7 \cdot i^6\, a_7(2i)\,a_4(2i) = i^{13} \cdot (-7)(-4i) \neq 0$, and $N(-i) = \overline{N(i)} \neq 0$ because $N$ has real coefficients. So the reduced denominator is exactly $q^{7}(q^{2}+1)^{2}$.

The argument uses only the Hecke quadratic relation, the Markov axioms and cyclicity; no representation theory, seminormal (Hoefsmit–Wenzl) matrices or character tables enter. This is also why the value is forced: Steps 1 and 2 reduce the word to the basis, and on the basis Step 3 leaves no freedom, so any functional satisfying the three axioms takes the stated value on $\sigma_1^7\sigma_2^4$.

**References**

- [Jones 1987] *Hecke algebra representations of braid groups and link polynomials*, Annals of Math. **126**, 335-388.
- [Kassel 1995] *Quantum Groups*, Springer GTM 155, Ch. III §3 (Markov trace via Frobenius integral).
- [Wenzl 1988] *Hecke algebras of type $A_n$ and subfactors*, Inventiones Math. **92**, 349-383.
- [Kauffman 1991] *Knots and Physics*, World Scientific, Ch. VI (skein-relation derivation).

$\square$
