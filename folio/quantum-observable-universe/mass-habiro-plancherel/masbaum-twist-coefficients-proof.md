The system in part 1 is triangular: the $m$-th equation involves only $d_0, \ldots, d_m$, and $d_m$ enters with the factor $R_m(\lambda_{2m})$. Such a system is solved by Newton interpolation on the nodes $x_i = \lambda_{2i}$, and its solution is the sequence of divided differences of $k \mapsto \mu_{2k}^p$. The proof does this for any nodes whose differences are units, and then computes the node products for Masbaum's nodes, which turns the divided differences into the formula for $c_{n,p}$. It does not use Masbaum's graphical calculus.

*Newton interpolation.* Let $x_0, x_1, \ldots$ be elements of $K$ such that $x_i - x_j$ is a unit for $i \ne j$, and put $P_n(z) = \prod_{i<n}(z - x_i)$, $Q_{n,k} = \prod_{j \le n,\, j \ne k}(x_k - x_j)$ and $L_{N,k}(z) = \prod_{j \le N,\, j \ne k}(z - x_j)$. The key identity is that, for $N \ge k$, the Newton basis telescopes to the Lagrange basis:
$$
  \sum_{n=k}^{N} \frac{P_n(z)}{Q_{n,k}} = \frac{L_{N,k}(z)}{Q_{N,k}} .
$$
For $N = k$ both sides are $P_k(z)/Q_{k,k}$, since $L_{k,k} = P_k$. Passing from $N$ to $N+1$ adds $P_{N+1}(z)/Q_{N+1,k}$ on the left. Here $P_{N+1}(z) = (z - x_k) L_{N,k}(z)$ and $Q_{N+1,k} = Q_{N,k}(x_k - x_{N+1})$, so
$$
  \frac{L_{N,k}}{Q_{N,k}} + \frac{(z - x_k)L_{N,k}}{Q_{N,k}(x_k - x_{N+1})}
  = \frac{L_{N,k}\,\bigl((x_k - x_{N+1}) + (z - x_k)\bigr)}{Q_{N,k}(x_k - x_{N+1})}
  = \frac{L_{N+1,k}(z)}{Q_{N+1,k}} .
$$
The divisions are allowed because the node differences are units. At $z = x_m$ with $k \le m$ the right side is $1$ if $k = m$ and $0$ otherwise, since $L_{m,k}$ contains the factor $x_m - x_m$ when $k \ne m$.

Now let $f_0, f_1, \ldots \in K$ and define the divided differences $\delta_n = \sum_{k \le n} f_k / Q_{n,k}$. Exchanging the order of summation,
$$
  \sum_{n=0}^{m} \delta_n P_n(x_m) = \sum_{k=0}^{m} f_k \sum_{n=k}^{m} \frac{P_n(x_m)}{Q_{n,k}} = f_m .
$$
Conversely, if $(d_n)$ satisfies $\sum_{n \le m} d_n P_n(x_m) = f_m$ for all $m$, then $d_n = \delta_n$, by strong induction on $n$: subtracting the two equations with index $m = n$, and using $d_j = \delta_j$ for $j < n$, leaves $(d_n - \delta_n) P_n(x_n) = 0$, and $P_n(x_n) = \prod_{i<n}(x_n - x_i)$ is a unit.

*Masbaum's nodes.* With $x_i = \lambda_{2i} = -(a^{2i+1} + a^{-2i-1})$, a direct expansion gives
$$
  \lambda_{2(j+d)} - \lambda_{2j} = -\{d\}\,\{2j+d+1\},
$$
since $\{d\}\{2j+d+1\} = a^{2j+2d+1} - a^{-2j-1} - a^{2j+1} + a^{-2j-2d-1}$. Each $\{n\}$ with $n \ge 1$ is a unit by hypothesis. (Over a field it is enough that $A$ is not a root of unity, because $\{n\} = 0$ would give $a^{2n} = A^{4n} = 1$.) Hence the node differences are units, and Newton interpolation applies with $f_k = \mu_{2k}^p$: part 1 holds with $\delta_n$ in place of $c_{n,p}$, and part 2 says that every solution equals $\delta_n$. It remains to show $c_{n,p} = \delta_n$.

*The node products.* Write $\{n\}! = \{1\}\cdots\{n\}$. For $k \le n$,
$$
  Q_{n,k}\,\{2k+1\} = (-1)^k\, \{n-k\}!\, \{n+k+1\}! .
$$
For $n = k$, the node differences give $Q_{k,k} = \prod_{j<k}\bigl(-\{k-j\}\{k+j+1\}\bigr) = (-1)^k \{k\}! \prod_{j<k}\{k+j+1\} = (-1)^k \{2k\}!$, and multiplying by $\{2k+1\}$ gives $(-1)^k \{0\}!\{2k+1\}!$. Passing from $n$ to $n+1$ multiplies $Q_{n,k}$ by $\lambda_{2k} - \lambda_{2(n+1)} = \{n-k+1\}\{n+k+2\}$, which is exactly the factor that raises $\{n-k\}!$ to $\{n-k+1\}!$ and $\{n+k+1\}!$ to $\{n+k+2\}!$.

*The formula.* Since $[j] = \{j\}/\{1\}$, one has $[j]!\,\{1\}^j = \{j\}!$, and $a - a^{-1} = \{1\}$. So the $k$-th term of $c_{n,p}$ is
$$
  \frac{(-1)^k \mu_{2k}^p\,\{2k+1\}/\{1\}}{\{1\}^{2n}\cdot \{n+k+1\}!\,\{n-k\}!\,/\{1\}^{(n+k+1)+(n-k)}}
  = \frac{(-1)^k \mu_{2k}^p\,\{2k+1\}}{\{n+k+1\}!\,\{n-k\}!}
  = \frac{(-1)^k \mu_{2k}^p}{(-1)^k\, Q_{n,k}} = \frac{\mu_{2k}^p}{Q_{n,k}} ,
$$
using the node product in the third step and $(-1)^k(-1)^k = 1$. Summing over $k \le n$ gives $c_{n,p} = \delta_n$, which proves both parts.
