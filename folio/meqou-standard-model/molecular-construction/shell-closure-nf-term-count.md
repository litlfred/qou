*Let $P_Z = \prod_{k=1}^{Z} (\sigma_0^{-1})^Z\,\sigma_1\sigma_2\cdots\sigma_{k-1}$ in $H_{Z+1}(q)$ over $\mathbb{Z}[q, q^{-1}]$, the quotient atom with $Z$ electrons added one at a time. For every $Z \ge 1$ its Gröbner–Shirshov normal form has exactly $(\lceil Z/2\rceil + 1)!$ terms.*

The count is at most $(\lceil Z/2\rceil + 1)!$ over every commutative ring, and it equals $24$ for $Z = 5$ and $Z = 6$. Both are proved. Equality is proved for every $Z \le 20$ and open beyond. For each such $Z$ the computation is exact: by the reduction in the proof of [the almost-every-power proposition](#prop:quotient-atom-almost-every-power), it suffices that every coefficient of the reduced factor is a non-zero Laurent polynomial in $q$, and a value modulo a prime that is non-zero at one $q$ shows this. At $Z = 19$ and $Z = 20$ the count is $11! = 39\,916\,800$. With the number of electrons fixed and the power of the crossing free, [equality holds for all but finitely many powers](#prop:quotient-atom-almost-every-power).

If the statement holds, an even electron never adds a term, and the odd electron $Z$ multiplies the count by $(Z+3)/2$, which grows without bound. So the count pairs the electrons, by one formula for $s$ and $p$ sub-shells alike.

**Setup**

**The quotient atom model.** Given a neutral atom with $Z$ protons, $N$ neutrons, and $Z$ electrons, quotient the nuclear core $\mathcal{N}(Z, N)$ to a single formal variable. The resulting element lives in $H_{Z+1}(q)$ with crossing types:

See [Table 1](#tbl:shell-closure-nf-term-count-table1-data).

The nucleus–electron crossing is the $Z$-fold composition $(\sigma^{-1})^Z$, not the scalar multiple $Z \cdot \sigma^{-1}$. In the braid picture, quotienting $Z$ proton strands to one means the electron wraps $Z$ times.

**Closed form.** The Hecke relation $\sigma^2 = h\sigma + 1$ reduces $(\sigma^{-1})^Z = c_Z \sigma + d_Z$ with eigenvalues $q^{-Z}$ (trivial) and $(-q)^Z$ (sign):

$$
  c_Z = \frac{q^{-Z} - (-1)^Z q^Z}{[2]_q}, \qquad
  d_Z = \frac{q^{-(Z+1)} + (-1)^Z q^{Z+1}}{[2]_q}
$$

These are Chebyshev $U$-type polynomials in $h = q - q^{-1}$, and the eigenvalues $q^{-1}$ and $-q$ of $\sigma^{-1}$ are the roots of $x^2 + hx - 1$. For $q > 1$ the sign of $c_Z$ alternates: it is positive for odd $Z$ and negative for even $Z$.

**Proved (algebraic engine).** The reduction $(\sigma^{-1})^Z = c_Z\sigma + d_Z$ with these closed forms, and the sign-alternation $c_Z<0$ (even $Z$) / $c_Z>0$ (odd $Z$) with $|c_Z|$ strictly increasing along the even $Z$ and along the odd $Z$ separately, for $q>1$, is established rigorously by diagonalising $\sigma$ in the two-dimensional $H_2(q)$ (eigenvalues $q,-q^{-1}$, so $(\sigma^{-1})^Z$ has eigenvalues $q^{-Z},(-1)^Zq^Z$). Here $|c_Z|$ is $(q^Z - q^{-Z})/(q + q^{-1})$ for even $Z$ and $(q^Z + q^{-Z})/(q + q^{-1})$ for odd $Z$. This is confirmed numerically as an exact $q$-independent identity to $10^{-40}$.

**The normal form (NF).** The atom is built by sequential Hopf-linking. Start with $\mathcal{N}$ and add $e_1, e_2, \ldots, e_Z$ one at a time, reducing via Gröbner–Shirshov at each step.

**Computational evidence**

The quotient NF term count for $Z = 1$ through $8$, with the $(\sigma^{-1})^Z$ crossing:

See [Table 2](#tbl:shell-closure-nf-term-count-table2-data).
