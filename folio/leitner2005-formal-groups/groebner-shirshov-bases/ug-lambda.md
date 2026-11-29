Let $\mathfrak{g}$ be a free module over a commutative ring with unity $k$ with a $k$-linear Lie bracket $[\ ,\ ]$. Denote by $\mathfrak{g}_\lambda$ the $k[\lambda]$-module $\mathfrak{g}_\lambda := \mathfrak{g}\otimes k[\lambda]$. Then $\mathfrak{g}_\lambda$ has a $k[\lambda]$-linear Lie bracket given by $[\ ,\ ]_\lambda := \lambda[\ ,\ ]$. Denote by $T\mathfrak{g}_\lambda$ the free associative $k[\lambda]$-algebra on $\mathfrak{g}_\lambda$, and form the quotient $k[\lambda]$-algebra

$$
U\mathfrak{g}_\lambda := T\mathfrak{g}_\lambda/(xy - yx - [x, y]_\lambda \mid x, y\in\mathfrak{g}_\lambda).
$$

If we choose an ordered basis $\{x_\alpha\}_{\alpha\in A}$ for $\mathfrak{g}$, and assign $\deg(x_\alpha) = 1$, then by [Corollary 3.2.2](#cor:pbw) we see that $U\mathfrak{g}_\lambda$ has a basis as a $k[\lambda]$-module consisting of finite length words $w = w_1w_2\cdots w_n$ with $w_i \le w_{i+1}$. In particular we have $U\mathfrak{g}_\lambda = k[\lambda]\langle x^I\rangle$. Here $I = (I_\alpha)_{\alpha\in A}$ ranges over all (finite) multi-indices in $A$. If we denote by $\mathrm{supp}(I) := \{\alpha\in A \mid I_\alpha \ne 0\}$, then we have $\#\mathrm{supp}(I) < \infty$ and we may write $\mathrm{supp}(I) = \{\alpha_i\in A \mid 1\le i\le\#\mathrm{supp}(I),\ \alpha_i < \alpha_{i+1}\}$. Then $x^I$ denotes the (finite) ordered product

$$
x^I = x_{\alpha_1}^{I_{\alpha_1}} x_{\alpha_2}^{I_{\alpha_2}}\cdots x_{\alpha_{\#\mathrm{supp}(I)}}^{I_{\alpha_{\#\mathrm{supp}(I)}}}.
$$

Let us denote by $\cdot$ the multiplication of $S\mathfrak{g}_\lambda$, the free commutative $k[\lambda]$-algebra over $\mathfrak{g}_\lambda$. Then $S\mathfrak{g}_\lambda$ has a $k[\lambda]$-basis $S\mathfrak{g}_\lambda = k[\lambda]\langle x^I\rangle$ which satisfies $x^I\cdot x^J = x^{I+J}$.
