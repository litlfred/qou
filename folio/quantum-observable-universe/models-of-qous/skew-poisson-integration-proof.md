**Commutativity.** Let $R$ be reduced, and let $H$ be a one-dimensional formal group over $R$ with law $F(X, Y)$. Write $\delta_m = \delta_{x^m}$, so $\delta_0 = 1$ and $\Delta\delta_m = \sum_{a+b=m} \delta_a \otimes \delta_b$. The coefficient of $X^iY^j$ in $F^k$ is that of $\delta_k$ in $\delta_i\delta_j$. Since $R$ embeds in the product of the domains $R/P$, $P$ prime, one may assume that $R$ is a domain.

Suppose that $\mathrm{Dist}(H)$ is not commutative, and let $m$ be the least index for which $\delta_m$ is not central. The map $E(x) = \delta_m x - x\delta_m$ satisfies $\Delta E = (E \otimes 1 + 1 \otimes E)\Delta$, because the other terms of $\Delta\delta_m$ contain only central elements. The primitive elements of $\mathrm{Dist}(H)$ are the multiples of $\delta_1$, and by induction on the index it follows that $E(x) = \delta_1 \sum \theta(x_{(1)})\,x_{(2)}$ for a linear functional $\theta$. If $m \ge 2$, then $\delta_1$ is central and $E$ is a derivation, so $\theta(xy) = \theta(x)\varepsilon(y) + \varepsilon(x)\theta(y)$. If $m = 1$, then $x\delta_1 = \delta_1\sum\chi(x_{(1)})\,x_{(2)}$ with $\chi = \varepsilon - \theta$, and associativity shows that $\chi$ is multiplicative. In both cases there is a power series $\psi \ne 0$ without constant term and a $\kappa \in \{0, 1\}$ with

$$
\psi(F(X, Y)) = \psi(X) + \psi(Y) + \kappa\,\psi(X)\,\psi(Y),
$$

which is a homomorphism of $H$ to the additive or the multiplicative group.

Write $\psi(X) = g(X^q)$ with $q$ the largest power of $p$ for which this is possible. Let $F_q$ be $F$ with its coefficients raised to the power $q$, so that $F(X, Y)^q = F_q(X^q, Y^q)$ and $g(F_q(X, Y)) = g(X) + g(Y) + \kappa\,g(X)\,g(Y)$. If $g'(0) = 0$, then differentiating in $X$ at $X = 0$ gives $g'(Y)\,\partial_X F_q(0, Y) = 0$. The second factor is $1 + \cdots$, so $g' = 0$ and $g$ is a power series in $X^p$, against the choice of $q$. So $g'(0) \ne 0$, and $g$ has an inverse under composition over the field of fractions. Since $g(F_q(X, Y))$ is symmetric, $F_q$ is symmetric. The Frobenius of a domain is injective, so $F$ is symmetric, a contradiction.

**Part 1.** The idea is that the relations make $U$ as large as $\mathrm{Dist}(H)$, that the comultiplication survives, and that Cartier duality then turns $U$ into a formal group.

**Size.** Because $\pi$ is filtered, the leading word of $\eta\zeta - \zeta\eta - \pi(\eta, \zeta)$ is $\eta\zeta$, and that of $\eta^p - R(\eta)$ is $\eta^p$. By the Gröbner–Shirshov condition the words that contain no leading word form a basis of $U$. These are the non-decreasing words in which each letter occurs fewer than $p$ times. The same words form a basis of $\mathrm{Dist}(H) = \bigotimes_i \mathrm{Dist}(H_i)$. Within one $H_i$ the relations of $U$ are those of $\mathrm{Dist}(H_i)$, by internal symmetry. So $U$ contains the divided powers $\delta_{x_i^m}$ of each $H_i$, and the ordered products $\delta_J = \delta_{x_1^{J_1}} \cdots \delta_{x_n^{J_n}}$ are a basis of $U$.

**Comultiplication.** Let $\Delta \colon T \to T \otimes T$ be the algebra map that is the comultiplication of $\mathrm{Dist}(H_i)$ on the letters of $H_i$. It descends to $U$ if it respects the relations. For $\eta^p = R(\eta)$, and for two letters of the same $H_i$, this holds because $\mathrm{Dist}(H_i)$ is a commutative bialgebra. For letters $\eta > \zeta$ of different $H_i$, all letters that occur in $\Delta\eta$ are larger than those in $\Delta\zeta$. For words $f$, $g$ of this kind the commutator $fg - gf$ in $U$ is the value on $(f, g)$ of $\pi$, extended by the bi-derivation law (\cite{leitner2005}, Lemma 6.2.6). Hence $\Delta\eta\,\Delta\zeta - \Delta\zeta\,\Delta\eta$ is the expression in the strong multiplicativity condition, which equals $\Delta\pi(\eta, \zeta)$.

