The first part of the proposition is clear by the discussion above where we note that because of the filtered property of $\star_1$ we have that the leading monomial of $G_{\eta,\zeta}$ is $\eta\zeta$. For the second part of the proposition, we note that if the extension of $\Delta$ to $\Delta\colon TX\to TX\otimes TX$ descends as a map of algebras, then by an argument analogous to that of (Rmk. 2) the transfer of the additive basis of $\mathrm{Dist}(H)$ to the quotient $D$ will engender it with a DVPS-structure. Thus, we only need to show that $\Delta$ descends, which will follow if $\Delta$ vanishes on $F_\eta$ and $G_{\eta,\zeta}$. The vanishing of $\Delta$ on $F_\eta$ follows as the $\mathrm{Dist}(H_i)$ are sub-bialgebras.

For the vanishing of $G_{\eta,\zeta}$ we recall that we have sub-DVPS-bialgebras $\mathrm{Dist}(H_i) = k\langle\delta_{x_i^n} \mid n\ge 0\rangle$ of $\mathrm{Dist}(H)$, and thus induced sub-bialgebras of $D$. Let us identify $\mathrm{Dist}(H_i)$ with its image under $\iota_<$ in $TX$. Then by transferring the DVPS-basis of $\mathrm{Dist}(H_i)$ and $\mathrm{Dist}(H_j)$ respectively we may consider the elements $\delta_{x_i^a}$ and $\delta_{x_j^b}$ of $TX$ where $a, b\ge 0$. Denote by $\tilde\star_1$ the extension of $\star_1$ to $TX$ by the bi-derivation law. Then, repeating the argument of [Lemma 6.2.6](#lem:commutator-lemma) we have for $i > j$: $\tilde\star_1(\delta_{x_i^a}, \delta_{x_j^b})\equiv\delta_{x_i^a}\delta_{x_j^b} - \delta_{x_j^b}\delta_{x_i^a} \pmod I$. We may now compute on $TX$ for $i > j$:

```tex
\[
\begin{aligned}
\Delta(\delta_{x_i^{p^r}}\delta_{x_j^{p^s}} - \delta_{x_j^{p^s}}\delta_{x_i^{p^r}})
&\equiv \sum_{\substack{a+b=p^r\\ c+d=p^s}} \delta_{x_i^a}\delta_{x_j^c}\otimes\delta_{x_i^b}\delta_{x_j^d} - \delta_{x_j^c}\delta_{x_i^a}\otimes\delta_{x_j^d}\delta_{x_i^b}\\
&\equiv \sum_{\substack{a+b=p^r\\ c+d=p^s}} \bigl(\delta_{x_j^c}\delta_{x_i^a} + \tilde\star_1(\delta_{x_i^a},\delta_{x_j^c})\bigr)\otimes\bigl(\delta_{x_j^d}\delta_{x_i^b} + \tilde\star_1(\delta_{x_i^b},\delta_{x_j^d})\bigr) - \delta_{x_j^c}\delta_{x_i^a}\otimes\delta_{x_j^d}\delta_{x_i^b}\\
&\equiv \sum_{\substack{a+b=p^r\\ c+d=p^s}} \delta_{x_j^c}\delta_{x_i^a}\otimes\tilde\star_1(\delta_{x_i^b},\delta_{x_j^d}) + \tilde\star_1(\delta_{x_i^a},\delta_{x_j^c})\otimes\delta_{x_j^d}\delta_{x_i^b} + \tilde\star_1(\delta_{x_i^a},\delta_{x_j^c})\otimes\tilde\star_1(\delta_{x_i^b},\delta_{x_j^d})\\
&\equiv (\tilde\star_1\otimes\cdot + \cdot\otimes\tilde\star_1 + \tilde\star_1\otimes\tilde\star_1)\circ(1\otimes\tau\otimes 1)\circ(\Delta\otimes\Delta)(\delta_{x_i^{p^r}}\otimes\delta_{x_j^{p^s}})\\
&\equiv \Delta\circ\tilde\star_1(\delta_{x_i^{p^r}}\otimes\delta_{x_j^{p^s}}) \pmod I.
\end{aligned}
\]
```

The fourth line follows as $\delta_{x_j^c}\delta_{x_i^a} = \delta_{x_i^a}\cdot\delta_{x_j^c}$ and as $\delta_{x_j^d}\delta_{x_i^b} = \delta_{x_i^b}\cdot\delta_{x_j^d}$. The last line is simply the strong multiplicativity of $\star_1$. $\square$

> **Erratum E6.21.** "(Rmk. 2)" is [Remark 6.2.10](#rem:bialgebra-on-cx), 6.2.10.2. "The first part … is clear by the discussion above" uses condition 6.2.4.1(a) of [Definition 6.2.4](#def:skew-poisson) (the Gröbner–Shirshov property), which is what gives the $k$-module isomorphism; the filtered property only identifies the leading monomials. The last step, from a DVPS-bialgebra to a formal group, is [Proposition 4.2.7](#prop:cartier-duality) (Cartier duality), not named in the proof. Typographical: "we will engender", "the we have", "follows are". The congruences are modulo $I\otimes TX + TX\otimes I$.

> **Erratum E6.22 (settled).** For [Conjecture 1.0.1](#conj:main-equivalence) (Theorem 1.0.1 of the thesis) one also needs that the formal group $G$ realized by $D$ is 1-geometric with generating family the $H_i$ (so that it is an object of FGL1). This is plausible from the proof ($\mathrm{Dist}(H_i)\subseteq D$ are sub-bialgebras and $D$ has the ordered-product basis) but is not stated. **Settled 2026-11-29 (delegated by the author):** Proposition 6.2.13 is read as also asserting that $G$ is 1-geometric with generating family the $H_i$, as Theorem 1.0.1 needs. The argument sketched above is taken as its justification.

**Proof (this edition, errata E6.21 and E6.22 settled).** Write $X = \bigsqcup_i X_i$ with $X_i = \{\delta_{x_i^{p^r}} \mid r\ge 0\}$, ordered as in [Proposition 5.2.2](#prop:dist-presentation): first by $i$, then by $r$. Congruences in $TX\otimes TX$ are modulo $I\otimes TX + TX\otimes I$.

*Step 1: the module structure.* By condition 6.2.4.1(a) of [Definition 6.2.4](#def:skew-poisson), the $F_\eta$ and $G_{\eta,\zeta}$ form a Gröbner–Shirshov basis of $I$. Since $\star_1$ is filtered, the leading monomial of $G_{\eta,\zeta}$ is $\eta\zeta$. So the normal words, which give a $k$-basis of $D$, are the non-decreasing words with every exponent below $p$, namely $w_1w_2\cdots w_n$ with $w_i$ such a word in $X_i$ alone. Inside the commutative sub-bialgebra $\mathrm{Dist}(H_i)$, the normal words $w_i$ and the divided powers $\delta_{x_i^a}$, $a\ge0$, are related by the triangular change of basis $\Gamma_<$ of [Remark 5.1.4](#rem:change-of-basis-remarks). Hence the ordered products
$$
\delta_I := \delta_{x_1^{I_1}}\,\delta_{x_2^{I_2}}\cdots\delta_{x_n^{I_n}}\in D
$$
form a $k$-basis of $D$, indexed like the basis of $\mathrm{Dist}(H) = \bigotimes_i\mathrm{Dist}(H_i)$. This gives the $k$-module isomorphism. The first-order statement is $\eta\zeta - \zeta\eta = \star_1(\eta,\zeta)$ in $D$, which is the relation $G_{\eta,\zeta}$.

*Step 2: the coproduct descends.* This is the computation printed above. $\Delta$ is the algebra map $TX\to TX\otimes TX$ extending the coproducts of the $\mathrm{Dist}(H_i)$. It kills $F_\eta$ because $\mathrm{Dist}(H_i)$ is a sub-bialgebra, and it kills $G_{\eta,\zeta}$ by the displayed congruences together with strong multiplicativity.

*Step 3: the counit descends.* Let $\varepsilon$ be the algebra map $TX\to k$ with $\varepsilon(\eta) = 0$ for $\eta\in X$. It kills $F_\eta$, because $\varepsilon(R_<(\eta)) = 0$ in $\mathrm{Dist}(H_i)$. For $G_{\eta,\zeta}$ it remains to show that $c := \varepsilon\circ\tilde\star_1$ vanishes on $X\times X$.

- By the bi-derivation law, $c(ab, z) = \varepsilon(a)\,c(b,z) + c(a,z)\,\varepsilon(b)$, and likewise in the second slot. So $c$ vanishes whenever one argument is a product of two elements of the augmentation ideal.
- Apply $\varepsilon\otimes\varepsilon$ to strong multiplicativity, with $\Delta\eta = \eta\otimes1 + 1\otimes\eta + \sum\eta'\otimes\eta''$ and likewise for $\zeta$, the sum running over the proper splittings. The terms $\star_1\otimes\cdot$ and $\cdot\otimes\star_1$ each give $c(\eta,\zeta)$, so $c(\eta,\zeta) = 2c(\eta,\zeta) + \sum c(\eta',\zeta')\,c(\eta'',\zeta'')$, that is, $c(\eta,\zeta) = -\sum c(\eta',\zeta')\,c(\eta'',\zeta'')$.
- The $\eta',\eta''$ in proper splittings are divided powers $\delta_{x_i^a}$ with $0 < a < p^r$. By Proposition 5.2.2 these are polynomials without constant term in the letters of degree below $p^r$.
- Induct on $\deg\eta + \deg\zeta$. For letters of degree $1$ (the primitive $\delta_{x_i}$) the sum is empty and $c = 0$. In the inductive step, each $c(\eta',\zeta')$ is, by the first point, a combination of values of $c$ on letters of lower degree, so it vanishes. Hence $c(\eta,\zeta) = 0$.

So $D$ is a bialgebra with counit $\varepsilon$.

*Step 4: the divided power sequence.* $\Delta$ is an algebra map and $\Delta(\delta_{x_i^a}) = \sum_{b+c=a}\delta_{x_i^b}\otimes\delta_{x_i^c}$ in the sub-bialgebra $\mathrm{Dist}(H_i)$. So
$$
\Delta(\delta_I) = \prod_{i=1}^n\ \sum_{A_i+B_i=I_i}\delta_{x_i^{A_i}}\otimes\delta_{x_i^{B_i}} = \sum_{A+B=I}\delta_A\otimes\delta_B ,
$$
because multiplication in $D\otimes D$ is componentwise and keeps the factors in the order $i = 1,\dots,n$ in each tensor slot. No commutation relation is used; this is the point of [Remark 6.2.10](#rem:bialgebra-on-cx), 6.2.10.2. The formula is symmetric in $A$ and $B$, so $\Delta$ is co-commutative, and with Step 1 $(D,\{\delta_I\})$ is a DVPS-bialgebra ([Definition 4.2.6](#def:dvps)).

*Step 5: the formal group.* By Cartier duality, [Proposition 4.2.7](#prop:cartier-duality) in the form settled by erratum E4.12, $D = \mathrm{Dist}(G)$ for the formal group $G$ with $k[[G]] = D^{*c}$. The sub-bialgebras $\mathrm{Dist}(H_i)\subseteq D$ dualise to homomorphisms of formal groups $H_i\to G$. The multiplication map $\mu\colon\bigotimes_i\mathrm{Dist}(H_i)\to D$, $a_1\otimes\dots\otimes a_n\mapsto a_1\cdots a_n$, is a coalgebra map, because $\Delta$ is multiplicative. It is also a $k$-module isomorphism, since it sends $\delta_{x_1^{I_1}}\otimes\dots\otimes\delta_{x_n^{I_n}}$ to the basis element $\delta_I$. Its dual is therefore an isomorphism of profinite algebras $k[[G]]\to\widehat\bigotimes_i k[[H_i]] = k[[\prod_i H_i]]$, that is, an isomorphism of formal varieties $\varphi\colon\prod_iH_i\to G$, which is the product of the inclusions. Restricted to the $i$-th factor, $\mu$ is the inclusion $\mathrm{Dist}(H_i)\subseteq D$, so $\varphi$ restricts to the inclusion $H_i\hookrightarrow G$. This is [Definition 6.1.1](#def:one-geometric): $G$ is 1-geometric with generating family the $H_i$, as erratum E6.22 requires. $\square$
