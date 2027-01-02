Let $R$, $s$, $v$, $\delta$ and the algebra $\mathcal{C}$ be as on [the page on the skein of the annulus](#prop:homfly-skein-of-the-annulus), and suppose that $[n] = s^{n-1} + s^{n-3} + \dots + s^{1-n}$ is a unit of $R$ for every $n \ge 1$.

Let $x_n$ be the idempotent of the Hecke algebra on $n$ strands with $\sigma_i x_n = x_n \sigma_i = s\,x_n$ for all $i$, where $\sigma_i$ is the positive crossing, and with the value $1$ under the character $\sigma_i \mapsto s$. It exists and is unique: it is $\sum_w s^{\ell(w)}\sigma_w$ divided by $\sum_w s^{2\ell(w)}$. Let $h_n \in \mathcal{C}$ be its closure around the annulus, with the strands in the positive direction (counter-clockwise), and $h^*_n$ the closure with all strands in the other direction. Put $h_0 = h^*_0 = 1$, and $h_n = h^*_n = 0$ for $n < 0$.

For partitions $\lambda$ with $\ell$ parts and $\mu$ with $k$ parts let $Q_{\lambda,\mu} \in \mathcal{C}$ be the determinant of size $k + \ell$ with the entry
$$
  h^*_{\mu_{k+1-i} + i - j} \quad (i \le k) , \qquad h_{\lambda_{i-k} + j - i} \quad (i > k)
$$
in row $i$ and column $j$. For $\mu = \emptyset$ this is the formula of Jacobi and Trudi for a Schur function. Let $\varphi, \bar\varphi \colon \mathcal{C} \to \mathcal{C}$ be the two *meridian maps*, which put one circle around the whole diagram. For $\varphi$ the circle has the direction in which all its crossings with $h_1$ are positive, and for $\bar\varphi$ the other one.

1. *The elements $Q_{\lambda,\mu}$, for all pairs of partitions, are a basis of the $R$-module $\mathcal{C}$.*
2. *They are eigenvectors: $\varphi(Q_{\lambda,\mu}) = e_{\lambda,\mu}\,Q_{\lambda,\mu}$ and $\bar\varphi(Q_{\lambda,\mu}) = e_{\mu,\lambda}\,Q_{\lambda,\mu}$ with*
$$
  e_{\lambda,\mu} = \delta + (s - s^{-1}) \Bigl( v^{-1} \sum_{c \in \lambda} s^{2 c} - v \sum_{c \in \mu} s^{-2 c} \Bigr) ,
$$
*where the sums are over the cells, and $c$ stands for the content, column minus row.*
3. *$\mathcal{C}$ is the polynomial algebra over $R$ in the $h_n$ and $h^*_n$, $n \ge 1$.*
4. *A product $Q_{\lambda,\mu}\,Q_{\lambda',\mu'}$ is a combination of the basis elements with coefficients in $\mathbb{N}$, and these do not depend on $R$, $s$ and $v$.*

*Example.* $Q_{(1),(1)} = h_1 h^*_1 - 1$: two curves in opposite directions, minus the empty diagram.

The eigenvalues, and the basis of eigenvectors, were found by Morton and Hadji \cite{morton-hadji2002}. The determinants and part 4 are due to Hadji and Morton \cite[Thm. 3.1, 3.4, 3.5]{hadji-morton-2009}; for $\mu = \emptyset$ the method is that of Lukac \cite{lukac-2001}. Part 3 is a form of the theorem of Turaev. They work over the ring $\mathbb{Z}[s^{\pm1}, v^{\pm1}]$ with inverses of all $s^n - s^{-n}$. Here the ring is arbitrary, as long as the $[n]$ are units; $s = 1$ is allowed if $R$ contains $\mathbb{Q}$. The determinants are the universal characters of Koike \cite{koike1989}: under the map to characters of $\mathrm{GL}_N$ with $N \ge \ell + k$, $Q_{\lambda,\mu}$ becomes the irreducible character with highest weight $(\lambda, 0, \dots, 0, -\mu)$.
