Let $R$ be a commutative ring and $q \in R^\times$, and suppose that every quantum integer $[n]_q$, $n \ge 1$, is a unit of $R$. Let $A = \mathcal{O}_q(\mathrm{SU}(2))$, and for $n \ge 0$ let $D^{(n)}$ be the matrix of size $n+1$ of coefficients of the corepresentation of spin $n/2$.

1. *The coefficients $D^{(n)}_{ij}$, over all $n$, $i$, $j$, form a basis of the $R$-module $A$.*
2. *There is exactly one linear map $h : A \to R$ with $h(1) = 1$ that is invariant on one side, $(h \otimes \mathrm{id})\Delta x = h(x)\,1$. It is the projection to the coefficient of $D^{(0)} = 1$.*
3. *For a functional $\varphi : A \to R$ let $\mathcal{F}(\varphi)_n = \bigl(\varphi(D^{(n)}_{ij})\bigr)_{ij}$. Then*
$$
  \mathcal{F} : \mathrm{Hom}_R(A, R) \longrightarrow \prod_{n \ge 0} \mathrm{Mat}_{n+1}(R)
$$
*is a bijection. It takes the convolution $\varphi * \psi = (\varphi \otimes \psi)\Delta$ to the product of matrices, $\mathcal{F}(\varphi * \psi) = \mathcal{F}(\varphi)\,\mathcal{F}(\psi)$, and the counit to the unit matrices.*

Nothing else is asked of $q$: it may be $1$ or a transcendental, and over $\mathbb{Q}$ at $q = 1$ this is the algebraic Peter–Weyl theorem for $\mathrm{SU}(2)$. Over $\mathbb{C}$ with $q$ real the decomposition is due to Woronowicz \cite{woronowicz1987}. The hypothesis cannot be weakened to the odd quantum integers: a normalised invariant integral satisfies $(1+q^2)\,h(\alpha\delta) = 1$, so $[2]_q$ is a unit whenever $h$ exists. Over the integers localised at $2$, with $q = 1$, every odd quantum integer is a unit and $[2]_q = 2$ is not.
