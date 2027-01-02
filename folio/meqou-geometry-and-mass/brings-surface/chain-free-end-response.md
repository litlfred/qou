Let $R$ be a commutative ring and $a, b \in R$. Take a chain of $n \geq 1$ curves $c_1, \ldots, c_n$ with a bilinear form $B$ that has the value $a + b$ on each curve and the value $0$ on two curves that are not neighbours. On neighbours it has two values, one for each order, whose product is $ab$. Push at the last curve with strength $1$: let $x_1, \ldots, x_n$ in $R$ solve the equations
$$
  \sum_j B(c_k, c_j)\, x_j = 0 \quad (k < n), \qquad \sum_j B(c_n, c_j)\, x_j = 1 .
$$
The number $x_n$ is the *response at the free end*. Put $h_n = a^n + a^{n-1} b + \cdots + b^n$.

1. $h_n\, x_n = h_{n-1}$.
2. Add one curve at the free end, and let $x_{n+1}$ be the response of a solution for the longer chain. Then
$$
  h_n\, h_{n+1}\, (x_{n+1} - x_n) = (ab)^n .
$$
3. Let $q$ be a unit of $R$ and $[n] = q^{n-1} + q^{n-3} + \cdots + q^{1-n}$. For $a = t = q^2$ and $b = 1$, so that $h_n = 1 + t + \cdots + t^n$,
$$
  q\,[n+1]\, x_n = [n], \qquad q\,[n+1][n+2]\,(x_{n+1} - x_n) = 1 .
$$
For $t = q^{-2}$ the second equation becomes $[n+1][n+2]\,(x_{n+1} - x_n) = q$. For the balanced form $a = q$, $b = q^{-1}$ it is $[n+1][n+2]\,(x_{n+1} - x_n) = 1$.

If the quantum numbers are units, the change is therefore $1/(q[n+1][n+2])$, $q/([n+1][n+2])$ and $1/([n+1][n+2])$ in the three cases.
