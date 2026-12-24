*Let $a_8 \in \mathbb{Z}[X]$ denote the top-shared ($m = 8$) integer
Habiro coefficient of the :refterm[proton]{#categorical-proton} and :refterm[neutron]{#categorical-neutron} in the canonical
Habiro-witness convention:*

$$
  a_8(X) \;=\; X^4 + 2\,X^3 + 3\,X^2 + 5\,X + 7.
$$

*Then $a_8$ admits the closed form*

$$
  a_8(X) \;=\; \sum_{n=1}^{5} p(n)\,X^{5-n},
$$

*where $p(n)$ denotes the integer partition function
(Hardy–Ramanujan, OEIS A000041):
$p(1) = 1,\; p(2) = 2,\; p(3) = 3,\; p(4) = 5,\; p(5) = 7$.*

**Categorical interpretation**

The integer partition function $p(n)$ appears throughout
Habiro-ring / Hecke representation theory:

- **Number of Young diagrams** of weight $n$ (equivalently:
  partitions of $n$).
- **Generating function** $\sum_{n \geq 0} p(n)\,q^n
  = \prod_{k \geq 1} (1 - q^k)^{-1} = 1 / (q;q)_\infty$ —
  the Euler / Habiro generating series.
- **Dimensions of basis elements** indexed by Young diagrams via the
  Robinson–Schensted correspondence (combined with
  $\sum_{\lambda \vdash n} \dim(\lambda)^2 = n!$).

The appearance of $p(1), p(2), p(3), p(4), p(5)$ as successive
coefficients of $a_8(X)$ strongly suggests that the $m = 8$ shell
of the Habiro tower is **counting partitions** of $n = 1, \dots, 5$
— i.e., $a_8(X)$ is the **dimension-generating function** of
partitions fitting within the $m = 8$ shell.

**Convention stability**

This identification holds in the full inter-strand Habiro expansion. The partition-function coefficient sequence is a property of the combinatorial counting at the $m = 8$ shell rather than of the cyclotomic prefactor normalisation, so the identity $(1, 2, 3, 5, 7)$ (Hardy--Ramanujan, OEIS A000041; Andrews, *The Theory of Partitions*, §1.1) is insensitive to prefactor conventions.

**Cross-references**

See [cyclotomic strand-doubling](#prop:cyclotomic-strand-doubling) for the companion strand-doubling polynomial identity in the same Habiro expansion. The coincidence recorded here is an algebraic shell observation rather than an independent deductive derivation of the partition grading.
