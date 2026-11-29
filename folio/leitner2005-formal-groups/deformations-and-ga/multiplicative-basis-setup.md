Let us choose a coordinate system $x = \{x_1,\dots,x_n\}$ for $G$ so that we have the additive basis $k\langle\delta_{x^I}\rangle$ as in (Rmk. 4.2.9). We will make use of a second basis of $\mathrm{Dist}(G)$, which we will refer to as the *multiplicative basis*. It is the basis appearing in \cite{dieudonne1973} II.2 Cor. 1–3 which we now take the time to recall in our context. This multiplicative basis depends on our choice of coordinate system $x$ as well as an ordering $<$ for that basis. We denote the pair by $x_<$. In the case where $\mathrm{Dist}(G)$ is commutative, this basis will be independent of the ordering $<$, although not of the coordinate system. The multiplicative basis will behave reasonably well with respect to the multiplication of $\mathrm{Dist}(G)$, although we will lose control over the co-multiplication $\Delta$.

**5.1.1.1.** We recall (Rmk. 2) that given our choice of a coordinate system we may write our co-multiplication map on $k[[G]]$ as

$$
m(x_i) = x_i\otimes 1 + 1\otimes x_i + \sum_{J,K} c^i_{J,K}\, x^J\otimes x^K = x_i\otimes 1 + 1\otimes x_i + \mathrm{H.O.T.} \tag{5.1.1.1.1}
$$

Here H.O.T. means higher order terms with respect to total degree. As the multiplication of $\mathrm{Dist}(G)$ is obtained, by Cartier Duality, as the transpose of $m$ we have

$$
\delta_{x^I}\,\delta_{x^J} = \binom{I+J}{I}\delta_{x^{I+J}} + \mathrm{L.O.T.},
\qquad \binom{I+J}{I} := \prod_{1\le k\le n}\binom{I_k + J_k}{I_k}, \tag{5.1.1.1.2}
$$

where L.O.T. stands for lower order terms with respect to the filtration.

**5.1.1.2.** If the formal group is $\mathbb{G}_a^n$ then that means we can choose a coordinate system so that L.O.T. (and thus H.O.T.) vanish. Thus, from (5.1.1.1.2) it is easy to see that the associated graded algebra of $\mathrm{Dist}(G)$ can be identified with $\mathrm{Dist}(\mathfrak{g}_a)$. If one considers the dilation of the coordinate system $x$ for $\mathrm{Dist}(G)$ by a parameter $\lambda$, $x_i = \lambda x'_i$, then from (5.1.1.1.1) we have

$$
m(x'_i) = \frac1\lambda m(x_i) = \frac1\lambda\Bigl(x_i\otimes 1 + 1\otimes x_i + \sum_{J,K} c^i_{J,K}\, x^J\otimes x^K\Bigr) = x'_i\otimes 1 + 1\otimes x'_i + \sum_{J,K} c^i_{J,K}\,\lambda^{|J|+|K|-1}\, x'^J\otimes x'^K.
$$

Recalling from (Def. 1) that $|J| + |K|\ge 2$ we have that specializing the parameter to $\lambda = 0$ results in the formal group $\mathbb{G}_a$. For $\lambda\ne 0\in k$ one can verify that we obtain a formal group isomorphic to $G$. We will describe the effect of this dilation on the level of $\mathrm{Dist}(G)$ at the end of this section.

**5.1.1.3.** Let us consider the $p$-th power of $\delta_{x_i^{p^r}}$ in $\mathrm{Dist}(G)$. By (5.1.1.1.2) it follows that

$$
\delta_{x_i^{p^r}}^p = p!\,\delta_{x_i^{p^{r+1}}} + \mathrm{L.O.T.} = 0 + \mathrm{L.O.T.} =: R_{x_i^{p^r}}\in\mathrm{Dist}_{p^{r+1}-1}(G)
$$

where each monomial of L.O.T. has total degree strictly less than $p^{r+1}$. In fact one can bound the degree to be $\le p^r$, though we will not need this fact in the following.

**5.1.1.4.** We note that from (5.1.1.1.2) it follows that $\mathrm{Dist}(G)$ is generated as a $k$-algebra by

$$
X := \{\delta_{x_i^{p^r}} \mid 1\le i\le n,\ r\ge 0\}.
$$

> **Erratum E5.1.** In 5.1.1.3 the coefficient of $\delta_{x_i^{p^{r+1}}}$ is printed $p!$. Iterating (5.1.1.1.2) gives $\prod_{j=1}^{p-1}\binom{(j+1)p^r}{p^r} = \frac{(p^{r+1})!}{((p^r)!)^p}$, which is $p!$ only for $r = 0$. The conclusion is unaffected: the factor $j = p-1$ is $\binom{p^{r+1}}{p^r}\equiv\binom{p}{1}\equiv 0 \pmod p$ by Lucas' theorem, so the coefficient vanishes in $k$ for every $r$. (Checked by the editor.)

> **Erratum E5.2.** The product formula is cited as "(Eqn. 5.1.1.1.2)" but carries no number in the thesis; it is numbered here. "(Rmk. 4.2.9)" is [Definition 4.2.9](#def:additive-basis); "(Rmk. 2)" is [Remark 4.1.8](#rem:coordinates-and-laws), 4.1.8.2; "(Def. 1)" is [Definition 4.1.1](#def:formal-group-law), condition (a). Typographical: "if follows". In 5.1.1.2 the dilation is of the coordinates of $k[[G]]$, not "for $\mathrm{Dist}(G)$".

> **Erratum E5.3.** 5.1.1.4 is stated as following from (5.1.1.1.2) alone. It does, but needs one more line: for $I_i = \sum_r I_i^r p^r$ ($0\le I_i^r < p$), the product $\prod_r\delta_{x_i^{p^r}}^{I_i^r}$ has leading coefficient $I_i!/\prod_r ((p^r)!)^{I_i^r}$, which by Lucas' theorem is congruent to $\prod_r I_i^r!$, a unit; induction on the filtration then gives every $\delta_{x^I}$. This is the content of [Proposition 5.1.3](#prop:change-of-basis).
