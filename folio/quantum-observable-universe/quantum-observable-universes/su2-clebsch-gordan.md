*For $j \in \tfrac12\mathbb{Z}_{\ge 0}$ let $V_j$ be the irreducible representation of $\mathrm{SU}(2)$ of spin $j$, of dimension $2j + 1$ (equivalently, of $\mathfrak{sl}_2\mathbb{C}$). For spins $j$ and $j'$,*

$$
  V_j \otimes V_{j'} \;\cong\; \bigoplus_{k = |j - j'|}^{j + j'} V_k ,
$$

*with $k$ running in integer steps and each summand occurring once. For $j = j'$ the summand $V_k$, $0 \le k \le 2j$, lies in $\mathrm{Sym}^2(V_j)$ when $k \equiv 2j \pmod 2$ and in $\Lambda^2(V_j)$ otherwise.*

**Proof.** The idea is to write down one highest-weight vector for each summand; everything else is a count. The decomposition is classical \cite{fulton-harris1991}.

*The modules.* Write $m = 2j$ and $n = 2j'$. The representation $V_j$ is the space $V(m)$ of binary forms of degree $m$ in $x$ and $y$. A matrix with rows $(a, b)$ and $(c, d)$ in $\mathrm{SL}_2(\mathbb{C})$ acts by the substitution $x \mapsto ax + cy$, $y \mapsto bx + dy$, and $\mathrm{SU}(2)$ acts as a subgroup. The Lie algebra $\mathfrak{sl}_2\mathbb{C}$ acts by $e = x\,\partial_y$, $f = y\,\partial_x$ and $h = x\,\partial_x - y\,\partial_y$. In the basis $v_i = \binom{m}{i} x^{m-i} y^i$, $0 \le i \le m$,
$$
  h v_i = (m - 2i)\, v_i, \qquad f v_i = (i+1)\, v_{i+1}, \qquad e v_i = (m - i + 1)\, v_{i-1},
$$
with $v_{-1} = v_{m+1} = 0$. If $w$ is a vector of a finite-dimensional module with $e w = 0$, $h w = N w$ and $w \neq 0$, then $N \geq 0$ and the vectors $f^i w / i!$, $0 \le i \le N$, span a copy of $V(N)$.

*From the Lie algebra to the group.* It is enough to decompose the tensor product as a module over $\mathfrak{sl}_2\mathbb{C}$, for the following reason. By the binomial theorem, the substitutions $y \mapsto y + tx$ and $x \mapsto x + ty$ act on $V(m)$ as $\exp(te)$ and $\exp(tf)$, and so they do on tensor products and direct sums. These substitutions generate $\mathrm{SL}_2(\mathbb{C})$: if $c \neq 0$, the matrix with rows $(a,b)$, $(c,d)$ is the product of those with rows $(1, \frac{a-1}{c})$, $(0, 1)$, then $(1, 0)$, $(c, 1)$, then $(1, \frac{d-1}{c})$, $(0, 1)$; and if $c = 0$, multiplying by the matrix with rows $(1,0)$, $(1,1)$ makes the entry in that place $d \neq 0$. So a linear map that commutes with $e$ and $f$ commutes with $\mathrm{SL}_2(\mathbb{C})$, and in particular with $\mathrm{SU}(2)$.

*The summands are irreducible for $\mathrm{SU}(2)$.* Let $U \neq 0$ be a subspace of $V(m)$ stable under $\mathrm{SU}(2)$. The diagonal matrix with entries $\omega, \bar\omega$, where $\omega$ is a primitive root of unity of order $2m + 2$, acts on $v_i$ by $\omega^{m-2i}$, and these numbers are distinct. So $U$ contains the components of its vectors, and hence some $v_i$. The rotation with $a = d = \frac35$ and $b = -c = \frac45$ sends $v_i$ to a form with a non-zero coefficient at $x^m$, so $v_0 = x^m$ lies in $U$; and it sends $x^m$ to $(\frac35 x - \frac45 y)^m$, in which every coefficient is non-zero. So $U$ contains every $v_i$.

*The highest-weight vectors.* For $0 \le k \le \min(m, n)$ put
$$
  w_k = \sum_{i=0}^{k} c_i\, v_i \otimes v_{k-i}, \qquad
  c_i = (-1)^i \prod_{s=1}^{i} (n - k + s) \prod_{s=i}^{k-1} (m - s) .
$$
All $c_i$ are non-zero, so $w_k \neq 0$, and $h w_k = (m + n - 2k)\, w_k$. The coefficient of $v_i \otimes v_{k-1-i}$ in $e w_k$ is $(m - i)\, c_{i+1} + (n - k + i + 1)\, c_i$, and this is zero by the formula for $c_i$. So $e w_k = 0$, and $w_k$ generates a copy of $V(m + n - 2k)$ in $V(m) \otimes V(n)$.

*The sum is direct and is everything.* The Casimir element $4 f e + h^2 + 2h$ commutes with $e$, $f$ and $h$, and it acts on $V(N)$ by $N(N+2)$, as one sees on the highest-weight vector. These numbers are different for different $N \geq 0$, so the copies of $V(m + n - 2k)$ lie in different eigenspaces and their sum is direct. Its dimension is
$$
  \sum_{k=0}^{\min(m,n)} (m + n - 2k + 1) = (m+1)(n+1) = \dim V(m) \otimes V(n),
$$
so the sum is the whole space. With $V(m + n - 2k) = V_{j + j' - k}$ this is the decomposition, each summand occurring once.

*Symmetric and alternating parts.* Let $m = n$. The swap $x \otimes y \mapsto y \otimes x$ commutes with the action, and it sends $w_k$ to $\sum_i c_{k-i}\, v_i \otimes v_{k-i}$. For $m = n$ the two products in $c_i$ are $(m-k+i)!/(m-k)!$ and $(m-i)!/(m-k)!$, and replacing $i$ by $k - i$ exchanges them. So $c_{k-i} = (-1)^k c_i$, and the swap is $(-1)^k$ on $w_k$, hence on the whole summand $V_{2j-k}$. So the summand of spin $2j - k$ lies in $\mathrm{Sym}^2(V_j)$ when $k$ is even, that is when its spin is congruent to $2j$ modulo $2$, and in $\Lambda^2(V_j)$ when $k$ is odd. $\square$
