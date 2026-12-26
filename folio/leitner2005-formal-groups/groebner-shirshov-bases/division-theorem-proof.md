Call a monomial $\beta\in\mathcal{B}$ *normal* if it is not $\mathrm{LM}(u\cdot g\cdot v)$ for any $g\in G$ and $u, v\in\mathcal{B}$ with $u\cdot g\cdot v\ne0$. This is the divisibility reading of erratum E3.3, and $\tilde O(G)$ is the free module on the normal monomials. The idea is that $G$ lets us remove every monomial that is not normal, one leading term at a time, and that the Gröbner–Shirshov property makes what remains unique.

**Division: $A = I + \tilde O(G)$.** Let $0\ne f\in A$, and put $\beta := \mathrm{LM}(f)$ and $c := \mathrm{LC}(f)$. We subtract from $f$ an element of $I$ or of $\tilde O(G)$ that has the same leading term.

- If $\beta$ is normal, subtract $c\,\beta\in\tilde O(G)$.
- If $\beta$ is not normal, then $\beta = \mathrm{LM}(w)$ for some non-zero $w = u\cdot g\cdot v$. Since $G$ is unital, $\mathrm{LC}(w)$ is a unit of $k$, and we subtract $c\,\mathrm{LC}(w)^{-1}w\in I$. This is the only place where a coefficient is inverted.

The difference is $0$ or has a smaller leading monomial. As $<$ is a well ordering, the process stops after finitely many steps, and then $f$ is written as a sum of elements of $I$ and of $\tilde O(G)$. This part uses only that $G$ is unital.

**Uniqueness: $I\cap\tilde O(G) = 0$.** Suppose $0\ne f\in I\cap\tilde O(G)$, and put $\beta := \mathrm{LM}(f)$. Since $G$ is a Gröbner–Shirshov basis, $f = \sum_j\lambda_j w_j$ with $w_j = u_j\cdot g_{\gamma_j}\cdot v_j$ and $\mathrm{LM}(w_j)\le\beta$ whenever $w_j\ne0$. A term with $\mathrm{LM}(w_j)<\beta$ does not contain $\beta$. The coefficient of $\beta$ in $f$ is not zero, so $\mathrm{LM}(w_j) = \beta$ for some $j$, and $\beta$ is not normal. But $f\in\tilde O(G)$ is a combination of normal monomials only, and $\beta$ is one of them. This is a contradiction.

The two parts give 2, $A = I\oplus\tilde O(G)$. The projection of $A$ onto $\tilde O(G)$ along $I$ then induces the isomorphism $A/I\simeq\tilde O(G)$ of 1, and the classes of the normal monomials form a basis of $A/I$. $\square$
