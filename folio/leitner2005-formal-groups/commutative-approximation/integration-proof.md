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
