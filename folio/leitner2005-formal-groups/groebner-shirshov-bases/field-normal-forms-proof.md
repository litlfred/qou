We prove the statement over a commutative ring $k$ (this edition). Over a field we may divide $0\ne f\in I$ by $\mathrm{LC}(f)$, so the condition holds for every $I$, and the proposition follows. Recall that $O(I)$ is spanned by the monomials that are not $\mathrm{LM}(f)$ for any $f\in I$.

**$I\cap O(I) = 0$.** Let $0\ne f\in O(I)$. Then $\mathrm{LM}(f)$ is one of the monomials that span $O(I)$, so it is not the leading monomial of an element of $I$. Hence $f\notin I$.

**The condition gives $A = I + O(I)$.** Let $0\ne f\in A$, and put $\beta := \mathrm{LM}(f)$ and $c := \mathrm{LC}(f)$. There is an element $m$ of $I$ or of $O(I)$ with leading term $\beta$: if $\beta$ is a leading monomial of $I$, it is the $m\in I$ of the condition, and otherwise it is $m = \beta\in O(I)$. Then $f - c\,m$ is $0$ or has a smaller leading monomial. As $<$ is a well ordering, repeating this ends, and it writes $f$ as a sum of elements of $I$ and $O(I)$.

**$A = I + O(I)$ gives the condition.** Let $\beta$ be a leading monomial of $I$. Write $\beta = m + y$ with $m\in I$ and $y\in O(I)$. The monomial $\beta$ does not occur in $y$, so its coefficient in $m = \beta - y$ is $1$, and $m\ne0$. Every other monomial of $m$ occurs in $y$, so it is not a leading monomial of $I$. But $\mathrm{LM}(m)$ is one. Hence $\mathrm{LM}(m) = \beta$ and $\mathrm{LC}(m) = 1$.

If $A = I\oplus O(I)$, the projection onto $O(I)$ gives $A/I\cong O(I)$, which is free on its monomials.

**The example.** Let $A = k$, $\mathcal{B} = \{1\}$ and $I = ck$ with $c\ne0$. The only monomial is $1$, and it is the leading monomial of $c$. The condition asks for an element of $ck$ equal to $1$, so it holds exactly when $c$ is a unit. $\square$
