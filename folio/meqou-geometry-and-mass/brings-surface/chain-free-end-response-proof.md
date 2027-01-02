The idea is to go along the chain from the first curve to the free end. Each curve only sees its two neighbours, so one relation between neighbours carries the solution along.

**The numbers $h_n$.** Put $h_{-1} = 0$. From the sum one reads off $h_{n+1} = a\,h_n + b^{n+1}$ and hence
$$
  h_{n+1} = (a+b)\,h_n - ab\,h_{n-1} .
$$

**Part 1.** Let $u_k$ and $v_k$ be the negatives of the two values of the form on the curves $k$ and $k+1$, so $u_k v_k = ab$, and put $u_0 = ab$, $v_0 = 1$. The equation at an inner curve is
$$
  (a+b)\,x_k = u_k\, x_{k+1} + v_{k-1}\, x_{k-1}, \qquad x_0 = 0,
$$
and at the last curve it is $(a+b)\,x_n = 1 + v_{n-1}\,x_{n-1}$. We claim $h_k\,x_k = h_{k-1}\,u_k\,x_{k+1}$ for $k < n$. For $k = 0$ both sides vanish. Suppose it holds for $k - 1$. Multiply the equation at curve $k$ by $h_{k-1}$. The last term is $v_{k-1} h_{k-1} x_{k-1} = v_{k-1} u_{k-1} h_{k-2}\, x_k = ab\,h_{k-2}\,x_k$. Bring it to the left. By the rule for the $h_n$ the factor of $x_k$ there is $(a+b)h_{k-1} - ab\,h_{k-2} = h_k$, which is the claim. At the last curve the same step works with $1$ in place of $u_n x_{n+1}$ and gives $h_n\,x_n = h_{n-1}$. Only the products $u_k v_k$ enter, and so neither the signs matter nor which of the two values belongs to which order of two neighbours.

**Part 2.** Here $x_n$ and $x_{n+1}$ are the responses of two chains. By part 1 for each of them,
$$
  h_n\,h_{n+1}\,(x_{n+1} - x_n) = h_n^2 - h_{n-1}\,h_{n+1} .
$$
The right side is multiplied by $ab$ when $n$ grows by one. Indeed, replace one factor $h_{n+1}$ in $h_{n+1}^2$ and the factor $h_{n+2}$ in $h_n h_{n+2}$ by the rule: the terms with $a + b$ cancel, and $ab\,(h_n^2 - h_{n-1}h_{n+1})$ remains. For $n = 0$ it is $h_0^2 = 1$. So it is $(ab)^n$.

**Part 3.** For $a = q^2$ and $b = 1$ the sum is $h_n = 1 + q^2 + \cdots + q^{2n} = q^n\,[n+1]$. Put this into part 1 and cancel $q^{n-1}$. In part 2 the left side is $q^{2n+1}[n+1][n+2](x_{n+1} - x_n)$ and the right side is $q^{2n}$; cancel $q^{2n}$. For $t = q^{-2}$ replace $q$ by $q^{-1}$, which does not change $[n]$. For the balanced form $h_n = [n+1]$ and $ab = 1$, so there is no factor to cancel. $\square$