**The formal group.** Since $\Delta$ is multiplicative and $\Delta\delta_{x_i^m} = \sum_{a+b=m} \delta_{x_i^a} \otimes \delta_{x_i^b}$, multiplying in the fixed order $i = 1, \dots, n$ gives $\Delta\delta_J = \sum_{A+B=J} \delta_A \otimes \delta_B$. So the $\delta_J$ are a divided power basis. The linear map $\varepsilon$ with $\varepsilon(\delta_0) = 1$ and $\varepsilon(\delta_J) = 0$ for $J \ne 0$ is a counit. It is multiplicative: by induction on $|A| + |B| > 0$, applying $\varepsilon \otimes \varepsilon$ to $\Delta(\delta_A\delta_B) = \Delta\delta_A\,\Delta\delta_B$ gives $\varepsilon(\delta_A\delta_B) = 2\,\varepsilon(\delta_A\delta_B)$, hence $0$. By Cartier duality $U = \mathrm{Dist}(G)$ for a formal group $G$. The multiplication map $\bigotimes_i \mathrm{Dist}(H_i) \to U$ sends basis to basis and respects $\Delta$, so it is dual to an isomorphism of formal varieties $\prod_i H_i \to G$, which is the inclusion on each $H_i$.

**Part 2.** Every bi-derivation $\pi$ of an algebra satisfies

$$
[a, c]\,u\,\pi(b, d) = \pi(a, c)\,u\,[b, d].
$$

To see this, expand $\pi(ab, cd)$ with the Leibniz rule first in one argument and then in the other, and compare; then replace $b$ by $ub$. For the bracket of part 2 this is a strong condition, because in a free product few elements commute.

*Words.* Take as letters the $\delta_{x^I} \in \mathrm{Dist}(K_i)$ with $I \ne 0$. A word is *alternating* if neighbouring letters belong to different $K_i$. The alternating words are a basis of $F$. In any other word one can multiply neighbouring letters of the same $K_i$, and this gives letters of $K_i$ of at most the added weight. So a word is a combination of alternating words that are lighter, and of alternating words of the same weight whose letters correspond to the *runs* of the word, that is, to its maximal blocks of letters of one $K_i$, with the weights in each run added.

*One bracket is zero.* Let $K_1$ and $K_2$ have positive dimension. Let $x$ be a coordinate of $K_1$, let $a = \delta_x$ and $s = \delta_{x^2}$, of weights $1$ and $2$, and let $c$ be a letter of $K_2$ of weight $1$. Put $z = \pi(a, c)$, which has weight at most $1$. With $b = a$ and $d = c$ the identity says

$$
(ac - ca)\,u\,z = z\,u\,(ac - ca) \qquad\text{for all } u \in F.
$$

Suppose $z \ne 0$, and let $w$ be a heaviest alternating word that occurs in $z$. Take $u = s$ if $w$ does not begin with a letter of $K_1$, and $u = sc$ if it does, so that $acuw$ is alternating. On the left, $acuw$ has the coefficient of $w$ in $z$: a word $acuw'$ with $w'$ in $z$ and $w' \ne w$ either is alternating, or has a run that is too heavy, or is lighter than $acuw$, and $cauw'$ begins with a letter of $K_2$. On the right the coefficient is $0$. The words there are $w'uac$ and $w'uca$ with $w'$ of weight at most $1$. So $w'$ is empty or a single letter. The first run of such a word is in $K_1$ with weight at least $2$, or it is not in $K_1$, while $acuw$ begins with the run $a$ of weight $1$. This is a contradiction, so $\pi(a, c) = 0$.

*All brackets are zero.* Let $f, g \in F$. The identity with $\pi(a, c) = 0$ gives $(ac - ca)\,u\,\pi(f, g) = 0$ for all $u$. If $\pi(f, g) \ne 0$, the computation of the left side above applies to it and gives a non-zero coefficient. So $\pi(f, g) = 0$. $\square$

In part 1 the bracket is given on letters and is extended to words only modulo $J$. This avoids the conclusion of part 2 and covers the non-commutative groups.
