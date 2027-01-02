Write $\bar x$ for the class of $x$ modulo $L_n$. The [proof of the upper bound](#prop:cyclotomic-dimension-upper-bound) shows two things. The parts of the other
parity are rational multiples of $\pi^n$, so $\mathcal{V}_{n,K}$ is spanned by $\bar x_1, \dots, \bar x_m$. For $n$ odd, $\sum_j x_j$ is a rational multiple of $\zeta(n)$,
so $\sum_j \bar x_j = 0$.

**Item 1.** A space spanned by $m$ vectors has dimension $m$ exactly when they are independent.

**Item 2.** The relation gives $\bar x_m = -(\bar x_1 + \dots + \bar x_{m-1})$. So $\mathcal{V}_{n,K}$ is spanned by the first $m - 1$ classes, and it has
dimension $m - 1 = (K-3)/2$ exactly when they are independent.

**Item 3.** Here $m = 1$. For $n$ odd the list in item 2 is empty, so the dimension is $0$. For $n$ even there is one vector, and it is
independent exactly when it is not zero, that is, when $x_1 \notin L_n$. For even $n$ Euler's formula makes $\zeta(n)$ a rational multiple of
$\pi^n$, so $L_n = \mathbb{Q}\pi^n$, and $x_1 \notin L_n$ says that $x_1/\pi^n$ is irrational. $\square$
