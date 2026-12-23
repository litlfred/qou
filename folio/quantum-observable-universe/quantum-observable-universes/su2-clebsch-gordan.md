*For $j \in \tfrac12\mathbb{Z}_{\ge 0}$ let $V_j$ be the irreducible representation of $\mathrm{SU}(2)$ of spin $j$, of dimension $2j + 1$ (equivalently, of $\mathfrak{sl}_2\mathbb{C}$). For spins $j$ and $j'$,*

$$
  V_j \otimes V_{j'} \;\cong\; \bigoplus_{k = |j - j'|}^{j + j'} V_k ,
$$

*with $k$ running in integer steps and each summand occurring once. For $j = j'$ the summand $V_k$, $0 \le k \le 2j$, lies in $\mathrm{Sym}^2(V_j)$ when $k \equiv 2j \pmod 2$ and in $\Lambda^2(V_j)$ otherwise.*

**Proof.** The idea is to write down one highest-weight vector for each summand; everything else is a count. The decomposition is classical \cite{fulton-harris1991}.

*From the group to the Lie algebra.* Finite-dimensional representations of $\mathrm{SU}(2)$ and of $\mathfrak{sl}_2\mathbb{C}$ are the same, with the same tensor products, invariant subspaces and symmetry \cite{fulton-harris1991}. The rest of the proof is for $\mathfrak{sl}_2\mathbb{C}$.

*The modules.* Write $m = 2j$, $n = 2j'$, and let $V(m)$ be the module with basis $v_0, \dots, v_m$ and
$$
  h v_i = (m - 2i)\, v_i, \qquad f v_i = (i+1)\, v_{i+1}, \qquad e v_i = (m - i + 1)\, v_{i-1},
$$
with $v_{-1} = v_{m+1} = 0$. This is $V_j$. If $w$ is a vector of a finite-dimensional module with $e w = 0$, $h w = N w$ and $w \neq 0$, then $N \geq 0$ and the vectors $f^i w / i!$, $0 \le i \le N$, span a copy of $V(N)$.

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
