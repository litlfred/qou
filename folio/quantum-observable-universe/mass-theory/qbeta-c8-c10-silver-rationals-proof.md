**Scope.** Two things are proved. The first is that the Hoefsmit parameter takes the value $b^2 = 7/8$ at $q = 1 + \sqrt{2}$. The second is that the three closed forms $c_3^2 b^4$, $c_3^3 b^2$ and $c_3^2 b^6$ take the stated rational values when $c_3 = -2$. Three things are not proved here: the value $c_3 = -2$, which is an input here: its only support is the [Hopf-substructure reading of $c_3$](#rem:q-beta-c3-hopf-three-fold-markov), a remark rather than a proved result; that the $\mathfrak{Q}_\beta$ ladder coefficients $c_8, c_9, c_{10}$ obey the $\sigma$-action pattern $c_3^{i} b^{2j}$, which is the pattern the proposition extends; and the agreement with the values extracted numerically.

The idea is that the silver ratio is the point where the quantum integers become rational. Since $q^{-1} = \sqrt{2} - 1$, the sum $q + q^{-1}$ is $2\sqrt{2}$, and its square is the integer $8$. The Hoefsmit amplitude depends on $q$ only through $[2]_q^2$. So it lands in $\mathbb{Q}$, and every monomial in $c_3$ and $b^2$ becomes a rational number that can be computed by hand.

**Step 1: $b^2$ at the silver ratio.** The identity $(1 + \sqrt{2})(\sqrt{2} - 1) = 2 - 1 = 1$ gives $q^{-1} = \sqrt{2} - 1$, so
$$
[2]_q = q + q^{-1} = 2\sqrt{2}, \qquad [2]_q^2 = 8 .
$$
The quantum integers satisfy $[3]_q = q^2 + 1 + q^{-2} = (q + q^{-1})^2 - 1 = [2]_q^2 - 1$, so $[3]_q = 7$. The [Hoefsmit binding amplitude](#prop:hoefsmit-binding-amplitude) is $b^2 = [3]_q/[2]_q^2$, valid whenever $q^4 \neq 1$, and $q^4 \neq 1$ holds here because $q > 1$. Hence
$$
b^2 = \frac{7}{8}, \qquad 1 - b^2 = \frac{1}{[2]_q^2} = \frac{1}{8}.
$$
The two values sum to $1$, which is the second Hoefsmit identity and gives an independent check. The irrationality of $q$ cancels because $b^2$ depends on $q$ only through $[2]_q^2 = 8$.

**Step 2: the powers.** With $b^2 = 7/8$,
$$
b^4 = \frac{49}{64}, \qquad b^6 = \frac{343}{512},
$$
and with $c_3 = -2$ one has $c_3^2 = 4$ and $c_3^3 = -8$.

**Step 3: the three rungs.** Substituting into the pattern:
$$
c_8 = c_3^2 b^4 = 4 \cdot \frac{49}{64} = \frac{49}{16}, \qquad
c_9 = c_3^3 b^2 = -8 \cdot \frac{7}{8} = -7, \qquad
c_{10} = c_3^2 b^6 = 4 \cdot \frac{343}{512} = \frac{343}{128}.
$$
Each is a one-line computation in $\mathbb{Q}$. Because the inputs $c_3$ and $b^2$ are rational, the identities hold in every field of characteristic zero.

**How the rungs fit the pattern.** Each closed form is a monomial $c_3^{i} b^{2j}$. Here $i$ counts applications of the Hopf twist $c_3$ and $j$ counts powers of the Hoefsmit amplitude. The three new rungs carry the exponents $(i, j) = (2, 2), (3, 1), (2, 3)$, which continue the lower rungs $c_4 = c_3 b^4$, $c_6 = c_3^2 b^2$ and $c_7 = c_3^3$. In particular, $c_8 = c_3 \cdot (c_3 b^4) = c_3\, c_4$ and $c_9 = c_3 \cdot (c_3^2 b^2) = c_3\, c_6$, so each new rung is one more Hopf twist applied to an earlier rung. Every value is a product of powers of $-2$ and $7/8$ with no extra rational factor such as $\tfrac12$. This is the sense in which each rung is a "pure $\sigma$-action rung". ∎
