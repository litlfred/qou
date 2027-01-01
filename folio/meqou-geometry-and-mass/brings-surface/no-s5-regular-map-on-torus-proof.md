Euler characteristic zero pins down the orders of $a$ and $ab$, and each surviving pair turns $(b, a, (ba)^{-1})$ into a generating vector of Euclidean signature, which $S_5$ does not have.

*Counting.* The index of a cyclic subgroup is $120$ divided by the order of its generator. Since $b$ is an involution, $E = 60$. Write $p$ for the order of $a$ and $r$ for the order of $ab$, so $Vp = Fr = 120$. Suppose $V + F = E = 60$. Then $V \le 60$ with $V \mid 120$ and $60 - V \mid 120$. Going through the divisors of $120$ up to $60$, the only solutions are $V = 40, F = 20$; $V = 30, F = 30$; and $V = 20, F = 40$. So $(p, r)$ is $(3, 6)$, $(4, 4)$ or $(6, 3)$. (For example $V = 24$ would need $F = 36$, which does not divide $120$.)

*Generating vectors.* The element $ba = b\,(ab)\,b^{-1}$ is conjugate to $ab$, so it also has order $r$. The triple $(b, a, (ba)^{-1})$ has product $b\,a\,a^{-1}b^{-1} = 1$ and generates $S_5$, since it contains $a$ and $b$.

- If $(p, r) = (3, 6)$, its orders divide $(2, 3, 6)$.
- If $(p, r) = (4, 4)$, its orders divide $(2, 4, 4)$.
- If $(p, r) = (6, 3)$, use instead the triple $(b, ba, a^{-1})$. Its product is $b \cdot ba \cdot a^{-1} = b^2 = 1$, its orders divide $(2, 3, 6)$, and it generates $S_5$ because $a = (a^{-1})^{-1}$ and $b$ lie in the group it generates.

Each case is a generating vector of one of the kinds excluded by [the Euclidean lemma](#lem:s5-no-euclidean-generating-vector), so none occurs. Hence $V + F \ne E$. $\square$
