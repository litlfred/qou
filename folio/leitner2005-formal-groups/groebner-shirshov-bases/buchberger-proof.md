We prove the theorem under the condition of erratum E3.12: $\mathrm{LT}(u\cdot\mathrm{LT}(g)\cdot v) = \mathrm{LT}(u\cdot g\cdot v)$ whenever $u\cdot g\cdot v\ne0$. It holds when no product of basis monomials vanishes: by 3.1.1.4 multiplication by $u$ and $v$ keeps the order of the monomials of $g$, so the leading term of $g$ gives the leading term of the product, its coefficient being a unit.

We may take $k\ne0$. A *product* is an element $w = u\cdot g\cdot v$ with $g\in G$ and $u, v\in\mathcal{B}$. For $\beta\in\mathcal{B}$ let $L(\beta)\subseteq I$ be the $k$-span of the products $w$ with $w = 0$ or $\mathrm{LM}(w)\le\beta$. The division algorithm removes leading terms in decreasing order, so a division of $f\ne0$ with remainder $0$ writes $f$ as a combination of products of leading monomial at most $\mathrm{LM}(f)$. Zero remainder therefore means $f\in L(\mathrm{LM}(f))$. By 3.1.1.7, $G$ is a Gröbner–Shirshov basis exactly when this holds for every $0\ne f\in I$.

**Only if.** An S-polynomial is a combination of two products, so it lies in $I$. If $G$ is a Gröbner–Shirshov basis, it therefore has zero remainder.

**If.** Suppose that every S-polynomial has zero remainder. Every element of $I$ is a finite combination of products, so it lies in some $L(\beta)$. We show by induction on $\beta$, along the well ordering, that every $0\ne h\in L(\beta)$ lies in $L(\mathrm{LM}(h))$. Clearly $\mathrm{LM}(h)\le\beta$, and if they are equal there is nothing to prove. So let $\mathrm{LM}(h)<\beta$. The task is to rewrite $h$ with products below $\beta$.

Write $h = \sum_x c_x w_x$ with non-zero products $w_x$ in $L(\beta)$, and let $T$ be the set of those $x$ with $\mathrm{LM}(w_x) = \beta$. If $T$ is empty, then $h\in L(\beta')$ for some $\beta'<\beta$, and the induction hypothesis applies. Otherwise fix $x_0\in T$. As $G$ is unital, $\mu_x := \mathrm{LC}(w_x)$ is a unit for every $x\in T$. Put

$$
S_x := \mu_x^{-1}w_x - \mu_{x_0}^{-1}w_{x_0}\qquad(x\in T).
$$

Both terms have leading term $\beta$. By the condition above this says that $\mu_x^{-1}\,\mathrm{LT}(u\cdot\mathrm{LT}(g)\cdot v)$ is the same for $w_x$ and $w_{x_0}$, so $S_x$ is an S-polynomial in the sense of 3.1.1.9. Its leading terms cancel, so $S_x = 0$ or $\mathrm{LM}(S_x)<\beta$, and by assumption $S_x\in L(\mathrm{LM}(S_x))$ in the second case.

The coefficient of $\beta$ in $h$ is $0$, and only the $w_x$ with $x\in T$ contribute to it, so $\sum_{x\in T}c_x\mu_x = 0$. Hence

$$
\sum_{x\in T}c_xw_x = \sum_{x\in T}c_x\mu_x\,S_x + \Bigl(\sum_{x\in T}c_x\mu_x\Bigr)\mu_{x_0}^{-1}w_{x_0} = \sum_{x\in T}c_x\mu_x\,S_x .
$$

So $h$ is a combination of the products $w_x$ with $x\notin T$ and of the $S_x$. These are finitely many elements, each of which lies in $L(\beta')$ for some $\beta'<\beta$. Taking the largest of these $\beta'$ we get $h\in L(\beta')$ with $\beta'<\beta$, and the induction hypothesis gives $h\in L(\mathrm{LM}(h))$. $\square$
