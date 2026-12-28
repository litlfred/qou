The idea is to find one highest-weight vector for each summand, and then to count. Every $[j]$ with $j \ge 1$ is a unit, because $(q - q^{-1})[j] = q^j - q^{-j}$.

*Weights.* $K$ acts on $v_i \otimes v_j$ by $q^{m+n-2(i+j)}$. If $a \ne b$ have the same parity, $q^a - q^b$ is a unit times some $q^c - q^{-c}$, $c \ge 1$. So a vector $x$ with $Kx = q^{m+n-2c}x$ has nonzero coordinates only at $i + j = c$.

*Highest-weight vectors.* Let $x$ have weight $q^{m+n-2k}$ and $\Delta E\, x = 0$, with coordinate $a_i$ at $v_i \otimes v_{k-i}$. Reading $\Delta E\, x = 0$ coordinate by coordinate gives the two-term recursion
$$
  [m-i]\; q^{\,n-2(k-i-1)}\; a_{i+1} = -[\,n-k+i+1\,]\; a_i ,
$$
whose coefficients are units. So for $k \le \min(m,n)$ such vectors are the multiples of one vector $w_k$ with $a_0 = 1$. For $k > \min(m,n)$ the recursion runs past the end of a factor and forces every $a_i$ to vanish.

*The map.* Since $\Delta E\, w_k = 0$ and $w_k$ has weight $q^{m+n-2k}$,
$\Delta E\,F^l w_k = [l][m+n-2k-l+1]\,F^{l-1}w_k$; and since $\Delta F$ is nilpotent, this
forces $F^{m+n-2k+1}w_k = 0$. So $v_l \mapsto F^l w_k/[l]!$ is a module map
$V_{m+n-2k} \to V_m \otimes V_n$. Their sum over $k$ is the map $\Phi$ of the statement.

*Onto.* Go down the weights from the top. Let $x$ have weight $q^{\lambda}$. If $\lambda < 0$, then $x = F y$ for a vector $y$ of weight $q^{\lambda + 2}$. If $\lambda \ge 0$, there is such a $y$ with $E(x - Fy) = 0$. Both facts come from solving $\bigl((q - q^{-1})^2 FE + c\bigr) y = z$, and the constants $c$ that occur are products of the units $q^j - q^{-j}$. Then $x - Fy$ is a multiple of some $w_k$ or is $0$. The vector $Fy$ lies in the image of $\Phi$ by induction, because the image is stable under $F$. So $x$ lies in the image too.

*One to one.* Both sides are free of rank $(m+1)(n+1) = \sum_{k \le \min(m,n)} (m+n-2k+1)$. A surjective endomorphism of a finitely generated module is injective, so a surjection between free modules of the same finite rank is bijective.
